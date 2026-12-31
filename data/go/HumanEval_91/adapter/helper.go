func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := IsBored(s)
	if result != expected {
		t.Fatalf("case %d: IsBored(%q) = %d, expected %d", c, s, result, expected)
	}
}
