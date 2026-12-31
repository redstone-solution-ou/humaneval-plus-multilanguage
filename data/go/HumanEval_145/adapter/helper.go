import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, nums []int, expected []int) {
	t.Helper()
	input := slices.Clone(nums)
	result := OrderByPoints(nums)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: OrderByPoints(%v) = %v, expected %v", c, input, result, expected)
	}
}
