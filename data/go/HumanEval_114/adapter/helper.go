func check(t *testing.T, c int, nums []int, expected int) {
	t.Helper()
	result := MinSubArraySum(nums)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}
