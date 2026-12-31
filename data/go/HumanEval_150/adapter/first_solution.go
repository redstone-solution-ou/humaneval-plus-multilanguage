package solution

// XOrY returns x if n is a prime number, and y otherwise.
//
// Examples:
//
//	XOrY(7, 34, 12) == 34
//	XOrY(15, 8, 5) == 5
func XOrY(n, x, y int) int {
	if isPrime(n) {
		return x
	}
	return y
}

// isPrime reports whether n is a prime number.
func isPrime(n int) bool {
	if n < 2 {
		return false
	}
	for d := 2; d <= n/d; d++ {
		if n%d == 0 {
			return false
		}
	}
	return true
}
