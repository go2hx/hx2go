package main

import (
	"maps"
	"reflect"
	"runtime"
	"slices"
	"strings"
	"sync/atomic"
	"unsafe"
)

const HxWordSize = unsafe.Sizeof(uintptr(0))

type HxFuncUnwrap func(captured unsafe.Pointer) any

var HxFuncWrappers atomic.Pointer[map[uintptr]HxFuncUnwrap]

// checks that v holds a func, a typed nil func counts too.
func HxIsFunc(v any) bool {
	return v != nil && reflect.TypeOf(v).Kind() == reflect.Func
}

// returns the closure block fn points to: its code pointer, followed by what it captured.
// fn must be a func, the result is nil for a nil func.
//
//go:nocheckptr
func HxFuncPointer(fn any) unsafe.Pointer {
	return (*[2]unsafe.Pointer)(unsafe.Pointer(&fn))[1]
}

// returns the code pointer, which is the same for every closure made by the same func literal.
//
//go:nocheckptr
func HxFuncCode(funcval unsafe.Pointer) uintptr {
	return *(*uintptr)(funcval)
}

// returns the address of the first captured variable, right after the code pointer.
//
//go:nocheckptr
func HxFuncCaptured(funcval unsafe.Pointer) unsafe.Pointer {
	return unsafe.Add(funcval, HxWordSize)
}

// checks that the closure stores src, by value, as its first captured variable.
// compares word by word since funcs can't be compared: 1 word for a func, 2 for any.
//
//go:nocheckptr
func HxFuncCaptures[S any](funcval unsafe.Pointer, src S) bool {
	words := unsafe.Sizeof(src) / HxWordSize
	captured := unsafe.Slice((*uintptr)(HxFuncCaptured(funcval)), words)
	expected := unsafe.Slice((*uintptr)(unsafe.Pointer(&src)), words)

	return slices.Equal(captured, expected)
}

// checks that the func is a method value like obj.onMove, go names those "<method>-fm".
// two instances of a method value can be equal, two instances of a lambda never are.
func HxIsMethodValue(funcval unsafe.Pointer) bool {
	return strings.HasSuffix(runtime.FuncForPC(HxFuncCode(funcval)).Name(), "-fm")
}

func HxFuncWrap[S any, F any](src S, wrapper F) F {
	if runtime.Compiler != "gc" { // so that TinyGo doesn't break
		return wrapper
	}

	funcval := HxFuncPointer(wrapper)
	code := HxFuncCode(funcval)

	if known := HxFuncWrappers.Load(); known != nil {
		if _, ok := (*known)[code]; ok {
			return wrapper
		}
	}

	var unwrap HxFuncUnwrap
	if HxFuncCaptures(funcval, src) {
		unwrap = func(captured unsafe.Pointer) any { return *(*S)(captured) }
	}

	HxRegisterFuncWrapper(code, unwrap)
	return wrapper
}

func HxRegisterFuncWrapper(code uintptr, unwrap HxFuncUnwrap) {
	for {
		old := HxFuncWrappers.Load()
		next := map[uintptr]HxFuncUnwrap{}
		if old != nil {
			next = maps.Clone(*old)
		}

		next[code] = unwrap
		if HxFuncWrappers.CompareAndSwap(old, &next) {
			return
		}
	}
}

func HxFuncSource(fn any) (src any, ok bool) {
	known := HxFuncWrappers.Load()
	for known != nil && HxIsFunc(fn) {
		funcval := HxFuncPointer(fn)
		if funcval == nil {
			break
		}

		unwrap := (*known)[HxFuncCode(funcval)]
		if unwrap == nil {
			break
		}

		fn, ok = unwrap(HxFuncCaptured(funcval)), true
	}

	return fn, ok
}

func HxFuncMaybeSame(a any, b any) bool {
	if !HxIsFunc(a) || !HxIsFunc(b) {
		return true
	}

	aFuncval := HxFuncPointer(a)
	bFuncval := HxFuncPointer(b)
	if aFuncval == bFuncval || aFuncval == nil || bFuncval == nil {
		return true
	}

	return HxIsMethodValue(aFuncval)
}
