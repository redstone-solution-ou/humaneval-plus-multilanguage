import "math"

// The float literals of the cases can use math (for example for -0.0).
var _ = math.Copysign

func check(t *testing.T, c int, l []float64, threshold float64, expected bool) {
	t.Helper()
	result := BelowThreshold(l, threshold)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
