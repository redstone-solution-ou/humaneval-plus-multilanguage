package solution

// TriplesSumToZero reports whether nums contains three elements at distinct
// positions that sum to zero. Equal values at different positions count as
// different elements.
//
// Examples:
//
//	TriplesSumToZero([]int{1, 3, 5, 0})         // false
//	TriplesSumToZero([]int{1, 3, -2, 1})        // true
//	TriplesSumToZero([]int{1, 2, 3, 7})         // false
//	TriplesSumToZero([]int{2, 4, -5, 3, 9, 7})  // true
//	TriplesSumToZero([]int{1})                  // false
func TriplesSumToZero(nums []int) bool {
	for i := range nums {
		for j := i + 1; j < len(nums); j++ {
			for k := j + 1; k < len(nums); k++ {
				if nums[i]+nums[j]+nums[k] == 0 {
					return true
				}
			}
		}
	}
	return false
}
