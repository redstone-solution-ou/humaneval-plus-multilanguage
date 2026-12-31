package solution

// Search returns the greatest integer in lst that is greater than zero and
// whose frequency is greater than or equal to its own value. The frequency of
// an integer is the number of times it appears in lst.
//
// lst is a non-empty slice of positive integers. If no such integer exists,
// Search returns -1.
//
// Examples:
//
//	Search([]int{4, 1, 2, 2, 3, 1}) == 2
//	Search([]int{1, 2, 2, 3, 3, 3, 4, 4, 4}) == 3
//	Search([]int{5, 5, 4, 4, 4}) == -1
func Search(lst []int) int {
	counts := make(map[int]int)
	for _, v := range lst {
		counts[v]++
	}
	best := -1
	for v, n := range counts {
		if v > 0 && n >= v && v > best {
			best = v
		}
	}
	return best
}
