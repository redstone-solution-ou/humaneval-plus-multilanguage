func check(t *testing.T, c int, n int, wantEven, wantOdd int) {
	t.Helper()
	even, odd := EvenOddPalindrome(n)
	if even != wantEven || odd != wantOdd {
		t.Fatalf("case %d: EvenOddPalindrome(%d) = (%d, %d), expected (%d, %d)", c, n, even, odd, wantEven, wantOdd)
	}
}
