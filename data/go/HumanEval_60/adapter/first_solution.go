package solution

// SumToN returns the sum of the integers from 1 to n.
//
// Examples:
//
//	SumToN(30)  // 465
//	SumToN(100) // 5050
//	SumToN(5)   // 15
//	SumToN(10)  // 55
//	SumToN(1)   // 1
func SumToN(n int) int {
	if n < 1 {
		return 0
	}
	return n * (n + 1) / 2
}
