import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, arr []int, k int, expected []int) {
	t.Helper()
	got := Maximum(arr, k)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, got, expected)
	}
}
