package solution

import "math/big"

// Digits returns the product of the odd decimal digits of the positive
// integer n. It returns 0 if all digits of n are even. It does not modify n.
//
// For example:
//
//	Digits(big.NewInt(1))   // 1
//	Digits(big.NewInt(4))   // 0
//	Digits(big.NewInt(235)) // 15
func Digits(n *big.Int) *big.Int {
	product := big.NewInt(1)
	hasOdd := false
	for _, r := range n.String() {
		if r < '0' || r > '9' {
			continue
		}
		d := int64(r - '0')
		if d%2 == 1 {
			product.Mul(product, big.NewInt(d))
			hasOdd = true
		}
	}
	if !hasOdd {
		return big.NewInt(0)
	}
	return product
}
