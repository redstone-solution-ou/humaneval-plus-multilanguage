func check(t *testing.T, c int, l []int, expected bool) {
	t.Helper()
	result := Monotonic(l)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
