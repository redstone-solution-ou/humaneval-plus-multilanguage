import "testing"

func check(t *testing.T, c int, s string, expected bool) {
	t.Helper()
	got := IsNested(s)
	if got != expected {
		t.Fatalf("case %d: IsNested(%q) = %t, expected %t", c, s, got, expected)
	}
}
