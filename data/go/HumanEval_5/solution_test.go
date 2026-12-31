package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, numbers []int, delimiter int, expected []int) {
	t.Helper()
	got := Intersperse(slices.Clone(numbers), delimiter)
	if !slices.Equal(got, expected) {
		t.Fatalf("case %d: Intersperse(%v, %d) = %v, expected %v", c, numbers, delimiter, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{}, 7, []int{})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{5, 6, 3, 2}, 8, []int{5, 8, 6, 8, 3, 8, 2})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{2, 2, 2}, 2, []int{2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{1, 2, 3}, 0, []int{1, 0, 2, 0, 3})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{2, 4, 6, 8}, 1, []int{2, 1, 4, 1, 6, 1, 8})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{9, 9, 9, 9, 9, 9}, 7, []int{9, 7, 9, 7, 9, 7, 9, 7, 9, 7, 9})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{10}, 5, []int{10})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{5, 7}, 2, []int{5, 2, 7})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{1, 3, 5, 7}, 4, []int{1, 4, 3, 4, 5, 4, 7})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{2, 3}, 1, []int{2, 1, 3})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{5, 10, 15}, 0, []int{5, 0, 10, 0, 15})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{0, 0, 0}, 7, []int{0, 7, 0, 7, 0})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{1, 9, 5, 6}, 3, []int{1, 3, 9, 3, 5, 3, 6})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{2, 3}, 0, []int{2, 0, 3})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{0, 0, 0}, 8, []int{0, 8, 0, 8, 0})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{1, 2, 3, 2}, 0, []int{1, 0, 2, 0, 3, 0, 2})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{7}, 2, []int{7})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{3}, 1, []int{3})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{5, 7}, 3, []int{5, 3, 7})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{5, 7}, 5, []int{5, 5, 7})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{}, 2, []int{})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{9, 9, 9, 9, 9, 9, 9}, 7, []int{9, 7, 9, 7, 9, 7, 9, 7, 9, 7, 9, 7, 9})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{5, 7}, 15, []int{5, 15, 7})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{3}, 0, []int{3})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{1, 9, 5, 6, 5}, 3, []int{1, 3, 9, 3, 5, 3, 6, 3, 5})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{2, 2}, 1, []int{2, 1, 2})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{0, 0, 0, -1}, 7, []int{0, 7, 0, 7, 0, 7, -1})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{7, 9}, 15, []int{7, 15, 9})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{2, 3, 2, -46}, 0, []int{2, 0, 3, 0, 2, 0, -46})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{}, 1, []int{})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{3}, 7, []int{3})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{1, 1, 1, 1, 1, 1}, 0, []int{1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{-2, 5, 10, -5, 2}, -8, []int{-2, -8, 5, -8, 10, -8, -5, -8, 2})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{3, 6, 2, 5, 1, 9}, 0, []int{3, 0, 6, 0, 2, 0, 5, 0, 1, 0, 9})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{7, 3, 6, 8, 4, 2, 1}, -1, []int{7, -1, 3, -1, 6, -1, 8, -1, 4, -1, 2, -1, 1})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{4, 1, 2, 3}, 4, []int{4, 4, 1, 4, 2, 4, 3})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{1, 2, 3, 4}, 4, []int{1, 4, 2, 4, 3, 4, 4})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{4}, 4, []int{4})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{-1, -2, -3}, -4, []int{-1, -4, -2, -4, -3})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{1, 2, 3, 4}, 10000, []int{1, 10000, 2, 10000, 3, 10000, 4})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{}, 8, []int{})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{3, 4}, 10000, []int{3, 10000, 4})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{3, 4}, -8, []int{3, -8, 4})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{3, 6, 2, 5, 1, 9}, 1, []int{3, 1, 6, 1, 2, 1, 5, 1, 1, 1, 9})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{-2, 5, 10, -5, 2}, -7, []int{-2, -7, 5, -7, 10, -7, -5, -7, 2})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{3, 6, 2, 3, 5, 1}, -1, []int{3, -1, 6, -1, 2, -1, 3, -1, 5, -1, 1})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{1, 1, 1, 1, 1, 1}, -5, []int{1, -5, 1, -5, 1, -5, 1, -5, 1, -5, 1})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{4}, -5, []int{4})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{1, 3, 4}, 10000, []int{1, 10000, 3, 10000, 4})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{2, 3, 4}, 10000, []int{2, 10000, 3, 10000, 4})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{-2, 3, 4}, -8, []int{-2, -8, 3, -8, 4})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{-2, 5, 10, -5, 2, 5}, 5, []int{-2, 5, 5, 5, 10, 5, -5, 5, 2, 5, 5})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{4, 4}, -5, []int{4, -5, 4})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{1, 3, 4, 1}, 6, []int{1, 6, 3, 6, 4, 6, 1})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{1, 2, 3, 4}, 6, []int{1, 6, 2, 6, 3, 6, 4})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{3, 6, 5, 1, 9}, 0, []int{3, 0, 6, 0, 5, 0, 1, 0, 9})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{-2, 2, 5, 10, -5, 2}, -7, []int{-2, -7, 2, -7, 5, -7, 10, -7, -5, -7, 2})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{7, 1, 1, 1, 1, 1, 1}, -5, []int{7, -5, 1, -5, 1, -5, 1, -5, 1, -5, 1, -5, 1})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{3, 7, 5, 1, 9}, 9, []int{3, 9, 7, 9, 5, 9, 1, 9, 9})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{1, 2, 3, 4}, 9, []int{1, 9, 2, 9, 3, 9, 4})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{3, 2, 4}, -8, []int{3, -8, 2, -8, 4})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{2, 3, 4}, 5, []int{2, 5, 3, 5, 4})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{7, 1, 1, 1, 1, 1}, -5, []int{7, -5, 1, -5, 1, -5, 1, -5, 1, -5, 1})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{3, 7, 5, 6, 1, 9}, 9, []int{3, 9, 7, 9, 5, 9, 6, 9, 1, 9, 9})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{2, 3, 4}, 10001, []int{2, 10001, 3, 10001, 4})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{-2, 2, 4, 4}, -8, []int{-2, -8, 2, -8, 4, -8, 4})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{4, 4}, -4, []int{4, -4, 4})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{7, 1, 1, 1, 1, 1, 1}, -3, []int{7, -3, 1, -3, 1, -3, 1, -3, 1, -3, 1, -3, 1})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{3, 3, 4}, 5, []int{3, 5, 3, 5, 4})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{3, 7, 2, 1, 9}, 1, []int{3, 1, 7, 1, 2, 1, 1, 1, 9})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{6, 3, 7, 5, 1, 9, 3}, 7, []int{6, 7, 3, 7, 7, 7, 5, 7, 1, 7, 9, 7, 3})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{1, 2, 3, 4}, 9999, []int{1, 9999, 2, 9999, 3, 9999, 4})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{3, 7, 5, 7, 9}, 9, []int{3, 9, 7, 9, 5, 9, 7, 9, 9})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{6, 3, 7, 7, 1, 9, 3}, 7, []int{6, 7, 3, 7, 7, 7, 7, 7, 1, 7, 9, 7, 3})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{}, -5, []int{})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{1, 1, 1, 1, 1, 1, 1}, 10000, []int{1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1, 10000, 1})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{3, -4, 6, 5, 1, 9}, 1, []int{3, 1, -4, 1, 6, 1, 5, 1, 1, 1, 9})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{7, 3, 6, 8, 4, 2, 1}, 10, []int{7, 10, 3, 10, 6, 10, 8, 10, 4, 10, 2, 10, 1})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{-2, 7, 2, 1, 9}, 2, []int{-2, 2, 7, 2, 2, 2, 1, 2, 9})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{5, 15, 63, 2, -2, 5, 9, 100, 5, -9}, 8, []int{5, 8, 15, 8, 63, 8, 2, 8, -2, 8, 5, 8, 9, 8, 100, 8, 5, 8, -9})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{1, 2, 4, 4}, 6, []int{1, 6, 2, 6, 4, 6, 4})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{3, 4}, -5, []int{3, -5, 4})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{3, 6, 5, 1, 9, 6, 1}, 0, []int{3, 0, 6, 0, 5, 0, 1, 0, 9, 0, 6, 0, 1})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{7, 1, 1, 1, 1, 1, 7}, -5, []int{7, -5, 1, -5, 1, -5, 1, -5, 1, -5, 1, -5, 7})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{1, 1, 1, 1, 1, 1}, -6, []int{1, -6, 1, -6, 1, -6, 1, -6, 1, -6, 1})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{7, 1, 1, 1, 1, 1, 1}, -4, []int{7, -4, 1, -4, 1, -4, 1, -4, 1, -4, 1, -4, 1})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{-2, 7, 2, 1, -1}, 2, []int{-2, 2, 7, 2, 2, 2, 1, 2, -1})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{3, 6, 5, 1, 9, 6, 1}, 10001, []int{3, 10001, 6, 10001, 5, 10001, 1, 10001, 9, 10001, 6, 10001, 1})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{-4, -4, 6, 5, 1, 9}, 1, []int{-4, 1, -4, 1, 6, 1, 5, 1, 1, 1, 9})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{-6, 4}, 4, []int{-6, 4, 4})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{-4, -4, 6, 5, 1, 9}, 2, []int{-4, 2, -4, 2, 6, 2, 5, 2, 1, 2, 9})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{3, 63, 3}, 10000, []int{3, 10000, 63, 10000, 3})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{3, 63, 3, 3}, 10000, []int{3, 10000, 63, 10000, 3, 10000, 3})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{4}, 63, []int{4})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{3, 6, 5, 1, 9, 1}, 0, []int{3, 0, 6, 0, 5, 0, 1, 0, 9, 0, 1})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{4, 1, 2, 3, 2}, 2, []int{4, 2, 1, 2, 2, 2, 3, 2, 2})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{-2, 2, 4, 4}, -7, []int{-2, -7, 2, -7, 4, -7, 4})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{7, 3, 6, 8, 4, 2, 2}, 10, []int{7, 10, 3, 10, 6, 10, 8, 10, 4, 10, 2, 10, 2})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{5, 15, 63, 2, -2, 5, 9, 100, 5, -9, 100}, 8, []int{5, 8, 15, 8, 63, 8, 2, 8, -2, 8, 5, 8, 9, 8, 100, 8, 5, 8, -9, 8, 100})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{15, 63, 2, -2, 5, -93, 100, 5, -9}, 9, []int{15, 9, 63, 9, 2, 9, -2, 9, 5, 9, -93, 9, 100, 9, 5, 9, -9})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{7, 1, 1, 1, 1, 2}, -4, []int{7, -4, 1, -4, 1, -4, 1, -4, 1, -4, 2})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{4, 4, 4}, -5, []int{4, -5, 4, -5, 4})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{}, 4, []int{})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{4}, 8, []int{4})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{9, 3}, 6, []int{9, 6, 3})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{5, 5}, 5, []int{5, 5, 5})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{1, 1, 2, 2, 3, 3}, 4, []int{1, 4, 1, 4, 2, 4, 2, 4, 3, 4, 3})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{2, 3, 3, 2}, 3, []int{2, 3, 3, 3, 3, 3, 2})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{}, 0, []int{})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{5}, 2, []int{5})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{2, 3, 4}, 1, []int{2, 1, 3, 1, 4})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{5, 6, 7, 8}, 5, []int{5, 5, 6, 5, 7, 5, 8})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{1, 2, 4, 4}, 3, []int{1, 3, 2, 3, 4, 3, 4})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{1, 2, 3, 4, 1}, 0, []int{1, 0, 2, 0, 3, 0, 4, 0, 1})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{1, 2, 4, 4}, 2, []int{1, 2, 2, 2, 4, 2, 4})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{7, 3, 6, 8, 4, 2, 1, 3}, -1, []int{7, -1, 3, -1, 6, -1, 8, -1, 4, -1, 2, -1, 1, -1, 3})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{4, 1, 1, 2, 3}, 4, []int{4, 4, 1, 4, 1, 4, 2, 4, 3})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{3, 6, 2, 5, 1}, 0, []int{3, 0, 6, 0, 2, 0, 5, 0, 1})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{-1, 1, -2, -3}, -3, []int{-1, -3, 1, -3, -2, -3, -3})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{1, 2, 3}, 4, []int{1, 4, 2, 4, 3})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{4, 1, 2, 3, 3}, 7, []int{4, 7, 1, 7, 2, 7, 3, 7, 3})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{10, -2, 5, 10, -5, 2, 10}, -8, []int{10, -8, -2, -8, 5, -8, 10, -8, -5, -8, 2, -8, 10})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{1, 1, 1, 1, 1}, 0, []int{1, 0, 1, 0, 1, 0, 1, 0, 1})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{4, 4}, 4, []int{4, 4, 4})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{4, 1, 2, 3}, 6, []int{4, 6, 1, 6, 2, 6, 3})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{1, 1, 4, 4}, -2, []int{1, -2, 1, -2, 4, -2, 4})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{4, 1, 2, 3, 3, 4}, 3, []int{4, 3, 1, 3, 2, 3, 3, 3, 3, 3, 4})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{-1, -2, -3}, 2, []int{-1, 2, -2, 2, -3})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{4, 1, 2, 3, 3, 4}, 10000, []int{4, 10000, 1, 10000, 2, 10000, 3, 10000, 3, 10000, 4})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{3, 1, 2, 3, 4}, 10000, []int{3, 10000, 1, 10000, 2, 10000, 3, 10000, 4})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{3, 4, 4, 4}, 3, []int{3, 3, 4, 3, 4, 3, 4})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{-1, -2, -3, -3}, 2, []int{-1, 2, -2, 2, -3, 2, -3})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{3, 2, 3, 4}, 10000, []int{3, 10000, 2, 10000, 3, 10000, 4})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{-48, 4, 1, 2, 3}, 3, []int{-48, 3, 4, 3, 1, 3, 2, 3, 3})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{3, -8, 3, 4}, -48, []int{3, -48, -8, -48, 3, -48, 4})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{4, 1, 2, 3, 3, -5}, 10000, []int{4, 10000, 1, 10000, 2, 10000, 3, 10000, 3, 10000, -5})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{-22, 1, 2, 18}, 5, []int{-22, 5, 1, 5, 2, 5, 18})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{7, 3, 6, 8, 4, 2, 1, 3, 4}, -1, []int{7, -1, 3, -1, 6, -1, 8, -1, 4, -1, 2, -1, 1, -1, 3, -1, 4})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{1, 2, 4}, -1, []int{1, -1, 2, -1, 4})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{4}, 9, []int{4})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{1, 2, 4, 4, 1}, 2, []int{1, 2, 2, 2, 4, 2, 4, 2, 1})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{1, 2, 4}, 0, []int{1, 0, 2, 0, 4})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{4, 4, 4}, 4, []int{4, 4, 4, 4, 4})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{1, 2}, 0, []int{1, 0, 2})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{1, 1, 2, 3}, 0, []int{1, 0, 1, 0, 2, 0, 3})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{3, -8, 4, 4}, -48, []int{3, -48, -8, -48, 4, -48, 4})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{2, 3, 4}, 4, []int{2, 4, 3, 4, 4})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{3, 2, 3, 4, 3}, 19, []int{3, 19, 2, 19, 3, 19, 4, 19, 3})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{10, -2, 5, 10, -5, 2, 10}, -9, []int{10, -9, -2, -9, 5, -9, 10, -9, -5, -9, 2, -9, 10})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{-1, 1, -2, -2, -3}, 10000, []int{-1, 10000, 1, 10000, -2, 10000, -2, 10000, -3})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{-22, 1, 2, 18, 1}, 5, []int{-22, 5, 1, 5, 2, 5, 18, 5, 1})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{3, -8, 3, 4, -8}, -48, []int{3, -48, -8, -48, 3, -48, 4, -48, -8})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{-22, 1, 2, -52}, 5, []int{-22, 5, 1, 5, 2, 5, -52})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{1, 2, 4, 4}, 0, []int{1, 0, 2, 0, 4, 0, 4})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{1, 2, -9, 4, 4}, 0, []int{1, 0, 2, 0, -9, 0, 4, 0, 4})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1, 1, 1, 2, 1}, 0, []int{1, 0, 1, 0, 1, 0, 2, 0, 1})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
}
