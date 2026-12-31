import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, grid [][]int, k int, expected []int) {
	t.Helper()
	result := MinPath(grid, k)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
