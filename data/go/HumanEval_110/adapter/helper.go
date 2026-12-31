func check(t *testing.T, c int, lst1, lst2 []int, expected string) {
	t.Helper()
	result := Exchange(lst1, lst2)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}
