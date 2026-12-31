import (
	"math"
	"testing"
)

// The float literals of the cases can use math.Copysign.
var _ = math.Copysign

func check(t *testing.T, c int, numbers []float64, threshold float64, expected bool) {
	t.Helper()
	result := HasCloseElements(numbers, threshold)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
