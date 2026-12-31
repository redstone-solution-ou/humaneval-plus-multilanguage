package solution

// LargestDivisor returns the largest number that divides n evenly and is
// smaller than n. It assumes that n is at least 2.
//
// For example:
//
//	LargestDivisor(15) // returns 5
func LargestDivisor(n int) int {
	// The largest proper divisor is n divided by its smallest prime factor.
	for d := 2; d <= n/d; d++ {
		if n%d == 0 {
			return n / d
		}
	}
	return 1
}
