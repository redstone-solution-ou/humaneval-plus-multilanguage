package solution

import "math/big"

// IsSimplePower reports whether x is a simple power of n, that is, whether
// n**k == x for some integer k >= 0. In particular, 1 is a simple power of
// every n. The arguments may be negative, zero, or too large for an int64,
// and they must not be modified.
//
// For example:
//
//	IsSimplePower(big.NewInt(1), big.NewInt(4)) // true
//	IsSimplePower(big.NewInt(2), big.NewInt(2)) // true
//	IsSimplePower(big.NewInt(8), big.NewInt(2)) // true
//	IsSimplePower(big.NewInt(3), big.NewInt(2)) // false
//	IsSimplePower(big.NewInt(3), big.NewInt(1)) // false
//	IsSimplePower(big.NewInt(5), big.NewInt(3)) // false
func IsSimplePower(x, n *big.Int) bool {
	one := big.NewInt(1)
	if x.Cmp(one) == 0 {
		return true
	}
	// The powers of 0, 1 and -1 are only 1 and n itself.
	if n.CmpAbs(one) <= 0 {
		return x.Cmp(n) == 0
	}
	power := big.NewInt(1)
	for power.CmpAbs(x) < 0 {
		power.Mul(power, n)
	}
	return power.Cmp(x) == 0
}
