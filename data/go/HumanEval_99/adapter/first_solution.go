package solution

import (
	"math"
	"math/big"
	"strconv"
)

// ClosestInteger takes a string representing a number and returns the integer
// closest to it. If the number is equidistant from two integers, it is rounded
// away from zero.
//
// The string is always a valid decimal number. It is read as a float64, and
// the result is the exact integer value of the rounded float64, which may not
// fit in an int64.
//
// Examples:
//
//	ClosestInteger("10")   // 10
//	ClosestInteger("15.3") // 15
//
// Note: rounding away from zero means that if the given number is equidistant
// from two integers, the one to return is the one that is the farthest from
// zero. For example, ClosestInteger("14.5") should return 15 and
// ClosestInteger("-14.5") should return -15.
func ClosestInteger(value string) *big.Int {
	f, err := strconv.ParseFloat(value, 64)
	if err != nil {
		panic(err)
	}
	// math.Round rounds half away from zero.
	result, _ := big.NewFloat(math.Round(f)).Int(nil)
	return result
}
