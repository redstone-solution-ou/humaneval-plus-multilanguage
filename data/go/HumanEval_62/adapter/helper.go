import "math"

func closeTo(got, want float64) bool {
	return got == want || math.Abs(got-want) <= 1e-06+1e-7*math.Abs(want)
}

func check(t *testing.T, c int, xs []float64, want []float64) {
	t.Helper()
	got := Derivative(xs)
	if len(got) != len(want) {
		t.Fatalf("case %d: got %v, want %v", c, got, want)
	}
	for i := range want {
		if !closeTo(got[i], want[i]) {
			t.Fatalf("case %d: got %v, want %v", c, got, want)
		}
	}
}
