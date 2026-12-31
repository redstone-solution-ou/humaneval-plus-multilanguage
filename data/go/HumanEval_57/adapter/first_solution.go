package solution

// Monotonic reports whether the elements of l are monotonically increasing
// or monotonically decreasing.
//
// Examples:
//
//	Monotonic([]int{1, 2, 4, 20})  // true
//	Monotonic([]int{1, 20, 4, 10}) // false
//	Monotonic([]int{4, 1, 0, -10}) // true
func Monotonic(l []int) bool {
	increasing, decreasing := true, true
	for i := 1; i < len(l); i++ {
		if l[i] < l[i-1] {
			increasing = false
		}
		if l[i] > l[i-1] {
			decreasing = false
		}
	}
	return increasing || decreasing
}
