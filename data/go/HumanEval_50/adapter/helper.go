import "testing"

func check(t *testing.T, c int, s string, expected string) {
	t.Helper()
	result := DecodeShift(s)
	if result != expected {
		t.Fatalf("case %d: DecodeShift(%q) = %q, expected %q", c, s, result, expected)
	}
}
