import "testing"

// check verifies one case. A nil want means that there is no such element.
func check(t *testing.T, c int, lst []int, want any) {
	t.Helper()
	got, ok := NextSmallest(lst)
	if want == nil {
		if ok || got != 0 {
			t.Fatalf("case %d: got (%d, %t), expected (0, false)", c, got, ok)
		}
		return
	}
	if !ok || any(got) != want {
		t.Fatalf("case %d: got (%d, %t), expected (%v, true)", c, got, ok, want)
	}
}
