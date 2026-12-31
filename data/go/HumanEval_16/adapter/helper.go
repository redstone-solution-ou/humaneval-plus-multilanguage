import "testing"

func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := CountDistinctCharacters(s)
	if result != expected {
		t.Fatalf("case %d: CountDistinctCharacters(%q) = %d, expected %d", c, s, result, expected)
	}
}
