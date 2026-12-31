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
	result := make([]*big.Int, 0, max(n, 0))
	factorial := big.NewInt(1)
	sum := new(big.Int)
	for i := 1; i <= n; i++ {
		x := big.NewInt(int64(i))
		factorial.Mul(factorial, x)
		sum.Add(sum, x)
		if i%2 == 0 {
			result = append(result, new(big.Int).Set(factorial))
		} else {
			result = append(result, new(big.Int).Set(sum))
		}
	}
	return result
}
