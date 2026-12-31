import "fmt"

func check(t *testing.T, c int, lst []string, expected string) {
	t.Helper()
	// Format the input first, in case the solution modifies the slice.
	input := fmt.Sprintf("%q", lst)
	got := MatchParens(lst)
	if got != expected {
		t.Fatalf("case %d: MatchParens(%s) = %q, expected %q", c, input, got, expected)
	}
}
