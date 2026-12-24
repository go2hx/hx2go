package interop

import (
	"errors"
)

type Struct struct {
	IsMatching IsMatchingFuncType
}

type IsMatchingFuncType func(x int, y int) (int, error)

func IsMatching(x int, y int) (int, error) {
	if x == y {
		return x, nil
	} else {
		return -1, errors.New("not matching")
	}
}
