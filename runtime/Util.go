package main

import (
	"reflect"
)

// prevent unused import error
const HxStd = 0

// filled in by the generated rttimap.go
var HxRttiMap map[string]string

func HxOptionalArg[T any](v any) HxNullable[T] {
	if v == nil {
		return HxDefault[HxNullable[T]]()
	}

	return HxConvert[HxNullable[T]](v)
}

func HxFillStringNull[T any](s []T) []T {
	if strs, ok := any(s).([]string); ok {
		for i := range strs {
			strs[i] = HxStringNull
		}
	}

	return s
}

func hxWrapInterface(obj any, tt reflect.Type) (any, bool) {
	if tt.Elem().Kind() != reflect.Struct {
		return nil, false
	}

	f, ok := tt.Elem().FieldByName("VTable")
	if !ok || len(f.Index) != 1 || f.Type.Kind() != reflect.Interface || !reflect.TypeOf(obj).Implements(f.Type) {
		return nil, false
	}

	if _, isClass := tt.MethodByName("Hx_As_" + tt.Elem().Name()); isClass {
		return nil, false
	}

	box := reflect.New(tt.Elem())
	box.Elem().FieldByIndex(f.Index).Set(reflect.ValueOf(obj))

	return box.Interface(), true
}

func HxDefault[T any]() T {
	var v T
	switch any(v).(type) {
	case string:
		return any(HxStringNull).(T)
	case HxNullable[string]:
		return any(HxNullable[string]{Value: HxStringNull, Valid: false}).(T)
	}
	return v
}

func HxFuncAs[F any](v any, fallback F) F {
	if f, ok := v.(F); ok {
		return f
	}

	return fallback
}

func HxConvert[T any](from any) T {
	if r, ok := from.(T); ok {
		return r
	}

	var t T
	tt := reflect.TypeOf(t)

	if tt == nil {
		return HxDefault[T]()
	}

	targetNullable := Hx_Field_go_haxe_hxdynamic_isNullableType(tt)

	var fv reflect.Value
	if from != nil {
		fv = reflect.ValueOf(from)
		if Hx_Field_go_haxe_hxdynamic_isNullableType(fv.Type()) {
			if !fv.Field(1).Bool() {
				from = nil
			} else {
				from = fv.Field(0).Interface()
				fv = reflect.ValueOf(from)
			}
		}
	}

	if targetNullable {
		if s, ok := from.(string); ok && HxIsStringNull(s) {
			return HxDefault[T]()
		}
		box := reflect.New(tt).Elem()
		if from != nil {
			ft := tt.Field(0).Type
			if fv.Type().ConvertibleTo(ft) {
				box.Field(0).Set(fv.Convert(ft))
				box.Field(1).SetBool(true)
			}
		}

		return box.Interface().(T)
	}

	if from == nil {
		if tt.Kind() == reflect.String {
			return reflect.ValueOf(HxStringNull).Convert(tt).Interface().(T)
		}
		return HxDefault[T]()
	}

	if fv.Type().ConvertibleTo(tt) {
		return fv.Convert(tt).Interface().(T)
	}

	if obj := hxVTableObject(fv); obj != nil {
		if r, ok := obj.(T); ok {
			return r
		}
		if tt.Kind() == reflect.Pointer {
			if m := reflect.ValueOf(obj).MethodByName("Hx_As_" + tt.Elem().Name()); m.IsValid() {
				if r, ok := m.Call(nil)[0].Interface().(T); ok {
					return r
				}
			}

			if r, ok := hxWrapInterface(obj, tt); ok {
				return r.(T)
			}
		}
	}

	return HxDefault[T]()
}

func hxVTableObject(v reflect.Value) any {
	if v.Kind() != reflect.Pointer || v.IsNil() || v.Elem().Kind() != reflect.Struct {
		return nil
	}
	f := v.Elem().FieldByName("VTable")
	if !f.IsValid() || f.Kind() != reflect.Interface || f.IsNil() {
		return nil
	}
	return f.Interface()
}

func HxCastAny[T any](v any) T {
	if r, ok := v.(T); ok {
		return r
	}

	fv := reflect.ValueOf(v)
	tt := reflect.TypeFor[T]()
	if fv.IsValid() && fv.Type().ConvertibleTo(tt) && !hxIsIntToString(fv.Type(), tt) {
		return fv.Convert(tt).Interface().(T)
	}

	return v.(T)
}

func hxIsIntToString(from reflect.Type, to reflect.Type) bool {
	if to.Kind() != reflect.String {
		return false
	}

	switch from.Kind() {
	case reflect.Int, reflect.Int8, reflect.Int16, reflect.Int32, reflect.Int64,
		reflect.Uint, reflect.Uint8, reflect.Uint16, reflect.Uint32, reflect.Uint64, reflect.Uintptr:
		return true
	}

	return false
}

func HxString[T any](val T) string {
	return Hx_Field_std_string(val)
}

type HxNullable[T any] struct {
	Value T
	Valid bool
}

func (this HxNullable[T]) String() string {
	return HxString(this)
}
