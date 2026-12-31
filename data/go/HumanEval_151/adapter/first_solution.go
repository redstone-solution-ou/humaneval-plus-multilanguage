package solution

import "math"

// DoubleTheDifference returns the sum of the squares of the odd numbers in
// numbers. It ignores numbers that are negative or not integers.
//
// For example:
//
//	DoubleTheDifference([]float64{1, 3, 2, 0}) // 1 + 9 + 0 + 0 = 10
//	DoubleTheDifference([]float64{-1, -2, 0})  // 0
//	DoubleTheDifference([]float64{9, -2})      // 81
//	DoubleTheDifference([]float64{0})          // 0
//
// If numbers is empty, it returns 0.
func DoubleTheDifference(numbers []float64) int {
	sum := 0
	for _, x := range numbers {
		// The remainder is exactly 1 only for a positive odd integer.
		if math.Mod(x, 2) == 1 {
			n := int(x)
			sum += n * n
		}
	}
	return sum
}
