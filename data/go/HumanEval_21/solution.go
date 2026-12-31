package solution

import "slices"

// RescaleToUnit applies a linear transform to numbers (which has at least two
// elements), such that the smallest number becomes 0 and the largest becomes 1.
// It returns the rescaled numbers in a new slice, in the same order.
//
// For example:
//
//	RescaleToUnit([]float64{1.0, 2.0, 3.0, 4.0, 5.0}) // returns []float64{0.0, 0.25, 0.5, 0.75, 1.0}
func RescaleToUnit(numbers []float64) []float64 {
	lo := slices.Min(numbers)
	hi := slices.Max(numbers)
	result := make([]float64, len(numbers))
	for i, x := range numbers {
		result[i] = (x - lo) / (hi - lo)
	}
	return result
}
