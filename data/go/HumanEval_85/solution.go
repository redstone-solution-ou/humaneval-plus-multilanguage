package solution

// Add returns the sum of the even elements of lst that are at odd indices
// (indices start at 0). lst is a non-empty slice of integers.
//
// Example:
//
//	Add([]int{4, 2, 6, 7}) // returns 2
func Add(lst []int) int {
	sum := 0
	for i := 1; i < len(lst); i += 2 {
		if lst[i]%2 == 0 {
			sum += lst[i]
		}
	}
	return sum
}
