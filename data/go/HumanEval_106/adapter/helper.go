// check compares F(n) with the expected values, given as decimal strings.
func check(t *testing.T, c int, n int, expected []string) {
	t.Helper()
	result := F(n)
	if len(result) != len(expected) {
		t.Fatalf("case %d: F(%d) = %v, expected %v", c, n, result, expected)
	}
	for i, x := range result {
		if x == nil || x.String() != expected[i] {
			t.Fatalf("case %d: F(%d) = %v, expected %v", c, n, result, expected)
		}
	}
}
