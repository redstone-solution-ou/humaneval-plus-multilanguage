package solution

// DoubleTheDifference returns the sum of the squares of the odd numbers in
// numbers. Each element is an int or a float64. It ignores the numbers that
// are negative or not integers: each float64 is ignored, even one with a whole
// value such as 1.0.
//
// For example:
//
//	DoubleTheDifference([]any{1, 3, 2, 0}) // 1 + 9 + 0 + 0 = 10
//	DoubleTheDifference([]any{-1, -2, 0})  // 0
//	DoubleTheDifference([]any{9, -2})      // 81
//	DoubleTheDifference([]any{0})          // 0
//
// If numbers is empty, it returns 0.
func DoubleTheDifference(numbers []any) int {
	sum := 0
	for _, x := range numbers {
		if n, ok := x.(int); ok && n > 0 && n%2 == 1 {
			sum += n * n
		}
	}
	return sum
}
