func check(t *testing.T, c int, words []string, expected string) {
	t.Helper()
	result := FindMax(words)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
