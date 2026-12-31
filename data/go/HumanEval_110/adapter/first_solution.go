package solution

// Exchange determines whether it is possible to exchange elements between
// lst1 and lst2 so that lst1 contains only even numbers.
//
// There is no limit on the number of elements exchanged between lst1 and lst2.
// Exchange returns "YES" if such an exchange is possible, and "NO" otherwise.
//
// For example:
//
//	Exchange([]int{1, 2, 3, 4}, []int{1, 2, 3, 4}) // returns "YES"
//	Exchange([]int{1, 2, 3, 4}, []int{1, 5, 3, 4}) // returns "NO"
//
// It is assumed that the input slices are non-empty.
func Exchange(lst1, lst2 []int) string {
	// An exchange works exactly when there are at least as many even numbers
	// in both slices together as there are elements in lst1.
	if countEven(lst1)+countEven(lst2) >= len(lst1) {
		return "YES"
	}
	return "NO"
}

// countEven returns the number of even integers in nums.
func countEven(nums []int) int {
	count := 0
	for _, n := range nums {
		if n%2 == 0 {
			count++
		}
	}
	return count
}
