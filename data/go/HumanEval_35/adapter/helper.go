import "math"

func closeTo(got, want float64) bool {
	if got == want {
		return true
	}
	if math.IsNaN(want) {
		return math.IsNaN(got)
	}
	if math.IsInf(want, 0) || math.IsInf(got, 0) {
		return false
	}
	return math.Abs(got-want) <= 1e-06+1e-7*math.Abs(want)
}

func check(t *testing.T, c int, nums []float64, want float64) {
	t.Helper()
	got := MaxElement(nums)
	if !closeTo(got, want) {
		t.Fatalf("case %d: got %v, expected %v", c, got, want)
	}
}
