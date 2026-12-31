import "testing"

func check(t *testing.T, c int, text string, expected string) {
	t.Helper()
	result := FixSpaces(text)
	if result != expected {
		t.Fatalf("case %d: FixSpaces(%q) = %q, expected %q", c, text, result, expected)
	}
}
