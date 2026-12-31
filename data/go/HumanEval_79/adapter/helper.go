import "math/big"

func check(t *testing.T, c int, decimal string, expected string) {
	t.Helper()
	n, ok := new(big.Int).SetString(decimal, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer in the test: %q", c, decimal)
	}
	result := DecimalToBinary(n)
	if result != expected {
		t.Fatalf("case %d: DecimalToBinary(%s) = %q, expected %q", c, decimal, result, expected)
	}
}
