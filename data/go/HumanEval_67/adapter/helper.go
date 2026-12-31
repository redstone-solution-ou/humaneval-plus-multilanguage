func check(t *testing.T, c int, s string, n int, expected int) {
	t.Helper()
	result := FruitDistribution(s, n)
	if result != expected {
		t.Fatalf("case %d: FruitDistribution(%q, %d) = %d, expected %d", c, s, n, result, expected)
	}
}
