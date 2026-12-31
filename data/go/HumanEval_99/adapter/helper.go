import (
	"math/big"
	"testing"
)

func check(t *testing.T, c int, value string, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 10)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := ClosestInteger(value)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: ClosestInteger(%q) = %v, expected %v", c, value, got, want)
	}
}
