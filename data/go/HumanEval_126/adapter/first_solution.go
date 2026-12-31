package solution

// IsSorted reports whether nums is sorted in ascending order.
// A number may appear at most twice: if the same number has more than
// one duplicate, IsSorted returns false. An empty slice is sorted.
//
// All the numbers are non-negative integers.
//
// Examples:
//
//	IsSorted([]int{5})                   // true
//	IsSorted([]int{1, 2, 3, 4, 5})       // true
//	IsSorted([]int{1, 3, 2, 4, 5})       // false
//	IsSorted([]int{1, 2, 3, 4, 5, 6})    // true
//	IsSorted([]int{1, 2, 3, 4, 5, 6, 7}) // true
//	IsSorted([]int{1, 3, 2, 4, 5, 6, 7}) // false
//	IsSorted([]int{1, 2, 2, 3, 3, 4})    // true
//	IsSorted([]int{1, 2, 2, 2, 3, 4})    // false
func IsSorted(nums []int) bool {
	for i := 1; i < len(nums); i++ {
		if nums[i] < nums[i-1] {
			return false
		}
		if i >= 2 && nums[i] == nums[i-1] && nums[i] == nums[i-2] {
			return false
		}
	}
	return true
}
