import "testing"

// check compares the decimal form of the result with the expected value,
// which is given in decimal because it may not fit in an int.
func check(t *testing.T, c int, lst []int, expected string) {
	t.Helper()
	got := SumSquares(lst).String()
	if got != expected {
		t.Fatalf("case %d: got %s, expected %s", c, got, expected)
	}
}
