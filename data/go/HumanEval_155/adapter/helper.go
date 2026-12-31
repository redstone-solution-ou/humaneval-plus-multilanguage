import "math/big"

func check(t *testing.T, c int, num string, wantEven, wantOdd int) {
	t.Helper()
	n, ok := new(big.Int).SetString(num, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, num)
	}
	even, odd := EvenOddCount(n)
	if even != wantEven || odd != wantOdd {
		t.Fatalf("case %d: EvenOddCount(%s) = (%d, %d), expected (%d, %d)", c, num, even, odd, wantEven, wantOdd)
	}
}
