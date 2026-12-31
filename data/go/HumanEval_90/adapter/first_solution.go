package solution

// NextSmallest returns the 2nd smallest distinct element of lst.
// The boolean result is false if there is no such element, in which case
// the returned integer is 0.
//
// Examples:
//
//	NextSmallest([]int{1, 2, 3, 4, 5}) // 2, true
//	NextSmallest([]int{5, 1, 4, 3, 2}) // 2, true
//	NextSmallest([]int{})              // 0, false
//	NextSmallest([]int{1, 1})          // 0, false
func NextSmallest(lst []int) (int, bool) {
	if len(lst) == 0 {
		return 0, false
	}
	smallest := lst[0]
	second, found := 0, false
	for _, v := range lst[1:] {
		switch {
		case v < smallest:
			second, found = smallest, true
			smallest = v
		case v > smallest && (!found || v < second):
			second, found = v, true
		}
	}
	return second, found
}
