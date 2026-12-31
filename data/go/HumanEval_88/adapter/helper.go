import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, nums []int, expected []int) {
	t.Helper()
	result := SortArray(nums)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
