package solution

// MaxFill returns the number of times the buckets must be lowered to empty
// all the wells.
//
// grid is a rectangular grid of wells. Each row represents a single well, and
// each 1 in a row represents a single unit of water. Each well has a
// corresponding bucket that can be used to extract water from it, and all
// buckets have the same capacity.
//
// Examples:
//
//	MaxFill([][]int{{0, 0, 1, 0}, {0, 1, 0, 0}, {1, 1, 1, 1}}, 1) // returns 6
//	MaxFill([][]int{{0, 0, 1, 1}, {0, 0, 0, 0}, {1, 1, 1, 1}, {0, 1, 1, 1}}, 2) // returns 5
//	MaxFill([][]int{{0, 0, 0}, {0, 0, 0}}, 5) // returns 0
//
// Constraints:
//   - all wells have the same length
//   - 1 <= len(grid) <= 100
//   - 1 <= len(grid[i]) <= 100
//   - grid[i][j] is 0 or 1
//   - 1 <= capacity <= 10
func MaxFill(grid [][]int, capacity int) int {
	total := 0
	for _, well := range grid {
		water := 0
		for _, unit := range well {
			water += unit
		}
		total += (water + capacity - 1) / capacity
	}
	return total
}
