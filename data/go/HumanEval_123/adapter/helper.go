import (
	"math/big"
	"slices"
	"testing"
)

// check takes the integers as decimal strings, because they can exceed 64 bits.
func check(t *testing.T, c int, n string, expected []string) {
	t.Helper()
	arg, ok := new(big.Int).SetString(n, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, n)
	}
	result := GetOddCollatz(arg)
	got := make([]string, len(result))
	for i, v := range result {
		got[i] = v.String()
	}
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: GetOddCollatz(%s) = %v, expected %v", c, n, got, expected)
	}
}
