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

func check(t *testing.T, c int, x, n string, expected bool) {
	t.Helper()
	got := IsSimplePower(parseBig(t, c, x), parseBig(t, c, n))
	if got != expected {
		t.Fatalf("case %d: IsSimplePower(%s, %s) = %t, expected %t", c, x, n, got, expected)
	}
}
