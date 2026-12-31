func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := CarRaceCollision(n)
	if got != expected {
		t.Fatalf("case %d: CarRaceCollision(%d) = %d, expected %d", c, n, got, expected)
	}
}
