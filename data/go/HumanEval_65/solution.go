package solution

import (
	"slices"
	"strconv"
)

// CircularShift shifts the decimal digits of the non-negative integer x
// circularly to the right by shift positions and returns the result as a
// string.
//
// If shift is greater than the number of digits, it returns the digits
// reversed.
//
// Examples:
//
//	CircularShift(12, 1) // "21"
//	CircularShift(12, 2) // "12"
func CircularShift(x, shift int) string {
	s := strconv.Itoa(x)
	if shift > len(s) {
		digits := []byte(s)
		slices.Reverse(digits)
		return string(digits)
	}
	i := len(s) - shift
	return s[i:] + s[:i]
}
