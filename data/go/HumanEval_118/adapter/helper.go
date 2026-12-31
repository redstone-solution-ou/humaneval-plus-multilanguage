import "testing"

func check(t *testing.T, c int, word string, expected string) {
	t.Helper()
	result := GetClosestVowel(word)
	if result != expected {
		t.Fatalf("case %d: GetClosestVowel(%q) = %q, expected %q", c, word, result, expected)
	}
}
