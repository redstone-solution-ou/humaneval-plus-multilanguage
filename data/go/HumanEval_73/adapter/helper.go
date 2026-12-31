func check(t *testing.T, c int, arr []int, expected int) {
	t.Helper()
	result := SmallestChange(arr)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
