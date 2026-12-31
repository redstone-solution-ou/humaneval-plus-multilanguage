import "testing"

func check(t *testing.T, c int, fileName string, expected string) {
	t.Helper()
	result := FileNameCheck(fileName)
	if result != expected {
		t.Fatalf("case %d: FileNameCheck(%q) = %q, expected %q", c, fileName, result, expected)
	}
}
