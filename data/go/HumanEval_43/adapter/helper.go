import "testing"

func check(t *testing.T, c int, nums []int, expected bool) {
	t.Helper()
	result := PairsSumToZero(nums)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}
