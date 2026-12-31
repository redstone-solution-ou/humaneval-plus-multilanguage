func check(t *testing.T, c int, arr []int, expected bool) {
	t.Helper()
	input := append([]int(nil), arr...)
	result := MoveOneBall(arr)
	if result != expected {
		t.Fatalf("case %d: MoveOneBall(%v) = %v, expected %v", c, input, result, expected)
	}
}
