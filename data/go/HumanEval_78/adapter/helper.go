import "testing"

func check(t *testing.T, c int, num string, expected int) {
	t.Helper()
	if result := HexKey(num); result != expected {
		t.Fatalf("case %d: HexKey(%q) = %d, expected %d", c, num, result, expected)
	}
}
