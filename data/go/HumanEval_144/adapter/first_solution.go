package solution

import (
	"math/big"
	"strings"
)

// Simplify reports whether the product x * n evaluates to a whole number.
//
// Both x and n are string representations of a fraction, in the format
// <numerator>/<denominator>, where both the numerator and the denominator
// are positive whole numbers.
//
// You can assume that x and n are valid fractions, and that neither has zero
// as its denominator.
//
// Examples:
//
//	Simplify("1/5", "5/1") == true
//	Simplify("1/6", "2/1") == false
//	Simplify("7/10", "10/2") == false
func Simplify(x, n string) bool {
	product := new(big.Rat).Mul(parseFraction(x), parseFraction(n))
	return product.IsInt()
}

// parseFraction parses a valid fraction in the format
// <numerator>/<denominator>, with both parts in base 10.
func parseFraction(s string) *big.Rat {
	num, den, _ := strings.Cut(s, "/")
	return new(big.Rat).SetFrac(parseInt(num), parseInt(den))
}

// parseInt parses a valid base 10 integer of any size.
func parseInt(s string) *big.Int {
	v, ok := new(big.Int).SetString(strings.TrimSpace(s), 10)
	if !ok {
		panic("invalid integer: " + s)
	}
	return v
}
