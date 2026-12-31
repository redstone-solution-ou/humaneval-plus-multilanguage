import (
	"math"
	"testing"
)

func check(t *testing.T, c int, number float64, expected float64) {
	t.Helper()
	result := TruncateNumber(number)
	if !(math.Abs(result-expected) <= 1e-06+1e-7*math.Abs(expected)) {
		t.Fatalf("case %d: TruncateNumber(%v) = %v, expected %v", c, number, result, expected)
	}
}
