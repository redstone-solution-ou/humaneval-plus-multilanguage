package solution

// SmallestChange returns the minimum number of elements of arr that need to be
// changed to make arr palindromic. A palindromic slice reads the same backwards
// and forwards. In one change, you can change one element to any other value.
//
// For example:
//
//	SmallestChange([]int{1, 2, 3, 5, 4, 7, 9, 6}) == 4
//	SmallestChange([]int{1, 2, 3, 4, 3, 2, 2}) == 1
//	SmallestChange([]int{1, 2, 3, 2, 1}) == 0
func SmallestChange(arr []int) int {
	changes := 0
	for i, j := 0, len(arr)-1; i < j; i, j = i+1, j-1 {
		if arr[i] != arr[j] {
			changes++
		}
	}
	return changes
}
