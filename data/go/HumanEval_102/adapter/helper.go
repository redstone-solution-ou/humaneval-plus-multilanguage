func check(t *testing.T, c int, x, y, expected int) {
	t.Helper()
	if got := ChooseNum(x, y); got != expected {
		t.Fatalf("case %d: ChooseNum(%d, %d) = %d, expected %d", c, x, y, got, expected)
	}
}
