func check(t *testing.T, c int, a, b string, expected bool) {
	t.Helper()
	got := CycPatternCheck(a, b)
	if got != expected {
		t.Fatalf("case %d: CycPatternCheck(%q, %q) = %t, expected %t", c, a, b, got, expected)
	}
}
