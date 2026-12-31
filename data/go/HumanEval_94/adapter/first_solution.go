package solution

// LargestPrimeDigitSum finds the largest prime value in nums and returns the
// sum of its decimal digits. nums contains at least one prime.
//
// Examples:
//
//	LargestPrimeDigitSum([]int{0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3}) // 10
//	LargestPrimeDigitSum([]int{1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1})                // 25
//	LargestPrimeDigitSum([]int{1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3})       // 13
//	LargestPrimeDigitSum([]int{0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6})                        // 11
//	LargestPrimeDigitSum([]int{0, 81, 12, 3, 1, 21})                                                     // 3
//	LargestPrimeDigitSum([]int{0, 8, 1, 2, 1, 7})                                                        // 7
func LargestPrimeDigitSum(nums []int) int {
	largest := 0
	for _, n := range nums {
		if n > largest && isPrime(n) {
			largest = n
		}
	}
	sum := 0
	for ; largest > 0; largest /= 10 {
		sum += largest % 10
	}
	return sum
}

// isPrime reports whether n is a prime number.
func isPrime(n int) bool {
	if n < 2 {
		return false
	}
	if n%2 == 0 {
		return n == 2
	}
	for d := 3; d <= n/d; d += 2 {
		if n%d == 0 {
			return false
		}
	}
	return true
}
