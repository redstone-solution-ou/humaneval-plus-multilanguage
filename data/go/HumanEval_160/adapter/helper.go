import (
	"math/big"
	"testing"
)

// check compares the result with expected, which is a decimal integer.
func check(t *testing.T, c int, operators []string, operands []int, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 10)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := DoAlgebra(append([]string(nil), operators...), append([]int(nil), operands...))
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: DoAlgebra(%q, %v) = %v, expected %v", c, operators, operands, got, want)
	}
}
