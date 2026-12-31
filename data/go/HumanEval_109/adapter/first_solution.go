package solution

// MoveOneBall reports whether arr can be sorted in non-decreasing order by
// performing the following operation on it any number of times (including
// zero): a right shift.
//
// One right shift moves every element of the slice one position to the right,
// and the last element moves to the start of the slice, i.e. index 0.
//
// The numbers in arr are randomly ordered and are guaranteed to be unique.
// If arr is empty, the result is true.
//
// For example:
//
//	MoveOneBall([]int{3, 4, 5, 1, 2}) == true
//
// Explanation: by performing 2 right shifts, non-decreasing order can be
// achieved for the given slice.
//
//	MoveOneBall([]int{3, 5, 4, 1, 2}) == false
//
// Explanation: it is not possible to get non-decreasing order for the given
// slice by performing any number of right shifts.
func MoveOneBall(arr []int) bool {
	// A rotation of a sorted slice has at most one descent, counting the
	// wrap-around from the last element to the first.
	descents := 0
	for i, v := range arr {
		if v > arr[(i+1)%len(arr)] {
			descents++
		}
	}
	return descents <= 1
}
