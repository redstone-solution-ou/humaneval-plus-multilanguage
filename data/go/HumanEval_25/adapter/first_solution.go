package solution

// Factorize returns the prime factors of n in order from smallest to largest.
// Each factor is listed as many times as it appears in the factorization, so
// the product of all the returned factors equals n.
//
// Examples:
//
//	Factorize(8)  // []int{2, 2, 2}
//	Factorize(25) // []int{5, 5}
//	Factorize(70) // []int{2, 5, 7}
func Factorize(n int) []int {
	factors := []int{}
	for p := 2; p <= n/p; p++ {
		for n%p == 0 {
			factors = append(factors, p)
			n /= p
		}
	}
	if n > 1 {
		factors = append(factors, n)
	}
	return factors
}
