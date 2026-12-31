package solution

var digitNames = [...]string{
	"One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine",
}

// ByLength takes a slice of integers, keeps the integers that are between 1 and
// 9 inclusive, sorts them, reverses the result, and then replaces each digit by
// its corresponding name from "One", "Two", "Three", "Four", "Five", "Six",
// "Seven", "Eight", "Nine".
//
// The input slice is not modified.
//
// For example:
//
//	arr := []int{2, 1, 1, 4, 5, 8, 2, 3}
//	// sort arr    -> [1 1 2 2 3 4 5 8]
//	// reverse arr -> [8 5 4 3 2 2 1 1]
//	ByLength(arr) // []string{"Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"}
//
// If the slice is empty, the result is an empty slice:
//
//	ByLength([]int{}) // []string{}
//
// Any other number in the slice is ignored:
//
//	arr := []int{1, -1, 55}
//	// sort arr    -> [-1 1 55]
//	// reverse arr -> [55 1 -1]
//	ByLength(arr) // []string{"One"}
func ByLength(arr []int) []string {
	var counts [10]int
	for _, n := range arr {
		if n >= 1 && n <= 9 {
			counts[n]++
		}
	}
	names := []string{}
	for d := 9; d >= 1; d-- {
		for range counts[d] {
			names = append(names, digitNames[d-1])
		}
	}
	return names
}
