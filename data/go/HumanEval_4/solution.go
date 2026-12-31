package solution

import "math"

// MeanAbsoluteDeviation returns the mean absolute deviation of numbers around
// their mean.
//
// The mean absolute deviation is the average absolute difference between each
// element and a center point (the mean in this case):
//
//	MAD = average | x - mean(x) |
//
// The slice numbers is expected to be non-empty.
//
// Example:
//
//	MeanAbsoluteDeviation([]float64{1.0, 2.0, 3.0, 4.0}) // returns 1.0
func MeanAbsoluteDeviation(numbers []float64) float64 {
	if len(numbers) == 0 {
		return 0
	}
	n := float64(len(numbers))

	sum := 0.0
	for _, x := range numbers {
		sum += x
	}
	mean := sum / n

	deviation := 0.0
	for _, x := range numbers {
		deviation += math.Abs(x - mean)
	}
	return deviation / n
}
