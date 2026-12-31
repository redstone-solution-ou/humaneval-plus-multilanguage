import "math"

func closeEnough(got, want float64) bool {
	return got == want || math.Abs(got-want) <= 1e-06+1e-7*math.Abs(want)
}

func check(t *testing.T, c int, numbers []float64, want float64) {
	t.Helper()
	got := MeanAbsoluteDeviation(numbers)
	if !closeEnough(got, want) {
		t.Fatalf("case %d: got %v, expected %v", c, got, want)
	}
}
