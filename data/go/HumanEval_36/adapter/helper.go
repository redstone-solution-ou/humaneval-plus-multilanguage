func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := FizzBuzz(n)
	if got != expected {
		t.Fatalf("case %d: FizzBuzz(%d) = %d, expected %d", c, n, got, expected)
	}
}
