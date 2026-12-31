package solution

// IsMultiplyPrime reports whether a is the product of exactly 3 prime numbers.
// The primes need not be distinct.
//
// The value of a is less than 100.
//
// Example:
//
//	IsMultiplyPrime(30) == true // 30 = 2 * 3 * 5
func IsMultiplyPrime(a int) bool {
	if a < 2 {
		return false
	}
	count := 0
	for p := 2; p <= a/p; p++ {
		for a%p == 0 && a > p {
			a /= p
			count++
		}
	}
	// What remains is the largest prime factor.
	count++
	return count == 3
}
