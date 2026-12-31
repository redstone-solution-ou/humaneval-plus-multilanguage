import "testing"

func check(t *testing.T, c int, strs []string, expected string) {
	t.Helper()
	got := Concatenate(strs)
	if got != expected {
		t.Fatalf("case %d: got %q, expected %q", c, got, expected)
	}
}
