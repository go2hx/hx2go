package main

import (
	"math"
	"strconv"
	"strings"
	"sync"
	"unicode/utf8"
	"unsafe"
)

// HxStringNull is the Haxe null string representation.
// It is a constant so that it can be safely used during the Go initialization process.
// Its value is "null" with a null character prefix, which displays correctly because the null character is ignored.
// This unusual value is used to represent the Haxe null string in Go, as Go does not have a direct equivalent for Haxe's null string.
const HxStringNull = "\u0000null"

func isStringNull(s string) bool {
	return s == HxStringNull
}

func HxNullableString(s string) HxNullable[string] {
	return HxNullable[string]{Value: s, Valid: !isStringNull(s)}
}

func HxStringCompare(a string, b string) bool {
	if a == b {
		ua := isStringNull(a)
		ub := isStringNull(b)
		if ua || ub {
			return ua && ub
		}
		return true
	} else {
		return false
	}
}

func HxStringConcat(a string, b string) string {
	if isStringNull(a) {
		a = "null"
	}
	if isStringNull(b) {
		b = "null"
	}
	return a + b
}

func HxFloatToString(f float64) string {
	switch {
	case math.IsNaN(f):
		return "NaN"
	case math.IsInf(f, 1):
		return "Infinity"
	case math.IsInf(f, -1):
		return "-Infinity"
	}

	abs := math.Abs(f)
	if abs == 0 || (abs >= 1e-4 && abs < 1e15) {
		return strconv.FormatFloat(f, 'f', -1, 64)
	}
	return strconv.FormatFloat(f, 'g', -1, 64)
}

func hxStringWalk(s string, i int, r int, idx int) (int, int) {
	n := len(s)
	for r < idx && i < n && s[i] < utf8.RuneSelf {
		i++
		r++
	}

	for r < idx && i < n {
		if s[i] < utf8.RuneSelf {
			i++
		} else {
			_, size := utf8.DecodeRuneInString(s[i:])
			i += size
		}
		r++
	}

	return i, r
}

const hxStringCursorMinLen = 256

type hxStringCursor struct {
	mu    sync.Mutex
	s     string
	runes int
	bytes int
}

var hxStringCursors [16]hxStringCursor

func hxStringOffset(s string, idx int) int {
	n := len(s)
	if idx >= n {
		return n
	}

	if n < hxStringCursorMinLen {
		i, _ := hxStringWalk(s, 0, 0, idx)
		return i
	}

	data := unsafe.StringData(s)
	c := &hxStringCursors[(uintptr(unsafe.Pointer(data))>>6)%uintptr(len(hxStringCursors))]
	c.mu.Lock()
	i, r := 0, 0
	if unsafe.StringData(c.s) == data && len(c.s) == n {
		if c.runes <= idx {
			i, r = c.bytes, c.runes
		} else if c.runes-idx < idx {
			i, r = c.bytes, c.runes
			for r > idx {
				if s[i-1] < utf8.RuneSelf {
					i--
				} else {
					_, size := utf8.DecodeLastRuneInString(s[:i])
					i -= size
				}
				r--
			}
		}
	}
	i, r = hxStringWalk(s, i, r, idx)
	c.s, c.runes, c.bytes = s, r, i
	c.mu.Unlock()
	return i
}

func hxStringCharCodeAt(s string, idx int32) HxNullable[int32] {
	if idx < 0 {
		return HxNullable[int32]{}
	}

	i := hxStringOffset(s, int(idx))
	if i >= len(s) {
		return HxNullable[int32]{}
	}

	if c := s[i]; c < utf8.RuneSelf {
		return HxNullable[int32]{Value: int32(c), Valid: true}
	}

	r, _ := utf8.DecodeRuneInString(s[i:])
	return HxNullable[int32]{Value: r, Valid: true}
}

func hxStringFrom(s string, start int32) string {
	return s[hxStringOffset(s, int(start)):]
}

func hxStringRange(s string, start int32, count int32) string {
	a := hxStringOffset(s, int(start))
	b, _ := hxStringWalk(s, a, 0, int(count))
	return s[a:b]
}

func hxStringIndexOf(s string, sub string) int32 {
	found := strings.Index(s, sub)
	if found < 0 {
		return -1
	}

	return int32(utf8.RuneCountInString(s[:found]))
}

func hxStringIndexOfFrom(s string, sub string, start int32) int32 {
	if start < 0 {
		start = 0
	}

	a := hxStringOffset(s, int(start))
	found := strings.Index(s[a:], sub)
	if found < 0 {
		return -1
	}

	if a == len(s) {
		return int32(utf8.RuneCountInString(s))
	}

	return start + int32(utf8.RuneCountInString(s[a:a+found]))
}

func hxStringLastIndexOf(s string, sub string) int32 {
	found := strings.LastIndex(s, sub)
	if found < 0 {
		return -1
	}

	return int32(utf8.RuneCountInString(s[:found]))
}

func hxStringLastIndexOfFrom(s string, sub string, start int32) int32 {
	end := int(start) + utf8.RuneCountInString(sub)
	if start < 0 || end < 0 {
		return -1
	}

	found := strings.LastIndex(s[:hxStringOffset(s, end)], sub)
	if found < 0 {
		return -1
	}

	return int32(utf8.RuneCountInString(s[:found]))
}
