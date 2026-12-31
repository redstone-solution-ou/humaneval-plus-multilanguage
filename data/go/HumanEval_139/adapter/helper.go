import (
	"math/big"
	"testing"
)

// check compares SpecialFactorial(n) with expected, an integer literal with a
// base prefix (for example "0x120").
func check(t *testing.T, c int, n int, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 0)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := SpecialFactorial(n)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: SpecialFactorial(%d) = %v, expected %v", c, n, got, want)
	}
}
