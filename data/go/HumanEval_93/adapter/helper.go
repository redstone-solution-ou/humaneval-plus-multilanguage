func check(t *testing.T, c int, message string, expected string) {
	t.Helper()
	result := Encode(message)
	if result != expected {
		t.Fatalf("case %d: Encode(%q) = %q, expected %q", c, message, result, expected)
	}
}
