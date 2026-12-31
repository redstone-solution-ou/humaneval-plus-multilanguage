package solution

import "math/big"

// PrimeFib returns the n-th number that is both a Fibonacci number and prime.
// Counting starts at 1, and n is at most 12, so the result always fits in a
// 64-bit int.
//
// Examples:
//
//	PrimeFib(1) // 2
//	PrimeFib(2) // 3
//	PrimeFib(3) // 5
//	PrimeFib(4) // 13
//	PrimeFib(5) // 89
func PrimeFib(n int) int {
	a, b := 1, 2
	for {
		if isPrime(b) {
			n--
			if n <= 0 {
				return b
			}
		}
		a, b = b, a+b
	}
}

// isPrime reports whether x is prime. ProbablyPrime is exact for values
// below 2^64.
func isPrime(x int) bool {
	return x > 1 && big.NewInt(int64(x)).ProbablyPrime(0)
}
