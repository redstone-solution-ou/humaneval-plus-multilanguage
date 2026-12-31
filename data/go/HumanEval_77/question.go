package solution

import "math/big"

// IsCube reports whether the integer a is the cube of some integer.
// The integer a may be negative, and it may be too large for an int64.
// IsCube does not modify a.
//
// You may assume that the input is always valid (a is never nil).
//
// Examples:
//
//	IsCube(big.NewInt(1))   // true
//	IsCube(big.NewInt(2))   // false
//	IsCube(big.NewInt(-1))  // true
//	IsCube(big.NewInt(64))  // true
//	IsCube(big.NewInt(0))   // true
//	IsCube(big.NewInt(180)) // false
func IsCube(a *big.Int) bool {
	panic("not implemented")
}
