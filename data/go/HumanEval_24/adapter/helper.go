func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := LargestDivisor(n)
	if got != expected {
		t.Fatalf("case %d: LargestDivisor(%d) = %d, expected %d", c, n, got, expected)
	}
}
