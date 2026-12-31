import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, music string, expected []int) {
	t.Helper()
	result := ParseMusic(music)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: ParseMusic(%q) = %v, expected %v", c, music, result, expected)
	}
}
