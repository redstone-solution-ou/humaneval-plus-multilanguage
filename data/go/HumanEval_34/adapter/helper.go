import (
	"cmp"
	"math"
)

func equalValue[T cmp.Ordered](got, want T) bool {
	if cmp.Compare(got, want) == 0 {
		return true
	}
	g, ok := any(got).(float64)
	if !ok {
		return false
	}
	w := any(want).(float64)
	if math.IsInf(g, 0) || math.IsInf(w, 0) {
		return false
	}
	return math.Abs(g-w) <= 1e-06+1e-7*math.Abs(w)
}

func check[T cmp.Ordered](t *testing.T, c int, l []T, want []T) {
	t.Helper()
	got := Unique(l)
	if len(got) != len(want) {
		t.Fatalf("case %d: got %#v, want %#v", c, got, want)
	}
	for i := range want {
		if !equalValue(got[i], want[i]) {
			t.Fatalf("case %d: got %#v, want %#v", c, got, want)
		}
	}
}
