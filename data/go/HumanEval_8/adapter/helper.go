func check(t *testing.T, c int, numbers []int, wantSum, wantProduct int) {
	t.Helper()
	gotSum, gotProduct := SumProduct(numbers)
	if gotSum != wantSum || gotProduct != wantProduct {
		t.Fatalf("case %d: got (%d, %d), expected (%d, %d)", c, gotSum, gotProduct, wantSum, wantProduct)
	}
}
