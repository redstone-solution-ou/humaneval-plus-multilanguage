func check(t *testing.T, c int, arr []int, k int, expected int) {
	t.Helper()
	result := AddElements(arr, k)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
