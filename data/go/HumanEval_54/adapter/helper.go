func check(t *testing.T, c int, s0, s1 string, expected bool) {
	t.Helper()
	if result := SameChars(s0, s1); result != expected {
		t.Fatalf("case %d: SameChars(%q, %q) = %t, expected %t", c, s0, s1, result, expected)
	}
}
