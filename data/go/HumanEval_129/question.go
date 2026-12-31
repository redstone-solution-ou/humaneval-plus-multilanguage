package solution

// MinPath returns the minimum path of length k in grid.
//
// The grid has N rows and N columns (N >= 2), and k is a positive integer.
// Every integer in the range [1, N*N] appears exactly once on the cells of
// the grid.
//
// A path can start from any cell, and each step moves to a neighbor cell,
// that is, a cell that shares an edge with the current cell. A path of length
// k visits exactly k cells, which are not necessarily distinct. A path cannot
// go off the grid.
//
// A path A of length k is less than a path B of length k if the ordered list
// of the values on the cells of A is lexicographically less than that of B.
// In other words, with these lists named a and b, there is an index i
// (0 <= i < k) such that a[i] < b[i] and a[j] == b[j] for every j
// (0 <= j < i).
//
// The answer is guaranteed to be unique. MinPath returns the ordered list of
// the values on the cells that the minimum path goes through.
//
// Examples:
//
//	MinPath([][]int{{1, 2, 3}, {4, 5, 6}, {7, 8, 9}}, 3) // returns []int{1, 2, 1}
//	MinPath([][]int{{5, 9, 3}, {4, 1, 6}, {7, 8, 2}}, 1) // returns []int{1}
func MinPath(grid [][]int, k int) []int {
	panic("not implemented")
}
