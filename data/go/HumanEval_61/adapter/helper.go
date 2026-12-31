func check(t *testing.T, c int, brackets string, expected bool) {
	t.Helper()
	result := CorrectBracketing(brackets)
	if result != expected {
		t.Fatalf("case %d: CorrectBracketing(%q) = %v, expected %v", c, brackets, result, expected)
	}
}
