import (
	"strconv"
	"testing"
)

// checkPtr returns a pointer to v.
func checkPtr(v int) *int {
	return &v
}

// checkEqual reports whether a and b are both nil or point to equal values.
func checkEqual(a, b *int) bool {
	if a == nil || b == nil {
		return a == nil && b == nil
	}
	return *a == *b
}

// checkFormat formats the value that p points to, or "nil".
func checkFormat(p *int) string {
	if p == nil {
		return "nil"
	}
	return strconv.Itoa(*p)
}

func check(t *testing.T, c int, nums []int, wantNeg, wantPos *int) {
	t.Helper()
	gotNeg, gotPos := LargestSmallestIntegers(nums)
	if !checkEqual(gotNeg, wantNeg) || !checkEqual(gotPos, wantPos) {
		t.Fatalf("case %d: got (%s, %s), expected (%s, %s)", c,
			checkFormat(gotNeg), checkFormat(gotPos),
			checkFormat(wantNeg), checkFormat(wantPos))
	}
}
