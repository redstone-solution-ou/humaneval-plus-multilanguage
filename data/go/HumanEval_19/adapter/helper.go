func check(t *testing.T, c int, numbers string, expected string) {
	t.Helper()
	result := SortNumbers(numbers)
	if result != expected {
		t.Fatalf("case %d: SortNumbers(%q) = %q, expected %q", c, numbers, result, expected)
	}
}
