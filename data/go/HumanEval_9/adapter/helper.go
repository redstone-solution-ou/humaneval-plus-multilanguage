import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, numbers []int, expected []int) {
	t.Helper()
	result := RollingMax(slices.Clone(numbers))
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: RollingMax(%v) = %v, expected %v", c, numbers, result, expected)
	}
}
