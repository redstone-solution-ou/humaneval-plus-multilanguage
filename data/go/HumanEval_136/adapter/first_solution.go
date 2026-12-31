package solution

// LargestSmallestIntegers returns the largest of the negative integers and the
// smallest of the positive integers in nums.
//
// If nums has no negative integers, largestNeg is nil. If nums has no positive
// integers, smallestPos is nil.
//
// Examples (a non-nil result is shown as the value it points to):
//
//	LargestSmallestIntegers([]int{2, 4, 1, 3, 5, 7}) // nil, 1
//	LargestSmallestIntegers([]int{})                 // nil, nil
//	LargestSmallestIntegers([]int{0})                // nil, nil
func LargestSmallestIntegers(nums []int) (largestNeg, smallestPos *int) {
	for _, n := range nums {
		v := n
		switch {
		case v < 0 && (largestNeg == nil || v > *largestNeg):
			largestNeg = &v
		case v > 0 && (smallestPos == nil || v < *smallestPos):
			smallestPos = &v
		}
	}
	return largestNeg, smallestPos
}
