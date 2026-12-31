package solution

import "math/big"

// Fib4 returns the n-th element of the fib4 number sequence, which is
// similar to the Fibonacci sequence and is defined as follows:
//
//	Fib4(0) = 0
//	Fib4(1) = 0
//	Fib4(2) = 2
//	Fib4(3) = 0
//	Fib4(n) = Fib4(n-1) + Fib4(n-2) + Fib4(n-3) + Fib4(n-4)
//
// The result can exceed the range of the built-in integer types, so it is
// returned as a *big.Int. The function must compute the element efficiently
// and must not use recursion. n is never negative.
//
// Examples:
//
//	Fib4(5) // 4
//	Fib4(6) // 8
//	Fib4(7) // 14
func Fib4(n int) *big.Int {
	a, b, c, d := big.NewInt(0), big.NewInt(0), big.NewInt(2), big.NewInt(0)
	for i := 0; i < n; i++ {
		// Reuse the oldest element to hold the next one.
		a.Add(a, b)
		a.Add(a, c)
		a.Add(a, d)
		a, b, c, d = b, c, d, a
	}
	return a
}
