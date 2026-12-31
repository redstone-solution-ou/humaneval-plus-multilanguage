import (
	"math"
	"slices"
	"testing"
)

// The float literals of some cases need math (negative zero, for example).
var _ = math.Copysign

func check(t *testing.T, c int, values []any, expected []int) {
	t.Helper()
	result := FilterIntegers(values)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
