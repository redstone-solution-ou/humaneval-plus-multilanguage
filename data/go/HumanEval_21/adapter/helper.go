import (
	"math"
	"testing"
)

func closeEnough(result, expected float64) bool {
	if result == expected {
		return true
	}
	return math.Abs(result-expected) <= 1e-06+1e-7*math.Abs(expected)
}

func check(t *testing.T, c int, numbers []float64, expected []float64) {
	t.Helper()
	result := RescaleToUnit(numbers)
	if len(result) != len(expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
	for i := range expected {
		if !closeEnough(result[i], expected[i]) {
			t.Fatalf("case %d: got %v, expected %v", c, result, expected)
		}
	}
}
