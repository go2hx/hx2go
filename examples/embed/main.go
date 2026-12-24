package main

import (
	"fmt"
	"pricing"
)

func must(err error) {
	if err != nil {
		panic(err)
	}
}

func main() {
	q := pricing.HxMakeArray(1, 2, 3)
	fmt.Println(q)

	pricing.Hx_Array_Push(q, 4)
	fmt.Println(q)

	pricing.Hx_Array_Resize(q, 2)
	fmt.Println(q)

	qs := pricing.HxMakeArrayView[float64](q)
	fmt.Println(qs)

	pricing.Hx_Array_Push(qs, 4.2)
	fmt.Println(qs)
	fmt.Println(q)

	sl := qs.Underlying()
	fmt.Println(sl)

	qd := qs.Dyn()
	fmt.Println(qd)

	pricing.Hx_Array_Push(qd, 5.5)
	fmt.Println(qd)
	fmt.Println(qs)
	fmt.Println(q)

	cl := qd.Closure_Dyn("push")
	pricing.Hx_Field_go_haxe_hxdynamic_call(cl, pricing.HxMakeArray(float64(6.6)).Dyn())
	fmt.Println(qd)
	fmt.Println(qs)
	fmt.Println(q)

	cart := pricing.Hx_Obj_pricing_CreateInstance()
	must(cart.Add(40, 2))
	must(cart.Add(25, 2))

	fmt.Println("total:", cart.GetTotal())
	fmt.Println(cart.Describe("John"))

	if err := cart.Add(10, 0); err != nil {
		fmt.Println("error:", err)
	}
}
