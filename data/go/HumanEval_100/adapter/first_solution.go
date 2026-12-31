package solution

// MakeAPile returns the number of stones in each level of a pile that has
// n levels, where n is a positive integer.
//
// The first level has n stones. The number of stones in the next level is:
//   - the next odd number if n is odd.
//   - the next even number if n is even.
//
// The element at index i of the result is the number of stones in level i+1.
//
// Examples:
//
//	MakeAPile(3) // []int{3, 5, 7}
func MakeAPile(n int) []int {
	pile := make([]int, 0, max(n, 0))
	for i := range n {
		pile = append(pile, n+2*i)
	}
	return pile
}
