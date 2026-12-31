import "math"

func check(t *testing.T, c int, nums []float64, expected float64) {
	t.Helper()
	got := Median(nums)
	// The negated comparison also rejects NaN.
	if !(math.Abs(got-expected) <= 1e-06+1e-7*math.Abs(expected)) {
		t.Fatalf("case %d: got %v, expected %v", c, got, expected)
	}
}
