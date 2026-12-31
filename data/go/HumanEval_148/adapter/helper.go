import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, planet1, planet2 string, expected []string) {
	t.Helper()
	result := Bf(planet1, planet2)
	// slices.Equal treats a nil slice and an empty slice as equal.
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: Bf(%q, %q) = %q, expected %q", c, planet1, planet2, result, expected)
	}
}
