package solution

// Coord is the position of an element in a jagged two-dimensional slice.
// Both indices start at 0.
type Coord struct {
	Row, Col int
}

// GetRow finds every occurrence of x in lst and returns their coordinates.
//
// lst is two-dimensional data, similar to a matrix, but unlike in a matrix,
// each row may contain a different number of columns.
//
// The coordinates are sorted by row in ascending order, and the coordinates
// within the same row are sorted by column in descending order. If x does not
// occur in lst, the result is empty.
//
// Examples:
//
//	GetRow([][]int{
//		{1, 2, 3, 4, 5, 6},
//		{1, 2, 3, 4, 1, 6},
//		{1, 2, 3, 4, 5, 1},
//	}, 1) // []Coord{{0, 0}, {1, 4}, {1, 0}, {2, 5}, {2, 0}}
//	GetRow([][]int{}, 1)                   // []Coord{}
//	GetRow([][]int{{}, {1}, {1, 2, 3}}, 3) // []Coord{{2, 2}}
func GetRow(lst [][]int, x int) []Coord {
	coords := []Coord{}
	for i, row := range lst {
		for j := len(row) - 1; j >= 0; j-- {
			if row[j] == x {
				coords = append(coords, Coord{Row: i, Col: j})
			}
		}
	}
	return coords
}
