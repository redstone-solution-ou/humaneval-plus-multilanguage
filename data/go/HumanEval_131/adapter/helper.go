import (
	"math/big"
	"testing"
)

func parseBig(t *testing.T, c int, s string) *big.Int {
	t.Helper()
	v, ok := new(big.Int).SetString(s, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, s)
	}
	return v
}

func check(t *testing.T, c int, n string, expected string) {
	t.Helper()
	want := parseBig(t, c, expected)
	got := Digits(parseBig(t, c, n))
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: Digits(%s) = %v, expected %v", c, n, got, want)
	}
}
