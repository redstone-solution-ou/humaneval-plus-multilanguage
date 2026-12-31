import (
	"math/big"
	"testing"
)

// check calls IsCube with the integer written in decimal in a.
func check(t *testing.T, c int, a string, expected bool) {
	t.Helper()
	n, ok := new(big.Int).SetString(a, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, a)
	}
	result := IsCube(n)
	if result != expected {
		t.Fatalf("case %d: IsCube(%s) = %v, expected %v", c, a, result, expected)
	}
}
