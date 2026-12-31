func check(t *testing.T, c int, n int, expected string) {
	t.Helper()
	result := StringSequence(n)
	if result != expected {
		t.Fatalf("case %d: StringSequence(%d) = %q, expected %q", c, n, result, expected)
	}
}
