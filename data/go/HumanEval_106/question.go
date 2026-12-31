package solution

import "math/big"

// F returns a slice of length n whose element for position i (positions start
// from 1) is the factorial of i if i is even, or the sum of the numbers from 1
// to i otherwise.
//
// The factorial of i is the product of the numbers from 1 to i
// (1 * 2 * ... * i). The values can exceed the range of int64, so the elements
// are of type *big.Int.
//
// Example:
//
//	F(5) // [1 2 6 24 15]
func F(n int) []*big.Int {
	panic("not implemented")
}
