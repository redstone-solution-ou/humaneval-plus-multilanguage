package solution

import "math/bits"

// mulMod returns a*b modulo m, without overflow.
func mulMod(a, b, m uint64) uint64 {
	hi, lo := bits.Mul64(a, b)
	return bits.Rem64(hi, lo, m)
}

// Modp returns 2^n modulo p, for n >= 0 and p >= 1.
// Be aware of numerics: 2^n itself may be far too large for an int.
//
// Examples:
//
//	Modp(3, 5) == 3
//	Modp(1101, 101) == 2
//	Modp(0, 101) == 1
//	Modp(3, 11) == 8
//	Modp(100, 101) == 1
func Modp(n, p int) int {
	m := uint64(p)
	result := 1 % m
	base := 2 % m
	for ; n > 0; n >>= 1 {
		if n&1 == 1 {
			result = mulMod(result, base, m)
		}
		base = mulMod(base, base, m)
	}
	return int(result)
}
