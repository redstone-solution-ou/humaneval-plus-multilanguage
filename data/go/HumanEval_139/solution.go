package solution

import "math/big"

// SpecialFactorial returns the Brazilian factorial of n, which is defined as:
//
//	brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
//
// where n > 0.
//
// The result grows very quickly, so it is returned as a *big.Int.
//
// For example:
//
//	SpecialFactorial(4) // 288
func SpecialFactorial(n int) *big.Int {
	factorial := big.NewInt(1)
	result := big.NewInt(1)
	for i := 2; i <= n; i++ {
		factorial.Mul(factorial, big.NewInt(int64(i)))
		result.Mul(result, factorial)
	}
	return result
}
