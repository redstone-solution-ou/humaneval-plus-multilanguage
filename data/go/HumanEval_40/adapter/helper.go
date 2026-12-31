func check(t *testing.T, c int, nums []int, expected bool) {
	t.Helper()
	result := TriplesSumToZero(nums)
	if result != expected {
		t.Fatalf("case %d: got %t, expected %t", c, result, expected)
	}
}
