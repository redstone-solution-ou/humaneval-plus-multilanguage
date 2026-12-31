func check(t *testing.T, c int, lst []int, expected int) {
	t.Helper()
	result := Solution(lst)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
