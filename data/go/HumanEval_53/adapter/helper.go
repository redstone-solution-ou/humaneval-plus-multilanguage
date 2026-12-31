import "math/big"

func mustBig(s string) *big.Int {
	n, ok := new(big.Int).SetString(s, 10)
	if !ok {
		panic("invalid integer in test: " + s)
	}
	return n
}

func check(t *testing.T, c int, x, y, want *big.Int) {
	t.Helper()
	got := Add(x, y)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: got %v, want %v", c, got, want)
	}
}
