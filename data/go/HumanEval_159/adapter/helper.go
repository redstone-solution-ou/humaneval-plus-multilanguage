func check(t *testing.T, c int, number, need, remaining, wantTotal, wantLeft int) {
	t.Helper()
	total, left := Eat(number, need, remaining)
	if total != wantTotal || left != wantLeft {
		t.Fatalf("case %d: Eat(%d, %d, %d) = (%d, %d), expected (%d, %d)",
			c, number, need, remaining, total, left, wantTotal, wantLeft)
	}
}
