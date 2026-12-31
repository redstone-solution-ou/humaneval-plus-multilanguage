import "slices"

func check(t *testing.T, c int, numbers []int, expected []int) {
	t.Helper()
	// The call gets a copy, so that the message shows the original input.
	result := RemoveDuplicates(slices.Clone(numbers))
	// slices.Equal treats a nil slice and an empty slice as equal.
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: RemoveDuplicates(%v) = %v, expected %v", c, numbers, result, expected)
	}
}
