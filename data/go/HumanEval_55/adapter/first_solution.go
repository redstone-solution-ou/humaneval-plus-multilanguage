package solution

// Fib returns the n-th Fibonacci number.
//
// Examples:
//
//	Fib(10) // 55
//	Fib(1)  // 1
//	Fib(8)  // 21
func Fib(n int) int {
	a, b := 0, 1
	for range n {
		a, b = b, a+b
	}
	return a
}
