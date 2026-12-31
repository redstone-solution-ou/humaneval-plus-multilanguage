func check(t *testing.T, c int, brackets string, expected bool) {
	t.Helper()
	got := CorrectBracketing(brackets)
	if got != expected {
		t.Fatalf("case %d: CorrectBracketing(%q) = %t, expected %t", c, brackets, got, expected)
	}
}
