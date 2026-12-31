import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, lst []int, expected []int) {
	t.Helper()
	result := StrangeSortList(lst)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
