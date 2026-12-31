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
	if a.Sign() == 0 {
		return true
	}
	// a is a cube exactly when |a| is a cube.
	n := new(big.Int).Abs(a)
	r := cubeRoot(n)
	cube := new(big.Int).Mul(r, r)
	cube.Mul(cube, r)
	return cube.Cmp(n) == 0
}

// cubeRoot returns the floor of the cube root of n, for n > 0.
// It uses Newton's method from a starting point that is not below the root.
func cubeRoot(n *big.Int) *big.Int {
	three := big.NewInt(3)
	x := new(big.Int).Lsh(big.NewInt(1), uint((n.BitLen()+2)/3))
	for {
		// y = (2*x + n/(x*x)) / 3
		y := new(big.Int).Mul(x, x)
		y.Quo(n, y)
		y.Add(y, x)
		y.Add(y, x)
		y.Quo(y, three)
		if y.Cmp(x) >= 0 {
			return x
		}
		x = y
	}
}
