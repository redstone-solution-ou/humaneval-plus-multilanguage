package solution

import "slices"

// Median returns the median of the elements of nums, which need not be sorted.
// If nums has an even number of elements, the median is the mean of the two
// middle elements in sorted order. nums is never empty.
//
// Examples:
//
//	Median([]float64{3, 1, 2, 4, 5}) // 3
//	Median([]float64{-10, 4, 6, 1000, 10, 20}) // 8
func Median(nums []float64) float64 {
	sorted := slices.Clone(nums)
	slices.Sort(sorted)
	mid := len(sorted) / 2
	if len(sorted)%2 == 1 {
		return sorted[mid]
	}
	return (sorted[mid-1] + sorted[mid]) / 2
}
