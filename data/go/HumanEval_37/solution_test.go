package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, l []int, expected []int) {
	t.Helper()
	result := SortEven(l)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{1, 2, 3}, []int{1, 2, 3})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}, []int{-10, 3, -5, 2, -3, 3, 5, 0, 9, 1, 123})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{5, 8, -12, 4, 23, 2, 3, 11, 12, -10}, []int{-12, 8, 3, 4, 5, 2, 12, 11, 23, -10})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{2, 6, 4, 8, 10}, []int{2, 6, 4, 8, 10})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{1, 0, 3, 6, 5}, []int{1, 0, 3, 6, 5})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{3, 3, 2, 2, 1, 1}, []int{1, 3, 2, 2, 3, 1})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{11, 7, 6, 9, 14, -1}, []int{6, 7, 11, 9, 14, -1})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{}, []int{})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{3}, []int{3})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{5, 9, 3, 8, -1, 12, -14, 7}, []int{-14, 9, -1, 8, 3, 12, 5, 7})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{8, 7, 6, 5, 4, 3, 2, 1}, []int{2, 7, 4, 5, 6, 3, 8, 1})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{0, 0, 0, -1, -1, -1, 2, 2, 2}, []int{-1, 0, 0, -1, 0, -1, 2, 2, 2})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{1, 0, 3, 4, 6, 5}, []int{1, 0, 3, 4, 6, 5})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{4, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12}, []int{3, 1, 4, 4, 5, 6, 7, 8, 9, 10, 11, 12})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{3, 3, 2, 2, 1, 11, 1}, []int{1, 3, 1, 2, 2, 11, 3})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 17, []int{3, 2, 5, 2, 2, 1, 1}, []int{1, 2, 2, 2, 3, 1, 5})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{3, 3, 2, 2, 1, 11, 1, 3}, []int{1, 3, 1, 2, 2, 11, 3, 3})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{3, 4, 10, 2, 2, 1}, []int{2, 4, 3, 2, 10, 1})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{1, 3, 4, 6, 5, 4}, []int{1, 3, 4, 6, 5, 4})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{3, 3, 2, 2, 1, 1, 3}, []int{1, 3, 2, 2, 3, 1, 3})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{3, 3, 2, 2, 2, 11, 1, 3}, []int{1, 3, 2, 2, 2, 11, 3, 3})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{4, 1, 3, 4, 5, 6, 3, 7, 8, 9, 10, 11, 12}, []int{3, 1, 3, 4, 4, 6, 5, 7, 8, 9, 10, 11, 12})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{1, 1, 3, 6, 5}, []int{1, 1, 3, 6, 5})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{1, 0, 3, 4, 6, -1, 10, 0}, []int{1, 0, 3, 4, 6, -1, 10, 0})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{4, 1, 3, 4, 5, 6, 3, 7, 8, 5, 9, 10, 11, 12}, []int{3, 1, 3, 4, 4, 6, 5, 7, 8, 5, 9, 10, 11, 12})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{3, 4, 10, -14, 2, 4, 2, 1}, []int{2, 4, 2, -14, 3, 4, 10, 1})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{3, 2, 5, 2, 14, 1, 1}, []int{1, 2, 3, 2, 5, 1, 14})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{-1, 1, 3, 6, 5}, []int{-1, 1, 3, 6, 5})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{3, 3, 2, 0, 2, 1, 1}, []int{1, 3, 2, 0, 2, 1, 3})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{-1, 1, 3, 5}, []int{-1, 1, 3, 5})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{3, 3, 2, 8, 2, 2, 11, 1, 3, 0, 11}, []int{2, 3, 2, 8, 3, 2, 3, 1, 11, 0, 11})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{1, 3, 4, 5, 6, 7, 10, 8, 9, 10, 11, 12}, []int{1, 3, 4, 5, 6, 7, 9, 8, 10, 10, 11, 12})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{0, 3, 4, 6, -1, 10, 0}, []int{-1, 3, 0, 6, 0, 10, 4})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{0, 4, 4, 6, -1, 10, 0, 10}, []int{-1, 4, 0, 6, 0, 10, 4, 10})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{2, 1, 0, 3, 4, 6, 5}, []int{0, 1, 2, 3, 4, 6, 5})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{3, 2, 5, 14, 1, 1}, []int{1, 2, 3, 14, 5, 1})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{3, 1, 3, 2, 2, 1}, []int{2, 1, 3, 2, 3, 1})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{1, 3, 2, 2, 1, 1}, []int{1, 3, 1, 2, 2, 1})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{4, 3, 2, 5, 2, 2, 1, 1}, []int{1, 3, 2, 5, 2, 2, 4, 1})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{3, 3, 2, 2, 1, 11, 1, 3, 2}, []int{1, 3, 1, 2, 2, 11, 2, 3, 3})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{3, 14, 2, 5, 14, 1, 1}, []int{1, 14, 2, 5, 3, 1, 14})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{3, 3, 2, 2, 1, 11, 1, 3, 2, 3}, []int{1, 3, 1, 2, 2, 11, 2, 3, 3, 3})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{1, 0, 3, 6}, []int{1, 0, 3, 6})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{3, 3, 2, 2, 1, -1, 1, 3, 2}, []int{1, 3, 1, 2, 2, -1, 2, 3, 3})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{4, 0, 3, 4, 5, 6, 7, 8, 5, 9, 10, 11, 12}, []int{3, 0, 4, 4, 5, 6, 5, 8, 7, 9, 10, 11, 12})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{2, 3, 4, 10, -14, 2, 4, 2, 1}, []int{-14, 3, 1, 10, 2, 2, 4, 2, 4})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{3, 3, 2, 2, 0, 11, 1, 3, 1}, []int{0, 3, 1, 2, 1, 11, 2, 3, 3})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{3, 3, 2, 2, 1, 11, 1, 11}, []int{1, 3, 1, 2, 2, 11, 3, 11})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
	check(t, 50, []int{1, 0, 3, 5}, []int{1, 0, 3, 5})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 51, []int{1, 4, 0, 3}, []int{0, 4, 1, 3})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{0, 0, 0, -1, -1, -1, 2, 2, 2, 2}, []int{-1, 0, 0, -1, 0, -1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{3, 2, 5, 2, 2, 1, 1, 3, 1}, []int{1, 2, 1, 2, 2, 1, 3, 3, 5})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{3, 1, 3, 2, 2, 1, 3}, []int{2, 1, 3, 2, 3, 1, 3})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{0, 4, 4, 6, 0, 10, 0, 10, 10}, []int{0, 4, 0, 6, 0, 10, 4, 10, 10})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{1, 4, 0, -1, 3, 3}, []int{0, 4, 1, -1, 3, 3})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{3, -14, 10, -14, 2, 4, 2, 1}, []int{2, -14, 2, -14, 3, 4, 10, 1})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{3, 4, 10, -14, 2, 4, 2, 1, -14}, []int{-14, 4, 2, -14, 2, 4, 3, 1, 10})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{3, 3, 2, 8, 2, 2, 11, 0, 1, 3, 0, 11}, []int{0, 3, 1, 8, 2, 2, 2, 0, 3, 3, 11, 11})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{2, 5}, []int{2, 5})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{2, 6, 4, 8, 11}, []int{2, 6, 4, 8, 11})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{1, 0, 14, 3}, []int{1, 0, 14, 3})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{3, 2, 4, 2, 14, 0, 1}, []int{1, 2, 3, 2, 4, 0, 14})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{4, 1, 3, 4, 5, 6, 2, 7, 8, 5, 9, 10, 11}, []int{2, 1, 3, 4, 4, 6, 5, 7, 8, 5, 9, 10, 11})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{3, 2, 2, 1, 1}, []int{1, 2, 2, 1, 3})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{4, 3, 2, 5, 2, 2, 1, 1, 1}, []int{1, 3, 1, 5, 2, 2, 2, 1, 4})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{0, 3, 4, 6, -1, 10, 0, 0}, []int{-1, 3, 0, 6, 0, 10, 4, 0})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{1, 0, 3, 4, 6, -1, -14, 0}, []int{-14, 0, 1, 4, 3, -1, 6, 0})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{4, 1, 3, 4, 5, 6, 3, 7, 8, 9, -1, 11, 12, 12}, []int{-1, 1, 3, 4, 3, 6, 4, 7, 5, 9, 8, 11, 12, 12})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{3, 2, 2, 1, 1, 1}, []int{1, 2, 2, 1, 3, 1})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{2, 3, 4, 10, -14, 2, 4, 2, 1, 10}, []int{-14, 3, 1, 10, 2, 2, 4, 2, 4, 10})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{8, 7, 6, 5, 4, 3, 2, 1, 2}, []int{2, 7, 2, 5, 4, 3, 6, 1, 8})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{1, 0, 3, 6, 5, 0, 1}, []int{1, 0, 1, 6, 3, 0, 5})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{4, 1, 3, 4, 4, 5, 5, 6, 3, 7, 8, 9, -1, 11, 12, 12, 1}, []int{-1, 1, 1, 4, 3, 5, 3, 6, 4, 7, 4, 9, 5, 11, 8, 12, 12})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{2, 1, 0, 3, 4, 4, 6, 5}, []int{0, 1, 2, 3, 4, 4, 6, 5})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{0, 3, 4, 6, -1, 10, 0, 0, 10}, []int{-1, 3, 0, 6, 0, 10, 4, 0, 10})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{3, 4, 2, 2, 1, 2}, []int{1, 4, 2, 2, 3, 2})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{1, 1, 3, 5}, []int{1, 1, 3, 5})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 80, []int{4, 1, 1, 3, 4, 5, 6, 3, 7, 8, 5, 9, 10, 11, 10}, []int{1, 1, 4, 3, 4, 5, 5, 3, 6, 8, 7, 9, 10, 11, 10})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{1, 0, 3, 4, 6, -1, -14, 0, 0}, []int{-14, 0, 0, 4, 1, -1, 3, 0, 6})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{4, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 1}, []int{1, 1, 3, 4, 4, 6, 5, 8, 7, 10, 9, 12, 11})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{3, 2, 10, -14, 2, 4, 2, 1, 10}, []int{2, 2, 2, -14, 3, 4, 10, 1, 10})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{3, 3, 2, 5, 0, 2, 1, 1}, []int{0, 3, 1, 5, 2, 2, 3, 1})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{3, 3, 2, 2, 1, 14, 1, 3, 2, 2, 3}, []int{1, 3, 1, 2, 2, 14, 2, 3, 3, 2, 3})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{3, 3, 2, 0, 2, 1, 11, 1, 4, 3, 2}, []int{2, 3, 2, 0, 2, 1, 3, 1, 4, 3, 11})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{1, 3, 4, 5, 6, 3, 7, 8, 9, -1, 11, 12}, []int{1, 3, 4, 5, 6, 3, 7, 8, 9, -1, 11, 12})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{3, 3, 2, 2, 1, 11, 1, 3, 11}, []int{1, 3, 1, 2, 2, 11, 3, 3, 11})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 90, []int{0, 5, 5}, []int{0, 5, 5})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{0, 3, 4, 6, -1, 10, 0, 5}, []int{-1, 3, 0, 6, 0, 10, 4, 5})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{0, 0, 0, -1, -1, 2, 2, 0}, []int{-1, 0, 0, -1, 0, 2, 2, 0})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{2, 3, 4, -14, 2, 4, 2, 1, 10}, []int{2, 3, 2, -14, 2, 4, 4, 1, 10})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{0, 0, 0, -1, -1, -1, 2, 2, 2, -1}, []int{-1, 0, 0, -1, 0, -1, 2, 2, 2, -1})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{3, 0, 3, -14, -14, 2, 4, 2, 0}, []int{-14, 0, 0, -14, 3, 2, 3, 2, 4})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{3, 3, 2, 2, 1, 11, 1, 3, 2, 0}, []int{1, 3, 1, 2, 2, 11, 2, 3, 3, 0})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{2, 4, 10, -14, -14, 2, 4, 2, 1}, []int{-14, 4, 1, -14, 2, 2, 4, 2, 10})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 99, []int{3, 3, 2, 5, 0, 2, 1, 1, 1}, []int{0, 3, 1, 5, 1, 2, 2, 1, 3})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
	check(t, 100, []int{1, 1, 2, 3, 5}, []int{1, 1, 2, 3, 5})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{3, 1, 2, 2, -14, 1}, []int{-14, 1, 2, 2, 3, 1})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{1, 3, 4, 5, 6, 3, 7, 8, 14, 9, -1, 11, 12}, []int{-1, 3, 1, 5, 4, 3, 6, 8, 7, 9, 12, 11, 14})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{5, -2, -12, 4, 23, 2, 3, 11, 12, -10}, []int{-12, -2, 3, 4, 5, 2, 12, 11, 23, -10})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 104, []int{5, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10}, []int{-10, 3, -9, 2, -5, 3, -3, 0, 5, 1, 123})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{1, 2, 3, 4, 5, 6, 7, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{1, 1, 1, 1, 2, 2, 2, 2}, []int{1, 1, 1, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{5, 0, 5, 0, 5, 0, 5, 0}, []int{5, 0, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{1, 1, 1, 1, 1, 1, 1, 1}, []int{1, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{2, 2, 2, 2}, []int{2, 2, 2, 2})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{3, 3, 3, 3, 3}, []int{3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{3, 1, 4, 1, 5, 9, 2, 6, 5, 3}, []int{2, 1, 3, 1, 4, 9, 5, 6, 5, 3})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7}, []int{-5, -7, 0, 10, 2, 9, 2, -3, 3, 8, 5, 7})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, 2}, []int{-5, -7, 0, 10, 2, 9, 2, -3, 2, 8, 3, 7, 5})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{3, 3, 3, 3, 3, 3}, []int{3, 3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{3, 3, 3, 3}, []int{3, 3, 3, 3})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{5, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 123}, []int{-10, 3, -9, 2, -5, 3, -3, 0, 5, 1, 123, 123})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{2, 2, 8, 2}, []int{2, 2, 8, 2})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{1, 2, 3, 4, 5, 6, 7, 10}, []int{1, 2, 3, 4, 5, 6, 7, 10})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{3, -3, 3, 3, 3, 3, 3}, []int{3, -3, 3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{1, 1, 2, 3, 4, 5, 6, 7, 10}, []int{1, 1, 2, 3, 4, 5, 6, 7, 10})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{5, 0, 5, 0, 5, -12, 0, 5, 0}, []int{0, 0, 0, 0, 5, -12, 5, 5, 5})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{1, 2, 3, 4, 6, 7, 8, 2}, []int{1, 2, 3, 4, 6, 7, 8, 2})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{5, -2, -12, 4, 4, 23, 2, 3, 11, 12, -10}, []int{-12, -2, -10, 4, 2, 23, 4, 3, 5, 12, 11})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{3, 2, 3, 3, 3, 3}, []int{3, 2, 3, 3, 3, 3})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{1, 2, 3, 4, 6, 7, 7, 8, 2}, []int{1, 2, 2, 4, 3, 7, 6, 8, 7})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{-7, 2, 3, 4, 5, 6, 7, 10, 2}, []int{-7, 2, 2, 4, 3, 6, 5, 10, 7})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{-7, 2, 3, 4, 5, 6, 7, 10, 5, 10}, []int{-7, 2, 3, 4, 5, 6, 5, 10, 7, 10})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{3, 1, 1, 1, 1, 2, 2, 2, 2}, []int{1, 1, 1, 1, 2, 2, 2, 2, 3})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{6, 3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 3, 6}, []int{1, 3, 1, 4, 3, 5, 6, 2, 6, 5, 6, 3, 9})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 3}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{2, 2, 2, 123}, []int{2, 2, 2, 123})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{-7, 2, 3, 4, 5, 7, 7, 10, 2, 4}, []int{-7, 2, 2, 4, 3, 7, 5, 10, 7, 4})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{6, 3, 6, 1, 4, 1, 5, 9, 2, 6, 5, 3, 3, 6}, []int{2, 3, 3, 1, 4, 1, 5, 9, 5, 6, 6, 3, 6, 6})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{5, -2, -12, 11, 4, 4, 23, 2, 4, 3, 11, 12, -10}, []int{-12, -2, -10, 11, 4, 4, 4, 2, 5, 3, 11, 12, 23})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{3, 2, 3, 3, 3, -5, 3}, []int{3, 2, 3, 3, 3, -5, 3})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{6, 3, 6, 1, 4, 1, 5, 9, 2, 6, 5, 3, 6}, []int{2, 3, 4, 1, 5, 1, 5, 9, 6, 6, 6, 3, 6})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{5, -2, -12, 4, 23, 2, 3, 11, 12, -10, 3}, []int{-12, -2, 3, 4, 3, 2, 5, 11, 12, -10, 23})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, 122}, []int{0, -5, 1, -3, 2, -9, 3, 123, 3, -10, 10, 122})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{1, 2, 3, 4, 6, 7, 2, 2}, []int{1, 2, 2, 4, 3, 7, 6, 2})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{1, 2, 8, 2}, []int{1, 2, 8, 2})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{1, 2, 3, 4, 5, 6, 7, 8, 2}, []int{1, 2, 2, 4, 3, 6, 5, 8, 7})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{5, -2, -12, 4, 23, 2, 3, 3, 11, 12, -10, 3}, []int{-12, -2, -10, 4, 3, 2, 5, 3, 11, 12, 23, 3})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{5, 3, -5, 2, -3, 3, -9, 0, 6, 123, 1, -10, 123}, []int{-9, 3, -5, 2, -3, 3, 1, 0, 5, 123, 6, -10, 123})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{1, 1, 1, 1, 1, 1, 1, -10, 1}, []int{1, 1, 1, 1, 1, 1, 1, -10, 1})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{5, 0, 6, 0, 5, -12, 0, 5, 0}, []int{0, 0, 0, 0, 5, -12, 5, 5, 6})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{11, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7}, []int{0, -7, 2, 10, 2, 9, 3, -3, 5, 8, 11, 7})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{5, -2, -12, 4, 23, 2, 3, -13, 11, 12, -10, 3, 2, 4}, []int{-12, -2, -10, 4, 2, 2, 3, -13, 5, 12, 11, 3, 23, 4})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{11, -7, 2, 10, 0, 9, 5, -3, 2, 8, 2, 3, 7}, []int{0, -7, 2, 10, 2, 9, 2, -3, 5, 8, 7, 3, 11})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{1, 1, 1, 1, 2, 2, 2, 2, 1}, []int{1, 1, 1, 1, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
	check(t, 150, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 3, 1}, []int{1, -3, 1, 1, 1, 2, 2, 2, 2, 3, 3})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{1, 1, 1, 1, 2, 0, 2, 2, 2}, []int{1, 1, 1, 1, 2, 0, 2, 2, 2})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{5, 0, 6, 0, 5, -12, 0, -5, 3}, []int{0, 0, 3, 0, 5, -12, 5, -5, 6})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{-7, 2, 3, 4, 3, 5, 7, 7, 10, 2, 4, 4}, []int{-7, 2, 3, 4, 3, 5, 4, 7, 7, 2, 10, 4})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 154, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 3, 2}, []int{1, -3, 1, 1, 2, 2, 2, 2, 2, 3, 3})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1, 2, 3, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 1, 3, 11}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 1, 3, 11})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{12, 3, 10, 3}, []int{10, 3, 12, 3})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{6, 3, 5, 1, 4, 1, 5, 9, 2, 6, 5, 3, 6}, []int{2, 3, 4, 1, 5, 1, 5, 9, 5, 6, 6, 3, 6})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{5, 3, -5, 2, -3, -9, 0, 123, 1, -10, 123}, []int{-5, 3, -3, 2, 0, -9, 1, 123, 5, -10, 123})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{1, 1, 1, 1, 1, 1, 1, 1, 1}, []int{1, 1, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{3, 2, 3, 3, 4, 3, -5, 3}, []int{-5, 2, 3, 3, 3, 3, 4, 3})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 2}, []int{2, 2, 2, 4, 3, 7, 6, 8, 7, 2})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{6, 1, 2, 3, 4, 5, 6, 7, 8, 2}, []int{2, 1, 4, 3, 6, 5, 6, 7, 8, 2})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{1, 2, 4, 3, 4, 5, 6, 7, 10}, []int{1, 2, 4, 3, 4, 5, 6, 7, 10})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{3, 1, 4, 1, 9, 2, 6, 5, 3}, []int{3, 1, 3, 1, 4, 2, 6, 5, 9})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{5, -2, -12, 4, 4, 123, 23, 2, 3, 11, 12, -10}, []int{-12, -2, 3, 4, 4, 123, 5, 2, 12, 11, 23, -10})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{5, -2, -12, 4, 4, 23, 3, 11, 12, -10, 4}, []int{-12, -2, 3, 4, 4, 23, 4, 11, 5, -10, 12})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{5, -2, -12, 4, 4, 123, 23, 2, 3, 11, 12}, []int{-12, -2, 3, 4, 4, 123, 5, 2, 12, 11, 23})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{1, 1, 3, 4, 6, 7, 8, 2}, []int{1, 1, 3, 4, 6, 7, 8, 2})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{4, -2, -12, 4, 23, 2, 3, 11, 12, -10}, []int{-12, -2, 3, 4, 4, 2, 12, 11, 23, -10})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{-5, -7, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2}, []int{-5, -7, 0, 2, 2, 9, 2, -3, 2, 8, 3, 7, 5, 2})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{5, 3, -5, 12, -3, 3, -9, 0, 123, -10}, []int{-9, 3, -5, 12, -3, 3, 5, 0, 123, -10})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{-3, 1, 1, 1, 2, 2, 1, 2, 2, 3, 1, 1}, []int{-3, 1, 1, 1, 1, 2, 1, 2, 2, 3, 2, 1})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{-5, -7, 2, 10, 11, 0, 9, 5, 2, 8, 3, 7}, []int{-5, -7, 2, 10, 2, 0, 3, 5, 9, 8, 11, 7})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{-7, 2, 3, 4, 6, 7, 10, 5, 10}, []int{-7, 2, 3, 4, 6, 7, 10, 5, 10})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{3, 3, 3, 3, 6, 3}, []int{3, 3, 3, 3, 6, 3})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{-7, 2, 3, 4, 6, 7, 10, 5, 10, 10, -7}, []int{-7, 2, -7, 4, 3, 7, 6, 5, 10, 10, 10})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 2, 7}, []int{2, 2, 2, 4, 3, 7, 6, 8, 7, 2, 7})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{5, 3, 6, -5, 2, -3, 3, -9, 0, 123, 1, -10}, []int{0, 3, 1, -5, 2, -3, 3, -9, 5, 123, 6, -10})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{2, 2, 2, 123, 2}, []int{2, 2, 2, 123, 2})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{3, 3, 3, 2, 6, 3}, []int{3, 3, 3, 2, 6, 3})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{1, 1, 1, 1, 2, 0, 2, 2, 2, 1}, []int{1, 1, 1, 1, 2, 0, 2, 2, 2, 1})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{1, 2, 8, 2, 2}, []int{1, 2, 2, 2, 8})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{3, -5, 12, -3, 3, -9, 0, 123, -10}, []int{-10, -5, 0, -3, 3, -9, 3, 123, 12})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{3, 2, 3, 3, 4, 4, 3, -5, 3}, []int{3, 2, 3, 3, 3, 4, 3, -5, 4})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{3, 2, 2, 6, 123, 2}, []int{2, 2, 3, 6, 123, 2})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, 2, 8}, []int{-5, -7, 0, 10, 2, 9, 2, -3, 2, 8, 3, 7, 5, 8})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{3, -3, 1, 1, 1, 2, 2, 2, 3, 2}, []int{1, -3, 1, 1, 2, 2, 3, 2, 3, 2})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{5, 3, -5, 2, -3, -2, 3, -9, 0, 123, 1, -10, -9}, []int{-9, 3, -5, 2, -3, -2, 0, -9, 1, 123, 3, -10, 5})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{5, 3, -5, -4, 2, -3, 3, -9, 0, 123, 1, -10, 123}, []int{-5, 3, 0, -4, 1, -3, 2, -9, 3, 123, 5, -10, 123})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{11, -7, 2, 10, 2, 9, 5, -3, 2, 8, 3, 7}, []int{2, -7, 2, 10, 2, 9, 3, -3, 5, 8, 11, 7})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, 2, 8, 3}, []int{-5, -7, 0, 10, 2, 9, 2, -3, 2, 8, 3, 7, 3, 8, 5})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{5, -2, -12, 23, 2, 3, 11, 12, -10, 3}, []int{-12, -2, -10, 23, 2, 3, 5, 12, 11, 3})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{2, 2, 2, 123, 2, 123}, []int{2, 2, 2, 123, 2, 123})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{1, 3, 4, 7, 2, 2}, []int{1, 3, 2, 7, 4, 2})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 8, 2}, []int{2, 2, 2, 4, 2, 7, 3, 8, 6, 8, 7})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{12, 3, 10, 3, 12, 10}, []int{10, 3, 12, 3, 12, 10})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{2, 3, 4, 5, 7, 7, 10, 2, 4}, []int{2, 3, 4, 5, 4, 7, 7, 2, 10})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{3, -3, 1, 1, 1, 2, 2, 2, 3, 3, 2}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3, 3})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
	check(t, 200, []int{-3, 2, 2, 3, 4, 6, 7, 8, 2, 1}, []int{-3, 2, 2, 3, 2, 6, 4, 8, 7, 1})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{-5, -7, 123, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, 2, 8}, []int{-5, -7, -3, 2, 7, 0, 8, 5, 8, 2, 9, 3, 10, 2, 123})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{2, 2, 2, 123, 2, 122}, []int{2, 2, 2, 123, 2, 122})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{5, 3, -5, 2, -3, -2, -9, 0, 123, 1, -10, -9}, []int{-10, 3, -9, 2, -5, -2, -3, 0, 5, 1, 123, -9})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 204, []int{5, 3, -5, 2, -3, -2, 3, -9, 0, 1, -10, -9}, []int{-10, 3, -5, 2, -3, -2, 0, -9, 3, 1, 5, -9})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{5, 3, -5, 2, -3, -3, 3, -9, 123, 1, -10}, []int{-10, 3, -5, 2, -3, -3, 3, -9, 5, 1, 123})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{6, 1, 2, 3, 4, 5, 6, 7, 6, 8, 2}, []int{2, 1, 2, 3, 4, 5, 6, 7, 6, 8, 6})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{1, 2, 3, 4, 6, 7, 7, 8, 2, 2, 7}, []int{1, 2, 2, 4, 3, 7, 6, 8, 7, 2, 7})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{-5, 4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2, 8}, []int{-5, 4, 0, 2, 2, 9, 2, -3, 2, 8, 3, 7, 5, 2, 8})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{5, 3, -5, 2, -3, -9, 0, 123, 1, -10, 123, 5}, []int{-5, 3, -3, 2, 0, -9, 1, 123, 5, -10, 123, 5})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{6, 3, 6, 1, 4, 1, 5, 9, 2, 6, 5, 3, 3, 6, 2}, []int{2, 3, 2, 1, 3, 1, 4, 9, 5, 6, 5, 3, 6, 6, 6})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{9, -7, 2, 3, 4, 6, 7, 10, 5, 10}, []int{2, -7, 4, 3, 5, 6, 7, 10, 9, 10})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{123, 2, 3, 4, 5, 6, 7, 8}, []int{3, 2, 5, 4, 7, 6, 123, 8})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{4, -2, -12, 4, 23, 2, 3, 11, 12, -10, 4, -12}, []int{-12, -2, 3, 4, 4, 2, 4, 11, 12, -10, 23, -12})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{1, 2, 3, -4, 6, 7, 8, 2}, []int{1, 2, 3, -4, 6, 7, 8, 2})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{2, 2, 123, 2, 122}, []int{2, 2, 122, 2, 123})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{1, 1, 1, 2, 2, 2, 2}, []int{1, 1, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{-7, 2, 3, 4, 5, 7, 7, 10, 4, 2}, []int{-7, 2, 3, 4, 4, 7, 5, 10, 7, 2})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{1, 1, 1, 1, 2, 0, 2, 2, 1, 1}, []int{1, 1, 1, 1, 1, 0, 2, 2, 2, 1})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{-5, -7, 123, 2, -3, 0, 9, 5, -3, 2, 8, 3, 7, 2, 8}, []int{-5, -7, -3, 2, -3, 0, 7, 5, 8, 2, 8, 3, 9, 2, 123})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{1, 1, -4, 0, 2, 2, 2, 2, -5, 2}, []int{-5, 1, -4, 0, 1, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{1, 1, 3, 4, 5, -3, 7, 10}, []int{1, 1, 3, 4, 5, -3, 7, 10})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{3, 2, 3, 3, 3, 3, 3, 3}, []int{3, 2, 3, 3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{-7, 2, 3, 4, 5, 6, 7, 10, 2, 4}, []int{-7, 2, 2, 4, 3, 6, 5, 10, 7, 4})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{-3, 2, 2, 2, 4, 6, 7, 8, 2, -7, 1}, []int{-3, 2, 1, 2, 2, 6, 2, 8, 4, -7, 7})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{-5, -7, -2, 10, 11, 0, 9, 5, 2, 8, 3, 7}, []int{-5, -7, -2, 10, 2, 0, 3, 5, 9, 8, 11, 7})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{-5, -7, 2, 10, 9, -3, 2, 8, 3, 7, 2, 8, 2}, []int{-5, -7, 2, 10, 2, -3, 2, 8, 2, 7, 3, 8, 9})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{3, 3, 3, 3, 4, 3, 3}, []int{3, 3, 3, 3, 3, 3, 4})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{5, -2, -12, 4, 23, 2, 3, -13, 11, 12, -10, 3, 2, 4, -10}, []int{-12, -2, -10, 4, -10, 2, 2, -13, 3, 12, 5, 3, 11, 4, 23})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{2, 8, 2, 2, 2}, []int{2, 8, 2, 2, 2})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{1, 1, 5, 3, 4, 5, -3, 7, 10}, []int{-3, 1, 1, 3, 4, 5, 5, 7, 10})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{5, 0, 5, 0, 5, -12, 0, 5}, []int{0, 0, 5, 0, 5, -12, 5, 5})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 12, 1, 3, 11}, []int{1, -3, 1, 1, 1, 2, 2, 2, 2, 12, 3, 3, 11})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{3, -3, 4, 3, 3, 3, 3, 3}, []int{3, -3, 3, 3, 3, 3, 4, 3})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{-7, 2, 3, 4, 4, 6, 7, 10, 5, 10}, []int{-7, 2, 3, 4, 4, 6, 5, 10, 7, 10})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{6, 3, 3, 3, 3, 3}, []int{3, 3, 3, 3, 6, 3})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{1, 2, 3, -4, 6, 7, 8, 2, 2, 8}, []int{1, 2, 2, -4, 3, 7, 6, 2, 8, 8})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{-3, 2, 2, 3, 4, 6, 7, 123, 8, 2}, []int{-3, 2, 2, 3, 4, 6, 7, 123, 8, 2})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{4, -2, -12, 4, 23, 2, 3, 11, 12, -10, 4, -12, 23}, []int{-12, -2, 3, 4, 4, 2, 4, 11, 12, -10, 23, -12, 23})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{2, 2, 122, 2, 123, 2, 123}, []int{2, 2, 122, 2, 123, 2, 123})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{2, 2, 2, 123, 2, 11, 123}, []int{2, 2, 2, 123, 2, 11, 123})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{2, 2, 2, 2, 2}, []int{2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{-5, -7, 2, 10, 11, 0, 9, 5, 2, 8, 11, 7}, []int{-5, -7, 2, 10, 2, 0, 9, 5, 11, 8, 11, 7})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{3, -3, 1, 1, 1, 2, 2, 2, 3, 3, 2, 2}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3, 3, 2})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 2, 2}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 2, 8, 5, 3, 7, 2, 7})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{1, 2, 3, 4, 5, 6, 7, 7}, []int{1, 2, 3, 4, 5, 6, 7, 7})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{-5, -7, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2}, []int{-5, -7, -3, 0, 2, 5, 2, 2, 7, 3, 8, 2, 9})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{5, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, 1, -10, -9}, []int{-10, -13, -3, -5, 0, -10, 2, -2, 3, -8, 3, 1, 5, -9})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{-7, 2, 3, 4, 6, 7, 10, 5, 10, 7}, []int{-7, 2, 3, 4, 6, 7, 10, 5, 10, 7})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{-7, 2, 3, 4, 5, 6, -2, 7, 10, 2, 4}, []int{-7, 2, -2, 4, 3, 6, 4, 7, 5, 2, 10})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
	check(t, 250, []int{-5, -7, 2, -5, 2, 9, -4, -3, 2, 8, 7, 3, 7, 2, 2}, []int{-5, -7, -4, -5, 2, 9, 2, -3, 2, 8, 2, 3, 7, 2, 7})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{6, 1, 2, 3, 4, 6, 7, 6, 8, 2}, []int{2, 1, 4, 3, 6, 6, 7, 6, 8, 2})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{3, -5, 12, -3, 3, 0, 123, -10, 123}, []int{3, -5, 3, -3, 12, 0, 123, -10, 123})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{5, 3, -5, -4, 2, -3, 3, -10, 0, 123, 1, -10, 123}, []int{-5, 3, 0, -4, 1, -3, 2, -10, 3, 123, 5, -10, 123})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 254, []int{1, 2, 3, -12, 5, 6, 7, 10}, []int{1, 2, 3, -12, 5, 6, 7, 10})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{5, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 2, -3}, []int{-10, 3, -9, 2, -5, 3, -3, 0, -3, 1, 5, 2, 123})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{6, 3, 4, 3, 3, 4}, []int{3, 3, 4, 3, 6, 4})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{2, 2, 8, 2, 2}, []int{2, 2, 2, 2, 8})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 2, 7, 6}, []int{2, 2, 2, 4, 3, 7, 6, 8, 7, 2, 7, 6})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{6, 5, 3, 6, 1, 4, 1, 5, 9, 2, 6, 5, 3, 5}, []int{1, 5, 1, 6, 3, 4, 3, 5, 6, 2, 6, 5, 9, 5})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 2}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 5, 8, 7, 3, 7, 2})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{1, 0, 3, 4, 5, -3, 7, 10}, []int{1, 0, 3, 4, 5, -3, 7, 10})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{-7, 2, 3, 4, 6, 7, 10, 5, 4, 7}, []int{-7, 2, 3, 4, 4, 7, 6, 5, 10, 7})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{2, 2, 3, 2, 2}, []int{2, 2, 2, 2, 3})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{6, 3, 4, 3, 3, 3, 4, 3}, []int{3, 3, 4, 3, 4, 3, 6, 3})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{2, 3, 4, 6, 7, 10, 5, 10, 7, 2}, []int{2, 3, 4, 6, 5, 10, 7, 10, 7, 2})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{5, 3, -4, 2, -3, 3, -9, 0, 123, 1, -10, 2, -3, -10}, []int{-10, 3, -9, 2, -4, 3, -3, 0, -3, 1, 5, 2, 123, -10})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, 1, -10, -9}, []int{-13, 2, -10, 3, -9, 2, -8, -3, -5, 3, -2, 0, 1, -10, 5})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{-5, -7, 2, -5, 2, 9, 5, -4, -12, 2, 8, 7, 3, 7, 2, 2}, []int{-12, -7, -5, -5, 2, 9, 2, -4, 2, 2, 3, 7, 5, 7, 8, 2})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{1, 4, 1, 9, 2, 6, 5, 3}, []int{1, 4, 1, 9, 2, 6, 5, 3})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2, 8, 2}, []int{-3, 2, 2, 0, 2, 5, 2, 2, 4, 3, 7, 2, 8, 8, 9})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2, 8, 2, 2}, []int{-3, 2, 2, 0, 2, 5, 2, 2, 4, 3, 7, 2, 8, 8, 9, 2})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{-3, 1, 1, 1, -5, 2, 1, 2, 2, 3, 1, 1}, []int{-5, 1, -3, 1, 1, 2, 1, 2, 1, 3, 2, 1})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{4, -2, -12, -9, 23, 2, 3, 11, 12, -10, 4, -12}, []int{-12, -2, 3, -9, 4, 2, 4, 11, 12, -10, 23, -12})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{3, 1, 4, 1, 6, 9, 2, 6, 5, 3}, []int{2, 1, 3, 1, 4, 9, 5, 6, 6, 3})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{-7, 2, 3, 4, 5, 6, 7, -5, 10, 2}, []int{-7, 2, 3, 4, 5, 6, 7, -5, 10, 2})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{2, 3, 4, 4, 6, 7, 10, 5, 10}, []int{2, 3, 4, 4, 6, 7, 10, 5, 10})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{3, 10, 3}, []int{3, 10, 3})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{3, 1, 4, 1, 5, 9, 9, 2, 6, 5, 3}, []int{3, 1, 3, 1, 4, 9, 5, 2, 6, 5, 9})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{1, 1, 1, 1, 1, 2, 0, 2, 2, 2}, []int{0, 1, 1, 1, 1, 2, 1, 2, 2, 2})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 12, 2}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 2, 8, 5, 3, 7, 12, 7})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{2, 2, 3, 4, 7, 7, 8, 2, 8, 2}, []int{2, 2, 3, 4, 7, 7, 8, 2, 8, 2})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{-5, -7, 2, 10, 0, 5, -3, 2, 8, 3, 7, 0}, []int{-5, -7, -3, 10, 0, 5, 2, 2, 7, 3, 8, 0})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{-5, -7, 123, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 8}, []int{-5, -7, 0, 2, 2, 9, 2, -3, 3, 8, 5, 7, 123, 8})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{5, 0, 6, 0, 5, -12, 0, -5, 3, -5}, []int{0, 0, 3, 0, 5, -12, 5, -5, 6, -5})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{-5, -7, 11, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 3, 3, 2}, []int{-5, -7, 2, -5, 2, 9, 3, -3, 5, 8, 7, 3, 7, 3, 11, 2})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{0, 3, -5, 2, -3, -3, 3, -9, 123, 1, -10}, []int{-10, 3, -5, 2, -3, -3, 0, -9, 3, 1, 123})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{6, 3, 3, 4, 3, 3, 3}, []int{3, 3, 3, 4, 3, 3, 6})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{1, 1, 1, 1, 2, 0, 2, 2, 2, 1, 2, 2}, []int{1, 1, 1, 1, 2, 0, 2, 2, 2, 1, 2, 2})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{-5, 4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2, 8, 2}, []int{-5, 4, 0, 2, 2, 9, 2, -3, 2, 8, 3, 7, 5, 2, 8, 2})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{5, 3, -5, -3, -9, 0, 123, 1, -10, 123, 123}, []int{-10, 3, -9, -3, -5, 0, 5, 1, 123, 123, 123})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{1, 2, 3, 4, 4, 6, 7, 8, 2, 4, 3}, []int{1, 2, 2, 4, 3, 6, 3, 8, 4, 4, 7})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{1, 1, 1, 1, 1, -5, 1, 1, -10, 1}, []int{-10, 1, 1, 1, 1, -5, 1, 1, 1, 1})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{1, 3, 4, 6, 7, 8, 2}, []int{1, 3, 2, 6, 4, 8, 7})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{5, 3, -4, 2, 3, -9, 0, 123, 1, -10, 2, -3, -10}, []int{-10, 3, -4, 2, 0, -9, 1, 123, 2, -10, 3, -3, 5})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{5, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, -10, -9, 2}, []int{-9, -13, -3, -5, 0, -10, 2, -2, 3, -8, 3, -10, 5, 2})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{5, 3, -5, 0, 2, -3, -10, 0, 123, 1, 0, -10, 123, 5}, []int{-10, 3, -5, 0, 0, -3, 2, 0, 5, 1, 123, -10, 123, 5})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{5, -2, -12, 23, 2, 3, 11, 12, 3}, []int{-12, -2, 2, 23, 3, 3, 5, 12, 11})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{1, 3, 4, 7, 2, 2, 4}, []int{1, 3, 2, 7, 4, 2, 4})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{5, -11, 4, 6, -5, 2, -3, 3, -9, 0, 123, 1, -10}, []int{-10, -11, -9, 6, -5, 2, -3, 3, 4, 0, 5, 1, 123})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
	check(t, 300, []int{1, 2, 3, -4, 6, 7, 2, 2, 8}, []int{1, 2, 2, -4, 3, 7, 6, 2, 8})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{1, 1, 1, 1, 1, -2, 2, 0, 2, 2}, []int{1, 1, 1, 1, 1, -2, 2, 0, 2, 2})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{4, -2, -12, -9, 23, 2, 3, 11, 12, -10, 4, -12, 4}, []int{-12, -2, 3, -9, 4, 2, 4, 11, 4, -10, 12, -12, 23})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 2, 7, 6, 6}, []int{2, 2, 2, 4, 3, 7, 6, 8, 6, 2, 7, 6, 7})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 304, []int{1, 2, 4, 6, 7, 7, 8, 2, 2, 7}, []int{1, 2, 2, 6, 4, 7, 7, 2, 8, 7})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{6, 3, -3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 6, 2}, []int{-3, 3, 2, 1, 4, 1, 5, 9, 5, 6, 6, 3, 6, 2})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{-5, 4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 4, 2, 2, 8, 2}, []int{-5, 4, 0, 2, 2, 9, 2, -3, 2, 8, 2, 7, 3, 2, 4, 8, 5})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 12, 2, 11, 9}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 2, 8, 5, 3, 7, 12, 7, 11, 9})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{3, -3, 3, 3, 3, 3, 3, 3}, []int{3, -3, 3, 3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{3, 3, 3, 2, 6, 3, 3}, []int{3, 3, 3, 2, 3, 3, 6})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{2, 3, 4, 6, 7, 10, 5, 10, 7, 2, 6}, []int{2, 3, 4, 6, 5, 10, 6, 10, 7, 2, 7})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{2, 2, 3, 4, 6, 7, 8, 2, 2, 7}, []int{2, 2, 2, 4, 3, 7, 6, 2, 8, 7})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, -5, 1, -10, -9}, []int{-13, 2, -10, 3, -10, 2, -8, -3, -5, 3, -5, 0, -2, 1, 5, -9})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{-5, 2, 3, -12, 5, 6, 7, 10}, []int{-5, 2, 3, -12, 5, 6, 7, 10})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{-7, 2, 3, 4, 6, 7, 10, 10, 7}, []int{-7, 2, 3, 4, 6, 7, 7, 10, 10})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{1, 2, 3, -4, 6, 7, 8, 2, 8}, []int{1, 2, 3, -4, 6, 7, 8, 2, 8})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{5, 3, 7, 0, 2, -3, -10, 0, 123, 1, 0, -10, 123, 5}, []int{-10, 3, 0, 0, 2, -3, 5, 0, 7, 1, 123, -10, 123, 5})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{2, 3, -4, 7, 7, 8, 2, 2, 8}, []int{-4, 3, 2, 7, 2, 8, 7, 2, 8})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{-7, 2, 3, 5, 6, 7, 2, 4, 6}, []int{-7, 2, 2, 5, 3, 7, 6, 4, 6})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{5, -2, -12, 4, 4, 12, 23, 3, 11, 12, -10, 4}, []int{-12, -2, -10, 4, 4, 12, 5, 3, 11, 12, 23, 4})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{2, 2, 3, 4, 6, 7, 7, 3, 8, 2, 2, 7, 6}, []int{2, 2, 2, 4, 3, 7, 6, 3, 6, 2, 7, 7, 8})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{1, 1, 2, 3, -11, 5, 6, 7, 10}, []int{-11, 1, 1, 3, 2, 5, 6, 7, 10})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{-7, 2, 3, 4, 6, 7, 5, 10}, []int{-7, 2, 3, 4, 5, 7, 6, 10})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, -5, 1, -10, -9, 3}, []int{-13, 2, -10, 3, -10, 2, -8, -3, -5, 3, -5, 0, -2, 1, 3, -9, 5})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{-12, -5, -7, 2, -5, 9, -4, -3, 2, 8, 7, 3, 7, 2, 2}, []int{-12, -5, -7, 2, -5, 9, -4, -3, 2, 8, 2, 3, 7, 2, 7})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{5, 3, -5, -4, 2, -3, 3, -9, 0, 23, 1, -10, 123, 5}, []int{-5, 3, 0, -4, 1, -3, 2, -9, 3, 23, 5, -10, 123, 5})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{1, 1, 1, 1, -2, 2, 0, 2, 2}, []int{-2, 1, 0, 1, 1, 2, 1, 2, 2})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{5, 3, 7, 0, 2, -3, -10, 0, 123, 1, 0, -10, 123}, []int{-10, 3, 0, 0, 2, -3, 5, 0, 7, 1, 123, -10, 123})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{5, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, 1, -10, -9, -8}, []int{-10, -13, -8, -5, -3, -10, 0, -2, 2, -8, 3, 1, 3, -9, 5})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{5, -2, -12, 4, 4, 123, 23, 1, 3, 11, 12}, []int{-12, -2, 3, 4, 4, 123, 5, 1, 12, 11, 23})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{2, -3, 3, 3, 3, 3}, []int{2, -3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{-5, -7, 2, -5, 2, 9, -4, -3, 2, 8, 7, 3, 7, 2, 2, 2}, []int{-5, -7, -4, -5, 2, 9, 2, -3, 2, 8, 2, 3, 7, 2, 7, 2})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 2, 7, 8, 6}, []int{2, 2, 2, 4, 3, 7, 6, 8, 6, 2, 7, 8, 7})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{5, 2, 3, -5, 0, 2, -3, -10, 0, 123, 1, 0, -10, 123, 5}, []int{-10, 2, -3, -5, 0, 2, 0, -10, 1, 123, 3, 0, 5, 123, 5})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{5, 3, 6, -5, 2, -3, 3, -9, 0, 123, 1, -10, 3, 123}, []int{0, 3, 1, -5, 2, -3, 3, -9, 3, 123, 5, -10, 6, 123})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{1, 2, 8, 8}, []int{1, 2, 8, 8})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{-7, 2, 3, 4, 6, 10, 5, 10, 7}, []int{-7, 2, 3, 4, 5, 10, 6, 10, 7})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{1, 1, 1, 1, 1, -5, 1, 1, 1, 1}, []int{1, 1, 1, 1, 1, -5, 1, 1, 1, 1})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{1, 3, 4, 6, 7, 8, -4, 2}, []int{-4, 3, 1, 6, 4, 8, 7, 2})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{1, 1, 1, -4, 2, 2, 2, 2}, []int{1, 1, 1, -4, 2, 2, 2, 2})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{-7, 2, 3, 4, 5, 6, 7, 10, 5, 10, -7}, []int{-7, 2, -7, 4, 3, 6, 5, 10, 5, 10, 7})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{3, 1, 4, 1, 6, 9, 2, 6, 5, 3, 6}, []int{2, 1, 3, 1, 4, 9, 5, 6, 6, 3, 6})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{5, -2, -12, 4, 4, 123, 23, 2, 3, 11, 12, 4}, []int{-12, -2, 3, 4, 4, 123, 5, 2, 12, 11, 23, 4})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{1, 2, 4, 3, 4, 5, 6, 7, 10, 4}, []int{1, 2, 4, 3, 4, 5, 6, 7, 10, 4})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{6, 1, 1, 2, 3, 4, 5, 6, 8}, []int{1, 1, 3, 2, 5, 4, 6, 6, 8})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{1, 8, 10}, []int{1, 8, 10})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{6, 1, 2, 3, 4, 5, 6, 7, 8, 2, 2, 3}, []int{2, 1, 2, 3, 4, 5, 6, 7, 6, 2, 8, 3})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{1, 2, 3, -4, 6, 8, 2, 8}, []int{1, 2, 2, -4, 3, 8, 6, 8})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{3, 3, 2, 6, 3, 3}, []int{2, 3, 3, 6, 3, 3})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{5, 0, 5, 0, 4, 0, 5, 0}, []int{4, 0, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
	check(t, 350, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 3, 2, -3}, []int{1, -3, 1, 1, 2, 2, 2, 2, 2, 3, 3, -3})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{122, -2, -12, 4, 23, 2, 3, 3, 11, 12, -10, 3}, []int{-12, -2, -10, 4, 3, 2, 11, 3, 23, 12, 122, 3})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{-8, 3, -2, 3, 3}, []int{-8, 3, -2, 3, 3})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{-5, -7, 2, 10, 11, 0, 9, 5, 8, 11, 7}, []int{-5, -7, 2, 10, 7, 0, 8, 5, 9, 11, 11})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 354, []int{11, -7, 2, 10, 2, 9, 5, -3, 2, 8, 3, 7, 10}, []int{2, -7, 2, 10, 2, 9, 3, -3, 5, 8, 10, 7, 11})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{2, 1, 1, 2, 3, 4, 5, 6, 7, 10, 2}, []int{1, 1, 2, 2, 2, 4, 3, 6, 5, 10, 7})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{1, 1, 3, 4, 5, -3, 7, 10, 1}, []int{1, 1, 1, 4, 3, -3, 5, 10, 7})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{-13, 2, 3, 4, 5, 6, 7}, []int{-13, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{1, 2, 8, 2, 3, 8}, []int{1, 2, 3, 2, 8, 8})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{5, 3, -5, 2, -3, -2, 0, 123, 1, -10, -9}, []int{-9, 3, -5, 2, -3, -2, 0, 123, 1, -10, 5})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{1, -12, 1, 2, 3, -11, 5, 6, 7, 10}, []int{1, -12, 1, 2, 3, -11, 5, 6, 7, 10})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{11, -7, 2, 10, 0, 9, 5, -3, 2, 2, 3, 7}, []int{0, -7, 2, 10, 2, 9, 3, -3, 5, 2, 11, 7})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{-3, 2, 2, 4, 6, 7, 123, 8, 2}, []int{-3, 2, 2, 4, 2, 7, 6, 8, 123})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{-7, 2, 2, 10, 11, 0, 9, 5, 2, 8, 11, 7}, []int{-7, 2, 2, 10, 2, 0, 9, 5, 11, 8, 11, 7})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{-7, 2, 3, 4, 5, 7, 10, 5, 4, 7}, []int{-7, 2, 3, 4, 4, 7, 5, 5, 10, 7})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{1, 2, 3, -12, 5, 6, 7}, []int{1, 2, 3, -12, 5, 6, 7})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{2, 2, 3, 4, 6, 7, 8, -5, 2, 2, 7}, []int{2, 2, 2, 4, 3, 7, 6, -5, 7, 2, 8})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{-7, 2, 3, 4, 5, 6, 7, 10, 2, 4, 4}, []int{-7, 2, 2, 4, 3, 6, 4, 10, 5, 4, 7})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{5, -2, -12, 11, 4, 4, 23, 2, 4, 3, 12, -10}, []int{-12, -2, 4, 11, 4, 4, 5, 2, 12, 3, 23, -10})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 3, 2, -3, 1}, []int{1, -3, 1, 1, 1, 2, 2, 2, 2, 3, 2, -3, 3})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{3, -3, 1, 1, 1, 2, 2, 2, 3, 3, 2, 3}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{-3, 1, 1, 1, 2, 2, 1, 2, 2, 3, 1, 1, 1}, []int{-3, 1, 1, 1, 1, 2, 1, 2, 1, 3, 2, 1, 2})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{2, 1, 1, 2, 3, 4, 5, 6, 7, 10, 2, 1}, []int{1, 1, 2, 2, 2, 4, 3, 6, 5, 10, 7, 1})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{1, 4, 1, 9, 2, 6, 5}, []int{1, 4, 1, 9, 2, 6, 5})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{-7, 2, 3, 4, 7, 10, 5, 10, 10, -7}, []int{-7, 2, 3, 4, 5, 10, 7, 10, 10, -7})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{-3, 2, 10, 2, 2, 4, 6, 7, 4, 2, -7, 1}, []int{-7, 2, -3, 2, 2, 4, 4, 7, 6, 2, 10, 1})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{5, 3, 7, 0, 2, -3, -10, 0, 123, 1, 0, -10, 123, -3}, []int{-10, 3, 0, 0, 2, -3, 5, 0, 7, 1, 123, -10, 123, -3})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{5, -5, 2, -3, -3, 3, -9, 123, 1, -10}, []int{-9, -5, -3, -3, 1, 3, 2, 123, 5, -10})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{1, -4, 6, 7, 2, 2, 8}, []int{1, -4, 2, 7, 6, 2, 8})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{4, -2, -12, 4, 23, 2, 3, 11, 12, -10, 4, -12, -12}, []int{-12, -2, -12, 4, 3, 2, 4, 11, 4, -10, 12, -12, 23})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{-3, 2, 2, 3, 4, 6, 7, 122, 123, 8, 2}, []int{-3, 2, 2, 3, 2, 6, 4, 122, 7, 8, 123})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{1, -4, 6, 7, 2, 2, 8, -4}, []int{1, -4, 2, 7, 6, 2, 8, -4})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{4, -2, -12, 4, -5, 23, 2, 3, 11, 12, -10}, []int{-12, -2, -10, 4, -5, 23, 2, 3, 4, 12, 11})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{5, -5, 2, -3, -2, 1, -9, 1, -9}, []int{-9, -5, -9, -3, -2, 1, 2, 1, 5})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{5, 3, -5, 2, -3, -9, 0, 123, 1, -10, 123, 5, 1}, []int{-5, 3, -3, 2, 0, -9, 1, 123, 1, -10, 5, 5, 123})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{4, 2, 2, 0, 9, 5, 2, 8, 3, 7, 2, 2, 8, 2}, []int{2, 2, 2, 0, 2, 5, 3, 8, 4, 7, 8, 2, 9, 2})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{3, 4, 3, 3}, []int{3, 4, 3, 3})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{1, 2, 4, 3, 4, 5, 6, 7, 10, 4, 4}, []int{1, 2, 4, 3, 4, 5, 4, 7, 6, 4, 10})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{1, 1, 1, 1, 1, 2, 1, 1, 1}, []int{1, 1, 1, 1, 1, 2, 1, 1, 1})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{5, 0, 5, 0, 5, -12, 0, 5, -12}, []int{-12, 0, 0, 0, 5, -12, 5, 5, 5})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{1, 1, 2, 2, 2, 2}, []int{1, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{5, 3, 11, 2, -3, -3, 3, -9, 123, 1, -10}, []int{-10, 3, -3, 2, 3, -3, 5, -9, 11, 1, 123})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{2, 2, 3, 2, 2, 3}, []int{2, 2, 2, 2, 3, 3})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{5, -2, -12, 4, 4, 23, 3, 11, 12, -10, 4, 4, 3}, []int{-12, -2, 3, 4, 3, 23, 4, 11, 4, -10, 5, 4, 12})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{-7, 2, 3, 4, 5, 6, 7, 5, 10, 2}, []int{-7, 2, 3, 4, 5, 6, 7, 5, 10, 2})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{2, 3, 3, 3, -5, 3}, []int{-5, 3, 2, 3, 3, 3})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{1, 1, 1, 1, 1, 1, -2, 2, 0, 2, 2, 0}, []int{-2, 1, 0, 1, 1, 1, 1, 2, 1, 2, 2, 0})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{5, 3, -5, 2, -3, -2, -9, 0, 123, 1, -10, -9, -10}, []int{-10, 3, -10, 2, -9, -2, -5, 0, -3, 1, 5, -9, 123})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{5, -2, -12, 23, 2, 3, 11, 12, 3, 2}, []int{-12, -2, 2, 23, 3, 3, 5, 12, 11, 2})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{6, 3, 3, 6, 4}, []int{3, 3, 4, 6, 6})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
	check(t, 400, []int{2, 3, 4, 6, 7, 10, 5, 10, 7, 2, 6, 7, 7}, []int{2, 3, 4, 6, 5, 10, 6, 10, 7, 2, 7, 7, 7})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{2, 3, 3, 4, 6, 7, 7, 8, 2, 2}, []int{2, 3, 2, 4, 3, 7, 6, 8, 7, 2})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{1, 3, 4, -8, 7, 2, 2}, []int{1, 3, 2, -8, 4, 2, 7})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{-12, -5, -7, 2, -5, 9, -4, -3, 2, 8, 7, 3, 7, 2}, []int{-12, -5, -7, 2, -5, 9, -4, -3, 2, 8, 7, 3, 7, 2})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 404, []int{2, 2, 2, 123, -7, 2, 11, 123}, []int{-7, 2, 2, 123, 2, 2, 11, 123})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, 2, -8, 0, -10, -9}, []int{-13, 2, -10, 3, -9, 2, -5, -3, -2, 3, 0, -8, 2, -10, 5})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{1, 8, 10, 8}, []int{1, 8, 10, 8})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{5, 3, -5, -4, 2, -3, 3, 0, 123, 1, -10, -2, 123}, []int{-10, 3, -5, -4, 2, -3, 3, 0, 5, 1, 123, -2, 123})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{122, 5, 3, -5, 2, -3, -9, 0, 123, 1, -10, 123}, []int{-10, 5, -9, -5, 2, -3, 3, 0, 122, 1, 123, 123})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{6, 3, 3, -3, 3, 4, 3}, []int{3, 3, 3, -3, 3, 4, 6})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 8, 7, 4, 7, 12, 2, 9}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 2, 8, 5, 4, 7, 12, 7, 9})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{2, 3, 4, 5, 7, -4, 9, 2, 5, 4}, []int{2, 3, 4, 5, 5, -4, 7, 2, 9, 4})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{3, 3, 3, 3, 4, 4, 3}, []int{3, 3, 3, 3, 3, 4, 4})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{1, 1, 1, 1, 1, 1, 1}, []int{1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{5, 3, -5, 5, -3, -2, 3, -9, 0, 1, -10, -9}, []int{-10, 3, -5, 5, -3, -2, 0, -9, 3, 1, 5, -9})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{4, -2, -12, 4, 23, 2, 3, 11, 12, 4, -12}, []int{-12, -2, -12, 4, 3, 2, 4, 11, 12, 4, 23})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{1, 1, 1, 2, 0, 2, 2, 1, 1}, []int{0, 1, 1, 2, 1, 2, 1, 1, 2})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{6, 3, 3, 4, 3, 3, 4, 3}, []int{3, 3, 3, 4, 4, 3, 6, 3})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{6, 3, 3, -3, 3, 4, -2, 3}, []int{-2, 3, 3, -3, 3, 4, 6, 3})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{-7, 2, 3, 4, 5, 6, 7, 10, 5, 10, -7, 7}, []int{-7, 2, -7, 4, 3, 6, 5, 10, 5, 10, 7, 7})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{2, 2, 3, 123, 6, 7, 8, 2, 2, 7}, []int{2, 2, 2, 123, 3, 7, 6, 2, 8, 7})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{5, -2, -12, 4, 2, 23, 2, 3, -13, 11, 12, -10, 3, 2, 4, -10, 3}, []int{-13, -2, -12, 4, 2, 23, 2, 3, 3, 11, 3, -10, 4, 2, 5, -10, 12})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{-3, 1, 1, 1, -2, 2, 2, 1, 2, 2, 3, 1, 1}, []int{-3, 1, -2, 1, 1, 2, 1, 1, 2, 2, 2, 1, 3})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 4, 8, 7, 3, 7, 12, 2}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 3, 4, 5, 7, 8, 7, 12, 2})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{5, -2, -12, -3, 2, 3, 11, 12, 3, 5, 12}, []int{-12, -2, 2, -3, 3, 3, 5, 12, 11, 5, 12})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{1, 1, 1, 2, 10, 2, 2, 1, 1}, []int{1, 1, 1, 2, 1, 2, 2, 1, 10})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{-3, 2, 2, 3, 4, 6, 7, 122, 123, 8, 2, 8}, []int{-3, 2, 2, 3, 2, 6, 4, 122, 7, 8, 123, 8})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{5, 3, 7, 0, 2, -3, -10, 0, 123, 1, 0, -10, 1, -3, 1}, []int{-10, 3, 0, 0, 1, -3, 1, 0, 2, 1, 5, -10, 7, -3, 123})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{1, 3, 4, 6, 7, 8, -9, -4, 2}, []int{-9, 3, 1, 6, 2, 8, 4, -4, 7})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{-5, -7, 2, -13, 0, 2, 9, -4, -3, 2, 8, 7, 3, 7, 2, 2}, []int{-5, -7, -3, -13, 0, 2, 2, -4, 2, 2, 3, 7, 8, 7, 9, 2})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{1, -4, 6, 5, 7, 2, 2, 8, 6}, []int{1, -4, 2, 5, 6, 2, 6, 8, 7})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, -5, -10, -9, 3}, []int{-13, 2, -10, 3, -9, 2, -8, -3, -5, 3, -5, 0, -2, -10, 5, 3})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{-3, 2, 2, 3, 4, 6, 7, 122, 123, 8, 8, 2}, []int{-3, 2, 2, 3, 4, 6, 7, 122, 8, 8, 123, 2})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{3, -3, 1, 1, 2, 2, 2, 2, 1, 3, 11, 2}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3, 11, 2})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{1, 1, 1, -9, 1, 1, 2, 0, 2, 2, 2}, []int{1, 1, 1, -9, 1, 1, 2, 0, 2, 2, 2})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{3, -3, 1, 1, 1, 2, 2, 3, 3, 2, 2}, []int{1, -3, 1, 1, 2, 2, 2, 3, 3, 2, 3})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{2, 3, -4, 8, 7, 7, 8, 2, 2, 8}, []int{-4, 3, 2, 8, 2, 7, 7, 2, 8, 8})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{6, 3, 3, -3, 4, -2, 3}, []int{3, 3, 3, -3, 4, -2, 6})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{5, -13, 3, -5, 2, -3, -2, 3, -8, 0, 1, -10, -9}, []int{-9, -13, -8, -5, -2, -3, 1, 3, 2, 0, 3, -10, 5})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{5, -5, 2, -3, -9, 0, 123, 1, -10, 2, -3}, []int{-10, -5, -9, -3, -3, 0, 2, 1, 5, 2, 123})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{3, 3, 3, 3, 4, 7, 3, 2}, []int{3, 3, 3, 3, 3, 7, 4, 2})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{5, 3, -5, 2, -3, -2, 3, -9, 0, 123, 1, -10, -9, -10, 123}, []int{-9, 3, -5, 2, -3, -2, 0, -9, 1, 123, 3, -10, 5, -10, 123})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{2, 2, 2}, []int{2, 2, 2})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{11, -7, 2, 10, 2, 9, 5, -3, 10, 8, 3, 7}, []int{2, -7, 2, 10, 3, 9, 5, -3, 10, 8, 11, 7})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{1, -11, 3, -11, 5, 6, 7, 10, 3}, []int{1, -11, 3, -11, 3, 6, 5, 10, 7})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{3, -3, 1, 1, 1, 2, 2, 3, 2, 3, 2, -3, 3}, []int{1, -3, 1, 1, 2, 2, 2, 3, 2, 3, 3, -3, 3})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{-7, 3, 4, -11, 7, 10, 10, 7}, []int{-7, 3, 4, -11, 7, 10, 10, 7})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{5, 123, 3, 7, 0, 2, -3, -10, 0, 123, 1, 0, -10, 123}, []int{-10, 123, -3, 7, 0, 2, 0, -10, 1, 123, 3, 0, 5, 123})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{3, -7, 2, 10, 11, 0, 9, 5, 2, 8, 11, 7}, []int{2, -7, 2, 10, 3, 0, 9, 5, 11, 8, 11, 7})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{-7, 2, 3, 4, 5, 6, 7, 10, 5, 10, 6, -7}, []int{-7, 2, 3, 4, 5, 6, 5, 10, 6, 10, 7, -7})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
	check(t, 450, []int{6, 3, 23, 3, 3, 3, 3}, []int{3, 3, 3, 3, 6, 3, 23})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{3, 3, 3}, []int{3, 3, 3})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{2, 2, 3, 2, 2, 2}, []int{2, 2, 2, 2, 3, 2})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{2, 1, 1, 2, 2, 4, 5, 6, 7, 10, 2, 1}, []int{1, 1, 2, 2, 2, 4, 2, 6, 5, 10, 7, 1})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 454, []int{1, 3, 4, 6, 7, 8, 2, 6}, []int{1, 3, 2, 6, 4, 8, 7, 6})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{1, 2, 4, 3, 4, 5, 6, 12, 10, 4}, []int{1, 2, 4, 3, 4, 5, 6, 12, 10, 4})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{11, -7, 2, 10, 0, 5, -3, 2, 8, 3, 7}, []int{-3, -7, 0, 10, 2, 5, 7, 2, 8, 3, 11})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{6, 3, 23, 3, -12, 3, 3, 3}, []int{-12, 3, 3, 3, 6, 3, 23, 3})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{-5, -7, -6, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, 2, 8, 2}, []int{-6, -7, -5, 2, -3, 0, 7, 5, 8, 2, 8, 3, 9, 2, 10, 2})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{1, 1, 1, 1, 2, 0, 2, 2, 1, 1, 1, 2}, []int{1, 1, 1, 1, 1, 0, 1, 2, 2, 1, 2, 2})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{2, 4, 6, 7, 7, 8, 2, 2, 4}, []int{2, 4, 2, 7, 4, 8, 6, 2, 7})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{6, 3, 3, 6, 4, 3}, []int{3, 3, 4, 6, 6, 3})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{3, 1, 4, 1, 5, 9, 2, 6, 5, 3, 2}, []int{2, 1, 2, 1, 3, 9, 4, 6, 5, 3, 5})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{1, 1, 1, 1, 1, 1, -10, 1}, []int{-10, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{-13, 3, 4, 5, 6, 7}, []int{-13, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{-7, 2, 3, 4, 5, 7, 10, 5, 10, -7, 7}, []int{-7, 2, 3, 4, 5, 7, 7, 5, 10, -7, 10})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{-3, 1, 1, 1, 2, 2, 3, 2, 3, 2, -3, 3}, []int{-3, 1, -3, 1, 1, 2, 2, 2, 3, 2, 3, 3})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{11, -7, -5, 2, 10, 2, 9, 5, -3, 2, 8, 3, 7}, []int{-5, -7, -3, 2, 7, 2, 8, 5, 9, 2, 10, 3, 11})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{5, 3, 6, -5, 2, -3, 3, -9, 0, 123, 1, -10, 123}, []int{0, 3, 1, -5, 2, -3, 3, -9, 5, 123, 6, -10, 123})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{5, 3, 6, -5, 2, -3, -9, 0, 123, 1, -10, 3, 123, 123, -9}, []int{-10, 3, -9, -5, -9, -3, 2, 0, 5, 1, 6, 3, 123, 123, 123})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, -5, 1, -10, -9, 3, -2}, []int{-13, 2, -10, 3, -10, 2, -8, -3, -5, 3, -5, 0, -2, 1, 3, -9, 5, -2})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{2, 2, 123, 2, 122, -11}, []int{2, 2, 122, 2, 123, -11})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{4, -2, -12, 4, -5, 23, 122, 3, 11, 12, -10}, []int{-12, -2, -10, 4, -5, 23, 4, 3, 11, 12, 122})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{5, -13, 3, -5, 2, -3, -2, 3, -8, 0, 1, -10, -9, -10}, []int{-9, -13, -8, -5, -2, -3, 1, 3, 2, 0, 3, -10, 5, -10})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{5, 3, -5, -4, 2, -3, 3, -9, 0, 123, 1, 123, 3}, []int{-5, 3, 0, -4, 1, -3, 2, -9, 3, 123, 3, 123, 5})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{2, 2, 3, 123, 6, 7, 8, 2, 2, 7, 2}, []int{2, 2, 2, 123, 2, 7, 3, 2, 6, 7, 8})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{1, 2, 3, 4, 5, 6, 7, 8, 5}, []int{1, 2, 3, 4, 5, 6, 5, 8, 7})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{-7, 2, 3, 4, 6, 7, 10, 10, 7, 4}, []int{-7, 2, 3, 4, 6, 7, 7, 10, 10, 4})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{1, 1, 1, 1, 1, 2, -11, 23, 1, 1}, []int{-11, 1, 1, 1, 1, 2, 1, 23, 1, 1})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{11, -3, 1, 1, 1, 2, 2, 2, 3, 3, 2, 3}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3, 11, 3})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 1, 3, 2, 2}, []int{1, -3, 1, 1, 2, 2, 2, 2, 2, 1, 3, 2, 3})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{-5, -7, -6, 2, 10, 0, 9, 5, -3, 2, 8, 7, 2, 8, 2}, []int{-6, -7, -5, 2, -3, 0, 2, 5, 2, 2, 8, 7, 9, 8, 10})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{4, -2, -12, -9, 23, 2, 3, 11, 13, -10, 4, -13, -12, 4}, []int{-12, -2, -12, -9, 3, 2, 4, 11, 4, -10, 13, -13, 23, 4})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{3, 1, 4, 1, 5, 9, 2, 1, 6, 5, 3, 3, 6}, []int{2, 1, 3, 1, 3, 9, 4, 1, 5, 5, 6, 3, 6})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{5, -13, 4, 3, -4, 2, -10, -3, -2, 3, -8, 0, 1, -10, -9, -8}, []int{-10, -13, -9, 3, -8, 2, -4, -3, -2, 3, 1, 0, 4, -10, 5, -8})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{-5, -7, -2, 10, 11, 0, 8, 9, 5, 2, 8, 4, 7}, []int{-5, -7, -2, 10, 5, 0, 7, 9, 8, 2, 8, 4, 11})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{-3, 2, 2, 4, 6, 7, 123, 7, 8, 2}, []int{-3, 2, 2, 4, 6, 7, 8, 7, 123, 2})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{-5, -7, 2, -5, 2, 9, -4, -3, 2, 8, 7, 3, 7, 3, -7, 2, -4}, []int{-7, -7, -5, -5, -4, 9, -4, -3, 2, 8, 2, 3, 2, 3, 7, 2, 7})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{11, -7, 2, 10, 0, 5, -3, 2, 8, 3, 7, 5}, []int{-3, -7, 0, 10, 2, 5, 7, 2, 8, 3, 11, 5})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{-7, 2, 3, 4, 6, 7, 10, 5, 7, 4}, []int{-7, 2, 3, 4, 6, 7, 7, 5, 10, 4})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{2, 8, 10, 8}, []int{2, 8, 10, 8})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{122, -3, 4, 3, 3, 3, -4, 3, 3}, []int{-4, -3, 3, 3, 3, 3, 4, 3, 122})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{122, -3, 4, 3, 3, -4, 3, 3}, []int{3, -3, 3, 3, 4, -4, 122, 3})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{5, 3, 6, -11, -5, 2, -3, -9, 0, 123, 1, -10, 3, 123, -9}, []int{-9, 3, -5, -11, -3, 2, 0, -9, 1, 123, 3, -10, 5, 123, 6})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{6, 3, 24, 3, 3, 3}, []int{3, 3, 6, 3, 24, 3})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{-7, 2, 3, 4, 6, 7, 10, 5, 10, 7, 7}, []int{-7, 2, 3, 4, 6, 7, 7, 5, 10, 7, 10})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{6, 1, 2, 4, 3, 4, 5, 6, 7, 10, 4, 4}, []int{2, 1, 3, 4, 4, 4, 5, 6, 6, 10, 7, 4})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{1, 2, 3, -12, 5, 6, 3, 7, 10}, []int{1, 2, 3, -12, 3, 6, 5, 7, 10})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{1, -12, 1, 2, 3, -11, 5, 6, 7, 10, 5}, []int{1, -12, 1, 2, 3, -11, 5, 6, 5, 10, 7})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{2, 2, 3, 4, 7, 13, 123, 8, 2}, []int{2, 2, 2, 4, 3, 13, 7, 8, 123})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
	check(t, 500, []int{2, 1, 2, 6, 1, 2, 3, 4, 5, 6, 7, 2, 1, 4, 2}, []int{1, 1, 1, 6, 2, 2, 2, 4, 2, 6, 3, 2, 5, 4, 7})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{4, -2, -12, -9, 23, 2, 3, 11, 13, -10, 13, 4, -13, -12, 4}, []int{-13, -2, -12, -9, 3, 2, 4, 11, 4, -10, 13, 4, 13, -12, 23})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{2, 3, 2, 2, 2}, []int{2, 3, 2, 2, 2})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{5, 0, 5, 0, 5, -12, 0, -5, 3, -5, 1}, []int{0, 0, 1, 0, 3, -12, 5, -5, 5, -5, 5})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 504, []int{5, 3, -5, -4, 2, -3, 3, -9, 0, 23, 1, -10, 123, 5, -10}, []int{-10, 3, -5, -4, 0, -3, 1, -9, 2, 23, 3, -10, 5, 5, 123})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{-5, -7, 2, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 12, 2, 11, 9, 8}, []int{-5, -7, 2, -5, 2, 9, 2, -3, 2, 8, 5, 3, 7, 12, 7, 11, 9, 8})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{3, -3, 1, 1, 1, 2, 2, 2, 2, 3, 3, 2, 3, 3}, []int{1, -3, 1, 1, 2, 2, 2, 2, 3, 3, 3, 2, 3, 3})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []int{4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2, 8, 2, 2, 2}, []int{-3, 2, 2, 0, 2, 5, 2, 2, 2, 3, 4, 2, 7, 8, 8, 2, 9})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{5, 0, 6, 0, 5, -12, -5, 3, -5, -5}, []int{-5, 0, -5, 0, 5, -12, 5, 3, 6, -5})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{3, 10, 3, 3}, []int{3, 10, 3, 3})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{2, 3, -8, 3, 3, -5, 3}, []int{-8, 3, 2, 3, 3, -5, 3})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{2, 3, -4, 8, 7, 8, 2, 2, 8}, []int{-4, 3, 2, 8, 2, 8, 7, 2, 8})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{1, 3, 4, 7, 2}, []int{1, 3, 2, 7, 4})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{-5, -7, 2, 10, 9, -3, 2, 8, -6, 7, 2, 8, 2}, []int{-6, -7, -5, 10, 2, -3, 2, 8, 2, 7, 2, 8, 9})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{1, 2, 3, 0, 4, 5, 7, 8, 2, 2}, []int{1, 2, 2, 0, 3, 5, 4, 8, 7, 2})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{-7, 2, 3, 5, 7, 10, 5, 10, -7, 7, 2}, []int{-7, 2, -7, 5, 2, 10, 3, 10, 5, 7, 7})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{3, -3, 1, 1, 1, 2, 2, 2, -2, 2, 3, 2, -3, 1}, []int{-3, -3, -2, 1, 1, 2, 1, 2, 2, 2, 3, 2, 3, 1})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{-3, 1, 1, 1, 2, 2, 1, 2, 2, -2, 1, 1, 1, 1}, []int{-3, 1, 1, 1, 1, 2, 1, 2, 1, -2, 2, 1, 2, 1})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{1, 3, 4, 6, 7, 8, -9, -4, -4, 2}, []int{-9, 3, -4, 6, 1, 8, 4, -4, 7, 2})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{-7, -6, 2, 10, 0, 9, 8, 5, -3, 2, 8, 3, 7, 2, 8, 11, 2, 7}, []int{-7, -6, -3, 10, 0, 9, 2, 5, 2, 2, 7, 3, 8, 2, 8, 11, 8, 7})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{3, -3, 4, 3, -13, 3, 3, 4}, []int{-13, -3, 3, 3, 3, 3, 4, 4})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{2, 2}, []int{2, 2})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, -7, -5, 1, -10, -9, 3}, []int{-13, 2, -10, 3, -9, 2, -8, -3, -7, 3, -5, 0, -2, -5, 1, -10, 5, 3})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{1, 2, 4, 6, 7, 7, 8, 2}, []int{1, 2, 4, 6, 7, 7, 8, 2})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{2, 3, 3, 123, 6, 7, 2, 2, 7, 2}, []int{2, 3, 2, 123, 3, 7, 6, 2, 7, 2})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{1, 1, 1, 1, 2, 0, 2, 2, 2, 1, 1, 2, 2}, []int{1, 1, 1, 1, 1, 0, 2, 2, 2, 1, 2, 2, 2})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{5, 2, -13, 3, -5, 2, -10, -3, -2, -2, 3, 2, -8, 0, -10, -9, -10, 3}, []int{-13, 2, -10, 3, -10, 2, -10, -3, -8, -2, -5, 2, -2, 0, 3, -9, 5, 3})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{2, 3, 4, 5, 6, 7, 10, 5, 10}, []int{2, 3, 4, 5, 6, 7, 10, 5, 10})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{1, 2, 3, 4, 6, 7, 7, 8, 10, 2}, []int{1, 2, 3, 4, 6, 7, 7, 8, 10, 2})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{3, -3, 1, 1, 1, 2, 2, 3, 2, 3, 2, -3, 3, 2, 3}, []int{1, -3, 1, 1, 2, 2, 2, 3, 2, 3, 3, -3, 3, 2, 3})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{1, 3, -8, -7, 7, 2, 2}, []int{-8, 3, 1, -7, 2, 2, 7})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{1, 1, 1, 1, 1, 0, 2, 2, 2}, []int{1, 1, 1, 1, 1, 0, 2, 2, 2})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{-13, 3, 4, 5, 6, 7, 6}, []int{-13, 3, 4, 5, 6, 7, 6})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{2, 8, 2, 2, 3, 2}, []int{2, 8, 2, 2, 3, 2})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{-5, 8, -5, 2, 9, 5, -3, 2, 8, 7, 3, 7, 2}, []int{-5, 8, -5, 2, -3, 5, 2, 2, 3, 7, 8, 7, 9})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{1, -12, 1, 2, 3, -11, 5, 5, 6, 7, 10, 5, 1}, []int{1, -12, 1, 2, 1, -11, 3, 5, 5, 7, 6, 5, 10})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{4, -2, -12, -9, 23, 3, 11, 13, -10, 13, 4, 122, -12, 4}, []int{-12, -2, -12, -9, -10, 3, 4, 13, 4, 13, 11, 122, 23, 4})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{-7, 2, -8, 3, 5, 7, 10, 5, 10, -7, 7, 2}, []int{-8, 2, -7, 3, 5, 7, 7, 5, 10, -7, 10, 2})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{1, 2, 1, 1, 2, 2, 2, 2}, []int{1, 2, 1, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{-7, 3, 4, -11, 10, 10, 7}, []int{-7, 3, 4, -11, 7, 10, 10})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{3, 1, -3, 1, 1, 1, 2, 2, 2, 2, 3, 3, 2, 3, 3, 1}, []int{-3, 1, 1, 1, 2, 1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 1})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{2, 8, 2, 2, 4, 2}, []int{2, 8, 2, 2, 4, 2})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{3, 2, -3, 1, 1, 1, 2, 2, 2, 2, 3, 2}, []int{-3, 2, 1, 1, 2, 1, 2, 2, 3, 2, 3, 2})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{5, -5, 2, -3, -2, 1, -7, 1, -9}, []int{-9, -5, -7, -3, -2, 1, 2, 1, 5})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{5, 0, 5, 0, 5, -1, 5, 0}, []int{5, 0, 5, 0, 5, -1, 5, 0})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{1, 3, 4, -8, 2, 2, -8}, []int{-8, 3, 1, -8, 2, 2, 4})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{5, 5, 0, 5, -1, 5, 0}, []int{-1, 5, 0, 5, 0, 5, 5})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{3, 2, -3, 1, 1, 6, 1, 2, 2, 2, 3, 2}, []int{-3, 2, 1, 1, 1, 6, 2, 2, 3, 2, 3, 2})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{4, -2, -12, 4, -5, 23, 2, 3, -4, 11, 12, -10}, []int{-12, -2, -5, 4, -4, 23, 2, 3, 4, 11, 12, -10})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{2, 3, 4, 5, 7, 7, 10, 2, 7}, []int{2, 3, 4, 5, 7, 7, 7, 2, 10})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
	check(t, 550, []int{1, 1, 1, 2, 2, 2, 2, 1}, []int{1, 1, 1, 2, 2, 2, 2, 1})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{3, 2, 3, 3, 3, 3, 3}, []int{3, 2, 3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{-3, 2, 2, 3, 4, 7, 7, 123, 2, 3}, []int{-3, 2, 2, 3, 2, 7, 4, 123, 7, 3})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{5, -2, -10, 4, 4, 12, 23, 3, 11, 12, -10, 4, 4}, []int{-10, -2, -10, 4, 4, 12, 4, 3, 5, 12, 11, 4, 23})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 554, []int{-6, 5, -13, 3, -5, 2, -10, -3, -2, 3, -8, 0, 1, -10, -9, -8}, []int{-13, 5, -10, 3, -9, 2, -8, -3, -6, 3, -5, 0, -2, -10, 1, -8})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{-7, 3, 4, 3, 5, 7, 7, 10, 2, 4, 4, 3}, []int{-7, 3, 2, 3, 4, 7, 4, 10, 5, 4, 7, 3})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{-4, -5, 4, 2, 2, 0, 9, 5, -3, 2, 8, 3, 7, 2, 2, 8}, []int{-4, -5, -3, 2, 2, 0, 2, 5, 4, 2, 7, 3, 8, 2, 9, 8})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{1, 1, 1, 1, 0, 2, 10}, []int{0, 1, 1, 1, 1, 2, 10})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{2, 3, 3, 123, 6, 6, 7, 2, 2, 7, 2}, []int{2, 3, 2, 123, 2, 6, 3, 2, 6, 7, 7})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{6, 3, 5, 1, 1, 5, 9, 2, 6, 4, 5, 3, 6}, []int{1, 3, 5, 1, 5, 5, 6, 2, 6, 4, 6, 3, 9})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{5, 3, -5, 2, -3, -2, 3, -9, 0, 123, 1, -10}, []int{-5, 3, -3, 2, 0, -2, 1, -9, 3, 123, 5, -10})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{1, 2, 3, 4, 6, 7, 7, 8, 2, 2}, []int{1, 2, 2, 4, 3, 7, 6, 8, 7, 2})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{11, -7, 2, 10, 2, 9, 5, -3, 2, 8, 3, 7, 10, -7}, []int{2, -7, 2, 10, 2, 9, 3, -3, 5, 8, 10, 7, 11, -7})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{1, 12, 3, 4, 6, 7, 7, 8, 10, 2, 2}, []int{1, 12, 2, 4, 3, 7, 6, 8, 7, 2, 10})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{-10, 3, 7, 0, 2, -3, -10, -9, 0, 123, 1, 0, -10, 123}, []int{-10, 3, -10, 0, -10, -3, 0, -9, 1, 123, 2, 0, 7, 123})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{2, 1, 1, 2, 2, 4, 5, 6, 7, 10, -8, 1}, []int{-8, 1, 1, 2, 2, 4, 2, 6, 5, 10, 7, 1})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{1, 3, 4, 6, 8, 2}, []int{1, 3, 4, 6, 8, 2})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{-7, 2, 3, 4, 7, 10, 5, 10, 10, -7, 10}, []int{-7, 2, 3, 4, 5, 10, 7, 10, 10, -7, 10})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{1, 1, 1, 0, 2, -12, 10}, []int{1, 1, 1, 0, 2, -12, 10})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{6, 3, 6, 1, 4, 1, 10, 9, 2, 6, 2, 5, 3, 6}, []int{2, 3, 2, 1, 3, 1, 4, 9, 6, 6, 6, 5, 10, 6})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{2, 2, 2, 123, 2, 123, 2}, []int{2, 2, 2, 123, 2, 123, 2})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{11, 1, 2, 10, 0, 5, -3, 2, 8, 3, 7}, []int{-3, 1, 0, 10, 2, 5, 7, 2, 8, 3, 11})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{-5, -7, 2, 10, 0, 5, 123, -3, 2, 8, 3, 7, 0}, []int{-5, -7, 0, 10, 0, 5, 2, -3, 2, 8, 3, 7, 123})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{1, 1, 1, 1, 2, 0, 2, 2, 2, 1, 1, 2, 2, 2}, []int{1, 1, 1, 1, 1, 0, 2, 2, 2, 1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{-13, 3, 4, 5, -14, 6, 6, 7, 3}, []int{-14, 3, -13, 5, 3, 6, 4, 7, 6})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{5, 2, -13, 3, -5, 2, -10, -2, 3, 2, -8, 0, -10, -9}, []int{-13, 2, -10, 3, -10, 2, -8, -2, -5, 2, 3, 0, 5, -9})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{1, 2, 3, 4, 6, 7, 8, 10, 2}, []int{1, 2, 2, 4, 3, 7, 6, 10, 8})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{-3, 1, 1, 1, 2, 2, 1, 2, 2, 13, 1, 1, 1}, []int{-3, 1, 1, 1, 1, 2, 1, 2, 1, 13, 2, 1, 2})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{122, 4, 3, 2, -4, -11, 3, 3}, []int{-4, 4, 3, 2, 3, -11, 122, 3})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{1, 1, 2, 1, 1, 2, 2, 2, 2, 1, 1}, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 2})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{-14, 3, 4, 3, 3}, []int{-14, 3, 3, 3, 4})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{1, 2, -4, 6, 2, 8}, []int{-4, 2, 1, 6, 2, 8})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{8, -5, -7, -2, 10, 11, 0, 8, 9, 5, 2, 8, 4, 7, 0}, []int{-7, -5, 0, -2, 0, 11, 2, 8, 4, 5, 8, 8, 9, 7, 10})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{2, 3, 2, 2, 8, 2, 2}, []int{2, 3, 2, 2, 2, 2, 8})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{1, 3, -4, 6, 7, 8, 2, 7}, []int{-4, 3, 1, 6, 2, 8, 7, 7})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{6, 3, 3, -3, 4, -2, 3, 3}, []int{3, 3, 3, -3, 4, -2, 6, 3})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{-3, 2, 2, 3, 4, 6, 7, 122, 123, 8, 8, 2, 7, 4, 8}, []int{-3, 2, 2, 3, 4, 6, 7, 122, 7, 8, 8, 2, 8, 4, 123})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{1, 2, 1, 8, 2}, []int{1, 2, 1, 8, 2})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{1, 2, 8}, []int{1, 2, 8})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []int{-5, -7, -6, 2, 10, 0, 9, 5, -3, 2, 11, 7, 2, 8, 2}, []int{-6, -7, -5, 2, -3, 0, 2, 5, 2, 2, 9, 7, 10, 8, 11})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{1, 2, 3, 4, 5, 6, 7, 7, 1}, []int{1, 2, 1, 4, 3, 6, 5, 7, 7})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []int{5, -14, 3, 6, -5, -6, -3, 3, -9, 0, 123, 1, -10, 123}, []int{-10, -14, -9, 6, -5, -6, -3, 3, 3, 0, 5, 1, 123, 123})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{1, 1, 1, 1, 1, -5, -10, 1, 1, 1}, []int{-10, 1, 1, 1, 1, -5, 1, 1, 1, 1})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{5, -2, -12, 4, 4, 123, 23, 3, 11, 12, 4, 4}, []int{-12, -2, 4, 4, 4, 123, 5, 3, 11, 12, 23, 4})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{1, -10, 1, 2, 2, 2, 2, 1}, []int{1, -10, 1, 2, 2, 2, 2, 1})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{2, 2, 3, 4, 6, 7, 7, 8, 2, 2, 7, 6, 2}, []int{2, 2, 2, 4, 2, 7, 3, 8, 6, 2, 7, 6, 7})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{2, 2, 0, 9, 5, 2, 8, 3, 7, 2, 2, 8, 2}, []int{0, 2, 2, 9, 2, 2, 2, 3, 5, 2, 7, 8, 8})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{2, 4, 6, 0, 7, 10, 5, 10, 7, 2, 8, 10}, []int{2, 4, 5, 0, 6, 10, 7, 10, 7, 2, 8, 10})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{6, 3, 3, 6, 4, 3, 3}, []int{3, 3, 3, 6, 4, 3, 6})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{2, 2, 3, 4, 11, 6, 7, 7, 8, 2, 2, 7, 6}, []int{2, 2, 2, 4, 3, 6, 6, 7, 7, 2, 8, 7, 11})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
	check(t, 600, []int{5, 3, 6, -5, 2, -3, 3, 0, 123, 1, -10, 5}, []int{-10, 3, 2, -5, 3, -3, 5, 0, 6, 1, 123, 5})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{1, 1, 3, 4, 6, 7, 8, -9, -4, -4, 6, 2}, []int{-4, 1, 1, 4, 3, 7, 6, -9, 6, -4, 8, 2})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{-3, 1, 1, 1, -5, 2, 1, 2, 2, 3, 1, 2}, []int{-5, 1, -3, 1, 1, 2, 1, 2, 1, 3, 2, 2})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{12, 8, 10, 3}, []int{10, 8, 12, 3})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 604, []int{3, -3, 1, 1, 1, -10, 2, 3, 3, 2, 2}, []int{1, -3, 1, 1, 2, -10, 2, 3, 3, 2, 3})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{2, 2, 2, 8, 2, 2}, []int{2, 2, 2, 8, 2, 2})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{1, 9, 1, 1, 2, 1, 1, -5, 1, 1, 1, 1}, []int{1, 9, 1, 1, 1, 1, 1, -5, 1, 1, 2, 1})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{3, 3, 6, 4}, []int{3, 3, 6, 4})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{-14, 3, 4, 2, 3, 3, 3}, []int{-14, 3, 3, 2, 3, 3, 4})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{122, -5, 4, 3, 3, 3, 3, -4, 3, 3}, []int{3, -5, 3, 3, 3, 3, 4, -4, 122, 3})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{5, -2, -12, 23, 2, 3, 11, 12, -10, 3, 3}, []int{-12, -2, -10, 23, 2, 3, 3, 12, 5, 3, 11})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{1, 1, 10, 1, 4, 0, 2, -12, 10, 4}, []int{1, 1, 2, 1, 4, 0, 10, -12, 10, 4})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{3, 11, 2, -3, -3, 3, -9, 123, 1, -10}, []int{-9, 11, -3, -3, 1, 3, 2, 123, 3, -10})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{5, 6, 5, 4}, []int{5, 6, 5, 4})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{1}, []int{1})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []int{5, 5, 5, 5, 5, 5}, []int{5, 5, 5, 5, 5, 5})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []int{1, 3, 5, 7, 9}, []int{1, 3, 5, 7, 9})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{2, 4, 6, 8}, []int{2, 4, 6, 8})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{2, 2, 2, 1, 1, 1}, []int{1, 2, 2, 1, 2, 1})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{1, 1, 1, 1, 0, 1, 1, 1, 1}, []int{0, 1, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{2, 2, 2, 3, 2}, []int{2, 2, 2, 3, 2})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{1, 2, 3, 5, 6, 7, 8}, []int{1, 2, 3, 5, 6, 7, 8})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{5, 3, -5, -3, 3, -9, 0, 123, -2, -10}, []int{-5, 3, -2, -3, 0, -9, 3, 123, 5, -10})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{5, 3, -5, 3, -9, 0, 123, -2, -10}, []int{-10, 3, -9, 3, -5, 0, 5, -2, 123})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{5, 0, 5, 5, 0, 5, 0}, []int{0, 0, 0, 5, 5, 5, 5})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{1, 2, 3, 4, 6, 7, 8}, []int{1, 2, 3, 4, 6, 7, 8})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{2, 2, -5, 2, 2}, []int{-5, 2, 2, 2, 2})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{2, 1, 1, 1, 1, 1, 1, 1, 1}, []int{1, 1, 1, 1, 1, 1, 1, 1, 2})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{5, -2, -12, 4, 23, 2, 3, 11, 12, -9}, []int{-12, -2, 3, 4, 5, 2, 12, 11, 23, -9})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{5, 0, 5, 5, 0, 5, 0, 5}, []int{0, 0, 0, 5, 5, 5, 5, 5})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{5, 0, 5, 5, 0, 5, 0, 5, 0}, []int{0, 0, 0, 5, 0, 5, 5, 5, 5})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{5, 3, 10, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10}, []int{0, 3, 1, -5, 2, -3, 3, -9, 5, 123, 10, -10, 10})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{3, 1, 4, 1, 5, 9, 6, 5, 4}, []int{3, 1, 4, 1, 4, 9, 5, 5, 6})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{5, 3, 10, -5, 2, -3, 3, -9, 0, 123, 1, 10}, []int{0, 3, 1, -5, 2, -3, 3, -9, 5, 123, 10, 10})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{1, 1, 1, 2, 1, 0, 1, 1, 1, 1}, []int{1, 1, 1, 2, 1, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{5, 3, -5, -3, 3, -2, -9, 0, 123, -2, -10}, []int{-10, 3, -9, -3, -5, -2, 3, 0, 5, -2, 123})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{5, 0, 5, 5, 0, 5, 0, 5, 0, -2, 5}, []int{0, 0, 0, 5, 0, 5, 5, 5, 5, -2, 5})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{5, 3, -5, -3, 3, -2, -9, 0, 123, -2}, []int{-9, 3, -5, -3, 3, -2, 5, 0, 123, -2})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{1, 6, 23, 1, 1, 7, 1, 1}, []int{1, 6, 1, 1, 1, 7, 23, 1})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{1, 6, 23, 1, 1, 7, 1, 2, 1}, []int{1, 6, 1, 1, 1, 7, 1, 2, 23})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{5, 3, -5, 2, -2, 3, -9, 0, 123, 1, -10, 1}, []int{-10, 3, -9, 2, -5, 3, -2, 0, 5, 1, 123, 1})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{1, 2, 3, 2, 3, 6, 7, 8, 2}, []int{1, 2, 2, 2, 3, 6, 3, 8, 7})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{5, 0, 5, 0, 5, 0, 5, 0, -2, 5}, []int{-2, 0, 5, 0, 5, 0, 5, 0, 5, 5})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{5, 0, 5, -1, 5, 0, 5, 0}, []int{5, 0, 5, -1, 5, 0, 5, 0})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{1, 2, 4, 5, 5, 6, 7, 8}, []int{1, 2, 4, 5, 5, 6, 7, 8})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{1, 1, 1, 1, 2, 2, 2, 2, 2}, []int{1, 1, 1, 1, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{5, 3, 10, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5}, []int{0, 3, 1, -5, 2, -3, 3, -9, 5, 123, 10, -10, 10, -5})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{1, 2, 2, 3, 2}, []int{1, 2, 2, 3, 2})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{1, 1, 1, 2, -12, 0, 1, 1, 1, 1}, []int{-12, 1, 1, 2, 1, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{1, 1, 1, 1, 0, 0, 1, 1, 1, 1}, []int{0, 1, 1, 1, 1, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
	check(t, 650, []int{5, 3, -5, 23, -3, 3, -9, 0, 123, 1, -10}, []int{-10, 3, -9, 23, -5, 3, -3, 0, 5, 1, 123})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{5, 3, 10, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5, 0}, []int{0, 3, 0, -5, 1, -3, 2, -9, 3, 123, 5, -10, 10, -5, 10})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{1, 2, 4, 5, 5, 6, 8}, []int{1, 2, 4, 5, 5, 6, 8})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{1, 1, 1, 2, 1, 0, 0, -12, 1, 1, 1, 1}, []int{0, 1, 1, 2, 1, 0, 1, -12, 1, 1, 1, 1})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 654, []int{5, 10, -6, 2, -3, 3, -9, 0, 1, -10, 10}, []int{-9, 10, -6, 2, -3, 3, 1, 0, 5, -10, 10})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{5, 10, -6, 2, -3, 3, -9, 0, 1, -10, 10, 2}, []int{-9, 10, -6, 2, -3, 3, 1, 0, 5, -10, 10, 2})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{-5, -7, 2, 10, 0, 9, 5, -5, 2, 8, 3, 7, 9}, []int{-5, -7, 0, 10, 2, 9, 2, -5, 3, 8, 5, 7, 9})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{5, 3, 4, 3, 3}, []int{3, 3, 4, 3, 5})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{1, 2, 2, 3, 2, 1}, []int{1, 2, 2, 3, 2, 1})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{3, 1, 4, 1, 5, 9, 2, 6, 5}, []int{2, 1, 3, 1, 4, 9, 5, 6, 5})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{5, 0, 5, 5, 0, 5, 0, 5, 5, 0}, []int{0, 0, 0, 5, 5, 5, 5, 5, 5, 0})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{5, 0, 5, -1, 5, 0, 5, 0, 0}, []int{0, 0, 5, -1, 5, 0, 5, 0, 5})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{1, 2, 3, 2, 3, 6, 2, 7, 8, 2}, []int{1, 2, 2, 2, 3, 6, 3, 7, 8, 2})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{6, 5, 0, 5, 5, 0, 5, -1, 5, 5, 0, 5}, []int{0, 5, 0, 5, 5, 0, 5, -1, 5, 5, 6, 5})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{-2, 2, 4, 5, 5, 6, 7, 8, -2}, []int{-2, 2, -2, 5, 4, 6, 5, 8, 7})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{5, 0, 5, 5, 0, 6, 5, -1, 5, 5, 0, 5}, []int{0, 0, 0, 5, 5, 6, 5, -1, 5, 5, 5, 5})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{3, 1, 4, 1, 5, 9, 6, 4, 4}, []int{3, 1, 4, 1, 4, 9, 5, 4, 6})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{5, -3, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5}, []int{0, -3, 1, -5, 2, -3, 3, -9, 3, 123, 5, -10, 10, -5})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{5, -3, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5, 1}, []int{0, -3, 1, -5, 1, -3, 2, -9, 3, 123, 3, -10, 5, -5, 10})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{5, 0, 5, 5, 0, 5, 0, 5, 5, 0, 5, 5}, []int{0, 0, 0, 5, 5, 5, 5, 5, 5, 0, 5, 5})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []int{5, 4, 4, 5, 0, 5, 0, 5}, []int{0, 4, 0, 5, 4, 5, 5, 5})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{-10, 2, 2, 2, 2}, []int{-10, 2, 2, 2, 2})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{5, 0, 5, 5, 0, 5, 0, 5, 5, 0, 5}, []int{0, 0, 0, 5, 5, 5, 5, 5, 5, 0, 5})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{5, 0, 5, 5, 0, 5, 0, 5, 5, 0, 5, 0}, []int{0, 0, 0, 5, 5, 5, 5, 5, 5, 0, 5, 0})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{5, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 3}, []int{-10, 3, -9, 2, -5, 3, -3, 0, 5, 1, 123, 3})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{3, 4, 3}, []int{3, 4, 3})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{-2, -5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7}, []int{-7, -5, -3, 2, -2, 0, 7, 5, 8, 2, 9, 3, 10})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{0, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, -5}, []int{-10, 3, -9, 2, -5, 3, -3, 0, 0, 1, 123, -5})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{1, 2, 4, 5, 5, 4, 6, 8}, []int{1, 2, 4, 5, 5, 4, 6, 8})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{2, 3, 2, 9, 3, 6, 7, 8, 2}, []int{2, 3, 2, 9, 2, 6, 3, 8, 7})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{2, 3, 2, 9, 3, 6, 7, 8, 9, 2, 2, 3}, []int{2, 3, 2, 9, 2, 6, 3, 8, 7, 2, 9, 3})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{5, -6, 2, -3, 3, -9, 0, 1, -10, 10, 2}, []int{-10, -6, 0, -3, 2, -9, 2, 1, 3, 10, 5})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{1, 1, 1, 2, -12, 0, 1, 1, 1, -5}, []int{-12, 1, 1, 2, 1, 0, 1, 1, 1, -5})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{5, -6, 2, -7, -3, 3, -9, 0, 1, -10, 10, 2, 1}, []int{-9, -6, -3, -7, 1, 3, 1, 0, 2, -10, 5, 2, 10})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{1, 2, 2, 2, 2}, []int{1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, 2, -3}, []int{-5, -7, 0, 10, 2, 9, 2, -3, 2, 8, 3, 7, 5, -3})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{5, 0, 5, 5, 0, 5, 4, 0, 0, 5, 0, 5}, []int{0, 0, 0, 5, 0, 5, 4, 0, 5, 5, 5, 5})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{5, 0, 5, 5, 5, 0, 5, 0}, []int{5, 0, 5, 5, 5, 0, 5, 0})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{2, 1, 1, 1, 2, 1, 0, 1, 1, 1, 1}, []int{0, 1, 1, 1, 1, 1, 1, 1, 2, 1, 2})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{2, 2, -5, 6, 2, 2}, []int{-5, 2, 2, 6, 2, 2})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{1, 2, 4, 5, 2, 6, 7, 8}, []int{1, 2, 2, 5, 4, 6, 7, 8})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{5, 0, 5, -1, 5, 0, 9, 0, 0}, []int{0, 0, 5, -1, 5, 0, 5, 0, 9})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{1, 2, 1, 1, 1, 0, 0, -10, 1, 1, 1, 1, 1}, []int{0, 2, 1, 1, 1, 0, 1, -10, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{1, 2, 2, -11, 2, 1}, []int{1, 2, 2, -11, 2, 1})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{1, 1, 23, 1, 0, 8, 1, 1, 1}, []int{0, 1, 1, 1, 1, 8, 1, 1, 23})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{5, 10, -6, 2, 2, -3, 3, -9, 0, 1, -10, 10, 3, 2}, []int{-10, 10, -6, 2, 0, -3, 2, -9, 3, 1, 3, 10, 5, 2})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{2, 3, 2, 9, 6, 7, 8, 2}, []int{2, 3, 2, 9, 6, 7, 8, 2})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{1, 2, 123, 5, 5, 4, 6, 8}, []int{1, 2, 5, 5, 6, 4, 123, 8})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{2, 3, 1, 2, 9, 6, 7, 6, 8, 2, 9}, []int{1, 3, 2, 2, 7, 6, 8, 6, 9, 2, 9})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{1, 2, 2, 3, 2, 6}, []int{1, 2, 2, 3, 2, 6})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
	check(t, 700, []int{5, 3, -5, 23, -3, 3, -9, 0, 123, -1, -10}, []int{-10, 3, -9, 23, -5, 3, -3, 0, 5, -1, 123})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []int{1, 1, 1, 1, 0, 1, 1, 1}, []int{0, 1, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{2, 1, 1, 1, 2, 1, 0, -3, 1, 1, 1}, []int{0, 1, 1, 1, 1, 1, 1, -3, 2, 1, 2})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{1, 1, 23, 1, 0, 8, 1, 1, 1, 1}, []int{0, 1, 1, 1, 1, 8, 1, 1, 23, 1})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 704, []int{5, 0, 5, 0, 5, 0, 8, 0}, []int{5, 0, 5, 0, 5, 0, 8, 0})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{1, 2, 4, 5, 5, 6, 8, 1}, []int{1, 2, 4, 5, 5, 6, 8, 1})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{1, 1, 1, 1, 0, 0, 2, 1, 1, 1, 1, 1}, []int{0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 2, 1})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{1, 1, 1, 0, 0, 12, 1, 1, 1, 1, 1}, []int{0, 1, 1, 0, 1, 12, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{1, 1, 2, 3, 2, 6}, []int{1, 1, 2, 3, 2, 6})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{5, 3, 10, -5, 2, -3, -9, 0, 123, 1, -10, 10}, []int{-10, 3, -9, -5, 2, -3, 5, 0, 10, 1, 123, 10})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{1, 2, 5, 5, 4, 6, 8}, []int{1, 2, 4, 5, 5, 6, 8})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{2, 11, -5, 6, 2, 2, 2}, []int{-5, 11, 2, 6, 2, 2, 2})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{1, 1, 1, 2, 1, 0, 0, -12, 1, 1, 1}, []int{0, 1, 1, 2, 1, 0, 1, -12, 1, 1, 1})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{1, 2, 2, -11, 2, 0}, []int{1, 2, 2, -11, 2, 0})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{5, -2, -12, 4, 23, 2, 3, 11, 12, -9, 3, 3}, []int{-12, -2, 3, 4, 3, 2, 5, 11, 12, -9, 23, 3})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{1, 2, 123, 5, 5, 4, 6, 8, 123, 5}, []int{1, 2, 5, 5, 6, 4, 123, 8, 123, 5})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{5, 3, 10, -5, 2, -3, 3, -9, -6, 123, 1, 10}, []int{-6, 3, 1, -5, 2, -3, 3, -9, 5, 123, 10, 10})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{6, 3, -5, -3, 3, -2, -9, 0, 123, -2}, []int{-9, 3, -5, -3, 3, -2, 6, 0, 123, -2})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 10, 3, 7, 2, -3}, []int{-5, -7, -3, 10, 0, 9, 2, -3, 2, 8, 5, 3, 7, 2, 10})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{5, 4, 4, 5, 0, 5, 0, 5, 0}, []int{0, 4, 0, 5, 0, 5, 4, 5, 5})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{5, 3, -5, 23, -3, 3, -9, 0, 123, 1, 3, -10}, []int{-9, 3, -5, 23, -3, 3, 3, 0, 5, 1, 123, -10})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []int{-2, -5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 3, 7, -5}, []int{-7, -5, -3, 2, -2, 0, 7, 5, 8, 2, 9, 3, 10, -5})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{5, 0, 5, 0, 5, 0, 5, 0, 5, 0}, []int{5, 0, 5, 0, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{5, 0, 5, 5, 0, 6, 5, -1, 4, 5, 5, 0, 5}, []int{0, 0, 4, 5, 5, 6, 5, -1, 5, 5, 5, 0, 5})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{5, 10, -6, 2, -3, 3, 0, -9, 0, 1, -10, 10, 2}, []int{-10, 10, -6, 2, -3, 3, 0, -9, 0, 1, 2, 10, 5})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{5, 0, 5, 5, 0, 5, 0, 5, 0, -2, 5, 0}, []int{0, 0, 0, 5, 0, 5, 5, 5, 5, -2, 5, 0})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{5, 3, -5, 23, -3, 3, 4, -9, 0, 123, 1, -10}, []int{-5, 3, -3, 23, 0, 3, 1, -9, 4, 123, 5, -10})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{5, 4, 4, 5, 0, 8, 0, 5}, []int{0, 4, 0, 5, 4, 8, 5, 5})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{5, -2, -12, 4, 23, 2, 3, 11, 12, -10, 5, 2}, []int{-12, -2, 3, 4, 5, 2, 5, 11, 12, -10, 23, 2})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{1, 1, 2, 1, 1, 2, 2, 2, 2, 2}, []int{1, 1, 1, 1, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{5, -6, 2, -3, 3, -9, 0, 1, -9, -10, 10, 2}, []int{-9, -6, 0, -3, 2, -9, 3, 1, 5, -10, 10, 2})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{2, 3, 2, 9, 3, 6, 7, 8, 9, 2, 2, 3, 3}, []int{2, 3, 2, 9, 2, 6, 3, 8, 3, 2, 7, 3, 9})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{3, 1, 4, 1, 5, 9, 6, 5, 4, 4}, []int{3, 1, 4, 1, 4, 9, 5, 5, 6, 4})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{5, -2, -1, -12, 4, 23, 2, 3, 11, 12, -10}, []int{-10, -2, -1, -12, 2, 23, 4, 3, 5, 12, 11})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{2, 11, -5, -6, 2, 6, 2, 2, 2}, []int{-5, 11, 2, -6, 2, 6, 2, 2, 2})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{2, 3, 7, 2, 9, 3, 6, 7, 8, 2}, []int{2, 3, 6, 2, 7, 3, 8, 7, 9, 2})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{2, 1, 2, 3, 2}, []int{2, 1, 2, 3, 2})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{2, 2, -11, 2, 1}, []int{-11, 2, 1, 2, 2})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{5, 3, 2, -3, 3, -9, 0, 123, 1, -10, 3}, []int{0, 3, 1, -3, 2, -9, 3, 123, 3, -10, 5})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{5, 0, 5, -1, 6, 0, 9, 0}, []int{5, 0, 5, -1, 6, 0, 9, 0})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{1, 5, 3, -5, 23, -3, 3, -9, 0, 123, -1, -10}, []int{-1, 5, 0, -5, 1, -3, 3, -9, 3, 123, 23, -10})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{2, 1, 3, 2}, []int{2, 1, 3, 2})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{5, 4, 4, 5, 0, -11, 0, 5}, []int{0, 4, 0, 5, 4, -11, 5, 5})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{5, -3, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5, 3}, []int{0, -3, 1, -5, 2, -3, 3, -9, 3, 123, 3, -10, 5, -5, 10})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{5, -2, -12, 4, 23, 2, 3, 11, 12, -10, 4}, []int{-12, -2, 3, 4, 4, 2, 5, 11, 12, -10, 23})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{1, 1, 1, 2, -12, 0, 1, 1, 1, -5, -5}, []int{-12, 1, -5, 2, 1, 0, 1, 1, 1, -5, 1})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{5, 0, 5, 5, 0, 9, 0, 0}, []int{0, 0, 0, 5, 5, 9, 5, 0})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{5, 3, -5, 2, -2, 3, -9, 1, 0, 123, 1, -10, 12}, []int{-9, 3, -5, 2, -2, 3, 0, 1, 1, 123, 5, -10, 12})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{-7, 2, 10, 0, 9, 5, -5, 2, 8, 3, 7, 9}, []int{-7, 2, -5, 0, 7, 5, 8, 2, 9, 3, 10, 9})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{1, 1, 1, 1, 0, 1, 1, 0, 1, 1}, []int{0, 1, 1, 1, 1, 1, 1, 0, 1, 1})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, []int{5, 4, 4, 5, 0, 8, 8, 0, 5}, []int{0, 4, 4, 5, 5, 8, 5, 0, 8})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{5, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 3, 3}, []int{-10, 3, -9, 2, -5, 3, -3, 0, 3, 1, 5, 3, 123})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{1, 2, 4, 5, 5, 5, 6, 8, 1, 6}, []int{1, 2, 1, 5, 4, 5, 5, 8, 6, 6})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{1, 1, 1, 2, 1, 0, -12, 1, 1, 1}, []int{-12, 1, 1, 2, 1, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 754, []int{5, 0, 5, 0, 5, 0, 5, 0, 5, 0, 5}, []int{5, 0, 5, 0, 5, 0, 5, 0, 5, 0, 5})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{5, 0, 5, -1, 5, 9, 5, 0, 0}, []int{0, 0, 5, -1, 5, 9, 5, 0, 5})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{5, 5, 4, 4, 0, 5, 0, 5}, []int{0, 5, 0, 4, 4, 5, 5, 5})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{1, 2, 3, 2, 3, 7, 8, 2}, []int{1, 2, 3, 2, 3, 7, 8, 2})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{5, 4, 4, 5, 0, 8, 5, 8, 0, 5}, []int{0, 4, 0, 5, 4, 8, 5, 8, 5, 5})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{5, 3, -5, 2, -3, -9, 0, 123, 1, -10, 3}, []int{-5, 3, -3, 2, 0, -9, 1, 123, 3, -10, 5})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{4, 1, 4, 1, 3, 5, 9, 2, 6, 5, 3}, []int{3, 1, 3, 1, 4, 5, 4, 2, 6, 5, 9})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{5, 3, -5, 2, -3, 3, -9, 0, 123, 1, -10, 3, -4, 3}, []int{-10, 3, -9, 2, -5, 3, -4, 0, -3, 1, 5, 3, 123, 3})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{1, 1, 1, 2, -12, 0, 1, 1, -5}, []int{-12, 1, -5, 2, 1, 0, 1, 1, 1})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{5, 0, 5, 5, 0, 5, 5, 5, 0, 5}, []int{0, 0, 0, 5, 5, 5, 5, 5, 5, 5})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{1, 1, 1, 1, 0, 1, 0, 1, 1}, []int{0, 1, 0, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{5, -4, 3, -5, -3, 3, -12, -2, -9, 0, 123, -2}, []int{-12, -4, -9, -5, -3, 3, 3, -2, 5, 0, 123, -2})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{5, 5, 4, 4, 0, 0, 5}, []int{0, 5, 4, 4, 5, 0, 5})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{-5, 2, 2, -11, 2, 1, -5}, []int{-5, 2, -5, -11, 2, 1, 2})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{1, 1, 1, 1, 0, 0, 2, 1, 1, 1, 0, 1}, []int{0, 1, 0, 1, 1, 0, 1, 1, 1, 1, 2, 1})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{1, 1, 1, 0, 0, 12, 0, 1, 1, 1, 1, 1}, []int{0, 1, 0, 0, 1, 12, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{5, 3, 10, -5, 2, -3, 3, -9, -10, 0, 123, 1, -10, 10, -5}, []int{-10, 3, -10, -5, -5, -3, 2, -9, 3, 0, 5, 1, 10, 10, 123})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{1, 5, 3, -5, 23, -3, 3, -9, 0, 123, -1, -10, -1}, []int{-1, 5, -1, -5, 0, -3, 1, -9, 3, 123, 3, -10, 23})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{2, 3, 7, 2, 9, 3, 6, -12, 8, 3, 3}, []int{2, 3, 3, 2, 6, 3, 7, -12, 8, 3, 9})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{1, 6, 24, 1, 1, 7, 1, 1}, []int{1, 6, 1, 1, 1, 7, 24, 1})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{5, 0, 5, 5, 0, 5, 0, 5, 0, -2, 5, -3, 0}, []int{0, 0, 0, 5, 0, 5, 0, 5, 5, -2, 5, -3, 5})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{5, 3, 24, 2, -3, 3, -9, 0, 123, 1, -10, 3, 3}, []int{-10, 3, -9, 2, -3, 3, 3, 0, 5, 1, 24, 3, 123})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{5, -2, 1, -12, 4, 23, 2, 3, 11, 12, -9, 3, 3}, []int{-9, -2, 1, -12, 2, 23, 3, 3, 4, 12, 5, 3, 11})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{5, 0, 5, 5, 0, 6, 5, -1, 5, 5, 0}, []int{0, 0, 0, 5, 5, 6, 5, -1, 5, 5, 5})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{5, 3, 10, -8, -5, 2, -3, -9, 0, 123, 1, -10, 10}, []int{-5, 3, -3, -8, 0, 2, 1, -9, 5, 123, 10, -10, 10})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{5, 4, 4, 5, 0, 8, 8, 0, 5, 4}, []int{0, 4, 4, 5, 5, 8, 5, 0, 8, 4})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{5, 3, -5, 2, 5, -3, 3, -11, -9, 0, 123, 0, -10, 3, 3}, []int{-10, 3, -9, 2, -5, -3, 3, -11, 3, 0, 5, 0, 5, 3, 123})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{5, 3, -5, 2, -2, 3, -9, 1, 0, 123, 1, 9, -10, 12}, []int{-10, 3, -9, 2, -5, 3, -2, 1, 0, 123, 1, 9, 5, 12})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{5, 3, -5, 2, -3, 3, 0, 123, 1, -10, 3}, []int{-5, 3, -3, 2, 0, 3, 1, 123, 3, -10, 5})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{2, 3, 7, 2, 9, 3, 6, 7, -3, 2, 3, 2}, []int{-3, 3, 2, 2, 3, 3, 6, 7, 7, 2, 9, 2})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{-5, 2, -11, 2, 1, -5}, []int{-11, 2, -5, 2, 1, -5})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{2, 2, 1, 23, 2, 2}, []int{1, 2, 2, 23, 2, 2})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{5, 3, 4, 3}, []int{4, 3, 5, 3})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{5, -3, 3, -5, 2, -3, 3, -9, 123, 1, -10, 10, -5, 3}, []int{-10, -3, -5, -5, 2, -3, 3, -9, 3, 1, 5, 10, 123, 3})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{5, -6, 2, -3, 3, 0, -9, 0, 1, -10, 10, 2}, []int{-9, -6, 1, -3, 2, 0, 3, 0, 5, -10, 10, 2})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{2, 3, 2, 9, 3, 6, 7, 8, -10, 2, 2, 3}, []int{-10, 3, 2, 9, 2, 6, 2, 8, 3, 2, 7, 3})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{5, 3, 2, 5, -3, 3, -11, 0, 123, 0, -10, 3, 3, 3}, []int{-11, 3, -10, 5, -3, 3, 2, 0, 3, 0, 5, 3, 123, 3})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{2, 3, 1, 2, 9, 6, 7, 6, 8, 2, 9, 6}, []int{1, 3, 2, 2, 7, 6, 8, 6, 9, 2, 9, 6})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{5, 4, 4, 5, 4, 0, 8, 8, 0, 5, 4}, []int{0, 4, 4, 5, 4, 0, 4, 8, 5, 5, 8})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{-5, -7, 2, 10, 9, 5, -3, 2, 8, 3, 7, 2}, []int{-5, -7, -3, 10, 2, 5, 7, 2, 8, 3, 9, 2})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{1, 1, 23, 1, 0, 3, 1, 1, 1, 1, 1}, []int{0, 1, 1, 1, 1, 3, 1, 1, 1, 1, 23})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{1, 2, 2, 3, 3, 2, 1, 2}, []int{1, 2, 1, 3, 2, 2, 3, 2})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{5, 3, -5, -3, 3, -2, -9, 0, 6, -2, -10}, []int{-10, 3, -9, -3, -5, -2, 3, 0, 5, -2, 6})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{5, 5, 4, 4, 0, 5, 0, 5, 0}, []int{0, 5, 0, 4, 0, 5, 4, 5, 5})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{1, 6, 24, 1, 1, 7, 1, 1, 7}, []int{1, 6, 1, 1, 1, 7, 7, 1, 24})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{5, 3, -5, 2, -2, 3, -9, 2, 0, 123, 1, 9, -10, 12}, []int{-10, 3, -9, 2, -5, 3, -2, 2, 0, 123, 1, 9, 5, 12})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 800, []int{1, 1, 1, 2, -12, 0, 1, 1, 1, -4, 1}, []int{-12, 1, 1, 2, 1, 0, 1, 1, 1, -4, 1})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{1, 1, -10, 2, 1, 0, 0, -12, 1, 1, 1, 1}, []int{-10, 1, 0, 2, 1, 0, 1, -12, 1, 1, 1, 1})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{5, -6, 2, -3, 3, -9, 0, 1, -9, -10, 2}, []int{-9, -6, 0, -3, 2, -9, 2, 1, 3, -10, 5})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{5, 0, 0, 5, 0, 5, 0, 5, 0, 0}, []int{0, 0, 0, 5, 0, 5, 0, 5, 5, 0})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 804, []int{5, 3, -5, -3, 3, 4, -9, 0, 123, 1, -10}, []int{-10, 3, -9, -3, -5, 4, 3, 0, 5, 1, 123})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{5, 0, 5, 5, 0, 5, 5}, []int{0, 0, 5, 5, 5, 5, 5})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{1, 2, 3, 2, 3, 6, 2, 7, 8, 2, 2}, []int{1, 2, 2, 2, 2, 6, 3, 7, 3, 2, 8})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{0, 5, 0, 5, 0, 5, 0, -2, 5}, []int{0, 5, 0, 5, 0, 5, 0, -2, 5})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{5, -2, -12, 4, 23, 3, 11, 10, 12, -10}, []int{-12, -2, 5, 4, 11, 3, 12, 10, 23, -10})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{2, 2, -5, 5, 2, 2, 3}, []int{-5, 2, 2, 5, 2, 2, 3})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{1, 2, 3, -5, 6, 7, 8}, []int{1, 2, 3, -5, 6, 7, 8})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{-7, 2, 10, 0, 9, 5, 12, 2, 8, 3, 7, 9}, []int{-7, 2, 7, 0, 8, 5, 9, 2, 10, 3, 12, 9})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{5, 3, -5, 23, -3, 3, -9, 0, 123, 1, 3, -10, 5}, []int{-9, 3, -5, 23, -3, 3, 3, 0, 5, 1, 5, -10, 123})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{5, 4, 4, -7, 0, 5, 0, 5}, []int{0, 4, 0, -7, 4, 5, 5, 5})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{6, 1, 2, 1, 4, -11, 4, 5, 5, 6, 7, 8}, []int{2, 1, 4, 1, 4, -11, 5, 5, 6, 6, 7, 8})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{5, 3, 10, -5, 2, -12, -3, 3, -9, 1, 123, 1, -10, 10, -5}, []int{-10, 3, -9, -5, -5, -12, -3, 3, 2, 1, 5, 1, 10, 10, 123})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{6, 3, -5, -3, -2, -9, 0, 123, -2}, []int{-5, 3, -2, -3, -2, -9, 0, 123, 6})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{11, -5, -7, 2, 10, 0, 9, 5, -5, 2, 8, 3, 7, 9}, []int{-7, -5, -5, 2, 7, 0, 8, 5, 9, 2, 10, 3, 11, 9})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{5, 3, -5, 2, -2, 4, 3, -9, 2, 0, 1, 9, -10, 12}, []int{-10, 3, -5, 2, -2, 4, 1, -9, 2, 0, 3, 9, 5, 12})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{1, 1, 23, 2, 2}, []int{1, 1, 2, 2, 23})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{1, 2, 3, 2, 12, 6, -8, 8, 2}, []int{-8, 2, 1, 2, 2, 6, 3, 8, 12})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{-5, 2, 2, -7, -11, 2, 1, -5}, []int{-11, 2, -5, -7, 1, 2, 2, -5})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{5, 3, 2, 3}, []int{2, 3, 5, 3})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{1, 2, 2, 2}, []int{1, 2, 2, 2})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{5, 4, 0, 4, 5, 0, 8, 0, 5}, []int{0, 4, 5, 4, 5, 0, 5, 0, 8})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{5, 0, 5, -1, 5, 9, 5, 0, -1}, []int{-1, 0, 5, -1, 5, 9, 5, 0, 5})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{6, 3, -5, -3, -2, 3, 0, 123, -2}, []int{-5, 3, -2, -3, -2, 3, 0, 123, 6})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1}, []int{1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{3, 7, 7, 2, 9, 3, 6, 7, 8, 2}, []int{3, 7, 6, 2, 7, 3, 8, 7, 9, 2})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{0, 3, -5, 2, -3, 3, -8, 0, 123, 1, -10, -5}, []int{-10, 3, -8, 2, -5, 3, -3, 0, 0, 1, 123, -5})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{1, 1, 1, 1, 0, 0, 1, 1, 0, 1}, []int{0, 1, 0, 1, 1, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{5, 4, 0, 4, 4, 5, 0, 8, 8, 0, 5}, []int{0, 4, 0, 4, 4, 5, 5, 8, 5, 0, 8})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{5, 0, 5, 5, 0, 5, 0, 5, 5, 0, 0}, []int{0, 0, 0, 5, 0, 5, 5, 5, 5, 0, 5})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{1, 1, 23, 1, 0, 8, 7, 1, 1}, []int{0, 1, 1, 1, 1, 8, 7, 1, 23})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{5, 0, 4, 4, 0, 5, 0, 5}, []int{0, 0, 0, 4, 4, 5, 5, 5})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{5, 0, 5, -11, 0, 6, 5, -1, 5, 5, 0, 5}, []int{0, 0, 0, -11, 5, 6, 5, -1, 5, 5, 5, 5})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{0, 5, 0, 5, 0, 5, 0, 0}, []int{0, 5, 0, 5, 0, 5, 0, 0})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{5, 4, 4, 5, 0, 3, 8, 8, 0, 5, 4}, []int{0, 4, 0, 5, 4, 3, 4, 8, 5, 5, 8})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{1, -13, 1, 2, 1, 0, -12, 1, 1, 1, 1}, []int{-12, -13, 1, 2, 1, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{1, 2, 4, 5, 5, 6, 8, 2}, []int{1, 2, 4, 5, 5, 6, 8, 2})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{5, 0, 5, 5, 0, 5, 0, 5, 5, 0, 5, 0, 5, 5}, []int{0, 0, 0, 5, 5, 5, 5, 5, 5, 0, 5, 0, 5, 5})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{-5, -7, 2, 10, 0, 9, 5, -3, 2, 8, 10, 3, 7, 2, -3, -5}, []int{-5, -7, -3, 10, 0, 9, 2, -3, 2, 8, 5, 3, 7, 2, 10, -5})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{5, 0, 5, -1, 5, 5, 0}, []int{0, 0, 5, -1, 5, 5, 5})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{3, 1, 4, 1, 5, 9, 6, 5, 4, 4, 4}, []int{3, 1, 4, 1, 4, 9, 4, 5, 5, 4, 6})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{5, 4, 4, 0, 5, 0, 5, 0}, []int{4, 4, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{5, 0, 4, 5, 5, 0, 5}, []int{4, 0, 5, 5, 5, 0, 5})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{5, 10, -6, 2, 3, -9, 0, 1, -10, 10, 2}, []int{-10, 10, -6, 2, 0, -9, 2, 1, 3, 10, 5})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{1, 1, -7, 2, 3, 2, 6}, []int{-7, 1, 1, 2, 3, 2, 6})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{2, 4, 5, 5, 6, 8, 2}, []int{2, 4, 2, 5, 5, 8, 6})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{2, 1, 1, 23, 1, 0, 8, 7, 1, 1}, []int{1, 1, 1, 23, 1, 0, 2, 7, 8, 1})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 850, []int{3, -5, -3, 3, -2, -9, 0, 123, -2}, []int{-3, -5, -2, 3, -2, -9, 0, 123, 3})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{1, 1, 1, 2, -12, 0, 1, 9, 1, -5, -5}, []int{-12, 1, -5, 2, 1, 0, 1, 9, 1, -5, 1})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{1, 1, 1, 2, -12, 0, 1, 1, 1, 1, 1}, []int{-12, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{1, 6, 24, 1, 1, 7, 1, 7}, []int{1, 6, 1, 1, 1, 7, 24, 7})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 854, []int{1, 1, 2, 1, 0, 1, 0, 1, 1}, []int{0, 1, 0, 1, 1, 1, 1, 1, 2})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{1, 1, 1, 0, 0, 12, 1, 1, 1, 1, 1, 0}, []int{0, 1, 1, 0, 1, 12, 1, 1, 1, 1, 1, 0})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{5, -2, -12, 4, 23, 6, 3, 11, 12, -10, 4}, []int{-12, -2, 3, 4, 4, 6, 5, 11, 12, -10, 23})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{1, 2, 3, 2, -6, -1, 6, -1, 7, 8, 2}, []int{-6, 2, 1, 2, 2, -1, 3, -1, 6, 8, 7})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{1, 1, -10, 1, 1, 0, 0, -12, 1, 1, 1, 1}, []int{-10, 1, 0, 1, 1, 0, 1, -12, 1, 1, 1, 1})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{5, 0, 5, 5, 0, 5, 4, 0, 0, 5, 0, 5, 4}, []int{0, 0, 0, 5, 0, 5, 4, 0, 4, 5, 5, 5, 5})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{1, 6, 1, 1, 7, 1, 7, 1}, []int{1, 6, 1, 1, 7, 1, 7, 1})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{2, 2, -5, 2, 1, 2}, []int{-5, 2, 1, 2, 2, 2})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{5, 4, 0, -10, 4, 5, 0, 8, 8, 0, 5}, []int{0, 4, 0, -10, 4, 5, 5, 8, 5, 0, 8})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{5, -3, 4, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5, 1}, []int{0, -3, 1, -5, 1, -3, 2, -9, 3, 123, 4, -10, 5, -5, 10})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{1, 1, 1, 0, 1, 1, 1}, []int{1, 1, 1, 0, 1, 1, 1})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{1, 2, 123, 5, 5, 4, 6, 8, 12, 123, 5}, []int{1, 2, 5, 5, 5, 4, 6, 8, 12, 123, 123})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{4, 1, 2, 4, 5, 5, 6, 0}, []int{2, 1, 4, 4, 5, 5, 6, 0})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{5, 5, 5, -4, 5, 0, 5, 0}, []int{5, 5, 5, -4, 5, 0, 5, 0})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{5, 3, 10, -5, 2, -3, -9, -10, 0, 123, 1, -10, 10, -5}, []int{-9, 3, 0, -5, 1, -3, 2, -10, 5, 123, 10, -10, 10, -5})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{5, 3, -5, -3, 3, -2, -9, 0, 6, -6, -2, -10, -5}, []int{-9, 3, -5, -3, -5, -2, -2, 0, 3, -6, 5, -10, 6})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{5, 3, 10, -5, 2, -3, 3, -9, 0, 123, 1, -10, 1, 10, -5, 0}, []int{-5, 3, 0, -5, 1, -3, 1, -9, 2, 123, 3, -10, 5, 10, 10, 0})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{5, 4, 0, 4, 4, 5, 0, -13, 8, 0, 5}, []int{0, 4, 0, 4, 4, 5, 5, -13, 5, 0, 8})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{-11, 5, 0, 5, 5, 0, 6, 0, 5, 5, 0, 4, 0}, []int{-11, 5, 0, 5, 0, 0, 0, 0, 5, 5, 5, 4, 6})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{6, 5, 0, 5, 5, 0, -1, 5, 5, 0, 5}, []int{-1, 5, 0, 5, 5, 0, 5, 5, 5, 0, 6})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{1, 1, 1, 1, 0, 0, 0, 1, 1, 1, 1}, []int{0, 1, 0, 1, 1, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{5, 0, 5, -1, 5, 0, 5, 0, 0, 0}, []int{0, 0, 5, -1, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{1, 5, 3, -5, 23, -3, 3, -9, 0, 23, 123, -1, -10, 5}, []int{-10, 5, 0, -5, 1, -3, 3, -9, 3, 23, 23, -1, 123, 5})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{5, 3, -5, 11, -3, 2, 3, -9, 0, 123, 1, -10, 3, 3, 123}, []int{-5, 3, -3, 11, 0, 2, 1, -9, 3, 123, 3, -10, 5, 3, 123})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{0, 5, -1, 5, 5, 0}, []int{-1, 5, 0, 5, 5, 0})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{0, 5, 0, 5, 0, 5, 0, 5, 0, 5}, []int{0, 5, 0, 5, 0, 5, 0, 5, 0, 5})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{5, 3, -5, 2, -2, 3, -9, 1, 0, 123, 1, -10, 12, 12}, []int{-9, 3, -5, 2, -2, 3, 0, 1, 1, 123, 5, -10, 12, 12})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{5, 0, 5, 5, 0, 6, 5, 5, 5, 0}, []int{0, 0, 5, 5, 5, 6, 5, 5, 5, 0})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{5, -2, -12, 2, 4, 23, 2, 3, 11, 12, -9, 3, 3}, []int{-12, -2, -9, 2, 2, 23, 3, 3, 4, 12, 5, 3, 11})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{5, -2, -11, 4, 23, 6, 3, 11, 12, -10, 4}, []int{-11, -2, 3, 4, 4, 6, 5, 11, 12, -10, 23})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{0, -7, 5, -1, 5, 5, 0}, []int{0, -7, 0, -1, 5, 5, 5})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{5, 122, 3, -9, -5, 2, -3, 3, -9, 0, 123, 1, -10, 3, 3}, []int{-10, 122, -9, -9, -5, 2, -3, 3, 3, 0, 3, 1, 5, 3, 123})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{5, 3, -5, 2, 3, -10, 0, 123, 1, -10}, []int{-5, 3, 0, 2, 1, -10, 3, 123, 5, -10})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{5, 0, 5, 0, 5, 0, 5, 5, 0, 0, 5}, []int{0, 0, 5, 0, 5, 0, 5, 5, 5, 0, 5})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{5, 10, 2, 3, -9, 0, 1, -10, 10, 2}, []int{-9, 10, 1, 3, 2, 0, 5, -10, 10, 2})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{5, 0, 5, -1, 5, 0, 5, 0, 0, 0, 5}, []int{0, 0, 5, -1, 5, 0, 5, 0, 5, 0, 5})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{5, 3, -10, -5, 2, -2, 3, -9, 1, 0, 123, 1, -10, 12, 12, -5}, []int{-10, 3, -10, -5, 1, -2, 2, -9, 3, 0, 5, 1, 12, 12, 123, -5})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{1, 1, 23, 1, 0, 8, 1, 1}, []int{0, 1, 1, 1, 1, 8, 23, 1})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{5, 122, 5, 0, 5, 5, 0, 5, 5, 0, 0, 5}, []int{0, 122, 0, 0, 5, 5, 5, 5, 5, 0, 5, 5})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{5, 0, 4, 5, 0, 5, 0, 5, 0, 0}, []int{0, 0, 0, 5, 0, 5, 4, 5, 5, 0})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{-11, 5, 0, 5, 5, 0, 6, 0, 5, 5, 10, 4, 0}, []int{-11, 5, 0, 5, 0, 0, 5, 0, 5, 5, 6, 4, 10})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{2, 1, 1, 1, 1, 1, 1, 1, 1, 1}, []int{1, 1, 1, 1, 1, 1, 1, 1, 2, 1})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{2, 3, 2, 9, 3, 6, 7, 8, -10, 2, 2, 3, 3}, []int{-10, 3, 2, 9, 2, 6, 2, 8, 3, 2, 3, 3, 7})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{3, -5, 23, -3, 3, -9, 0, 123, 1, -10, 1}, []int{0, -5, 1, -3, 1, -9, 3, 123, 3, -10, 23})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{1, 2, 3, 2, 3, 6, 2, 7, 8, 2, 2, 1}, []int{1, 2, 2, 2, 2, 6, 3, 7, 3, 2, 8, 1})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{2, 3, 1, 2, 9, 6, 7, 6, 8, 2, 9, 6, 2}, []int{1, 3, 2, 2, 2, 6, 7, 6, 8, 2, 9, 6, 9})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
	check(t, 900, []int{5, 3, -5, -3, 3, -2, -9, 0, 123, -2, 3}, []int{-9, 3, -5, -3, 3, -2, 3, 0, 5, -2, 123})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{5, 3, 10, -5, 2, -12, -3, 3, -9, 1, 123, -10, 10, -5}, []int{-9, 3, -3, -5, 2, -12, 5, 3, 10, 1, 10, -10, 123, -5})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []int{2, 2, 2, 23, 2, 2}, []int{2, 2, 2, 23, 2, 2})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{-2, 2, 4, 5, 5, 6, 7, -12, 8, -2}, []int{-2, 2, 4, 5, 5, 6, 7, -12, 8, -2})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 904, []int{5, 0, 4, 0, 5, 0, 5, 0, 5, 0, 5, 0}, []int{4, 0, 5, 0, 5, 0, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{5, 0, 5, 5, 5, 5, 0, 5, 5, 0}, []int{0, 0, 5, 5, 5, 5, 5, 5, 5, 0})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []int{5, 10, -6, 2, -3, 3, -9, 0, 1, -10, 10, 10}, []int{-9, 10, -6, 2, -3, 3, 1, 0, 5, -10, 10, 10})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []int{-4, 5, 3, -5, -3, 3, 4, -10, -9, 0, 123, 1, -10}, []int{-10, 5, -9, -5, -4, 3, -3, -10, 3, 0, 4, 1, 123})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{5, 4, 0, 4, 4, 5, 0, -13, 9, 0, 5}, []int{0, 4, 0, 4, 4, 5, 5, -13, 5, 0, 9})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{5, 3, 2, 5, -3, 3, -11, 0, 123, 0, -10, 3, 3, 5}, []int{-11, 3, -10, 5, -3, 3, 2, 0, 3, 0, 5, 3, 123, 5})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{2, 1, 3}, []int{2, 1, 3})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{5, 0, 5, 5, 0, 5, -1, 5, 5, 0}, []int{-1, 0, 0, 5, 5, 5, 5, 5, 5, 0})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{0, 5, 0, 5, 0, -3, 12, 5, 0, -2, 5}, []int{0, 5, 0, 5, 0, -3, 0, 5, 5, -2, 12})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{2, 2, 1, 23, 2}, []int{1, 2, 2, 23, 2})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{5, 122, 5, 0, 5, 5, 0, 5, 5, 0, 0, 5, 5}, []int{0, 122, 0, 0, 5, 5, 5, 5, 5, 0, 5, 5, 5})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{2, 2, 1, 23, 2, 1}, []int{1, 2, 2, 23, 2, 1})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{2, 123, 5, -3, 5, 4, 6, 8}, []int{2, 123, 5, -3, 5, 4, 6, 8})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{3, 0, 0, 4, 1, 5, 9, 2, 6, 5, 3, 3}, []int{0, 0, 1, 4, 3, 5, 3, 2, 6, 5, 9, 3})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{3, 1, 4, -6, 1, 5, 9, 10, 5, 4, 4}, []int{1, 1, 3, -6, 4, 5, 4, 10, 5, 4, 9})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{5, 3, 10, -8, -5, 2, -9, 0, 123, 1, -10, 10}, []int{-10, 3, -9, -8, -5, 2, 5, 0, 10, 1, 123, 10})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{5, 3, 10, -5, 2, -3, 3, -9, 0, 123, 1, -10, 10, -5, 5}, []int{0, 3, 1, -5, 2, -3, 3, -9, 5, 123, 5, -10, 10, -5, 10})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{5, 0, 5, -11, 0, 6, -1, 5, 5, 0, 5}, []int{-1, 0, 0, -11, 5, 6, 5, 5, 5, 0, 5})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{5, 3, -5, 2, -3, 3, 0, 123, -9, 1, -10, 3, 1}, []int{-10, 3, -9, 2, -5, 3, -3, 123, 0, 1, 1, 3, 5})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{6, 5, 3, 0, 5, 5, 0, -1, 5, 5, 0, 5}, []int{0, 5, 0, 0, 3, 5, 5, -1, 5, 5, 6, 5})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{5, 3, 2, 5, -3, 3, -11, 0, 123, 0, -10, 3, 3, -9, 3}, []int{-11, 3, -10, 5, -3, 3, 2, 0, 3, 0, 3, 3, 5, -9, 123})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{5, 3, -5, -2, 3, -9, 1, 0, 123, 1, 9, -10, 12, 123}, []int{-5, 3, 1, -2, 3, -9, 5, 0, 9, 1, 12, -10, 123, 123})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{5, 3, -10, -5, 2, 3, -9, 1, 0, 123, 1, -10, 12, -4}, []int{-10, 3, -9, -5, 0, 3, 1, 1, 2, 123, 5, -10, 12, -4})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{2, 11, -5, 6, 2, 2, 2, 11, 2}, []int{-5, 11, 2, 6, 2, 2, 2, 11, 2})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{5, 1, 1, 1, 2, 1, 0, -3, 1, 1, 1}, []int{0, 1, 1, 1, 1, 1, 1, -3, 2, 1, 5})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{3, -5, -3, -2, 3, 0, 123, -2}, []int{-3, -5, 3, -2, 3, 0, 123, -2})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{1, 2, 1, 1, 1, 0, 0, -10, 1, 1, 1, 1}, []int{0, 2, 1, 1, 1, 0, 1, -10, 1, 1, 1, 1})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{2, 2, 2, 23, 0, 2}, []int{0, 2, 2, 23, 2, 2})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{4, 5, 0, 5, -11, 0, 5, 1}, []int{-11, 5, 0, 5, 4, 0, 5, 1})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{1, 2, 122, 3, -5, 6, 7, 8}, []int{-5, 2, 1, 3, 7, 6, 122, 8})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{2, 1, 7, 3}, []int{2, 1, 7, 3})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{1, 2, 3, 2, 1, 1}, []int{1, 2, 1, 2, 3, 1})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{1, 2, 2, -11, 2, 0, 2}, []int{1, 2, 2, -11, 2, 0, 2})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{5, 0, 4, 0, 5, 0, 5, 0, 5, 0, 5, 0, 0}, []int{0, 0, 4, 0, 5, 0, 5, 0, 5, 0, 5, 0, 5})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{5, 0, 5, 0, 5, 0, 5, 0, 0, 0}, []int{0, 0, 5, 0, 5, 0, 5, 0, 5, 0})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{2, 3, 2, 1, 3, 6, 7, 9, -10, 2, 5, 2, 3}, []int{-10, 3, 2, 1, 2, 6, 3, 9, 3, 2, 5, 2, 7})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{3, 1, 4, 1, 5, 9, 6, 5, 4, 4, 4, 1}, []int{3, 1, 4, 1, 4, 9, 4, 5, 5, 4, 6, 1})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{1, 2, 2, 3, 2, 1, 3}, []int{1, 2, 2, 3, 2, 1, 3})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{6, 5, 3, 0, 5, 5, 0, -1, 5, 5, -1, 5}, []int{-1, 5, 0, 0, 3, 5, 5, -1, 5, 5, 6, 5})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{5, 3, 10, -5, 2, -12, -3, 3, -9, 1, 123, -1, 1, -10, 10, -5}, []int{-9, 3, -3, -5, 1, -12, 2, 3, 5, 1, 10, -1, 10, -10, 123, -5})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{10, -6, 2, 3, -9, 0, 1, -10, 10, 2, 2}, []int{-9, -6, 1, 3, 2, 0, 2, -10, 10, 2, 10})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{1, 2, 4, 2, -6, -1, -4, 6, -6, 3, -1, 7, 8, 2}, []int{-6, 2, -6, 2, -4, -1, -1, 6, 1, 3, 4, 7, 8, 2})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{3, 1, 4, -6, 1, 5, 9, 10, 6, 4, 4}, []int{1, 1, 3, -6, 4, 5, 4, 10, 6, 4, 9})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{5, 3, 10, -5, 2, -3, -9, -10, 0, 123, 1, -10, 10, -5, -3}, []int{-9, 3, -3, -5, 0, -3, 1, -10, 2, 123, 5, -10, 10, -5, 10})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{5, 0, 4, 5, 5, 6, 0, 7}, []int{0, 0, 4, 5, 5, 6, 5, 7})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{2, 2, -10, 2, 1}, []int{-10, 2, 1, 2, 2})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
	check(t, 950, []int{2, 2, 1, 1, 1, 1, 1, 1, 1, 1}, []int{1, 2, 1, 1, 1, 1, 1, 1, 2, 1})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{5, -2, -12, 4, -6, 2, 3, 11, 12, -10, 4}, []int{-12, -2, -6, 4, 3, 2, 4, 11, 5, -10, 12})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{5, 0, 5, 5, 0, 5, 0, 5, 6, 5, 0, 5, 0, 0, 0}, []int{0, 0, 0, 5, 0, 5, 0, 5, 0, 5, 5, 5, 5, 0, 6})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{2, 1, 23}, []int{2, 1, 23})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 954, []int{0, -1, 5, 5, 0, 5, 0}, []int{0, -1, 0, 5, 0, 5, 5})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{-2, -11, 4, 23, 6, 3, 11, 12, -10, 4}, []int{-10, -11, -2, 23, 4, 3, 6, 12, 11, 4})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{2, 2, 9, 3, 6, 23, 8, 2}, []int{2, 2, 6, 3, 8, 23, 9, 2})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{1, 1, -7, 2, 3, 6}, []int{-7, 1, 1, 2, 3, 6})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{1, 2, 1, 3, 2, -1, 6, -1, 7, 8, 2}, []int{1, 2, 1, 3, 2, -1, 2, -1, 6, 8, 7})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{2, 2, -1, 2, 3, 2, 2, 2}, []int{-1, 2, 2, 2, 2, 2, 3, 2})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []int{5, 3, 10, -5, 2, -3, 2, 12, 3, -9, 0, 123, 1, 10, 5}, []int{0, 3, 1, -5, 2, -3, 2, 12, 3, -9, 5, 123, 5, 10, 10})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{1, 1, -10, 2, 1, 0, -12, 1, 1, 1, 1}, []int{-12, 1, -10, 2, 1, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{5, 4, 4, 0, 5, 5}, []int{4, 4, 5, 0, 5, 5})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{5, -2, -1, -12, 4, 23, 2, 12, 3, 11, 12, -10, 11}, []int{-1, -2, 2, -12, 3, 23, 4, 12, 5, 11, 11, -10, 12})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{5, 3, 2, 5, -3, 3, -11, 0, 123, 0, -10, 3, 3, 3, -9, 3}, []int{-11, 3, -10, 5, -9, 3, -3, 0, 2, 0, 3, 3, 5, 3, 123, 3})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{1, 1, 1, 1, 1, 2, 2, 2, 3, 2, 2}, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{3, -5, 2, -3, 3, 0, -11, 1, -10, 3}, []int{-11, -5, -10, -3, 2, 0, 3, 1, 3, 3})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{5, 3, 2, 5, -3, 3, -11, 0, 123, 0, -10, 3, 3, -9, 3, 3}, []int{-11, 3, -10, 5, -3, 3, 2, 0, 3, 0, 3, 3, 5, -9, 123, 3})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{2, 3, 7, 2, 2, 9, 3, 6, 7, -3, 2, 3, 2}, []int{2, 3, 2, 2, 2, 9, 2, 6, 3, -3, 7, 3, 7})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{-2, 1, 1, 1, 2, 2, 2, 2, 2}, []int{-2, 1, 1, 1, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{5, 3, 4, -6, 3}, []int{3, 3, 4, -6, 5})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{2, 1, 4, 3}, []int{2, 1, 4, 3})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{5, 0, 5, 1, 5, 0, 5, 0, 5, 5, 0, 5}, []int{0, 0, 5, 1, 5, 0, 5, 0, 5, 5, 5, 5})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{6, 3, -5, 1, -3, -2, -9, 0, 123, -2}, []int{-9, 3, -5, 1, -3, -2, 6, 0, 123, -2})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{1, 1, -7, 2, 3, 6, -7, -7}, []int{-7, 1, -7, 2, 1, 6, 3, -7})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []int{1, 1, -3, 2, 3, 6}, []int{-3, 1, 1, 2, 3, 6})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{0, -7, 5, -1, 5, 0, 0}, []int{0, -7, 0, -1, 5, 0, 5})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
}
