package solution

import (
	"math/big"
	"strings"
)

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
	// The decimal string is read exactly, as a rational number: a float64
	// loses the low digits of a long number.
	r, ok := new(big.Rat).SetString(strings.TrimSpace(value))
	if !ok {
		panic("invalid number: " + value)
	}
	num := new(big.Int).Abs(r.Num())
	den := r.Denom()
	// floor((2*|num| + den) / (2*den)) rounds |num/den| half up.
	q := new(big.Int).Lsh(num, 1)
	q.Add(q, den)
	q.Quo(q, new(big.Int).Lsh(den, 1))
	if r.Sign() < 0 {
		q.Neg(q)
	}
	return q
}
