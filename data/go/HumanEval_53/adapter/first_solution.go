package solution

import "math/big"

// Add returns the sum of x and y as a new value. It does not modify x or y.
//
// Examples:
//
//	Add(big.NewInt(2), big.NewInt(3)) // 5
//	Add(big.NewInt(5), big.NewInt(7)) // 12
func Add(x, y *big.Int) *big.Int {
	return new(big.Int).Add(x, y)
}
