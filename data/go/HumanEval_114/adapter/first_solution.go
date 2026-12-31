package solution

// MinSubArraySum returns the minimum sum of any non-empty contiguous
// subarray of nums. The slice nums contains at least one element.
//
// Examples:
//
//	MinSubArraySum([]int{2, 3, 4, 1, 2, 4}) == 1
//	MinSubArraySum([]int{-1, -2, -3}) == -6
func MinSubArraySum(nums []int) int {
	best, current := nums[0], nums[0]
	for _, n := range nums[1:] {
		current = min(n, current+n)
		best = min(best, current)
	}
	return best
}
