func check(t *testing.T, c int, interval1, interval2 [2]int, expected string) {
	t.Helper()
	got := Intersection(interval1, interval2)
	if got != expected {
		t.Fatalf("case %d: Intersection(%v, %v) = %q, expected %q", c, interval1, interval2, got, expected)
	}
}
