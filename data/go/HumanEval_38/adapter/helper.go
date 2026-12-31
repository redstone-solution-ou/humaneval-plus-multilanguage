func check(t *testing.T, c int, s string, expected string) {
	t.Helper()
	result := DecodeCyclic(s)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
