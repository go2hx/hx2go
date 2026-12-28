package main

import (
	"maps"
	"reflect"
	"runtime"
	"strings"
	"sync/atomic"
	"unsafe"
)

type HxFuncUnwrap func(captured unsafe.Pointer) any

var HxFuncWrappers atomic.Pointer[map[uintptr]HxFuncUnwrap]

//go:nocheckptr
func HxFuncWrap[S any, F any](src S, wrapper F) F {
	if runtime.Compiler != "gc" { // so that TinyGo doesn't break
		return wrapper
	}

	funcval := *(*unsafe.Pointer)(unsafe.Pointer(&wrapper))
	code := *(*uintptr)(funcval)

	if known := HxFuncWrappers.Load(); known != nil {
		if _, ok := (*known)[code]; ok {
			return wrapper
		}
	}

	var unwrap HxFuncUnwrap
	captured := unsafe.Slice((*uintptr)(unsafe.Add(funcval, unsafe.Sizeof(code))), unsafe.Sizeof(src)/unsafe.Sizeof(code))
	expected := unsafe.Slice((*uintptr)(unsafe.Pointer(&src)), len(captured))

	matches := true
	for i := range expected {
		matches = matches && captured[i] == expected[i]
	}

	if matches {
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

//go:nocheckptr
func HxFuncSource(fn any) (src any, ok bool) {
	known := HxFuncWrappers.Load()
	for known != nil && fn != nil && reflect.TypeOf(fn).Kind() == reflect.Func {
		funcval := (*[2]unsafe.Pointer)(unsafe.Pointer(&fn))[1]
		if funcval == nil {
			break
		}

		unwrap := (*known)[*(*uintptr)(funcval)]
		if unwrap == nil {
			break
		}

		fn, ok = unwrap(unsafe.Add(funcval, unsafe.Sizeof(funcval))), true
	}

	return fn, ok
}

func HxFuncMaybeSame(a any, b any) bool {
	if a == nil || b == nil || reflect.TypeOf(a).Kind() != reflect.Func || reflect.TypeOf(b).Kind() != reflect.Func {
		return true
	}

	aFuncval := (*[2]unsafe.Pointer)(unsafe.Pointer(&a))[1]
	bFuncval := (*[2]unsafe.Pointer)(unsafe.Pointer(&b))[1]
	if aFuncval == bFuncval || aFuncval == nil || bFuncval == nil {
		return true
	}

	return strings.HasSuffix(runtime.FuncForPC(*(*uintptr)(aFuncval)).Name(), "-fm")
}
