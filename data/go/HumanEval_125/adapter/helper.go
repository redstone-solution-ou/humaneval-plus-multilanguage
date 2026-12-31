import (
	"slices"
	"testing"
)

func check(t *testing.T, c int, txt string, expected any) {
	t.Helper()
	result := SplitWords(txt)
	ok := false
	switch want := expected.(type) {
	case []string:
		got, isWords := result.([]string)
		ok = isWords && slices.Equal(got, want)
	case int:
		got, isCount := result.(int)
		ok = isCount && got == want
	}
	if !ok {
		t.Fatalf("case %d: SplitWords(%q) = %#v, expected %#v", c, txt, result, expected)
	}
}
