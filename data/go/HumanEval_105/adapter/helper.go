import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, arr []int, expected []string) {
	t.Helper()
	got := ByLength(arr)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, got, expected)
	}
}
