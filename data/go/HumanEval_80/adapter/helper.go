func check(t *testing.T, c int, s string, expected bool) {
	t.Helper()
	if got := IsHappy(s); got != expected {
		t.Fatalf("case %d: IsHappy(%q) = %t, expected %t", c, s, got, expected)
	}
}
