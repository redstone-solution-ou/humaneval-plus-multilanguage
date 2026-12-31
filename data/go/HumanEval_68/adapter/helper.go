import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, arr []int, expected []int) {
	t.Helper()
	result := Pluck(arr)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
