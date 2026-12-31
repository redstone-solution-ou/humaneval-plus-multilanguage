package solution

// Pluck takes a slice representing a branch of a tree whose nodes are
// non-negative integers, plucks one of the nodes and returns it.
//
// The plucked node is the node with the smallest even value. If several nodes
// have the same smallest even value, the one with the smallest index is
// plucked.
//
// The plucked node is returned as a slice of two elements,
// {smallest value, its index}. If there are no even values or the given slice
// is empty, Pluck returns an empty slice.
//
// Example 1:
//
//	Pluck([]int{4, 2, 3}) // returns []int{2, 1}
//
// 2 is the smallest even value, and it is at index 1.
//
// Example 2:
//
//	Pluck([]int{1, 2, 3}) // returns []int{2, 1}
//
// 2 is the smallest even value, and it is at index 1.
//
// Example 3:
//
//	Pluck([]int{}) // returns []int{}
//
// Example 4:
//
//	Pluck([]int{5, 0, 3, 0, 4, 2}) // returns []int{0, 1}
//
// 0 is the smallest even value, but there are two zeros, so the first zero,
// which has the smallest index, is chosen.
//
// Constraints:
//   - 0 <= len(arr) <= 10000
//   - 0 <= arr[i]
func Pluck(arr []int) []int {
	best := -1
	for i, v := range arr {
		if v%2 == 0 && (best < 0 || v < arr[best]) {
			best = i
		}
	}
	if best < 0 {
		return []int{}
	}
	return []int{arr[best], best}
}
