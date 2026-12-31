import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, strs []string, substring string, expected []string) {
	t.Helper()
	result := FilterBySubstring(strs, substring)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
