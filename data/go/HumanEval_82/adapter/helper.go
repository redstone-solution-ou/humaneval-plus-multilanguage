func check(t *testing.T, c int, s string, expected bool) {
	t.Helper()
	if got := PrimeLength(s); got != expected {
		t.Fatalf("case %d: PrimeLength(%q) = %v, expected %v", c, s, got, expected)
	}
}
