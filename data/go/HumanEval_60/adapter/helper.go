import "testing"

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	if result := SumToN(n); result != expected {
		t.Fatalf("case %d: SumToN(%d) = %d, expected %d", c, n, result, expected)
	}
}
