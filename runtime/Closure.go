package main

import (
	"reflect"
	"runtime"
	"strings"
	"sync"
	"unsafe"
)

// how go lays out a closure that captures only src.
type HxClosure[S any] struct {
	Code uintptr
	Src  S
}

type HxFuncUnwrap func(closure unsafe.Pointer) any

// code pointer of each cast wrapper -> HxFuncUnwrap, nil when its source can't be read.
var HxFuncWrappers sync.Map

// checks that v holds a func, a typed nil func counts too.
func HxIsFunc(v any) bool {
	return reflect.ValueOf(v).Kind() == reflect.Func
}

// checks that fn is a method value like obj.onMove, go names those "<method>-fm".
// two instances of a method value can be equal, two instances of a lambda never are.
func HxIsMethodValue(fn any) bool {
	return strings.HasSuffix(runtime.FuncForPC(reflect.ValueOf(fn).Pointer()).Name(), "-fm")
}

// returns the address of the closure itself, which is different for every instance.
//
//go:nocheckptr
func HxFuncPointer(fn any) unsafe.Pointer {
	return (*[2]unsafe.Pointer)(unsafe.Pointer(&fn))[1]
}

// checks that the closure really stores src where HxClosure expects it.
// compares the raw bytes since funcs can't be compared.
//
//go:nocheckptr
func HxFuncCaptures[S any](closure unsafe.Pointer, src S) bool {
	captured := unsafe.String((*byte)(unsafe.Pointer(&(*HxClosure[S])(closure).Src)), unsafe.Sizeof(src))
	expected := unsafe.String((*byte)(unsafe.Pointer(&src)), unsafe.Sizeof(src))

	return captured == expected
}

// marks wrapper as a cast of src, src must be the only variable it captures.
func HxFuncWrap[S any, F any](src S, wrapper F) F {
	if runtime.Compiler != "gc" { // so that TinyGo doesn't break
		return wrapper
	}

	code := reflect.ValueOf(wrapper).Pointer()
	if _, known := HxFuncWrappers.Load(code); known {
		return wrapper
	}

	var unwrap HxFuncUnwrap
	if HxFuncCaptures(HxFuncPointer(wrapper), src) {
		unwrap = func(closure unsafe.Pointer) any { return (*HxClosure[S])(closure).Src }
	}

	HxFuncWrappers.Store(code, unwrap)
	return wrapper
}

// returns the function that was cast, ok is false when fn is not a cast wrapper.
func HxFuncSource(fn any) (src any, ok bool) {
	for HxIsFunc(fn) {
		entry, _ := HxFuncWrappers.Load(reflect.ValueOf(fn).Pointer())
		unwrap, _ := entry.(HxFuncUnwrap)
		if unwrap == nil {
			break
		}

		fn, ok = unwrap(HxFuncPointer(fn)), true
	}

	return fn, ok
}

// checks if a and b can still be equal, HxDynamic.equals then compares the method and receiver.
func HxFuncMaybeSame(a any, b any) bool {
	if !HxIsFunc(a) || !HxIsFunc(b) {
		return true
	}

	return HxFuncPointer(a) == HxFuncPointer(b) || HxIsMethodValue(a)
}
