import "math/big"

func check(t *testing.T, c int, n int, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 10)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := Fib4(n)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: Fib4(%d) = %v, expected %v", c, n, got, want)
	}
}
