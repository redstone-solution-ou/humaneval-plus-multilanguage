func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	if got := DigitSum(s); got != expected {
		t.Fatalf("case %d: DigitSum(%q) = %d, expected %d", c, s, got, expected)
	}
}
