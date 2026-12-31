import (
	"math"
	"testing"
)

func equalResult(got, want any) bool {
	w, ok := want.(float64)
	if !ok {
		return got == want
	}
	g, ok := got.(float64)
	if !ok {
		return false
	}
	if g == w || (math.IsNaN(g) && math.IsNaN(w)) {
		return true
	}
	if math.IsInf(g, 0) || math.IsInf(w, 0) {
		return false
	}
	return math.Abs(g-w) <= 1e-06+1e-7*math.Abs(w)
}

func check(t *testing.T, c int, a, b, want any) {
	t.Helper()
	got := CompareOne(a, b)
	if !equalResult(got, want) {
		t.Fatalf("case %d: got %#v (%T), want %#v (%T)", c, got, got, want, want)
	}
}
