func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	result := GetMaxTriples(n)
	if result != expected {
		t.Fatalf("case %d: GetMaxTriples(%d) = %d, expected %d", c, n, result, expected)
	}
}
