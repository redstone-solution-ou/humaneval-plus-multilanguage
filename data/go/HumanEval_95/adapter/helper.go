func check(t *testing.T, c int, dict map[string]any, expected bool) {
	t.Helper()
	result := CheckDictCase(dict)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
