func check(t *testing.T, c int, text string, expected string) {
	t.Helper()
	result := RemoveVowels(text)
	if result != expected {
		t.Fatalf("case %d: RemoveVowels(%q) = %q, expected %q", c, text, result, expected)
	}
}
