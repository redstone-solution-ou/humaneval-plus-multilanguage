import "math"

func floatsClose(got, want []float64) bool {
	if len(got) != len(want) {
		return false
	}
	for i, w := range want {
		if got[i] == w {
			continue
		}
		if math.IsInf(got[i], 0) || math.IsInf(w, 0) {
			return false
		}
		if !(math.Abs(got[i]-w) <= 1e-06+1e-7*math.Abs(w)) {
			return false
		}
	}
	return true
}

func check(t *testing.T, c int, l []float64, expected []float64) {
	t.Helper()
	got := GetPositive(l)
	if !floatsClose(got, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, got, expected)
	}
}
