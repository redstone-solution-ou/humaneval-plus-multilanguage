package solution

import "math"

// SumSquares rounds each element of lst up to the nearest integer (its
// ceiling) and returns the sum of the squares of the rounded values.
// It returns 0 for an empty slice.
//
// Examples:
//
//	SumSquares([]float64{1, 2, 3}) // 14
//	SumSquares([]float64{1, 4, 9}) // 98
//	SumSquares([]float64{1, 3, 5, 7}) // 84
//	SumSquares([]float64{1.4, 4.2, 0}) // 29
//	SumSquares([]float64{-2.4, 1, 1}) // 6
func SumSquares(lst []float64) int {
	sum := 0
	for _, x := range lst {
		n := int(math.Ceil(x))
		sum += n * n
	}
	return sum
}
