import "math"

func equalValue[T int | float64](got, want T) bool {
	if got == want {
		return true
	}
	switch w := any(want).(type) {
	case float64:
		g := any(got).(float64)
		if math.IsInf(w, 0) || math.IsInf(g, 0) {
			return false
		}
		return math.Abs(g-w) <= 1e-06+1e-7*math.Abs(w)
	default:
		return false
	}
}

func check[T int | float64](t *testing.T, c int, l []T, want []T) {
	t.Helper()
	got := IncrList(l)
	if len(got) != len(want) {
		t.Fatalf("case %d: got %v, want %v", c, got, want)
	}
	for i := range want {
		if !equalValue(got[i], want[i]) {
			t.Fatalf("case %d: got %v, want %v", c, got, want)
		}
	}
}
