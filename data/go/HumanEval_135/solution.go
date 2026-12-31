package solution

// CanArrange returns the largest index of an element of arr which is not
// greater than or equal to the element immediately preceding it. If no such
// element exists, it returns -1. The given slice does not contain duplicate
// values.
//
// Examples:
//
//	CanArrange([]float64{1, 2, 4, 3, 5}) == 3
//	CanArrange([]float64{1, 2, 3}) == -1
func CanArrange(arr []float64) int {
	for i := len(arr) - 1; i > 0; i-- {
		if arr[i] < arr[i-1] {
			return i
		}
	}
	return -1
}
