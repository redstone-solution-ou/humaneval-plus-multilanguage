import (
	"math"
	"slices"
)

// The float literals of the cases can use math.Copysign (for -0.0).
var _ = math.Copysign

func check(t *testing.T, c int, grades []float64, expected []string) {
	t.Helper()
	// The solution gets a copy, so that the message shows the original input.
	result := NumericalLetterGrade(slices.Clone(grades))
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: NumericalLetterGrade(%v) = %q, expected %q", c, grades, result, expected)
	}
}
