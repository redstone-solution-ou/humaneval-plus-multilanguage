func check(t *testing.T, c int, nums []int, expected bool) {
	t.Helper()
	input := append([]int{}, nums...)
	if got := IsSorted(nums); got != expected {
		t.Fatalf("case %d: IsSorted(%v) = %v, expected %v", c, input, got, expected)
	}
}
