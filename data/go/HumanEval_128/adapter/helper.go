// check compares the result of ProdSigns with want, which is an int, or nil
// when ProdSigns must report false.
func check(t *testing.T, c int, arr []int, want any) {
	t.Helper()
	result, ok := ProdSigns(arr)
	if want == nil {
		if ok {
			t.Fatalf("case %d: got (%d, true), expected ok to be false", c, result)
		}
		return
	}
	if !ok || any(result) != want {
		t.Fatalf("case %d: got (%d, %t), expected (%v, true)", c, result, ok, want)
	}
}
