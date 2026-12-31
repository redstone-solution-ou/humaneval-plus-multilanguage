package solution

import "math/big"

// StartsOneEnds returns the count of the n-digit positive integers that start
// or end with 1, for a positive integer n.
func StartsOneEnds(n int) *big.Int {
	if n == 1 {
		return big.NewInt(1)
	}
	// 10^(n-1) start with 1, 9*10^(n-2) end with 1, and 10^(n-2) do both:
	// the total is 18*10^(n-2).
	count := new(big.Int).Exp(big.NewInt(10), big.NewInt(int64(n-2)), nil)
	return count.Mul(count, big.NewInt(18))
}
