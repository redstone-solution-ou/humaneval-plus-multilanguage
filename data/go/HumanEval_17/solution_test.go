package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, music string, expected []int) {
	t.Helper()
	result := ParseMusic(music)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: ParseMusic(%q) = %v, expected %v", c, music, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "", []int{})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "o o o o", []int{4, 4, 4, 4})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, ".| .| .| .|", []int{1, 1, 1, 1})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "o| o| .| .| o o o o", []int{2, 2, 1, 1, 4, 4, 4, 4})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "o| .| o| .| o o| o o|", []int{2, 1, 2, 1, 4, 2, 4, 2})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "o o| o| o|", []int{4, 2, 2, 2})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, ".| .| o| o| .|", []int{1, 1, 2, 2, 1})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "o| o| o| .| o| .|", []int{2, 2, 2, 1, 2, 1})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, ".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o o", []int{1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 4, 4})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, ".| .| o| o| .| .| o| o|", []int{1, 1, 2, 2, 1, 1, 2, 2})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "o| .| .| .| o| o|", []int{2, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "o| o| o| o| .| .| .| .|", []int{2, 2, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, ".| o| .| o| o| .| o| .|", []int{1, 2, 1, 2, 2, 1, 2, 1})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "o o| o| o| o| o| o| o|", []int{4, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, ".| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o|", []int{1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, ".| .| o| o|", []int{1, 1, 2, 2})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "o| o| o| o| o| o| o|", []int{2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "o| o| o| o| .| .| .|", []int{2, 2, 2, 2, 1, 1, 1})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "o o| o| o| o| o", []int{4, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "o| o|", []int{2, 2})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, ".| .| o|", []int{1, 1, 2})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "o| .| .| .| o| o| .| .| o| o|", []int{2, 1, 1, 1, 2, 2, 1, 1, 2, 2})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "o| o| o| o| o| .| .| .| .| o| .| o| .|", []int{2, 2, 2, 2, 2, 1, 1, 1, 1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "o o| o| o| o|", []int{4, 2, 2, 2, 2})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "o| o| o| o| o| o", []int{2, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "o| o| o| .|", []int{2, 2, 2, 1})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "o| o| o|", []int{2, 2, 2})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "o o| o| o| o", []int{4, 2, 2, 2, 4})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "o| o| o| o|", []int{2, 2, 2, 2})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "o| .| .| o| o|", []int{2, 1, 1, 2, 2})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "o| o| o| o| o| o|", []int{2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "o|", []int{2})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o", []int{4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "o| o", []int{2, 4})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "o| .| .| o| o| .| .| o| o|", []int{2, 1, 1, 2, 2, 1, 1, 2, 2})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, ".| .| o| o| o| o o o", []int{1, 1, 2, 2, 2, 4, 4, 4})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "o| o| o| o", []int{2, 2, 2, 4})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "o o| o", []int{4, 2, 4})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "o| .| .| .| o|", []int{2, 1, 1, 1, 2})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "o o| o| .| .| o| o| o| o| o| .| o o o o o o o o| o| o| o| o", []int{4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "o", []int{4})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "o o", []int{4, 4})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "o o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o", []int{4, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, ".| .| o| o| o", []int{1, 1, 2, 2, 4})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "o o| o| o", []int{4, 2, 2, 4})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "o| .| .| o| o| .| .| o|", []int{2, 1, 1, 2, 2, 1, 1, 2})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "o| .|", []int{2, 1})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "o| .| .| o| o| .| o|", []int{2, 1, 1, 2, 2, 1, 2})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, ".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o| .| .| .| o| o| o", []int{1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 2, 1, 1, 1, 2, 2, 4})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, ".| .| o| o| o o o", []int{1, 1, 2, 2, 4, 4, 4})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "o o| o| .| o| o| o| o| o| o| o| o| o| o", []int{4, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "o| o o| o| o| o| o|", []int{2, 4, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, ".| .| o| o| o| o| o| .| o| o| o| o| o| o o o| o|", []int{1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 2, 2})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "o o| o| o o| o", []int{4, 2, 2, 4, 2, 4})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "o| .| o| .|", []int{2, 1, 2, 1})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "o| o o| o|", []int{2, 4, 2, 2})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "o| .| .| o|", []int{2, 1, 1, 2})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "o| o| o| o| .| o| .|", []int{2, 2, 2, 2, 1, 2, 1})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, ".| .| o", []int{1, 1, 4})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "o| o| o| o| o| o| o| .| .| .| .|", []int{2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "o| o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o|", []int{2, 4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "o| o| o", []int{2, 2, 4})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "o| .| o| o| o| o|", []int{2, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "o| o| o| o o| o| o| o| o| o| o| .| o| .| o| o|", []int{2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, ".| .| o| o| o| o", []int{1, 1, 2, 2, 2, 4})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "o| o| .|", []int{2, 2, 1})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o| o| o", []int{4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "o o| o| o o", []int{4, 2, 2, 4, 4})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "o| o| o| o| o| o| o| .| .| .| .| o| o|", []int{2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "o| .| .| .| o| o| o o| o", []int{2, 1, 1, 1, 2, 2, 4, 2, 4})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "o| .| .| .| .| o| o|", []int{2, 1, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, ".| .| o| o| .| .| o| o o| o| .| .| o| o| o| o| o| .| o| o| o| o| o| o o o o o o o| o| o| o| o| .| o| o|", []int{1, 1, 2, 2, 1, 1, 2, 4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 2, 1, 2, 2})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "o o| o| .| .| o| o| o| o| o| o| o| o| o| o", []int{4, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "o o| .|", []int{4, 2, 1})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "o o o", []int{4, 4, 4})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "o o|", []int{4, 2})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, ".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o o| .| .| .| o| o|", []int{1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 4, 2, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "o o| o| .| o o| o| o", []int{4, 2, 2, 1, 4, 2, 2, 4})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "o| o o|", []int{2, 4, 2})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, ".| .| o| o", []int{1, 1, 2, 4})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "o| o| o| o| .| o|", []int{2, 2, 2, 2, 1, 2})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "o o| o| o o o", []int{4, 2, 2, 4, 4, 4})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "o| .| .| o| o| .| o", []int{2, 1, 1, 2, 2, 1, 4})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, ".| .| o| o| o| o| .| .| o| o| o| o o o", []int{1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 4, 4, 4})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "o| o| o| o| o| o| o| o| o| .| .| .|", []int{2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "o o| o| .| o| o| o| o| o| o| o| o", []int{4, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "o| o .| o| .|", []int{2, 4, 1, 2, 1})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "o| o| o| o| .| .| .| .| o| .| o| .|", []int{2, 2, 2, 2, 1, 1, 1, 1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "o .|", []int{4, 1})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, ".| .| o o", []int{1, 1, 4, 4})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "o| o| o| .| o| .| o| .|", []int{2, 2, 2, 1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "o| o .|", []int{2, 4, 1})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, ".| .| o| o| o| o| .| .| o| o| o| o| o| o| o o| .| .| .| o| o|", []int{1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 2, 2, 4, 2, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "o| .| .| o| o| o|", []int{2, 1, 1, 2, 2, 2})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, ".| .| o| o| o| o| .| .| o| o| o| o| o o| o o o| .| .| .| o| o|", []int{1, 1, 2, 2, 2, 2, 1, 1, 2, 2, 2, 2, 4, 2, 4, 4, 2, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, ".| o", []int{1, 4})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, ".| .| o .|", []int{1, 1, 4, 1})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, ".| .| o| o| o|", []int{1, 1, 2, 2, 2})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "o| .| .| .| .| o| .| o| .|", []int{2, 1, 1, 1, 1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "o| o| .| o|", []int{2, 2, 1, 2})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "o| .| .| o| o| o| o| o| .|", []int{2, 1, 1, 2, 2, 2, 2, 2, 1})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "o| o| o| o| o| .| .| .| .| o| o|", []int{2, 2, 2, 2, 2, 1, 1, 1, 1, 2, 2})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "o| o| o| o| o o| o| o| o| o| o| o| .| o| .| o| o| o| o| o| o|", []int{2, 2, 2, 2, 4, 2, 2, 2, 2, 2, 2, 2, 1, 2, 1, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "o o o o| o o| o| o| .| .|", []int{4, 4, 4, 2, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "o| .| o| .| .| o| .| .| o| .| o| .| o| .| o| .| .| o|", []int{2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1, 2, 1, 1, 2})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, ".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "o o o| o o| o| o|", []int{4, 4, 2, 4, 2, 2, 2})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "o| o| o| o| o| o| o| o|", []int{2, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, ".| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, ".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "o o| o| o| o| o|", []int{4, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "o| o| o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o|", []int{2, 2, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, ".|", []int{1})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, ".| .| .| .| o o o o o o o| o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 2, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "o| .| o| .| .| o| .| .| o .| o| .| o| .| .| o|", []int{2, 1, 2, 1, 1, 2, 1, 1, 4, 1, 2, 1, 2, 1, 1, 2})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "o| o| o| o| o| o| o| o", []int{2, 2, 2, 2, 2, 2, 2, 4})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "o| o| o o| o| o", []int{2, 2, 4, 2, 2, 4})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "o| o| o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| o|", []int{2, 2, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 2})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "o o o o o o| o| o| .| .|", []int{4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "o o o| o| .| .|", []int{4, 4, 2, 2, 1, 1})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, ".| .|", []int{1, 1})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "o o| o o| o o| o o| o o| o o| o o| o| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 1})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "o| o o| o o| o| o|", []int{2, 4, 2, 4, 2, 2, 2})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "o o o| o| o|", []int{4, 4, 2, 2, 2})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o o| o o| o| o| .| .| o| o", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 4, 2, 4, 2, 2, 2, 1, 1, 2, 4})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "o| o| o o| o| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .|", []int{2, 2, 4, 2, 2, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "o o| o o| o o| o| o| .| .|", []int{4, 2, 4, 2, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "o| o| o o o o o o o o o| o o o o o o o| o| o| .| .|", []int{2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "o| .| o| .| .| o| .| .| o| .| o| .| o| .| o| .| .| o", []int{2, 1, 2, 1, 1, 2, 1, 1, 2, 1, 2, 1, 2, 1, 2, 1, 1, 4})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, ".| .| .| .| o o o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|", []int{4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, ".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o o o o| o| o| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|", []int{4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 1, 4})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .| o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "o| o| o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .| o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o| o o o o o o o| o| o| .| .| o|", []int{2, 2, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "o o o| o o| o|", []int{4, 4, 2, 4, 2, 2})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "o o| o| o o| o| o| .| .|", []int{4, 2, 2, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "o| o o| o o| o|", []int{2, 4, 2, 4, 2, 2})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .| o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|", []int{4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, ".| .| .| .| o o o o| o o o o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 4, 4, 4, 2, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "o o o| o o| o", []int{4, 4, 2, 4, 2, 4})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o| o| o| o| .| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2, 2, 1, 1, 4})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o| o| o| .| .|", []int{4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| o", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "o o o| o|", []int{4, 4, 2, 2})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "o o| .| .|", []int{4, 2, 1, 1})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "o o| o| o| o o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "o o| o| o| o o| o o| o o| o o| o o| o o| o o| .| .|", []int{4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "o| o| o o o o o o o o o| o o o o o o| o| o|", []int{2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 2})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "o o| o o| o o| o o| o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "o| o o| .| .| o|", []int{2, 4, 2, 1, 1, 2})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "o o| o o| o| o o o o o| o o o o o| o o o o o| o o o o o| o o o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| o o| o| o| o| o o| o| o| .| .|", []int{4, 2, 4, 2, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 4, 2, 2, 2, 2, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "o| o| o o o o o o o o o| o o o| o o| o| o| o| o|", []int{2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 2, 4, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "o| o| o| o| o o| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| o|", []int{2, 2, 2, 2, 4, 2, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 2})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o| o o o o o o o| o| o| .| .|", []int{2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "o o o o o|", []int{4, 4, 4, 4, 2})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "o o o o o o o o", []int{4, 4, 4, 4, 4, 4, 4, 4})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "o o o| o| o .| .| .| .| o o| o .| o| o| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o| o| o| o| o o o o o o o o o o o o o o o o o o o o o o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o| o|", []int{4, 4, 2, 2, 4, 1, 1, 1, 1, 4, 2, 4, 1, 2, 2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o o", []int{4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "o o o| o o|", []int{4, 4, 2, 4, 2})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, ".| o o| o o o| .| o o| o o o| o o o| o", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "o o o| o", []int{4, 4, 2, 4})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o| o o| o| o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 2, 4, 2, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, ".| .| .| .| o o o o o o o o| o o o o o o o| o| o .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "o o o| o o", []int{4, 4, 2, 4, 4})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "o o| o o| o| o|", []int{4, 2, 4, 2, 2, 2})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, ".| o| o| o| .| .|", []int{1, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o o| o o o o o o o| o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "o o| o o| o| o", []int{4, 2, 4, 2, 2, 4})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|", []int{4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 4})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, ".| .| .| .| o o o o o o o o| o o o o o| o o| o| o .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o| o o| o o o| o o o o o o o o| o o o o o o o| o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 2, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "o o| o o| o o| o o| o o| o o| o o| o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, ".| .| .| .| o o o o o o o o| o o o o o| o o| .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 1})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "o o| o o| o|", []int{4, 2, 4, 2, 2})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o| o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "o o o| o .| .| .| .| o o o o o o o o| o o o o o o o| o| o", []int{4, 4, 2, 4, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, ".| o o| o o o| .| o o| o o o| .| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "o o| o o| o", []int{4, 2, 4, 2, 4})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, ".| .| .| .| o o o o o o o| .| .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 2, 1, 1})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, ".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, ".| o| o| o .|", []int{1, 2, 2, 4, 1})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, ".| .| .| .| o o o o o o o o| o o o| o .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 2, 4, 1})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "o o o o| o|", []int{4, 4, 4, 2, 2})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 1})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, ".| .| .| .| .| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o| o o o o o o o| o| o .| .| .|", []int{1, 1, 1, 1, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 1, 1, 1})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "o o| o o| o o| o o| o o| o o| o| o| o o o| o .| .| .| .| o o o o o o o o| o o o o o o o| o| o o| o| .| .| .| .|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 4, 2, 4, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 4, 2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, ".| o o| o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o| o o o| o o o o o o o o| o o o o o o| o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 4, 4, 2, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "o o| o|", []int{4, 2, 2})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, ".| o o| o o o| .| o o| o o o| .| o o o o o o| o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 4, 4, 4, 4, 2, 2, 4, 1})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "o o| o o| o o| o o| o o| o o| o| o| o o| o o| o o| o o| o o| o|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "o o o| .| o o| o o o| .| o o| o o o| .| o o| o o o|", []int{4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 2})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, ".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, ".| .| .| .| o o| o o o o o o| o o o o o| o o| .|", []int{1, 1, 1, 1, 4, 2, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 2, 4, 2, 1})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, ".| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| o o o| o", []int{1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 4, 4, 2, 4})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, ".| .| .| .| o o o o o o o o| o o o o o .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 1})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "o o| o o| o o| o o| o o| o o o| o o| o o| o o| o o| o o| o|", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 2})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "o| o o", []int{2, 4, 4})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, ".| .| .| .| o o o o o o o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o .| .| .| .| .| .| .| .| o o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o o o| o o o o o o o| o", []int{4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 1, 1, 1, 1, 1, 1, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 4})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, ".| .| .| .| .| .| .| .| o| o o o o o o o| o o o o o o o| o| o| .| .| o o o o o o| o o o o o o o| o| o| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 2, 4, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1, 4, 4, 4, 4, 4, 2, 4, 4, 4, 4, 4, 4, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "o o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| o o| .| .| .| .|", []int{4, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 4, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, ".| o o| o o o| .| o o| o o o o| o .|", []int{1, 4, 2, 4, 4, 2, 1, 4, 2, 4, 4, 4, 2, 4, 1})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, ".| .| .| .| .| .| .| .| .| .| .| .| .| .| .| .|", []int{1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
}
