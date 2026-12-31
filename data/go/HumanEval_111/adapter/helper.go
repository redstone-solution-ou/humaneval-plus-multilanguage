import "maps"

func check(t *testing.T, c int, test string, expected map[string]int) {
	t.Helper()
	result := Histogram(test)
	if !maps.Equal(result, expected) {
		t.Fatalf("case %d: Histogram(%q) = %v, expected %v", c, test, result, expected)
	}
}
