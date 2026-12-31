import "testing"

func check(t *testing.T, c int, s string, want string) {
	t.Helper()
	got := Solve(s)
	if got != want {
		t.Fatalf("case %d: Solve(%q) = %q, want %q", c, s, got, want)
	}
}
