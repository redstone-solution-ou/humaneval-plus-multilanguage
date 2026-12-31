package solution

import "math/big"

// FibFib returns the n-th element of the FibFib number sequence, a sequence
// similar to the Fibonacci sequence that is defined as follows:
//
//	FibFib(0) == 0
//	FibFib(1) == 0
//	FibFib(2) == 1
//	FibFib(n) == FibFib(n-1) + FibFib(n-2) + FibFib(n-3)
//
// The computation must be efficient. The result is a *big.Int because the
// elements of the sequence can exceed the range of a 64-bit integer. The
// argument n is never negative.
//
// Examples:
//
//	FibFib(1) // 0
//	FibFib(5) // 4
//	FibFib(8) // 24
func FibFib(n int) *big.Int {
	a, b, c := big.NewInt(0), big.NewInt(0), big.NewInt(1)
	for range n {
		// Reuse the storage of a for the next element.
		a.Add(a, b)
		a.Add(a, c)
		a, b, c = b, c, a
	}
	return a
}
