package solution

// LargestPrimeFactor returns the largest prime factor of n.
// It assumes that n > 1 and that n is not a prime.
//
// Examples:
//
//	LargestPrimeFactor(13195) // 29
//	LargestPrimeFactor(2048)  // 2
func LargestPrimeFactor(n int) int {
	largest := 1
	for p := 2; p <= n/p; p++ {
		for n%p == 0 {
			largest = p
			n /= p
		}
	}
	if n > 1 {
		// The remaining factor is a prime that is at least as large as
		// every factor already divided out.
		largest = n
	}
	return largest
}
