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
	cart := pricing.Hx_Obj_pricing_CreateInstance()
	must(cart.Add(40, 2))
	must(cart.Add(25, 2))

	fmt.Println("total:", cart.GetTotal())
	fmt.Println(cart.Describe("John"))

	if err := cart.Add(10, 0); err != nil {
		fmt.Println("error:", err)
	}
}
