package solution

// MaxElement returns the maximum element of nums, which must not be empty.
//
// Examples:
//
//	MaxElement([]float64{1, 2, 3}) // returns 3
//	MaxElement([]float64{5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}) // returns 123
func MaxElement(nums []float64) float64 {
	largest := nums[0]
	for _, x := range nums[1:] {
		if x > largest {
			largest = x
		}
	}
	return largest
}
