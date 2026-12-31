import "math"

func closeTo(got, want float64) bool {
	return got == want || math.Abs(got-want) <= 1e-06+1e-7*math.Abs(want)
}

func check(t *testing.T, c int, numbers []float64, wantSmaller, wantLarger float64) {
	t.Helper()
	gotSmaller, gotLarger := FindClosestElements(numbers)
	if !closeTo(gotSmaller, wantSmaller) || !closeTo(gotLarger, wantLarger) {
		t.Fatalf("case %d: got (%v, %v), expected (%v, %v)", c, gotSmaller, gotLarger, wantSmaller, wantLarger)
	}
}
