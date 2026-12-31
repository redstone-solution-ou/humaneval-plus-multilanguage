package solution

import "math/big"

// EvenOddCount returns the number of even and odd decimal digits of num,
// respectively. The sign of num is ignored.
//
// Examples:
//
//	EvenOddCount(big.NewInt(-12)) // 1, 1
//	EvenOddCount(big.NewInt(123)) // 1, 2
func EvenOddCount(num *big.Int) (even, odd int) {
	for _, r := range num.String() {
		if r == '-' {
			continue
		}
		if (r-'0')%2 == 0 {
			even++
		} else {
			odd++
		}
	}
	return even, odd
}
