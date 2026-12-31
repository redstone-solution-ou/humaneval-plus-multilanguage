package solution

import "math"

// HasCloseElements reports whether any two numbers in the given slice are
// closer to each other than the given threshold.
//
// Examples:
//
//	HasCloseElements([]float64{1.0, 2.0, 3.0}, 0.5) // false
//	HasCloseElements([]float64{1.0, 2.8, 3.0, 4.0, 5.0, 2.0}, 0.3) // true
func HasCloseElements(numbers []float64, threshold float64) bool {
	for i, a := range numbers {
		for _, b := range numbers[i+1:] {
			if math.Abs(a-b) < threshold {
				return true
			}
		}
	}
	return false
}
