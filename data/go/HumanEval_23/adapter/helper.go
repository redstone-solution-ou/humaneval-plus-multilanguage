import "testing"

func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := Strlen(s)
	if result != expected {
		t.Fatalf("case %d: Strlen(%q) = %d, expected %d", c, s, result, expected)
	}
}
