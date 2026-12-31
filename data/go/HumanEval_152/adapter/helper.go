import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, game, guess, expected []int) {
	t.Helper()
	result := Compare(game, guess)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
