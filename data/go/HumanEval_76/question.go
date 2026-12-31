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
	panic("not implemented")
}
