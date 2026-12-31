package solution

import "math/big"

// ClosestInteger takes a string representing a number and returns the integer
// closest to it. If the number is equidistant from two integers, it is rounded
// away from zero.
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
	panic("not implemented")
}
