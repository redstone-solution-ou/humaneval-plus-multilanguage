func check(t *testing.T, c int, className string, extensions []string, expected string) {
	t.Helper()
	result := StrongestExtension(className, extensions)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
