package solution

// WillItFly reports whether the object q will fly.
//
// The object q will fly if it is balanced (it is a palindromic slice) and the
// sum of its elements is less than or equal to the maximum possible weight w.
//
// Examples:
//
//	WillItFly([]int{1, 2}, 5) // false
//	// 1+2 is less than the maximum possible weight, but it's unbalanced.
//
//	WillItFly([]int{3, 2, 3}, 1) // false
//	// It's balanced, but 3+2+3 is more than the maximum possible weight.
//
//	WillItFly([]int{3, 2, 3}, 9) // true
//	// 3+2+3 is less than the maximum possible weight, and it's balanced.
//
//	WillItFly([]int{3}, 5) // true
//	// 3 is less than the maximum possible weight, and it's balanced.
func WillItFly(q []int, w int) bool {
	sum := 0
	for i, x := range q {
		if x != q[len(q)-1-i] {
			return false
		}
		sum += x
	}
	return sum <= w
}
