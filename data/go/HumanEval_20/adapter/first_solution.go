package solution

import "slices"

// FindClosestElements selects, from a slice of at least two numbers, the two
// that are closest to each other, and returns them in order (smaller number,
// larger number). If several pairs are equally close, it returns the pair with
// the smallest numbers. The input slice is not modified.
//
// Examples:
//
//	FindClosestElements([]float64{1.0, 2.0, 3.0, 4.0, 5.0, 2.2}) // returns 2.0, 2.2
//	FindClosestElements([]float64{1.0, 2.0, 3.0, 4.0, 5.0, 2.0}) // returns 2.0, 2.0
func FindClosestElements(numbers []float64) (float64, float64) {
	sorted := slices.Clone(numbers)
	slices.Sort(sorted)

	// The closest pair is always adjacent in sorted order.
	smaller, larger := sorted[0], sorted[1]
	for i := 2; i < len(sorted); i++ {
		if sorted[i]-sorted[i-1] < larger-smaller {
			smaller, larger = sorted[i-1], sorted[i]
		}
	}
	return smaller, larger
}
