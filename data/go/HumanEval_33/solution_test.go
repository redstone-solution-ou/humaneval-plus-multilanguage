package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, l []int, expected []int) {
	t.Helper()
	result := SortThird(l)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{1, 2, 3}, []int{1, 2, 3})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10}, []int{1, 3, -5, 2, -3, 3, 5, 0, 123, 9, -10})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{5, 8, -12, 4, 23, 2, 3, 11, 12, -10}, []int{-10, 8, -12, 3, 23, 2, 4, 11, 12, 5})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{5, 6, 3, 4, 8, 9, 2}, []int{2, 6, 3, 4, 8, 9, 5})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{5, 8, 3, 4, 6, 9, 2}, []int{2, 8, 3, 4, 6, 9, 5})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{5, 6, 9, 4, 8, 3, 2}, []int{2, 6, 9, 4, 8, 3, 5})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{5, 6, 3, 4, 8, 9, 2, 1}, []int{2, 6, 3, 4, 8, 9, 5, 1})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{9, 12, 15, 6, 3, 8, 10, 23, 7}, []int{6, 12, 15, 9, 3, 8, 10, 23, 7})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{2, 1, 3, 7, 8, 9, 10}, []int{2, 1, 3, 7, 8, 9, 10})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{9, 12, 15, 6, 3, 8, 13, 18, 7}, []int{6, 12, 15, 9, 3, 8, 13, 18, 7})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{2, 10, 20, 15, 18, 13, 7}, []int{2, 10, 20, 7, 18, 13, 15})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60}, []int{5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36}, []int{3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 33, 36})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{11, 22, 33, 44, 55, 66, 77, 88, 99}, []int{11, 22, 33, 44, 55, 66, 77, 88, 99})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{}, []int{})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{1}, []int{1})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{2, 3, 7, 8, 9, 10, 9}, []int{2, 3, 7, 8, 9, 10, 9})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{1, 1}, []int{1, 1})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{11, 22, 33, 44, 55, 66, 77, 88, 32, 99, 77}, []int{11, 22, 33, 44, 55, 66, 77, 88, 32, 99, 77})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{11, 22, 33, 44, 55, 66, 77, 88, 88, 32, 99, 77, 77, 11}, []int{11, 22, 33, 32, 55, 66, 44, 88, 88, 77, 99, 77, 77, 11})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{54, 3, 7, 8, 9, 10, 9}, []int{8, 3, 7, 9, 9, 10, 54})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{27, 1, 1}, []int{27, 1, 1})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 3}, []int{1, 2, 3, 3, 5, 6, 4, 8, 9, 7, 11, 12, 10, 14, 15, 13})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{3, 6, 9, 12, 15, 24, 27, 30, 33, 36}, []int{3, 6, 9, 12, 15, 24, 27, 30, 33, 36})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{11, 22, 33, 44, 55, 66, 77, 88, 32, 77}, []int{11, 22, 33, 44, 55, 66, 77, 88, 32, 77})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{2, 35, 1, 3, 7, 8, 9, 10}, []int{2, 35, 1, 3, 7, 8, 9, 10})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{46, 32, 77, 22, 18, 57, 88, 66, 54}, []int{22, 32, 77, 46, 18, 57, 88, 66, 54})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{27, 1, 1, 27, 1}, []int{27, 1, 1, 27, 1})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{54, 3, 7, 8, 9, 10}, []int{8, 3, 7, 54, 9, 10})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{2, 35, 1, 3, 7, 9, 10}, []int{2, 35, 1, 3, 7, 9, 10})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{47, 32, 77, 22, 18, 57, 88, 66, 54}, []int{22, 32, 77, 47, 18, 57, 88, 66, 54})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{9, 12, 15, 6, 3, 8, 13, 18}, []int{6, 12, 15, 9, 3, 8, 13, 18})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 3}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 3})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 3, 15}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15, 3, 15})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{54, 3, 7, 8, 9, 35, 10, 9}, []int{8, 3, 7, 10, 9, 35, 54, 9})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{9, 12, 15, 6, 3, 8, 10, 23, 7, 23}, []int{6, 12, 15, 9, 3, 8, 10, 23, 7, 23})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{9, 12, 15, 6, 3, 8, 13, 18, 15}, []int{6, 12, 15, 9, 3, 8, 13, 18, 15})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 11, 12, 14, 15, 3, 13}, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 11, 12, 14, 15, 3, 13})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{3, 6, 9, 12, 15, 25, 27, 30, 33, 36}, []int{3, 6, 9, 12, 15, 25, 27, 30, 33, 36})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{27, 1, 1, 1, 1, 27, 1}, []int{1, 1, 1, 1, 1, 27, 27})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{27, 55, 1}, []int{27, 55, 1})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{32, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 88, 11, 12, 13, 14, 15}, []int{3, 1, 2, 6, 4, 5, 9, 7, 8, 11, 10, 88, 14, 12, 13, 32, 15})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{9, 12, 25, 27, 30, 33}, []int{9, 12, 25, 27, 30, 33})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 12, 14, 15, 3, 13}, []int{1, 2, 3, 3, 5, 6, 4, 45, 9, 7, 14, 15, 12, 13})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{2, 4, 20, 15, 18, 13, 7}, []int{2, 4, 20, 7, 18, 13, 15})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 12, 14, 15, 21, 3, 13}, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 12, 14, 15, 21, 3, 13})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{9, 12, 27, 30, 33}, []int{9, 12, 27, 30, 33})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{3, 6, 9, 12, 15, 25, 27, 30, 33, 18, 36}, []int{3, 6, 9, 12, 15, 25, 18, 30, 33, 27, 36})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{8, 55, 1, 1}, []int{1, 55, 1, 8})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{2, 27, 55, 1}, []int{1, 27, 55, 2})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{3, 6, 9, 12, 15, 24, 27, 30, 34, 36}, []int{3, 6, 9, 12, 15, 24, 27, 30, 34, 36})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{5, 10, 15, 20, 25, 35, 40, 47, 45, 50, 55, 60}, []int{5, 10, 15, 20, 25, 35, 40, 47, 45, 50, 55, 60})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{28, 1, 1, 27, 1}, []int{27, 1, 1, 28, 1})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{3, 1, 2, 3, 4, 5, 6, 7, 45, 9, 12, 14, 15, 21, 3, 13}, []int{3, 1, 2, 3, 4, 5, 6, 7, 45, 9, 12, 14, 13, 21, 3, 15})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{0}, []int{0})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{2, 1, 7, 8, 9, 10}, []int{2, 1, 7, 8, 9, 10})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{3, 1, 2, 3, 4, 5, 6, 7, 45, 10, 12, 14, 15, 21, 3, 13}, []int{3, 1, 2, 3, 4, 5, 6, 7, 45, 10, 12, 14, 13, 21, 3, 15})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{2, 1}, []int{2, 1})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{11, 22, 33, 44, 55, 66, 77, 88, 32, 77, 55}, []int{11, 22, 33, 44, 55, 66, 77, 88, 32, 77, 55})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{3, 6, 20, 9, 12, 15, 25, 27, 30, 33, 18, 60, 36}, []int{3, 6, 20, 9, 12, 15, 25, 27, 30, 33, 18, 60, 36})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{3, 18, 6, 9, 12, 15, 24, 27, 30, 27, 36}, []int{3, 18, 6, 9, 12, 15, 24, 27, 30, 27, 36})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{27, 55, 0}, []int{27, 55, 0})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{5, 10, 15, 20, 25, 30, 35, 40, 50, 55, 60}, []int{5, 10, 15, 20, 25, 30, 35, 40, 50, 55, 60})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{46, 32, 77, 22, 18, 57, 77, 88, 66, 54}, []int{22, 32, 77, 46, 18, 57, 54, 88, 66, 77})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 12, 14, 21, 3, 13}, []int{1, 2, 3, 3, 5, 6, 4, 45, 9, 7, 14, 21, 12, 13})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{46, 32, 77, 22, 18, 57, 57, 88, 66, 54}, []int{22, 32, 77, 46, 18, 57, 54, 88, 66, 57})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{46, 40, 32, 77, 22, 18, 77, 57, 88, 66, 54, 54, 66}, []int{46, 40, 32, 66, 22, 18, 66, 57, 88, 77, 54, 54, 77})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{46, 32, 77, 22, 57, 23, 66, 54}, []int{22, 32, 77, 46, 57, 23, 66, 54})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{22, 33, 44, 55, 66, 77, 88, 99}, []int{22, 33, 44, 55, 66, 77, 88, 99})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{11, 22, 33, 44, 55, 66, 77, 88, 88, 32, 99, 77, 77, 11, 77, 66}, []int{11, 22, 33, 32, 55, 66, 44, 88, 88, 66, 99, 77, 77, 11, 77, 77})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 40, 55, 60}, []int{5, 10, 15, 20, 25, 30, 35, 40, 45, 50, 40, 55, 60})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{47, 28, 1, 1, 27, 1}, []int{1, 28, 1, 47, 27, 1})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{11, 22, 33, 44, 55, 77, 88, 32, 77, 55}, []int{11, 22, 33, 44, 55, 77, 55, 32, 77, 88})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{27, 1, 1, 27}, []int{27, 1, 1, 27})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{23, 9, 12, 15, 6, 3, 8, 54, 18}, []int{8, 9, 12, 15, 6, 3, 23, 54, 18})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{9, 12, 25, 27, 30, 33, 25}, []int{9, 12, 25, 25, 30, 33, 27})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{69, 18}, []int{69, 18})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{27, 1, 1, 1, 1, 4, 27, 1}, []int{1, 1, 1, 27, 1, 4, 27, 1})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{3, 26, 6, 20, 9, 12, 15, 25, 27, 30, 33, 18, 60, 36}, []int{3, 26, 6, 15, 9, 12, 20, 25, 27, 30, 33, 18, 60, 36})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{2, 2, 35, 1, 3, 7, 8, 9, 10}, []int{1, 2, 35, 2, 3, 7, 8, 9, 10})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{46, 32, 77, 22, 18, 57, 77, 88, 66, 18, 54}, []int{18, 32, 77, 22, 18, 57, 46, 88, 66, 77, 54})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{11, 22, 100, 33, 44, 55, 66, 77, 88, 88, 32, 99, 77, 77, 11}, []int{11, 22, 100, 33, 44, 55, 66, 77, 88, 77, 32, 99, 88, 77, 11})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{5, 10, 20, 15, 20, 25, 35, 40, 47, 45, 50, 55, 60}, []int{5, 10, 20, 15, 20, 25, 35, 40, 47, 45, 50, 55, 60})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{1, 2, 3, 6, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 57, 15}, []int{1, 2, 3, 6, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 57, 15})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{9, 12, 15, 6, 21, 8, 13, 26, 18, 12, 13}, []int{6, 12, 15, 9, 21, 8, 12, 26, 18, 13, 13})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{11, 22, 33, 44, 55, 77, 88, 99, 77}, []int{11, 22, 33, 44, 55, 77, 88, 99, 77})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{27, 1, 1, 1, 4, 27, 1}, []int{1, 1, 1, 1, 4, 27, 27})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{11, 33, 44, 55, 66, 77, 88, 32, 77, 11}, []int{11, 33, 44, 11, 66, 77, 55, 32, 77, 88})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{2, 3, 8, 8, 9, 10, 9}, []int{2, 3, 8, 8, 9, 10, 9})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{9, 12, 15, 6, 21, 8, 40, 26, 18, 12, 13}, []int{6, 12, 15, 9, 21, 8, 12, 26, 18, 40, 13})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{27, 1, 1, 1, 1, 11, 4, 27, 1}, []int{1, 1, 1, 4, 1, 11, 27, 27, 1})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{33}, []int{33})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{11, 23, 33, 44, 55, 77, 88, 99, 77}, []int{11, 23, 33, 44, 55, 77, 88, 99, 77})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{47, 32, 77, 22, 18, 57, 26, 66, 54}, []int{22, 32, 77, 26, 18, 57, 47, 66, 54})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{9, 12, 15, 6, 8, 10, 23, 7, 23, 8}, []int{6, 12, 15, 8, 8, 10, 9, 7, 23, 23})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 11, 6, 12, 13, 15, 3, 13}, []int{1, 2, 3, 4, 5, 6, 7, 45, 9, 11, 6, 12, 13, 15, 3, 13})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{47, 32, 77, 22, 18, 47, 57, 88, 66, 54}, []int{22, 32, 77, 47, 18, 47, 54, 88, 66, 57})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{9, 12, 15, 6, 3, 9, 13, 18, 7}, []int{6, 12, 15, 9, 3, 9, 13, 18, 7})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{77, 4, 20, 15, 18, 13, 7}, []int{7, 4, 20, 15, 18, 13, 77})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{3, 1, 2, 3, 4, 5, 6, 7, 9, 12, 14, 15, 21, 3, 13, 13}, []int{3, 1, 2, 3, 4, 5, 6, 7, 9, 12, 14, 15, 13, 3, 13, 21})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{1, 2, 3, 4, 3, 5, 6, 7, 45, 9, 11, 6, 12, 13, 15, 3, 13, 3}, []int{1, 2, 3, 3, 3, 5, 4, 7, 45, 6, 11, 6, 9, 13, 15, 12, 13, 3})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{54, 3, 11, 7, 8, 9}, []int{7, 3, 11, 54, 8, 9})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 88, 11, 12, 13, 14, 15}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 88, 11, 12, 13, 14, 15})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{2, 4, 66, 15, 18, 13, 7}, []int{2, 4, 66, 7, 18, 13, 15})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{11, 33, 44, 55, 88, 99, 77}, []int{11, 33, 44, 55, 88, 99, 77})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{1, 2, 3, -3, 5, 1, 0, -8, 9, -12, 7, 6}, []int{-12, 2, 3, -3, 5, 1, 0, -8, 9, 1, 7, 6})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, 1, 13, 6, -2, 19}, []int{-2, 2, 7, 1, 3, -7, 5, 8, 0, 9, 13, 6, 11, 19})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{9, 12, 3, 6, 15, 0, -3, -6, 18, 21, 30, -9}, []int{-3, 12, 3, 6, 15, 0, 9, -6, 18, 21, 30, -9})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 800, -200, -901, 900, 1000})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10}, []int{-9, 9, 8, -6, 6, 5, -3, 3, 2, 1, -1, -2, 4, -4, -5, 7, -7, -8, 10, -10})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{5}, []int{5})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{9, 0, 6, 3, 12}, []int{3, 0, 6, 9, 12})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{19, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20}, []int{3, 0, 2, 6, 4, 5, 9, 7, 8, 12, 10, 11, 15, 13, 14, 18, 16, 17, 19, 19, 20})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{9, 0, 6, 3, 12, 3}, []int{3, 0, 6, 9, 12, 3})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 0})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 14, 0})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 0, 3}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 0, 3})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 6}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 9, 16, 7, 6})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 5, 1}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 5, 7})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{9, 12, 3, 6, 15, 0, -3, 18, 21, 30, -9}, []int{-3, 12, 3, 6, 15, 0, 9, 18, 21, 30, -9})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{9, 0, -1, 6, -4, 3, 12}, []int{6, 0, -1, 9, -4, 3, 12})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{9, 0, -1, 6, -4, 3, 12, 3}, []int{6, 0, -1, 9, -4, 3, 12, 3})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 1, 8, 14, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 8, 14, 1})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 6}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 14, 0, 6})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, 6}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7, 6})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{9, 0, 6, 500, 3, 12, 3}, []int{3, 0, 6, 9, 3, 12, 500})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{9, 6, 500, 3, 12, 3}, []int{3, 6, 500, 9, 12, 3})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{-4, 7, 3, -6, 3, 0, -8, 2, 1, 8, 14, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 2, 1, 8, 14, 0})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{-4, 7, 3, -6, 1000, 0, -8, 6, 2, 0, 1}, []int{-8, 7, 3, -6, 1000, 0, -4, 6, 2, 0, 1})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{9, 0, -1, 6, -4, -5, 3, 12}, []int{3, 0, -1, 6, -4, -5, 9, 12})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{1, 2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12}, []int{-3, 2, 3, 1, 5, 1, 6, 16, -8, 9, -12, 7, 16, -12})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 4, 6}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 6, 0, 4, 14})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, 0, 6, -8}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 6, 14, 0, 8, -8})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 20}, []int{2, 0, -901, 5, 3, 4, 8, 6, 7, 11, 9, 10, 14, 12, 13, 17, 15, 16, 19, 18, 19, 21, 20})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, -901, 800, 1000, 0, -277}, []int{0, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 900, -901, 800, 1000, 0, -277})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, -8, 0}, []int{-8, 7, 3, -8, 3, 0, -6, 6, 2, -4, 1, 8, 0, 0})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{-4, 7, 3, -6, 1000, 0, -8, 6, 2, 289, 1}, []int{-8, 7, 3, -6, 1000, 0, -4, 6, 2, 289, 1})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{1, 2, 3, -7, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1}, []int{-12, 2, 3, -7, 5, 1, 0, -8, 9, 1, 7, 6, 6, 1})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 145, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 21, 20}, []int{2, 0, -901, 5, 3, 4, 8, 6, 7, 11, 9, 10, 14, 12, 13, 18, 15, 16, 19, 19, 21, 20})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277}, []int{-277, 500, 6, 0, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 900})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{300, 500, 6, 7, 8, 289, 21, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{4, 500, 6, 7, 8, 289, 21, -105, -277, 104, 200, 3, 300, 5, 700, 800, -200, -901, 900, 1000})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{1, 2, 3, -3, 5, 1, 0, 4, 9, -12, 7, 6}, []int{-12, 2, 3, -3, 5, 1, 0, 4, 9, 1, 7, 6})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 6, 16}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 9, 16, 7, 6, 16})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
	check(t, 150, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, -12}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7, -12})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 151, []int{1, 2, 3, 6, 1, 0, -8, 9, -12, 7, 6, 5, 1, 1}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 6, 6, 5, 7, 1})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 20}, []int{2, 0, -901, 5, 3, 4, 8, 6, 7, 12, 10, 11, 15, 13, 14, 18, 16, 17, 19, 19, 21, 20})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{-4, 7, 3, -6, 1000, 0, -8, -6, 8, 6, 2, 289, 1, 7}, []int{-8, 7, 3, -6, 1000, 0, -4, -6, 8, 1, 2, 289, 6, 7})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{1, 2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16}, []int{-3, 2, 3, 1, 5, 1, 6, 16, -8, 9, -12, 7, 16, -12, 16})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{300, 500, 6, 17, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277}, []int{-277, 500, 6, 0, 8, 289, 17, -105, -277, 20, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 900})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{19, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 18, 19, 20}, []int{3, 0, 2, 6, 4, 5, 9, 7, 8, 12, 10, 11, 15, 13, 14, 19, 16, 18, 19, 20})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{19, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11}, []int{3, 0, 2, 6, 4, 5, 9, 7, 8, 11, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 19})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{1, 2, 3, 5, 1, 0, -8, 9, 0, -12, 7, 6, 6, 1, -12}, []int{-12, 2, 3, -8, 1, 0, 1, 9, 0, 5, 7, 6, 6, 1, -12})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 11}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 11})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{1, 2, 3, -3, 5, 1, -8, 16, 16, -8, 14, 9, -12, 7, 6, -12}, []int{-12, 2, 3, -12, 5, 1, -8, 16, 16, -8, 14, 9, -3, 7, 6, 1})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{9, 0, 8, -1, 6, -4, -5, 12}, []int{-5, 0, 8, -1, 6, -4, 9, 12})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{1, 2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -13}, []int{-3, 2, 3, 1, 5, 1, 6, 16, -8, 9, -12, 7, 16, -13})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{9, 0, 6, 3, 3, 12, 2}, []int{2, 0, 6, 3, 3, 12, 9})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{1, 2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 7}, []int{-3, 2, 3, 1, 5, 1, 6, 16, -8, 9, -12, 7, 16, -12, 7})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, 6}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 800, -200, -901, 900, 1000, 6})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{9, 0, 3, -4, 9, -5, 3, 12, -4}, []int{-4, 0, 3, 3, 9, -5, 9, 12, -4})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{1, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12}, []int{-12, 3, -3, -12, 1, 16, 1, -8, 9, 5, 7, 6, 16})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 1, 8, 800, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 8, 800, 1})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, 1, 13, 6, -2, 19, 13}, []int{-2, 2, 7, 1, 3, -7, 5, 8, 0, 9, 13, 6, 11, 19, 13})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{9, 0, 3, -4, 9, -5, 1, 12, -4}, []int{-4, 0, 3, 1, 9, -5, 9, 12, -4})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{300, 500, 6, 7, 200, 7, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, 6}, []int{-901, 500, 6, -277, 200, 7, 3, 20, -105, 6, 104, 200, 7, 4, 5, 289, 900, -200, 300, 800, 1000, 700})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{9, 0, 3, -4, 9, 289, 3, 12, 900, 3}, []int{-4, 0, 3, 3, 9, 289, 3, 12, 900, 9})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{19, 0, -901, 2, 3, 4, 5, 6, 16, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 21, 20}, []int{2, 0, -901, 5, 3, 4, 7, 6, 16, 10, 8, 9, 14, 11, 12, 17, 15, 16, 19, 18, 19, 21, 20})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{1, 2, 3, 1, 0, -8, 9, -12, 7, 6, 6, 1}, []int{1, 2, 3, 1, 0, -8, 6, -12, 7, 9, 6, 1})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{-4, 7, 3, 3, 0, -8, 2, 1, 8, 14, 0}, []int{-4, 7, 3, 2, 0, -8, 3, 1, 8, 14, 0})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{9, 0, 8, -1, 6, -4, -5, 12, 0}, []int{-5, 0, 8, -1, 6, -4, 9, 12, 0})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{900, 2, 7, 11, 9, 3, -7, 11, 8, 0, 1, 13, 6, -2, 19}, []int{-7, 2, 7, 0, 9, 3, 6, 11, 8, 11, 1, 13, 900, -2, 19})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, -3, 900, 18, -901, 800, 1000, 0, -277}, []int{-901, 500, 6, -3, 8, 289, 0, -105, -277, 0, 200, 3, 7, 5, 700, 20, 900, 18, 104, 800, 1000, 300, -277})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{-4, 7, 3, -6, 3, 0, -8, 5, 2, 0, 1, 8, 14, 0, 6}, []int{-8, 7, 3, -6, 3, 0, -4, 5, 2, 0, 1, 8, 14, 0, 6})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, -1, 6, -8, 6}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 6, 14, -1, 8, -8, 6})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 6, -12, 7}, []int{-12, 2, 3, -12, 5, 1, -3, -8, 9, 1, 7, 6, 16, 7})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{-4, 7, 3, -6, 3, 0, -8, 2, 1, 8, 14, 0, 2}, []int{-8, 7, 3, -6, 3, 0, -4, 2, 1, 2, 14, 0, 8})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{0, 0, 6, 3, 12}, []int{0, 0, 6, 3, 12})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 0, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 0, 0})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{7, 3, -6, 3, 0, -8, 6, 2, 1, 8, 14, 1}, []int{3, 3, -6, 6, 0, -8, 7, 2, 1, 8, 14, 1})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{-4, 7, -6, 3, 0, -8, 6, 2, 0, 1, 8, 0, 3}, []int{-4, 7, -6, 1, 0, -8, 3, 2, 0, 3, 8, 0, 6})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 18, 19, 21, 20, 6}, []int{2, 0, -901, 5, 3, 4, 6, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 18, 19, 21, 20, 19})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 19, 1, 8, -200, 0, 6}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 19, 1, 6, -200, 0, 8})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{9, 6, 500, 3, 12, 20}, []int{3, 6, 500, 9, 12, 20})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, -12, -8}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7, -12, -8})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{8, 7, 3, -6, 1000, 0, -8, 6, 2, 0, 1}, []int{-8, 7, 3, -6, 1000, 0, 0, 6, 2, 8, 1})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{-4, 7, 3, -6, 3, 0, -8, 5, 2, 0, 1, 8, 14, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 5, 2, 0, 1, 8, 14, 0})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{-4, 7, 1, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 16, 0, 4, 6, 1}, []int{-4, 7, 1, 0, -6, 3, 2, -8, 6, 3, 0, 1, 4, 16, 0, 8, 6, 1})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{1, 2, -3, 5, 1, 0, 4, 9, -12, 7, 6}, []int{1, 2, -3, 4, 1, 0, 5, 9, -12, 7, 6})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{-4, 7, 3, -6, 0, -8, 7, 2, 1, 8, 14, 0, 6, -8}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 7, 14, 0, 8, -8})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -3, -4, -5, -6, -7, -8, -9, -10}, []int{-10, 9, 8, -7, 6, 5, -4, 3, 2, 1, -1, -3, 4, -5, -6, 7, -8, -9, 10})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{300, 500, 6, 7, 8, 289, 21, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-200, 500, 6, 5, 8, 289, 7, -105, -277, 21, 200, 4, 104, 700, 900, 300, -901, 800, 1000})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{-4, 7, 3, 3, 0, -7, 1, 8, 14, 0}, []int{-4, 7, 3, 0, 0, -7, 1, 8, 14, 3})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{-4, 7, 3, -10, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 4, 6}, []int{-10, 7, 3, -8, 3, 0, -4, 6, 2, 0, 1, 8, 6, 0, 4, 14})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
	check(t, 200, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 6, 1, 16}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 9, 1, 7, 6, 16, 16})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 201, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, -13}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7, -13})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 4, -12, 7}, []int{-12, 2, 3, -12, 5, 1, -3, -8, 9, 1, 7, 4, 16, 7})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{1, 2, 3, -3, 5, 1, 0, 18, 4, 9, -12, 0, 7, 6}, []int{-3, 2, 3, 0, 5, 1, 1, 18, 4, 7, -12, 0, 9, 6})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, -13, 9}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7, -13, 9})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{9, -5, 0, -1, 6, -4, -5, 3, 12, 0}, []int{-5, -5, 0, -1, 6, -4, 0, 3, 12, 9})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{2, -3, 5, 1, 0, 18, 4, 9, -12, 0, 7, 6}, []int{0, -3, 5, 1, 0, 18, 2, 9, -12, 4, 7, 6})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{-8, 9, 12, 3, 6, 15, 0, -3, -6, 18, 21, 30, -9}, []int{-9, 9, 12, -8, 6, 15, 0, -3, -6, 3, 21, 30, 18})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{300, 500, 6, 7, 200, 7, 289, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, 6}, []int{4, 500, 6, 7, 200, 7, 104, -105, -277, 289, 200, 3, 300, 5, 700, 800, -200, -901, 900, 1000, 6})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, -4, 6, 1, 6}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, -4, 6, 7, 6})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{9, 6, 500, 3, 11, 3}, []int{3, 6, 500, 9, 11, 3})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{5, 2, 9, 3, -7, 8, 8, 0, 1, 13, 6, -2, 19}, []int{3, 2, 9, 5, -7, 8, 8, 0, 1, 13, 6, -2, 19})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, 1, -1, 13, 11, 6, -2, 104, 13}, []int{1, 2, 7, 5, 3, -7, 9, 8, 0, 11, -1, 13, 11, 6, -2, 104, 13})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{-4, 7, 3, -6, 1000, 0, -8, 6, 290, 2, 289, 1, 1000}, []int{-8, 7, 3, -6, 1000, 0, -4, 6, 290, 2, 289, 1, 1000})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{1, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, 6}, []int{1, 3, 5, 1, 0, -8, 6, -12, 7, 6, 6, 1, 9})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277, -277}, []int{-277, 500, 6, 0, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 900, -277})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{-4, 7, 3, -6, 3, 0, -8, -7, 2, 0, 1, 8, 0, 0}, []int{-8, 7, 3, -6, 3, 0, -4, -7, 2, 0, 1, 8, 0, 0})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{1, 2, 3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16}, []int{-12, 2, 3, -12, 1, 16, 1, -8, 9, 5, 7, 6, 16, 16})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{1, 2, 3, -3, 2, 1, 0, -8, 9, -12, 7, 6}, []int{-12, 2, 3, -3, 2, 1, 0, -8, 9, 1, 7, 6})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{1, 2, 3, -3, 5, 1, 16, 16, 9, -12, 7, 6, -12, 7}, []int{-12, 2, 3, -12, 5, 1, -3, 16, 9, 1, 7, 6, 16, 7})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{9, 0, 3, -4, 9, 289, 3, 12, 3}, []int{-4, 0, 3, 3, 9, 289, 9, 12, 3})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16}, []int{-12, 3, -3, -12, 1, 16, 2, -8, 9, 5, 7, 6, 16, 16})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{300, 500, 6, 7, 289, 20, -105, -277, 200, 19, 3, 0, 5, 700, -3, 900, 18, -901, 800, 1000, 0, -277}, []int{-277, 500, 6, -105, 289, 20, 5, -277, 200, 7, 3, 0, 19, 700, -3, 300, 18, -901, 800, 1000, 0, 900})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 1, 800, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 1, 800, 0})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{0, 0, 300, 6, 3, 12, 0}, []int{0, 0, 300, 0, 3, 12, 6})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{1, 2, 3, 5, 1, 0, -8, 9, 0, -12, 7, 6, 6, 1, -12, 1}, []int{-12, 2, 3, -8, 1, 0, 1, 9, 0, 1, 7, 6, 5, 1, -12, 6})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{9, 0, 8, -1, 6, -4, 12}, []int{-1, 0, 8, 9, 6, -4, 12})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{-4, 7, 3, -6, 3, 900, 0, -8, 6, 2, 0, 1, 8}, []int{-6, 7, 3, -4, 3, 900, 0, -8, 6, 2, 0, 1, 8})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{9, 0, 30, 8, -1, 6, -4, -5, 12}, []int{-4, 0, 30, 8, -1, 6, 9, -5, 12})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{9, 0, 30, 8, -1, 6, -3, -4, -5, 12}, []int{-3, 0, 30, 8, -1, 6, 9, -4, -5, 12})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -6}, []int{-9, 9, 8, -6, 6, 5, -3, 3, 2, 1, -1, -2, 4, -4, -5, 7, -7, -8, 10, -10, -6})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{9, 0, 6, 5, 500, 3, 12}, []int{5, 0, 6, 9, 500, 3, 12})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16, 7}, []int{-12, 3, -3, -12, 1, 16, 2, -8, 9, 5, 7, 6, 16, 16, 7})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{1, 2, 3, 5, 1, 16, 16, -8, 9, -12, 7, 4, 6, -12, 16}, []int{-12, 2, 3, 1, 1, 16, 5, -8, 9, 6, 7, 4, 16, -12, 16})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, 0, 6, -8, 14}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 6, 14, 0, 8, -8, 14})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{9, 0, 3, 3, -4, 9, 289, 3, 12, 3}, []int{3, 0, 3, 3, -4, 9, 9, 3, 12, 289})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{1, 2, 3, -3, 5, 1, 16, 15, 16, 9, -12, 7, 6, -12, 7}, []int{-3, 2, 3, 1, 5, 1, 6, 15, 16, 9, -12, 7, 16, -12, 7})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{-4, 7, 3, -6, 3, 900, 0, -8, 6, 2, 0, 1, 9}, []int{-6, 7, 3, -4, 3, 900, 0, -8, 6, 2, 0, 1, 9})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{1, 2, 3, 5, 1, -1, -8, 9, -12, 7, -7, 0, 6, 6, 1, 16, -8}, []int{-8, 2, 3, 1, 1, -1, 5, 9, -12, 6, -7, 0, 7, 6, 1, 16, -8})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{1, 2, 3, -3, 5, 1, 16, 16, 9, -12, 7, 6, -2, 7}, []int{-12, 2, 3, -3, 5, 1, -2, 16, 9, 1, 7, 6, 16, 7})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 105, 4, 5, 700, 900, -200, -901, 800, 1000, 6}, []int{-901, 500, 6, 6, 8, 289, 7, -105, -277, 20, 200, 3, 104, 4, 5, 105, 900, -200, 300, 800, 1000, 700})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{9, 0, 30, -200, 8, -1, -9, -3, -4, -5, 12}, []int{-200, 0, 30, -9, 8, -1, -5, -3, -4, 9, 12})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{900, 2, 7, 11, 9, 3, -7, 8, 0, 1, -12, 6, -2, 19, 13}, []int{-7, 2, 7, -2, 9, 3, 1, 8, 0, 11, -12, 6, 900, 19, 13})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{-4, 7, 3, -6, 3, 0, 6, 2, 0, 1, 8, 0, 0}, []int{-6, 7, 3, -4, 3, 0, 0, 2, 0, 1, 8, 0, 6})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{1, 2, 3, -3, 5, 1, 0, 4, 9, 0, 7, 6, 0}, []int{-3, 2, 3, 0, 5, 1, 0, 4, 9, 0, 7, 6, 1})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{1, 2, 3, -3, 5, 1, 16, 16, 10, -12, 7, 6, -2, 7}, []int{-12, 2, 3, -3, 5, 1, -2, 16, 10, 1, 7, 6, 16, 7})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{19, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11, 16}, []int{3, 0, 2, 6, 4, 5, 9, 7, 8, 11, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 19, 16})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{1, 1, 2, 3, 5, 1, 0, -8, 9, 0, -12, 7, 6, 6, 1, -12, 1}, []int{-12, 1, 2, 0, 5, 1, 0, -8, 9, 1, -12, 7, 3, 6, 1, 6, 1})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{300, 500, 6, 7, 8, 289, 21, -6, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, 8}, []int{-901, 500, 6, -277, 8, 289, 3, -6, -105, 7, 104, 200, 8, 4, 5, 21, 900, -200, 300, 800, 1000, 700})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 4, 6, 8}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 6, 0, 4, 14, 8})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
	check(t, 250, []int{-4, 7, 3, -6, 1000, 0, 6, 2, 0, 1}, []int{-6, 7, 3, -4, 1000, 0, 1, 2, 0, 6})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 251, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, -8, 0, 5, 11, 900, 18, -901, 800, 1000, 0, -277, -277, 500}, []int{-277, 500, 6, 0, 8, 289, 7, -105, -277, 20, 200, -8, 104, 5, 11, 300, 18, -901, 800, 1000, 0, 900, -277, 500})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 105, 8, -8, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 105, 8, -8, 0})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{-4, 7, 1, 3, -6, 3, 0, -8, 6, 2, 0, 1, 16, 8, 16, 0, 4, 1, 0}, []int{-4, 7, 1, 0, -6, 3, 0, -8, 6, 0, 0, 1, 2, 8, 16, 3, 4, 1, 16})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -8}, []int{-9, 9, 8, -6, 6, 5, -3, 3, 2, 1, -1, -2, 4, -4, -5, 7, -7, -8, 10, -10, -8})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{-4, 7, 3, -6, 3, 0, 7, -8, -7, 2, 0, 1, 20, 0, 0}, []int{-6, 7, 3, -4, 3, 0, 2, -8, -7, 7, 0, 1, 20, 0, 0})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -8, -901, 800, 1000, 0, -277}, []int{-901, 500, 6, 0, 8, 289, 0, -105, -277, 7, 200, 3, 20, 5, 700, 104, 18, -8, 300, 800, 1000, 900, -277})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 1, 8, 14}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 1, 8, 14})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{-5, 1, 2, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16, 1, 5}, []int{-5, 1, 2, -3, 5, 1, 1, 16, -8, 6, -12, 7, 9, -12, 16, 16, 5})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{1, 2, 3, -3, 5, 1, 0, 18, 9, -12, 0, 7, 6, 3}, []int{-12, 2, 3, -3, 5, 1, 0, 18, 9, 1, 0, 7, 6, 3})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{-4, 7, 9, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 4, 6}, []int{-8, 7, 9, -6, 3, 0, -4, 6, 2, 0, 1, 8, 6, 0, 4, 14})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{9, 0, 289, -200, 8, -1, -9, -3, -4, -5, 12, 9}, []int{-200, 0, 289, -9, 8, -1, -5, -3, -4, 9, 12, 9})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{1, 2, 3, -3, 5, 1, 16, 16, -8, 4, 9, -12, 7, 6, -12, 16}, []int{-3, 2, 3, 1, 5, 1, 4, 16, -8, 7, 9, -12, 16, 6, -12, 16})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{19, 0, 2, 4, 3, 4, 5, 6, 7, -9, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11, 16}, []int{-9, 0, 2, 4, 3, 4, 5, 6, 7, 11, 9, 10, 14, 12, 13, 17, 15, 16, 19, 18, 19, 20, 11, 16})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{-4, 7, 9, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 4, 6, 9}, []int{-8, 7, 9, -6, 3, 0, -4, 6, 2, 0, 1, 8, 6, 0, 4, 14, 9})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{-4, 7, 3, -6, 3, 0, 7, -8, -7, 2, 0, 1, 20, 0, 0, 1}, []int{-6, 7, 3, -4, 3, 0, 1, -8, -7, 2, 0, 1, 7, 0, 0, 20})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{-4, 7, 3, 105, 0, -8, 7, 2, 1, 8, 14, 0, 6, -8}, []int{-4, 7, 3, 6, 0, -8, 7, 2, 1, 8, 14, 0, 105, -8})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{9, -1, 700, -1, 6, -4, 3, 11, 3, -1}, []int{-1, -1, 700, -1, 6, -4, 3, 11, 3, 9})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{1, 2, 3, 11, 5, 1, 16, -8, 9, -11, 7, 4, -12, 7, 7}, []int{-12, 2, 3, -11, 5, 1, 1, -8, 9, 11, 7, 4, 16, 7, 7})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{1, 2, 3, -3, 5, 300, 4, 9, 0, 7, 6, 0}, []int{-3, 2, 3, 1, 5, 300, 4, 9, 0, 7, 6, 0})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{-4, 1, 3, -6, 3, 0, -8, 6, 2, 0, 1, 16, 8, 16, 0, 4, 1, 0}, []int{-8, 1, 3, -6, 3, 0, -4, 6, 2, 0, 1, 16, 4, 16, 0, 8, 1, 0})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{9, 0, -4, 3, 12, 3}, []int{3, 0, -4, 9, 12, 3})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{9, 12, 3, 6, 15, 0, -3, 18, 30, -9, -9}, []int{-9, 12, 3, -3, 15, 0, 6, 18, 30, 9, -9})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{9, 0, 8, -1, 6, -4, -5, 12, 0, 8}, []int{-5, 0, 8, -1, 6, -4, 8, 12, 0, 9})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, -1, 5, 700, 900, -901, 800, 1000, 6, 0, -277}, []int{-277, 500, 6, -1, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, -901, 800, 900, 6, 0, 1000})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 105, 2, 8, -8, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 105, 0, 8, -8, 2})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{0, -1, 6, -4, 3, 12, -4}, []int{-4, -1, 6, -4, 3, 12, 0})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{2, 3, -3, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16, 7}, []int{-8, 3, -3, 1, 16, 16, 2, 9, -12, 7, 6, -12, 16, 7})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{9, 0, 3, -3, -4, 0, 9, -5, 3, -4, 3}, []int{-4, 0, 3, -3, -4, 0, 9, -5, 3, 9, 3})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{1, 2, 3, -3, 5, 1, 0, 0, 9, 0, 7, 6, 0}, []int{-3, 2, 3, 0, 5, 1, 0, 0, 9, 0, 7, 6, 1})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{9, 0, 3, -4, -5, 1, 12, -4}, []int{-4, 0, 3, 9, -5, 1, 12, -4})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 6, 16, 9}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 9, 16, 7, 6, 16, 9})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, 6, 6, -8, 14}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 6, 14, 6, 8, -8, 14})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{-4, 7, 105, 3, 3, 0, 7, -8, -2, 2, 0, 1, 20, 0, 0, 1}, []int{-4, 7, 105, 1, 3, 0, 2, -8, -2, 3, 0, 1, 7, 0, 0, 20})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{-4, 7, 9, -6, 3, 0, 6, 2, 0, 1, 8, 14, 0, 4, 6}, []int{-6, 7, 9, -4, 3, 0, 0, 2, 0, 1, 8, 14, 6, 4, 6})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{9, 0, 8, -2, -1, 6, -4, 13, 12, 0, 8}, []int{-4, 0, 8, -2, -1, 6, 0, 13, 12, 9, 8})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{9, 0, 6, 3, 3, 2}, []int{3, 0, 6, 9, 3, 2})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, 6, 6, -8, 14, 0}, []int{-6, 7, 3, -4, 0, -8, 0, 2, 1, 6, 14, 6, 6, -8, 14, 8})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{1, 2, 3, -3, 5, 300, 5, 9, 0, 7, 6, 0}, []int{-3, 2, 3, 1, 5, 300, 5, 9, 0, 7, 6, 0})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{0, 0, 1, 1, 0}, []int{0, 0, 1, 1, 0})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{1, 2, 3, -3, 5, 1, 8, 0, 4, 9, 0, 7, 6, 0}, []int{-3, 2, 3, 1, 5, 1, 6, 0, 4, 8, 0, 7, 9, 0})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{-4, 3, 105, 3, 14, 0, -8, 6, 2, 0, 1, 8, 14, 0, 6}, []int{-8, 3, 105, -4, 14, 0, 0, 6, 2, 3, 1, 8, 14, 0, 6})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{-4, 8, 3, -6, 0, -8, 6, 2, 1, 8, 14, 6, 6, -8, 14, 0}, []int{-6, 8, 3, -4, 0, -8, 0, 2, 1, 6, 14, 6, 6, -8, 14, 8})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{30, 1, 2, 3, -3, 5, 1, 16, 16, -8, 4, 9, -12, 7, 6, -12, 16}, []int{-12, 1, 2, -12, -3, 5, -8, 16, 16, 1, 4, 9, 3, 7, 6, 30, 16})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{9, 13, 0, 3, -4, 9, 289, 3, 12, 900, 3}, []int{3, 13, 0, 9, -4, 9, 289, 3, 12, 900, 3})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{-4, 7, 3, -6, -13, 3, 0, -8, 6, 2, 0, 1, 8, -8, 8}, []int{-6, 7, 3, -4, -13, 3, 0, -8, 6, 2, 0, 1, 8, -8, 8})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{16, 7, 3, -6, 3, 0, -8, 6, 2, 1, 8, 14}, []int{-8, 7, 3, -6, 3, 0, 1, 6, 2, 16, 8, 14})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{-4, 7, 3, -6, 1000, 0, -8, -6, 8, 6, 2, 289, 1, 7, -8}, []int{-8, 7, 3, -6, 1000, 0, -4, -6, 8, 1, 2, 289, 6, 7, -8})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{1, 2, 3, 5, 1, 16, -11, 16, -8, 9, -12, 7, 6, -12, 16}, []int{-11, 2, 3, 1, 1, 16, 5, 16, -8, 6, -12, 7, 9, -12, 16})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{1, 2, -3, 5, 1, 0, 6, 4, 9, -12, 7, 6}, []int{-12, 2, -3, 1, 1, 0, 5, 4, 9, 6, 7, 6})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
	check(t, 300, []int{9, 0, 6, 15, 3, 9, 15}, []int{9, 0, 6, 15, 3, 9, 15})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 301, []int{9, 0, -1, 6, -4, 3, 12, -4}, []int{6, 0, -1, 9, -4, 3, 12, -4})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{9, 12, 3, 6, 15, 4, 0, -3, 18, 30, -9, -9}, []int{0, 12, 3, 6, 15, 4, 9, -3, 18, 30, -9, -9})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{1, 2, 3, -3, 5, 1, 0, 0, 9, 0, 7, 0}, []int{-3, 2, 3, 0, 5, 1, 0, 0, 9, 1, 7, 0})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{9, 6, 500, 3, 11, 16}, []int{3, 6, 500, 9, 11, 16})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{-105, 0, 30, -200, 8, -1, -9, -3, -4, -5, 12}, []int{-200, 0, 30, -105, 8, -1, -9, -3, -4, -5, 12})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{-4, 290, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0}, []int{-8, 290, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 14, 0})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 6, 1}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 1, 0, 6, 14})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 4, -12, 7, 7, 4}, []int{-12, 2, 3, -12, 5, 1, -3, -8, 9, 1, 7, 4, 4, 7, 7, 16})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, 104, -13, 9}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, 6, 6, 7, 104, -13, 9})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{-4, 7, 3, -6, 1000, 700, 6, 0, 1}, []int{-6, 7, 3, -4, 1000, 700, 6, 0, 1})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, 700, 1, 13, 6, -2, 19, 19, 13, 9}, []int{5, 2, 7, 6, 3, -7, 9, 8, 0, 11, 1, 13, 19, -2, 19, 700, 13, 9})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{900, 2, 7, 11, 9, 3, -7, 8, 0, 1, -12, 6, 200, -2, 19, 13}, []int{-7, 2, 7, 1, 9, 3, 11, 8, 0, 13, -12, 6, 200, -2, 19, 900})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{9, 0, -200, 8, -1, -9, -3, -4, -5, 12, 9}, []int{-3, 0, -200, 8, -1, -9, 9, -4, -5, 12, 9})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{-4, 7, 105, 3, 3, 0, 7, -8, -2, 2, 0, 1, 20, 0, 0, 0, 1}, []int{-4, 7, 105, 0, 3, 0, 2, -8, -2, 3, 0, 1, 7, 0, 0, 20, 1})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{9, 0, 3, -4, 9, -5, 1, 12, -4, 12}, []int{-4, 0, 3, 1, 9, -5, 9, 12, -4, 12})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{1, 2, 3, 5, 16, -11, 16, -8, 9, -12, 7, 6, -12, 16}, []int{-12, 2, 3, -12, 16, -11, 1, -8, 9, 5, 7, 6, 16, 16})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{9, 12, 0, 6, 3, 12, 3}, []int{3, 12, 0, 6, 3, 12, 9})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 6, 1, 0, 0}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 1, 0, 6, 14, 0, 0})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 19, 21, 20, 2}, []int{2, 0, -901, 5, 3, 4, 8, 6, 7, 11, 9, 10, 14, 12, 13, 17, 15, 16, 19, 17, 19, 21, 20, 2})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{-4, 8, 3, -6, 0, -8, 6, 2, 1, 8, 13, 6, 6, -8, 14, -6}, []int{-6, 8, 3, -6, 0, -8, -4, 2, 1, 6, 13, 6, 6, -8, 14, 8})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{9, 0, -1, 6, -4, 3, 900, 3}, []int{6, 0, -1, 9, -4, 3, 900, 3})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{-4, 8, 4, -6, 0, -8, 6, 2, 1, 8, 13, 6, 6, -8, 14, -6, 8}, []int{-6, 8, 4, -6, 0, -8, -4, 2, 1, 6, 13, 6, 6, -8, 14, 8, 8})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{9, 6, 500, 500, 3, 12, 20, 9}, []int{9, 6, 500, 20, 3, 12, 500, 9})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{-4, 7, 3, -6, 0, -8, 5, 2, 1, 8, 14, 0, 6, -8, 14}, []int{-6, 7, 3, -4, 0, -8, 5, 2, 1, 6, 14, 0, 8, -8, 14})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{9, 0, 6, 700, 12, 3}, []int{9, 0, 6, 700, 12, 3})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{10, 0, 8, -1, 6, -4, -5, 12, 0}, []int{-5, 0, 8, -1, 6, -4, 10, 12, 0})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{1, 2, 3, 5, 1, 0, -8, 9, 200, -12, 7, 6, 6, 1, -13, 9}, []int{-12, 2, 3, -8, 1, 0, 1, 9, 200, 5, 7, 6, 6, 1, -13, 9})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{1, 2, 3, -7, 105, 1, 0, -8, 9, -12, 7, 6, 6, 1}, []int{-12, 2, 3, -7, 105, 1, 0, -8, 9, 1, 7, 6, 6, 1})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{-4, 7, -6, 1000, 0, -8, 6, 290, 2, 289, 1, 1000}, []int{-4, 7, -6, 6, 0, -8, 289, 290, 2, 1000, 1, 1000})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{-4, 7, 3, -6, 3, -8, -7, 2, 0, 1, 8, 0}, []int{-7, 7, 3, -6, 3, -8, -4, 2, 0, 1, 8, 0})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{9, 0, 8, -1, 6, -4, -5, 12, 18, 12}, []int{-5, 0, 8, -1, 6, -4, 9, 12, 18, 12})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{1, 2, 3, -3, 5, 1, 0, 18, 4, 9, -12, 7, 6}, []int{-3, 2, 3, 0, 5, 1, 1, 18, 4, 6, -12, 7, 9})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{9, 12, 3, 6, 15, 0, -3, 30, -9, -9}, []int{-9, 12, 3, -3, 15, 0, 6, 30, -9, 9})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{-4, 7, 3, -6, 3, 0, -8, 6, 1, 8, 14}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 1, 8, 14})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{1, 3, -3, 5, 1, 16, -12, 7, 4, -12, 7}, []int{-12, 3, -3, -12, 1, 16, 1, 7, 4, 5, 7})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{1, 2, 3, -3, 5, 1, 0, 18, 4, 9, -12, 6}, []int{-3, 2, 3, 0, 5, 1, 1, 18, 4, 9, -12, 6})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{9, -5, 0, -1, 6, 19, -5, 3, 12, 0}, []int{-5, -5, 0, -1, 6, 19, 0, 3, 12, 9})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{-4, 6, 3, 3, 0, 6, 2, 1, 800, 0}, []int{-4, 6, 3, 0, 0, 6, 2, 1, 800, 3})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{9, 3, -4, 9, -5, 1, 12, 300, -4}, []int{9, 3, -4, 9, -5, 1, 12, 300, -4})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{-4, 7, 9, -6, 3, 11, -8, 6, 2, -11, 1, 8, 14, 0, 4, 6, 9, 2, 0}, []int{-11, 7, 9, -8, 3, 11, -6, 6, 2, -4, 1, 8, 0, 0, 4, 6, 9, 2, 14})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 342, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 18, 19, 104, 20, 6}, []int{2, 0, -901, 5, 3, 4, 6, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 18, 19, 104, 20, 19})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{-4, 7, 9, -6, 3, 11, -8, 6, 2, -11, 1, 8, 14, 0, 4, 6, 9, 2}, []int{-11, 7, 9, -8, 3, 11, -6, 6, 2, -4, 1, 8, 6, 0, 4, 14, 9, 2})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, -1, 5, 700, 900, -901, 800, 1000, 6, 0, -277, 500}, []int{-277, 500, 6, -1, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, -901, 800, 900, 6, 0, 1000, 500})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{19, 0, -901, 2, 3, 4, 5, 6, 16, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 21, 20, 4}, []int{2, 0, -901, 5, 3, 4, 7, 6, 16, 10, 8, 9, 14, 11, 12, 17, 15, 16, 19, 18, 19, 21, 20, 4})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{300, 500, 6, -10, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, -278, 700, 900, -901, 800, 1000, -105}, []int{-10, 500, 6, 4, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, -278, 700, 900, -901, 800, 1000, -105})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{9, 0, 3, -4, 12, 1, 12, -4}, []int{-4, 0, 3, 9, 12, 1, 12, -4})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{9, 6, 700, 12, 15, 0}, []int{9, 6, 700, 12, 15, 0})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{9, 0, -1, 6, 105, -5, 3, 12}, []int{3, 0, -1, 6, 105, -5, 9, 12})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
	check(t, 351, []int{300, 500, 6, 7, 8, 289, 21, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000, 300}, []int{-200, 500, 6, 5, 8, 289, 7, -105, -277, 21, 200, 4, 104, 700, 900, 300, -901, 800, 1000, 300})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-200, 500, 6, 5, 8, 289, 7, -105, -277, 20, 200, 4, 104, 700, 900, 300, -901, 800, 1000})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 353, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 1, 105, 8, -8, 0}, []int{-8, 7, 3, -8, 3, 0, -6, 6, 2, -4, 105, 8, 1, 0})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{-4, 18, 7, 3, -6, 3, 0, -8, 6, 1, 8, 14, 14}, []int{-4, 18, 7, 0, -6, 3, 1, -8, 6, 3, 8, 14, 14})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{-4, 7, 15, 3, 0, 105, -8, 2, 1, 8, 14, 0}, []int{-8, 7, 15, -4, 0, 105, 3, 2, 1, 8, 14, 0})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 4, 5, 700, -200, 900, -200, -901, 800, 1000}, []int{5, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 4, 300, 700, -200, 800, -200, -901, 900, 1000})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{2, 3, 5, 1, 0, -8, 9, 200, -12, 7, 6, 6, 1, -13, 7, 9}, []int{1, 3, 5, 1, 0, -8, 2, 200, -12, 7, 6, 6, 9, -13, 7, 9})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{300, 500, 6, -10, 8, 289, 20, -105, -277, 104, 200, 3, 4, 11, 5, -278, 700, 900, -901, 800, 1000, -105}, []int{-901, 500, 6, -278, 8, 289, -105, -105, -277, -10, 200, 3, 4, 11, 5, 20, 700, 900, 104, 800, 1000, 300})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{900, 2, 7, 11, 9, 3, -7, 11, 0, 1, 13, 6, -2, 19, 1}, []int{-7, 2, 7, -2, 9, 3, 1, 11, 0, 11, 13, 6, 900, 19, 1})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{300, 500, 6, 7, 289, 21, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-901, 500, 6, -105, 289, 21, 7, -277, 104, 200, 4, 5, 300, 900, -200, 700, 800, 1000})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{-4, 7, 3, -6, 3, 0, -8, -7, 2, 0, 1, 5, 500, 0, 0, -7, 3}, []int{-8, 7, 3, -7, 3, 0, -6, -7, 2, -4, 1, 5, 0, 0, 0, 500, 3})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{2, 3, -3, 1, 16, 16, -8, 9, -12, 19, 7, 6, -12, 16, 7}, []int{-12, 3, -3, -8, 16, 16, 1, 9, -12, 2, 7, 6, 19, 16, 7})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{1, 2, 3, -3, 5, 1, 0, 18, 4, 5, 9, -12, 7, 6}, []int{-3, 2, 3, 0, 5, 1, 1, 18, 4, 5, 9, -12, 7, 6})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{1, 2, 3, -3, 6, 300, 4, 9, 0, 7, 6, 0, -3}, []int{-3, 2, 3, -3, 6, 300, 1, 9, 0, 4, 6, 0, 7})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{1, 2, 3, 5, 16, -11, 16, -8, 9, -12, 7, -12, 16}, []int{-12, 2, 3, 1, 16, -11, 5, -8, 9, 16, 7, -12, 16})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{1, 2, 3, -3, 5, 1, 16, -8, 8, -12, 7, 6, 2, 16}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 8, 2, 7, 6, 16, 16})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{-4, 7, 14, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, -4, 7}, []int{-4, 7, 14, 0, -6, 3, 2, -8, 6, 3, 0, 1, 8, -4, 7})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{9, 0, 3, -4, 9, -5, 1, 12, -4, 11}, []int{-4, 0, 3, 1, 9, -5, 9, 12, -4, 11})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{9, 6, 500, 3, 1000, 11, 16}, []int{3, 6, 500, 9, 1000, 11, 16})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{9, 0, 3, -4, 9, -5, 1, 17, 12, -4, 12}, []int{-4, 0, 3, -4, 9, -5, 1, 17, 12, 9, 12})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{9, 0, 3, -4, 9, 289, 3, 900, 3}, []int{-4, 0, 3, 3, 9, 289, 9, 900, 3})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{2, 7, 11, 9, 3, -7, 11, 0, 1, 13, 7, -2, 19, 1}, []int{2, 7, 11, 9, 3, -7, 11, 0, 1, 13, 7, -2, 19, 1})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{9, 0, 6, 700, 12, 3, 3, 700}, []int{3, 0, 6, 9, 12, 3, 700, 700})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{1, 3, 5, 1, 0, -8, 9, -12, 7, 6, 6, 1, 6, 1}, []int{1, 3, 5, 1, 0, -8, 6, -12, 7, 6, 6, 1, 9, 1})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, 2, -12, 7, 7, 6, 1, 16}, []int{-3, 2, 3, 1, 5, 1, 2, -8, 9, 7, -12, 7, 16, 6, 1, 16})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{-4, 7, 1, 3, -6, 3, 0, -8, 6, 2, 0, 1, 16, 7, 16, 0, 4, 1, 0}, []int{-4, 7, 1, 0, -6, 3, 0, -8, 6, 0, 0, 1, 2, 7, 16, 3, 4, 1, 16})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{1, 2, 3, -3, 13, 1, 16, 16, 9, -12, 7, 6, -2, 7}, []int{-12, 2, 3, -3, 13, 1, -2, 16, 9, 1, 7, 6, 16, 7})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{9, 0, 30, 13, 8, -1, -9, -3, -4, -5, 12, -3}, []int{-9, 0, 30, -5, 8, -1, 9, -3, -4, 13, 12, -3})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 14, 0, 6, 8}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 8, 0, 6, 14})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, 289, -277}, []int{-277, 500, 6, 5, 8, 289, 7, -105, -277, 18, 3, 0, 20, 700, 900, 200, -901, 800, 300, 0, 289, 1000})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{300, 500, 6, 7, 289, 20, -105, -277, 200, 19, 3, 0, 5, 700, -3, 900, 18, -901, 800, 1001, 0, -277}, []int{-277, 500, 6, -105, 289, 20, 5, -277, 200, 7, 3, 0, 19, 700, -3, 300, 18, -901, 800, 1001, 0, 900})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{300, 500, 6, 17, 8, 289, 20, -105, 2, 104, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277}, []int{-277, 500, 6, 0, 8, 289, 17, -105, 2, 20, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 900})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{300, 500, 6, 7, 289, 20, -105, -277, 200, 19, 3, 699, 0, 5, 700, 900, 18, -901, 800, 1001, 0, -277}, []int{-277, 500, 6, -105, 289, 20, 0, -277, 200, 7, 3, 699, 19, 5, 700, 300, 18, -901, 800, 1001, 0, 900})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{1, 3, 5, 1, 0, -8, 9, -12, 7, -4, 6, 1, 6}, []int{-4, 3, 5, 1, 0, -8, 1, -12, 7, 6, 6, 1, 9})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 386, []int{1, 2, 3, 5, 1, -1, -8, 9, -12, 7, 6, 5, 1, 2}, []int{-8, 2, 3, 1, 1, -1, 1, 9, -12, 5, 6, 5, 7, 2})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, 289, -277, 18}, []int{-277, 500, 6, 5, 8, 289, 7, -105, -277, 18, 3, 0, 20, 700, 900, 200, -901, 800, 300, 0, 289, 1000, 18})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{19, 0, -901, 2, 3, 4, 5, 6, 16, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 21, 20, 16}, []int{2, 0, -901, 5, 3, 4, 7, 6, 16, 10, 8, 9, 14, 11, 12, 17, 15, 16, 19, 18, 19, 21, 20, 16})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{5, 2, 7, 9, 3, -7, 11, 8, 1, 13, 6, -2, 19, 8}, []int{5, 2, 7, 9, 3, -7, 11, 8, 1, 13, 6, -2, 19, 8})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{1, 2, 3, 4, 5, 6, 7, 9, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 11}, []int{1, 2, 3, 4, 5, 6, 7, 9, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 11})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{2, 3, -3, 1, 16, -8, 9, -12, 7, 6, -12, 16, 7}, []int{1, 3, -3, 2, 16, -8, 6, -12, 7, 7, -12, 16, 9})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 19, 21, 20, 200, 2}, []int{2, 0, -901, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 19, 19, 20, 200, 21})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{9, -5, 0, -1, 6, -4, -5, 3, 3, 12, 0}, []int{-5, -5, 0, -1, 6, -4, 9, 3, 3, 12, 0})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{-4, 3, -6, 3, 0, -8, 2, 1, 8, 14, 0, 2}, []int{-4, 3, -6, 2, 0, -8, 3, 1, 8, 14, 0, 2})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 10, 11, 9, 12, 13, 14, 15, 16, 17, 18, 19, 21, 20, 0}, []int{2, 0, -901, 5, 3, 4, 8, 6, 7, 9, 10, 11, 14, 12, 13, 17, 15, 16, 19, 18, 19, 21, 20, 0})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{9, 0, 6, -4, 3, 12}, []int{-4, 0, 6, 9, 3, 12})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{1, 2, 3, 11, 5, 1, 16, -8, 0, 9, -11, 7, -2, 4, -12, 7, 7}, []int{-2, 2, 3, 1, 5, 1, 7, -8, 0, 9, -11, 7, 11, 4, -12, 16, 7})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000, 6}, []int{-200, 500, 6, 5, 8, 289, 7, -105, -277, 20, 200, 4, 104, 700, 900, 300, -901, 800, 1000, 6})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{-4, 8, 3, -6, 0, -8, 6, 2, 1, 8, 13, 6, 6, -8, 14, -6, 6, 13}, []int{-6, 8, 3, -6, 0, -8, -4, 2, 1, 6, 13, 6, 6, -8, 14, 8, 6, 13})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
	check(t, 400, []int{1, 2, 3, 11, 5, 8, 1, 16, -8, 9, -11, 7, 4, -12, 7, 7, 7}, []int{1, 2, 3, 1, 5, 8, 4, 16, -8, 7, -11, 7, 9, -12, 7, 11, 7})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{2, 3, -3, 1, 16, -8, 9, -12, 7, 6, -4, 16, 7, 16}, []int{1, 3, -3, 2, 16, -8, 6, -12, 7, 7, -4, 16, 9, 16})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{1, 1, 2, 3, 5, 1, 0, -8, 9, 11, 0, -12, 7, 6, 6, 1, -12, 1, 1}, []int{0, 1, 2, 1, 5, 1, 1, -8, 9, 1, 0, -12, 3, 6, 6, 7, -12, 1, 11})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{900, 2, 7, 900, 9, 3, -7, 8, 0, 1, -12, 6, -2, 19, 13, 19}, []int{-7, 2, 7, -2, 9, 3, 1, 8, 0, 19, -12, 6, 900, 19, 13, 900})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 404, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, 0, 6, -8, 0}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 6, 14, 0, 8, -8, 0})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{-4, 7, 3, -2, -6, 3, 0, -8, 6, 0, 2, 0, 1, 8, 14, -12, 4, 6}, []int{-12, 7, 3, -4, -6, 3, -2, -8, 6, 0, 2, 0, 0, 8, 14, 1, 4, 6})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, 700, 1, 13, 6, -2, 19, 19, 13, 9, 13}, []int{5, 2, 7, 6, 3, -7, 9, 8, 0, 11, 1, 13, 13, -2, 19, 19, 13, 9, 700})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{9, 0, 8, -1, 6, -4, 10, 12}, []int{-1, 0, 8, 9, 6, -4, 10, 12})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{22, 9, 12, 3, 6, 15, 0, -3, 18, 21, 30, -9, 22}, []int{0, 9, 12, 3, 6, 15, 21, -3, 18, 22, 30, -9, 22})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{7, 3, 3, -7, 1, 8, 14, 0}, []int{-7, 3, 3, 7, 1, 8, 14, 0})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{-4, 7, -6, 3, 0, -8, 6, 2, 699, 1, 8, 0, 0}, []int{-4, 7, -6, 0, 0, -8, 1, 2, 699, 3, 8, 0, 6})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -2, -3, -4, 2, -5, -6, -7, -8, -9, -10}, []int{-8, 9, 8, -5, 6, 5, -3, 3, 2, 1, -1, -2, 4, -4, 2, 7, -6, -7, 10, -9, -10})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{9, 0, 3, -3, -4, 0, 9, -5, -4, 3}, []int{-3, 0, 3, 3, -4, 0, 9, -5, -4, 9})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{9, 700, 12, 699, 15, 0, 0}, []int{0, 700, 12, 9, 15, 0, 699})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{9, 289, 11, 15, 0}, []int{9, 289, 11, 15, 0})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{9, 0, 8, -1, 6, -4, -10, 10, 12, 0, -1}, []int{-10, 0, 8, -1, 6, -4, 0, 10, 12, 9, -1})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{9, -1, 7, 700, -1, 6, -4, 3, 11, 3, -1}, []int{-4, -1, 7, 3, -1, 6, 9, 3, 11, 700, -1})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{1, 2, 3, -3, 5, 1, 5, 16, -8, 9, -12, 7, 6, 16, 5}, []int{-3, 2, 3, 1, 5, 1, 5, 16, -8, 6, -12, 7, 9, 16, 5})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{300, 500, 16, 7, 8, 289, 21, -105, -277, 200, 4, 5, 700, -200, -901, 800, 1000, 300}, []int{7, 500, 16, 21, 8, 289, 200, -105, -277, 300, 4, 5, 700, -200, -901, 800, 1000, 300})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{2, 3, -3, 1, 16, -8, 9, -12, 6, -12, 16, 7}, []int{-12, 3, -3, 1, 16, -8, 2, -12, 6, 9, 16, 7})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, 2, -12, 7, 6, 1, 16}, []int{-3, 2, 3, 1, 5, 1, 2, -8, 9, 6, -12, 7, 16, 1, 16})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{9, 0, 8, -1, 6, -4, -5, 12, 0, -1}, []int{-5, 0, 8, -1, 6, -4, -1, 12, 0, 9})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, -12, -9, 16}, []int{-12, 3, -3, -9, 1, 16, 2, -8, 9, 5, 7, -12, 16, 16})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{-4, 8, 3, -6, 0, 6, 2, 1, 8, 14, 6, 6, -8, 14, 0}, []int{-8, 8, 3, -6, 0, 6, -4, 1, 8, 2, 6, 6, 14, 14, 0})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{1, 7, 3, -3, 5, 1, 16, -8, 9, 104, 7, 6, 16, 9}, []int{-3, 7, 3, 1, 5, 1, 16, -8, 9, 16, 7, 6, 104, 9})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{19, 0, 2, 4, 3, 4, 5, 6, 7, -9, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11, 16, 11}, []int{-9, 0, 2, 4, 3, 4, 5, 6, 7, 11, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 19, 11, 16, 20})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{1, 2, 3, 5, 1, 0, -8, 1, 10, -12, 7, 6, 6, 1, -12, -8}, []int{-12, 2, 3, -8, 1, 0, -8, 1, 10, 1, 7, 6, 5, 1, -12, 6})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{300, 499, 6, 17, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277}, []int{-277, 499, 6, 0, 8, 289, 17, -105, -277, 20, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 900})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{-4, 7, -6, 1000, 0, -8, 6, 290, 2, 289, 1, 1000, 290}, []int{-4, 7, -6, 6, 0, -8, 289, 290, 2, 290, 1, 1000, 1000})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{9, 0, 800, 700, 2, 699, 12}, []int{9, 0, 800, 12, 2, 699, 700})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{300, 500, 6, 7, 8, 289, -277, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277, -277}, []int{-277, 500, 6, -277, 8, 289, 0, -105, -277, 7, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 900, -277})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{9, 0, 3, -3, -4, 0, 9, -5, 3, -4, 3, -4}, []int{-4, 0, 3, -3, -4, 0, 9, -5, 3, 9, 3, -4})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{19, 0, -901, 2, 3, 4, 5, 6, 16, 7, 7, 9, 10, 12, 14, 15, 16, 17, 18, 19, 21, 20, 16}, []int{2, 0, -901, 5, 3, 4, 7, 6, 16, 10, 7, 9, 15, 12, 14, 18, 16, 17, 19, 19, 21, 20, 16})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{9, 0, 30, -200, 8, -1, -9, -3, -4, -5, 12, 12}, []int{-200, 0, 30, -9, 8, -1, -5, -3, -4, 9, 12, 12})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{1, 2, 3, -3, 5, 1, 16, -8, 9, -12, 7, 6, 16, 3}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 9, 16, 7, 6, 16, 3})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{1, 2, 3, -3, 5, -2, 1, 16, -8, 9, -12, 7, 6, 16}, []int{-3, 2, 3, 1, 5, -2, 1, 16, -8, 6, -12, 7, 9, 16})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{-4, 7, 3, -6, 3, 0, -8, 2, 1, 8, 14, 0, 2, 14}, []int{-8, 7, 3, -6, 3, 0, -4, 2, 1, 2, 14, 0, 8, 14})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{-4, 1, 3, -6, 3, 0, -8, 6, 2, 1, 16, 8, 16, 0, 4, 1, 0}, []int{-8, 1, 3, -6, 3, 0, -4, 6, 2, 1, 16, 8, 1, 0, 4, 16, 0})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 200, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, 289, -277, 18, -277}, []int{-277, 500, 6, 5, 8, 289, 7, -105, -277, 18, 3, 0, 20, 700, 900, 200, -901, 800, 300, 0, 289, 1000, 18, -277})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{1, 2, 3, 5, 1, 20, -8, 9, -12, 7, 6, 5, 2}, []int{-8, 2, 3, 1, 1, 20, 2, 9, -12, 5, 6, 5, 7})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{-4, 7, 3, -5, 200, -8, -7, 2, 0, 1, 8, 0, -6}, []int{-7, 7, 3, -6, 200, -8, -5, 2, 0, -4, 8, 0, 1})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{9, 0, 10, -4, 9, 289, 3, 12, 900, 3}, []int{-4, 0, 10, 3, 9, 289, 3, 12, 900, 9})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{1, 2, 3, -3, 5, 16, 16, -8, 9, -12, 7, 6, -12}, []int{-12, 2, 3, -12, 5, 16, -3, -8, 9, 1, 7, 6, 16})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{1, 2, 3, -3, 5, 16, 16, -8, 10, -12, 7, 0, -12}, []int{-12, 2, 3, -12, 5, 16, -3, -8, 10, 1, 7, 0, 16})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{-4, 7, 105, 3, 3, 0, 7, -8, -2, 2, 0, 12, 1, 20, 0, 0, 0, 1}, []int{-4, 7, 105, 0, 3, 0, 1, -8, -2, 2, 0, 12, 3, 20, 0, 7, 0, 1})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{1, 2, 3, 11, 5, 8, 1, 16, -8, 9, -12, 7, 4, -12, 7, 7, 7}, []int{1, 2, 3, 1, 5, 8, 4, 16, -8, 7, -12, 7, 9, -12, 7, 11, 7})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{1, 2, 3, -3, -10, 1, 16, 16, 9, -12, 7, 6, -12, 7}, []int{-12, 2, 3, -12, -10, 1, -3, 16, 9, 1, 7, 6, 16, 7})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, -3, 900, 18, -901, 800, 1000, 0, -277, -277}, []int{-901, 500, 6, -3, 8, 289, 0, -105, -277, 0, 200, 3, 7, 5, 700, 20, 900, 18, 104, 800, 1000, 300, -277, -277})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{16, 3, -6, 3, 0, 21, 6, 2, 1, 8, 14}, []int{3, 3, -6, 6, 0, 21, 8, 2, 1, 16, 14})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -2, -3, -4, 2, -5, -6, -7, -8, -9, -10, 6}, []int{-8, 9, 8, -5, 6, 5, -3, 3, 2, 1, -1, -2, 4, -4, 2, 6, -6, -7, 7, -9, -10, 10})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
	check(t, 450, []int{1, 2, 3, 5, 1, 0, -8, 9, -12, 6, -4, 6, 1, 6}, []int{-8, 2, 3, 1, 1, 0, 1, 9, -12, 5, -4, 6, 6, 6})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, 105, -901, 800, 1000, 6, 7}, []int{-901, 500, 6, 4, 8, 289, 6, -105, -277, 7, 200, 3, 20, 5, 700, 104, -200, 105, 300, 800, 1000, 900, 7})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{0, 0, 3, 12}, []int{0, 0, 3, 12})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{-4, 7, 3, -6, -12, -8, 5, 2, 1, 8, 14, 0, 6, -8, 14}, []int{-6, 7, 3, -4, -12, -8, 5, 2, 1, 6, 14, 0, 8, -8, 14})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 454, []int{1, 2, 3, 5, -9, 1, 0, -8, 9, -12, 7, -4, 6, 1, 6, 3}, []int{-12, 2, 3, 0, -9, 1, 1, -8, 9, 3, 7, -4, 5, 1, 6, 6})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{1, 2, 3, 4, 5, 6, 7, 9, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 11, 15}, []int{1, 2, 3, 4, 5, 6, 7, 9, 8, 9, 10, 11, 12, 13, 14, 15, 17, 18, 19, 11, 15})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -8, -901, 800, 1000, 0, -277, -8}, []int{-901, 500, 6, 0, 8, 289, 0, -105, -277, 7, 200, 3, 20, 5, 700, 104, 18, -8, 300, 800, 1000, 900, -277, -8})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{1, 2, 3, 5, 1, 0, -8, 9, 200, -12, 7, 6, 6, 1, -13, 9, 6}, []int{-12, 2, 3, -8, 1, 0, 1, 9, 200, 5, 7, 6, 6, 1, -13, 9, 6})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 11, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 11, 10})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{9, 0, -4, 9, 289, 3, 12, 900, 3}, []int{9, 0, -4, 9, 289, 3, 12, 900, 3})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{9, 0, 8, -1, 6, -3, -4, -5, 12}, []int{-4, 0, 8, -1, 6, -3, 9, -5, 12})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{9, 6, 500, 3, 20}, []int{3, 6, 500, 9, 20})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 105, 4, 5, 700, 900, -200, -901, 800, 1000, 6, 300}, []int{-901, 500, 6, 6, 8, 289, 7, -105, -277, 20, 200, 3, 104, 4, 5, 105, 900, -200, 300, 800, 1000, 700, 300})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 464, []int{1, 2, 3, 5, -9, 1, 0, -8, 9, -12, 7, -4, 6, 6, 1, 6, 3}, []int{-12, 2, 3, 0, -9, 1, 1, -8, 9, 5, 7, -4, 6, 6, 1, 6, 3})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{9, -5, 0, -1, 6, 19, -5, 3, 9, 12, 0}, []int{-5, -5, 0, -1, 6, 19, 9, 3, 9, 12, 0})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{1, 1, 2, 3, 5, 1, 0, -8, 9, 0, -12, 7, 6, 6, -12, 1}, []int{0, 1, 2, 0, 5, 1, 1, -8, 9, 1, -12, 7, 3, 6, -12, 6})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{19, 0, -901, 2, 3, 4, 17, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 18, 19, 21, 20}, []int{2, 0, -901, 7, 3, 4, 10, 5, 6, 14, 8, 9, 17, 12, 13, 18, 15, 16, 19, 19, 21, 20})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{1, 2, 3, -3, 5, 16, 15, 16, -8, 10, -12, 7, 0, -12}, []int{-3, 2, 3, 0, 5, 16, 1, 16, -8, 10, -12, 7, 15, -12})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{-4, 7, 3, -6, 3, 0, -8, 2, 1, 8, 14, 0, 2, -8}, []int{-8, 7, 3, -6, 3, 0, -4, 2, 1, 2, 14, 0, 8, -8})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{9, 0, 8, 9, -1, 6, -4, -5, 12, 0, 8}, []int{-4, 0, 8, 0, -1, 6, 9, -5, 12, 9, 8})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{9, 0, 6, 12, 3, 3}, []int{9, 0, 6, 12, 3, 3})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{9, 0, 9, 3, -4, 289, 3, 12, 3}, []int{3, 0, 9, 3, -4, 289, 9, 12, 3})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{1, 2, 3, -3, 5, 1, 16, 15, 16, 9, -12, 7, 6, -12, 7, 5}, []int{-3, 2, 3, 1, 5, 1, 5, 15, 16, 6, -12, 7, 9, -12, 7, 16})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{9, -1, 700, -1, 6, -4, 3, 20, 11, 17, 3, -1}, []int{-1, -1, 700, 3, 6, -4, 9, 20, 11, 17, 3, -1})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{9, 289, 10, 16, 0}, []int{9, 289, 10, 16, 0})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{19, 0, -901, 2, 14, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 19, 21, 20, 200, 2}, []int{2, 0, -901, 4, 14, 3, 7, 5, 6, 10, 8, 9, 13, 11, 12, 16, 14, 15, 19, 17, 17, 19, 21, 20, 200, 2})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{1, 2, 3, -3, 5, 1, 16, -8, 8, -12, 7, 6, 1, 16}, []int{-12, 2, 3, -3, 5, 1, 1, -8, 8, 1, 7, 6, 16, 16})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{9, 12, 3, 6, 15, 4, 300, 0, -3, 18, 30, -9, -9}, []int{-9, 12, 3, 6, 15, 4, 9, 0, -3, 18, 30, -9, 300})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{-4, 7, -6, 3, 0, 6, 2, 0, 1, 8, 0, 0}, []int{-4, 7, -6, 2, 0, 6, 3, 0, 1, 8, 0, 0})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 14, 14, 15, 16, 17, 18, 19, 21, 20}, []int{2, 0, -901, 5, 3, 4, 8, 6, 7, 12, 10, 11, 15, 14, 14, 18, 16, 17, 19, 19, 21, 20})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{-4, 18, 7, 3, -6, 3, 0, -8, 6, 0, 8, 14, 14}, []int{-4, 18, 7, 0, -6, 3, 0, -8, 6, 3, 8, 14, 14})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{2, -3, 5, 1, 0, 18, 4, 9, -5, -12, 0, 7, 6}, []int{-12, -3, 5, 1, 0, 18, 2, 9, -5, 4, 0, 7, 6})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 484, []int{-4, 7, 3, -6, 3, -1, 0, 7, -8, -7, 2, 0, 1, 20, 0, 0}, []int{-7, 7, 3, -6, 3, -1, -4, 7, -8, 0, 2, 0, 0, 20, 0, 1})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{19, 0, -901, 2, 3, 4, 5, 6, 7, 8, 10, 11, 9, 12, 13, 14, 15, 11, 16, 17, 18, 19, 21, 20, 0}, []int{0, 0, -901, 2, 3, 4, 5, 6, 7, 8, 10, 11, 9, 12, 13, 14, 15, 11, 16, 17, 18, 19, 21, 20, 19})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{-4, 8, 3, -6, 3, 0, 7, -8, -7, 2, 0, 1, 20, 0, 0}, []int{-6, 8, 3, -4, 3, 0, 2, -8, -7, 7, 0, 1, 20, 0, 0})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{300, 500, 16, 7, 8, 289, 21, 3, -105, -277, 200, 4, 5, 700, -200, -901, 800, 1000, 300}, []int{-901, 500, 16, -277, 8, 289, 5, 3, -105, 7, 200, 4, 21, 700, -200, 300, 800, 1000, 300})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{-4, 8, 3, -6, 3, 0, -8, 6, 2, 1, 800, 0, 800}, []int{-8, 8, 3, -6, 3, 0, -4, 6, 2, 1, 800, 0, 800})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{9, 0, -1, 6, 3, 12, 6}, []int{6, 0, -1, 6, 3, 12, 9})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 491, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -8, 1001, -901, 800, 1000, 0, -277, -8, 300}, []int{-8, 500, 6, 0, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, 18, -8, 900, -901, 800, 1000, 0, -277, 1001, 300})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{-4, 8, 3, -6, 3, 0, -8, 6, 799, 2, 1, 800, 0, 800}, []int{-8, 8, 3, -6, 3, 0, -4, 6, 799, 0, 1, 800, 2, 800})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{6, 300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, -276, 18, -901, 800, 1000, 0, -277}, []int{-277, 300, 500, 3, 7, 8, 6, 20, -105, 6, 104, 200, 18, 0, 5, 289, 900, -276, 700, -901, 800, 1000, 0, -277})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{19, 0, -901, 2, 3, -276, 4, 5, 6, 16, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 21, 20}, []int{2, 0, -901, 4, 3, -276, 9, 5, 6, 12, 7, 8, 16, 10, 11, 16, 14, 15, 19, 17, 18, 19, 21, 20})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{3, -3, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16, 7}, []int{3, -3, 1, 6, 16, -8, 7, -12, 7, 9, -12, 16, 16})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{9, 0, 13, 3, 4, -4, 9, -5, 289, 12, 3}, []int{3, 0, 13, 9, 4, -4, 9, -5, 289, 12, 3})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{300, 500, 6, 7, 8, 289, -277, 22, -277, 104, 200, 3, 0, 5, 700, 901, 18, -901, 800, 1000, 0, -277, -277}, []int{-277, 500, 6, -277, 8, 289, 0, 22, -277, 7, 200, 3, 104, 5, 700, 300, 18, -901, 800, 1000, 0, 901, -277})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{-4, 3, 105, 3, -1, 10, 14, 0, -8, 6, 2, 0, 1, 8, 14, 0, 6}, []int{-4, 3, 105, 0, -1, 10, 1, 0, -8, 3, 2, 0, 6, 8, 14, 14, 6})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{7, 3, -6, 3, 0, -8, 6, 2, 2, 1, 8, 14, 1, 6}, []int{1, 3, -6, 1, 0, -8, 3, 2, 2, 6, 8, 14, 7, 6})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
	check(t, 500, []int{19, 0, -901, 2, 3, 4, 5, 6, 16, 7, 8, 10, 10, 11, 12, 14, 15, 16, 17, 18, 19, 21, 20, 16}, []int{2, 0, -901, 5, 3, 4, 7, 6, 16, 10, 8, 10, 14, 11, 12, 17, 15, 16, 19, 18, 19, 21, 20, 16})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{9, 0, 3, -4, -5, 1, -11, -4, 3}, []int{-11, 0, 3, -4, -5, 1, 9, -4, 3})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{1, 2, -3, 1, 0, 6, 4, 9, -12, 7, 6}, []int{1, 2, -3, 1, 0, 6, 4, 9, -12, 7, 6})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{9, 12, 3, 6, 15, 0, 30, -9, -9, 3}, []int{3, 12, 3, 6, 15, 0, 9, -9, -9, 30})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{1, 2, 3, -3, 5, 16, 15, 16, -8, 10, -12, 7, 0, -12, 5}, []int{-3, 2, 3, 0, 5, 16, 1, 16, -8, 10, -12, 7, 15, -12, 5})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 105, 4, 5, 700, 900, -200, -901, 800, 1000, 6, 6}, []int{-901, 500, 6, 6, 8, 289, 7, -105, -277, 20, 200, 3, 104, 4, 5, 105, 900, -200, 300, 800, 1000, 700, 6})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{-4, 8, 4, -6, 0, -8, 6, 2, 1, 13, 6, 6, -8, 14, -6, 8}, []int{-8, 8, 4, -6, 0, -8, -4, 2, 1, 6, 6, 6, 8, 14, -6, 13})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 507, []int{9, -1, 700, -1, 17, 6, -4, 3, 11, 3, -1, 9}, []int{-4, -1, 700, -1, 17, 6, 3, 3, 11, 9, -1, 9})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{19, 14, 0, -901, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 20, 7}, []int{-901, 14, 0, 5, 3, 4, 8, 6, 7, 12, 10, 11, 15, 13, 14, 18, 16, 17, 19, 19, 21, 20, 7})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{1, 2, 3, -3, 5, 16, -278, 15, 16, -8, 10, -12, 7, 0, -12, 5}, []int{-278, 2, 3, -8, 5, 16, -3, 15, 16, 1, 10, -12, 5, 0, -12, 7})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{6, 300, 500, 6, 7, 1001, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, -276, 18, -901, 800, 1000, 0, -277}, []int{-277, 300, 500, -276, 7, 1001, -105, 289, 20, 5, -277, 104, 6, 3, 0, 6, 700, 900, 8, 18, -901, 200, 1000, 0, 800})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{-5, 1, 2, -3, 5, 1, 289, 16, 16, -8, 9, -12, 7, 6, -12, 16, 1, 5, 5}, []int{-8, 1, 2, -5, 5, 1, -3, 16, 16, 5, 9, -12, 7, 6, -12, 16, 1, 5, 289})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{300, 500, 6, 7, 8, 1001, 20, -105, -277, 104, 200, 3, 105, 4, 5, 700, 900, -200, -901, 800, 1000, 22, 6}, []int{-901, 500, 6, 7, 8, 1001, 20, -105, -277, 22, 200, 3, 104, 4, 5, 105, 900, -200, 300, 800, 1000, 700, 6})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{-4, 8, 3, -6, 3, 0, 7, -8, -7, 2, 0, 0, 1, -7, 20, 0, 0, -7}, []int{-6, 8, 3, -4, 3, 0, 0, -8, -7, 1, 0, 0, 2, -7, 20, 7, 0, -7})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{1, 2, 3, -3, 5, 16, -278, 15, 16, -8, 10, -12, 7, 0, -12, 5, 10}, []int{-278, 2, 3, -8, 5, 16, -3, 15, 16, 1, 10, -12, 5, 0, -12, 7, 10})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{1, 2, 3, -3, 5, 1, 0, 18, 4, 9, -12, 7, 4}, []int{-3, 2, 3, 0, 5, 1, 1, 18, 4, 4, -12, 7, 9})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{1, 3, 5, 1, 0, -8, 9, -12, 105, 6, 6, 1, 6}, []int{1, 3, 5, 1, 0, -8, 6, -12, 105, 6, 6, 1, 9})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{0, 8, 9, -1, 6, -4, -5, 12, 0, 8, 0}, []int{-5, 8, 9, -1, 6, -4, 0, 12, 0, 8, 0})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{-3, 7, 3, -6, 3, 0, -8, 6, 2, 0, 901, 8, 0, 0, 3}, []int{-8, 7, 3, -6, 3, 0, -3, 6, 2, 0, 901, 8, 0, 0, 3})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 520, []int{16, 7, 3, -6, 3, 0, -8, 6, 2, 1, 8, 14, 8, 1}, []int{-8, 7, 3, -6, 3, 0, 1, 6, 2, 8, 8, 14, 16, 1})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{1, 2, 3, -3, 5, 1, 0, 4, 9, 0, 6, 6, 0}, []int{-3, 2, 3, 0, 5, 1, 0, 4, 9, 0, 6, 6, 1})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{-4, 7, -6, 1000, 0, -8, -6, 8, 6, 2, 289, 1, 7, -8, -6}, []int{-6, 7, -6, -4, 0, -8, 2, 8, 6, 7, 289, 1, 1000, -8, -6})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{-4, 7, 3, -6, 0, -8, 6, 2, 1, 8, 14, -1, 6, -8, 6, 8}, []int{-6, 7, 3, -4, 0, -8, 6, 2, 1, 6, 14, -1, 8, -8, 6, 8})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{9, 0, 3, 9, 289, 3, 12, 900, 3}, []int{9, 0, 3, 9, 289, 3, 12, 900, 3})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{1, 2, 3, 5, 1, 0, -8, 9, 0, -12, -6, 6, 6, 1, -12, 1, 9}, []int{-12, 2, 3, -8, 1, 0, 1, 9, 0, 1, -6, 6, 5, 1, -12, 6, 9})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{-4, 7, -6, 1000, 0, -8, -6, 8, 6, 2, 289, 1, 7, -8, -6, 289}, []int{-6, 7, -6, -4, 0, -8, 2, 8, 6, 7, 289, 1, 289, -8, -6, 1000})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{900, 2, 7, 11, 9, 3, -7, 8, 0, 1, -12, 6, 200, -2, 19, 13, 1}, []int{-7, 2, 7, 1, 9, 3, 11, 8, 0, 13, -12, 6, 200, -2, 19, 900, 1})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{300, 500, 801, 7, 8, 289, 20, -105, -277, 104, 200, 3, 0, 5, 700, 900, 18, -8, -901, 800, 1000, 0, -277, -8}, []int{-901, 500, 801, 0, 8, 289, 0, -105, -277, 7, 200, 3, 20, 5, 700, 104, 18, -8, 300, 800, 1000, 900, -277, -8})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{1, 2, 3, 1, -1, -8, 9, -12, 7, 6, 5, 1, 2}, []int{1, 2, 3, 1, -1, -8, 2, -12, 7, 6, 5, 1, 9})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{1, 2, 3, -3, -10, 1, 16, 16, 9, -12, 7, 1, -12, 7}, []int{-12, 2, 3, -12, -10, 1, -3, 16, 9, 1, 7, 1, 16, 7})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{10, 9, 8, 7, 6, 5, 4, 3, 2, 1, -1, -2, -9, -3, -4, -5, -6, -7, -8, -9, -10}, []int{-9, 9, 8, -8, 6, 5, -5, 3, 2, 1, -1, -2, 4, -3, -4, 7, -6, -7, 10, -9, -10})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{2, 3, -2, 1, 16, -8, 9, -12, 7, 6, -12, 16, -7}, []int{-7, 3, -2, 1, 16, -8, 2, -12, 7, 6, -12, 16, 9})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{1, 2, 3, -3, 5, 1, 0, 4, 9, 7, 6}, []int{-3, 2, 3, 0, 5, 1, 1, 4, 9, 7, 6})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{-4, 7, 14, 3, -5, 3, 0, -8, 6, 2, 0, 1, 8, -4, 7}, []int{-4, 7, 14, 0, -5, 3, 2, -8, 6, 3, 0, 1, 8, -4, 7})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{-4, 20, 7, 3, -6, 3, 0, -8, 6, 0, 1, 105, 8, -8, 0}, []int{-4, 20, 7, 0, -6, 3, 0, -8, 6, 3, 1, 105, 8, -8, 0})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{900, 2, 7, 900, 9, 3, -7, 8, 0, 1000, -12, 6, -2, 19, 13, 19}, []int{-7, 2, 7, -2, 9, 3, 19, 8, 0, 900, -12, 6, 900, 19, 13, 1000})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{1, 2, 3, -3, 16, 16, -8, 9, -12, 7, 6, -12}, []int{-8, 2, 3, -3, 16, 16, 1, 9, -12, 7, 6, -12})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{900, 2, 7, 900, 9, 3, -7, 8, 0, 1000, -12, -278, -2, 19, 13, 19}, []int{-7, 2, 7, -2, 9, 3, 19, 8, 0, 900, -12, -278, 900, 19, 13, 1000})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{0, 300, 6, 3, 12, 0, 300}, []int{0, 300, 6, 3, 12, 0, 300})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{1, 2, 3, -3, 5, 1, -9, 16, 16, -8, -12, 7, 6, -12, 7}, []int{-9, 2, 3, -8, 5, 1, -3, 16, 16, 1, -12, 7, 6, -12, 7})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{-1, -4, 7, 105, 3, 3, 0, 7, -8, -2, 2, 0, 1, 20, 0, 0, 1}, []int{-2, -4, 7, -1, 3, 3, 0, 7, -8, 0, 2, 0, 1, 20, 0, 105, 1})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{19, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 17, 19, 21, 20, 200, 2}, []int{3, 0, 2, 6, 4, 5, 9, 7, 8, 12, 10, 11, 15, 13, 14, 17, 16, 17, 19, 19, 21, 20, 200, 2})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{9, 0, 20, 6, 3, 3, 2}, []int{2, 0, 20, 6, 3, 3, 9})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 5, 700, 900, -901, 800, -11, 4}, []int{-105, 6, 7, -11, 289, 20, 8, -277, 104, 200, 3, 4, 500, 5, 700, 700, -901, 800, 900, 4})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{300, 500, 6, 2, 7, 8, 6, -277, 22, -277, 104, 200, 3, 0, 5, 901, 18, -901, 800, 1000, 0, -277, -277}, []int{-277, 500, 6, -277, 7, 8, 2, -277, 22, 3, 104, 200, 6, 0, 5, 300, 18, -901, 800, 1000, 0, 901, -277})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{1, 2, 3, -3, 5, 16, 15, -2, -8, 10, -12, 7, 0, -12, 5}, []int{-3, 2, 3, 0, 5, 16, 1, -2, -8, 10, -12, 7, 15, -12, 5})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{9, -1, 700, -1, 17, 6, -4, 11, 3, -1, 9}, []int{-4, -1, 700, -1, 17, 6, -1, 11, 3, 9, 9})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{300, 500, 6, 7, 8, 289, 21, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000, 300, 6}, []int{-200, 500, 6, 5, 8, 289, 7, -105, -277, 21, 200, 4, 104, 700, 900, 300, -901, 800, 1000, 300, 6})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{1, 2, 3, -3, 5, 16, 15, -2, -8, 10, -12, 7, 0, 5}, []int{-3, 2, 3, 0, 5, 16, 1, -2, -8, 10, -12, 7, 15, 5})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
	check(t, 550, []int{9, 0, 6, 3, 3}, []int{3, 0, 6, 9, 3})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{9, 0, 3, 9, 289, 3, 12, 900, 3, 289}, []int{9, 0, 3, 9, 289, 3, 12, 900, 3, 289})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{2, 3, -3, 1, 16, -8, 9, -12, 6, 6, -12, 16, 7}, []int{1, 3, -3, 2, 16, -8, 6, -12, 6, 7, -12, 16, 9})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{-4, 7, 4, -6, 3, 0, -8, 6, 2, 0, 1, 8, 0, 0}, []int{-8, 7, 4, -6, 3, 0, -4, 6, 2, 0, 1, 8, 0, 0})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []int{0, 3, 12}, []int{0, 3, 12})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{9, 0, 8, -2, 6, -4, 10, 12}, []int{-2, 0, 8, 9, 6, -4, 10, 12})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{900, 1, 2, 3, -3, 5, 1, 801, 4, 9, 0, 6, 6, 0}, []int{1, 1, 2, 3, -3, 5, 6, 801, 4, 9, 0, 6, 900, 0})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{19, 0, 2, 4, 3, 4, 5, 6, 7, -9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 11, 16, 11}, []int{-9, 0, 2, 4, 3, 4, 5, 6, 7, 11, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 19, 16, 11})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 558, []int{9, 0, 6, 3, 4, 12}, []int{3, 0, 6, 9, 4, 12})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{9, 12, 3, 6, 15, 0, 30, -9, -9, 3, 30, -9}, []int{3, 12, 3, 6, 15, 0, 9, -9, -9, 30, 30, -9})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{5, 13, 2, 7, 9, 3, -7, 11, 8, 0, 700, 1, 13, 6, -2, 19, 19, 13, 9, 13, 13}, []int{-7, 13, 2, 0, 9, 3, 5, 11, 8, 7, 700, 1, 9, 6, -2, 13, 19, 13, 19, 13, 13})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{1, 3, -3, 5, 1, 16, 15, 16, 9, -12, 7, 6, -12, 7}, []int{-12, 3, -3, -12, 1, 16, 1, 16, 9, 5, 7, 6, 15, 7})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 0, 19}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 0, 19})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{-4, 8, -12, -6, 4, 900, -8, 6, 799, 2, 1, 800, 0, 800, -6}, []int{-8, 8, -12, -6, 4, 900, -4, 6, 799, 0, 1, 800, 2, 800, -6})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{9, 3, -4, 9, -5, 1, 12, 300, -4, 9}, []int{9, 3, -4, 9, -5, 1, 9, 300, -4, 12})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{9, 0, 8, -1, 6, -4, -5, 12, 18, 12, -5}, []int{-5, 0, 8, -1, 6, -4, 9, 12, 18, 12, -5})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{-4, 18, 7, 3, -6, 3, 289, -8, 6, 1, 8, 14, 14, 3}, []int{-4, 18, 7, 1, -6, 3, 3, -8, 6, 14, 8, 14, 289, 3})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{-4, 7, 3, -6, 3, 0, -8, 2, -277, 1, 8, 14, 0, 2, 7}, []int{-8, 7, 3, -6, 3, 0, -4, 2, -277, 0, 8, 14, 1, 2, 7})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 4, 5, 700, 900, -200, -901, 499, 1000}, []int{-200, 500, 6, 5, 8, 289, 7, -105, -277, 20, 200, 4, 104, 700, 900, 300, -901, 499, 1000})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{1, 2, 3, -3, 5, 1, 0, 4, 9, 0, 6, 6, 0, 0}, []int{-3, 2, 3, 0, 5, 1, 0, 4, 9, 0, 6, 6, 1, 0})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{-1, 6, -4, 3, 12}, []int{-1, 6, -4, 3, 12})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 701, 900, -200, 105, -901, 800, 1000, 6, 7}, []int{-901, 500, 6, 4, 8, 289, 6, -105, -277, 7, 200, 3, 20, 5, 701, 104, -200, 105, 300, 800, 1000, 900, 7})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{1, 2, 3, -3, 5, 1, 16, 16, -8, 9, -12, 7, 6, -12, 16, -12}, []int{-12, 2, 3, -3, 5, 1, 1, 16, -8, 6, -12, 7, 9, -12, 16, 16})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 104, 200, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 104, 200, 300, 5, 700, 800, -200, -901, 900, 1000})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{5, 2, 9, 3, -7, 8, -8, 8, 0, 1, 13, 6, -2, 19}, []int{-8, 2, 9, -2, -7, 8, 1, 8, 0, 3, 13, 6, 5, 19})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{9, 0, 10, -4, 9, 289, 3, 12, 900, 3, 3}, []int{-4, 0, 10, 3, 9, 289, 3, 12, 900, 9, 3})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{300, 500, 6, 7, 200, 7, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, 6, -901}, []int{-901, 500, 6, -277, 200, 7, 3, 20, -105, 6, 104, 200, 7, 4, 5, 289, 900, -200, 300, 800, 1000, 700, -901})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{1, 2, 3, -3, 5, 16, 15, 16, 10, -12, 7, 0, -12, 5}, []int{-12, 2, 3, -12, 5, 16, -3, 16, 10, 1, 7, 0, 15, 5})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{-4, 7, 105, 3, 3, 0, 7, -8, -2, 2, 1, 1, 20, 0, 0, 0, 1}, []int{-4, 7, 105, 0, 3, 0, 2, -8, -2, 3, 1, 1, 7, 0, 0, 20, 1})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{9, 0, 14, 6, 105, -4, -5, 14, 3, 12}, []int{-5, 0, 14, 6, 105, -4, 9, 14, 3, 12})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{1, 2, 3, -3, 5, 16, 16, -8, 10, -12, 7, 0, -12, -12}, []int{-12, 2, 3, -12, 5, 16, -3, -8, 10, 1, 7, 0, 16, -12})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{1, 2, 3, 5, 1, 16, -11, 16, -8, 9, -12, 7, 6, -12, 16, 7, 9}, []int{-11, 2, 3, 1, 1, 16, 5, 16, -8, 6, -12, 7, 7, -12, 16, 9, 9})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{300, 499, 6, 17, 8, 289, 20, -105, -277, -200, 104, 200, 37, 3, 0, 5, 700, 900, 18, -901, 800, 1000, 0, -277, 0}, []int{-200, 499, 6, 0, 8, 289, 5, -105, -277, 17, 104, 200, 18, 3, 0, 20, 700, 900, 37, -901, 800, 300, 0, -277, 1000})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{1, 2, 3, 1, 1, -1, -8, 9, -12, 7, 6, 5, 1, 2}, []int{-8, 2, 3, 1, 1, -1, 1, 9, -12, 1, 6, 5, 7, 2})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{-4, 18, 7, -6, 3, -6, 3, 0, -8, 6, 0, 8, 14, 14}, []int{-6, 18, 7, -4, 3, -6, 3, 0, -8, 6, 0, 8, 14, 14})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{6, 9, 3, 12, 15}, []int{6, 9, 3, 12, 15})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{1, 2, 4, 5, 7}, []int{1, 2, 4, 5, 7})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{1, 2, 2, 3, 3, 3, 4, 5}, []int{1, 2, 2, 3, 3, 3, 4, 5})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{4, -3, 9, -5, 0, -7, 2}, []int{-5, -3, 9, 2, 0, -7, 4})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 592, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, 900, -901, 800, 1000}, []int{-277, 500, 6, 3, 290, 8, 7, 20, 104, 289, 104, 200, 300, 4, -8, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{9, 0, 6, -5, 12}, []int{-5, 0, 6, 9, 12})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{9, 12, 3, 6, 15, 0, -3, -6, 18, 21, 30, -9, 9}, []int{-3, 12, 3, 6, 15, 0, 9, -6, 18, 9, 30, -9, 21})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{9, 0, 7, 6, 3, 12}, []int{6, 0, 7, 9, 3, 12})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{-4, 7, 3, 290, 3, 0, -8, 6, 2, 0, 1, 8}, []int{-8, 7, 3, -4, 3, 0, 0, 6, 2, 290, 1, 8})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{9, 0, 6, 3, 12, 9}, []int{3, 0, 6, 9, 12, 9})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000, -901}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 5, 700, 900, -901, 800, 1000, -901})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
	check(t, 600, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8}, []int{-901, 500, 6, -277, 290, 8, -8, 20, 104, 7, 104, 200, 289, 700, 900, 290, 800, 1000, 300, -8})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 602, []int{-4, 7, 3, 290, 3, 0, -8, 6, 2, 0, 1, -9, 8}, []int{-8, 7, 3, -4, 3, 0, 0, 6, 2, 8, 1, -9, 290})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{9, 12, 3, 6, 0, -3, -6, 18, 21, 30, -9, 9}, []int{-6, 12, 3, 6, 0, -3, 9, 18, 21, 30, -9, 9})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{300, 500, 6, 7, -901, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000, 900}, []int{-277, 500, 6, 3, -901, 8, 7, 20, -105, 289, 104, 200, 300, 4, 5, 700, 900, -901, 800, 1000, 900})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 104}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901, 104})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{290, 5}, []int{290, 5})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 104, 3}, []int{-901, 6, 7, -901, 8, 289, 4, -105, -277, 20, 200, 3, 104, 700, 900, 290, 800, 1000, 300, 104, 3})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{9, 12, 3, 6, 15, 0, -3, -6, -9, 21, 30, -9}, []int{-3, 12, 3, 6, 15, 0, 9, -6, -9, 21, 30, -9})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{-4, 7, -7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8}, []int{-4, 7, -7, 0, -6, 3, 2, -8, 6, 3, 0, 1, 8})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 900}, []int{-901, 500, 6, -277, 290, 8, -8, 20, 104, 7, 104, 200, 289, 700, 900, 290, 800, 1000, 300, -8, 900})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 612, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 300, 3, 4, 5, 700, 900, -901, 800, 1000, -901}, []int{-901, 500, 6, -901, 290, 8, -277, 20, -105, 5, 104, 200, 7, 3, 4, 289, 700, 900, 300, 800, 1000, 300})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{300, 500, 6, 289, 290, 8, 289, 20, 104, -277, 104, 200, -8, 700, 900, -901, 800, 1000, 15, -8, 700}, []int{-901, 500, 6, -277, 290, 8, -8, 20, 104, 15, 104, 200, 289, 700, 900, 289, 800, 1000, 300, -8, 700})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8}, []int{-277, 500, 6, 7, 290, 8, 200, 20, 104, 289, 8, 104, 300, -8, 700, 900, -901, 800, 1000, 290, -8})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 616, []int{5, 5, 5}, []int{5, 5, 5})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 7, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-901, 500, 6, 3, 8, 289, 7, -105, -277, 20, 200, 7, 104, 4, 5, 300, 900, -200, 700, 800, 1000})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{290, 290}, []int{290, 290})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -1, -2, -3, -4, -1, -5, -6, -7, -8, -9, -11}, []int{-9, 9, 8, -6, 6, 5, -4, 2, 1, -1, -2, -3, 4, -1, -5, 7, -7, -8, 500, -11})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 621, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 1, -9, 8}, []int{-9, 7, 3, -4, 290, 3, 0, -8, 6, 2, 0, 1, 289, 8})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{5, 2, 7, 9, 3, -7, 11, 8, -6, 0, 1, 13, 6, -2, 19}, []int{0, 2, 7, 5, 3, -7, 6, 8, -6, 9, 1, 13, 11, -2, 19})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{5, 2, 7, 9, 3, -6, 11, 8, -6, 0, 300, 1, 13, 6, -2, 19}, []int{0, 2, 7, 5, 3, -6, 9, 8, -6, 11, 300, 1, 13, 6, -2, 19})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{0, 1, 0, 0, 1, 1, 1, 1, 1}, []int{0, 1, 0, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 626, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -7, -1, -2, -3, -4, -1, -5, -6, -7, -8, -9, -11}, []int{-8, 9, 8, -7, 6, 5, -5, 2, 1, -3, -1, -2, 4, -4, -1, 7, -6, -7, 500, -9, -11})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{8, 9, 0, 0, 6, -5, 12}, []int{0, 9, 0, 8, 6, -5, 12})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 500}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901, 500})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 1, -9, 8, 7}, []int{-9, 7, 3, -4, 290, 3, 0, -8, 6, 2, 0, 1, 289, 8, 7})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, 104}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, 104})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, 104}, []int{-901, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 104, 700, 900, 290, 800, 1000, 500})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 7, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-901, 500, 6, 3, 8, 289, 7, -105, -277, 20, 8, 7, 104, 4, 5, 300, 900, -200, 700, 800, 1000})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 1000}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901, 1000})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{500, 6, 7, 290, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, 900, -901, 800, 1000}, []int{4, 6, 7, 20, 8, 289, 104, 104, -277, 290, 200, 3, 500, -8, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, -4}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, -4, 1, 8, 0})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 8, 7}, []int{-4, 7, 3, 0, 290, 3, 2, -8, 6, 7, 0, 8, 289})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{300, 500, 21, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000, -901}, []int{-277, 500, 21, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 5, 700, 900, -901, 800, 1000, -901})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{1, 2, 3, 4, 5, 6, 7, 8, -901, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20, 20, 7, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, -901, 8, 11, 12, 10, 14, 15, 13, 17, 18, 16, 20, 7, 20})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{300, 500, 6, 7, 289, 20, -105, 899, -277, 104, 8, 7, 3, 4, 5, 19, 700, 900, -200, -901, 800, 1000, 500}, []int{-200, 500, 6, -105, 289, 20, 3, 899, -277, 7, 8, 7, 19, 4, 5, 104, 700, 900, 300, -901, 800, 1000, 500})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{300, 500, 6, 7, -901, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000}, []int{-277, 500, 6, 3, -901, 8, 7, 20, -105, 289, 104, 200, 300, 4, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 800, 1000}, []int{-277, 6, 7, 3, 3, 8, 289, 20, 104, 290, 104, 200, 500, 4, -8, 700, -2, -901, 800, 1000})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, -277}, []int{-200, 6, 7, -105, 289, 20, 5, -277, 104, 8, 3, 4, 200, 700, 900, 500, -901, 800, 1000, -277})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{1, 2, 3, -3, 5, 0, -8, -7, 9, -12, 7, 6}, []int{-12, 2, 3, -8, 5, 0, -3, -7, 9, 1, 7, 6})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{5, 2, 7, 9, 3, -6, 8, -6, 0, 300, 1, 13, 6, -2, 19}, []int{5, 2, 7, 6, 3, -6, 8, -6, 0, 9, 1, 13, 300, -2, 19})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, 7}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 1, 8, 7})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{300, 500, 6, 7, 291, 8, -3, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8}, []int{-8, 500, 6, -3, 291, 8, 7, 289, 20, 104, -277, 8, 104, 200, -8, 300, 900, -901, 700, 1000, 290, 800})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{9, 12, 3, 6, 15, 0, -3, 1000, 18, 21, 30, -9}, []int{-3, 12, 3, 6, 15, 0, 9, 1000, 18, 21, 30, -9})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{9, 12, 3, 6, 15, 0, -3, -6, 18, 29, 21, 30, -9, 3}, []int{-9, 12, 3, -3, 15, 0, 6, -6, 18, 9, 21, 30, 29, 3})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{-4, 3, 289, 290, 3, 0, -8, 899, 2, 0, 8, 7}, []int{-8, 3, 289, -4, 3, 0, 0, 899, 2, 290, 8, 7})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
	check(t, 650, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 1000}, []int{-901, 500, 6, 4, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, -200, -104, 900, 800, 1000})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{500, 6, 7, -2, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 10, 700, 900, -200, -901, 800, 1000, -277}, []int{-901, 6, 7, -277, 8, 289, -2, -105, -277, 4, 200, 3, 20, 5, 10, 104, 900, -200, 500, 800, 1000, 700})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 653, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 8, 7, 2, 3}, []int{-4, 7, 3, 0, 290, 3, 2, -8, 6, 7, 0, 8, 289, 2, 3})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{1, 2, 3, -3, 5, 1, -8, 9, -12, 7}, []int{-8, 2, 3, -3, 5, 1, 1, 9, -12, 7})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 3, 3}, []int{-901, 6, 7, -901, 8, 289, 4, -105, -277, 20, 200, 3, 104, 700, 900, 290, 800, 1000, 300, 3, 3})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, 105}, []int{-901, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 105, 700, 900, 290, 800, 1000, 500})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{5, 2, 7, 9, 15, 3, 7, -7, 11, 8, 0, 1, 13, 6, -2, 19, 5}, []int{5, 2, 7, 7, 15, 3, 8, -7, 11, 9, 0, 1, 13, 6, -2, 19, 5})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 661, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 800, 1000, 7}, []int{-277, 6, 7, 3, 3, 8, 289, 20, 104, 290, 104, 200, 500, 4, -8, 700, -2, -901, 800, 1000, 7})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 291, 800, 1000, 105, 290}, []int{-901, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 290, 700, 900, 500, 291, 800, 1000, 105, 290})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{1, 2, 3, -7, -3, 5, 0, -8, -7, 9, -12, 7, 6}, []int{-7, 2, 3, 0, -3, 5, 1, -8, -7, 6, -12, 7, 9})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{9, 11, 3, 6, 15, 0, -3, 1000, 18, 21, 30, -9}, []int{-3, 11, 3, 6, 15, 0, 9, 1000, 18, 21, 30, -9})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800}, []int{-901, 500, 6, 4, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, -200, -104, 900, 800})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 667, []int{0, 0, 1, 0, 0, 1, 1, 1, 1, 1}, []int{0, 0, 1, 0, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{0, 1, 0, 0, 1, 1, 1, 1, 1, 1}, []int{0, 1, 0, 0, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 670, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, 5, -200, -104, -901, 800}, []int{-104, 500, 6, 4, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 300, 5, -200, 900, -901, 800})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 671, []int{300, 500, 6, 7, -901, 8, 289, -105, -277, 11, 200, 3, 4, 5, 700, 900, -901, 800, 1000}, []int{4, 500, 6, 7, -901, 8, 11, -105, -277, 289, 200, 3, 300, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 673, []int{9, 900, 0, 6, 12, 3, 12}, []int{6, 900, 0, 9, 12, 3, 12})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{9, 0, -5, -6, 12}, []int{-6, 0, -5, 9, 12})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 8, 900, -901, 800, 1000, -901, 1000}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 8, 104, 200, 289, 4, 700, 300, 900, -901, 800, 1000, -901, 1000})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{9, 0, 6, 3}, []int{3, 0, 6, 9})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000, -277}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 5, 700, 900, -901, 800, 1000, -277})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{300, 500, 6, 7, 291, 8, -3, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 6}, []int{-8, 500, 6, -3, 291, 8, 7, 289, 20, 104, -277, 8, 104, 200, -8, 300, 900, -901, 700, 1000, 290, 800, 6})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 0, 3, 6}, []int{-901, 6, 7, -901, 8, 289, 4, -105, -277, 6, 200, 3, 20, 700, 900, 104, 800, 1000, 290, 0, 3, 300})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 681, []int{500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000, -277, 7}, []int{-200, 6, 7, -105, 289, 20, 5, -277, 104, 8, 3, 4, 200, 700, 900, 500, -901, 800, 1000, -277, 7})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{300, 500, 6, 7, -901, 8, 289, 20, -105, -277, 104, 5, 200, 3, 4, 5, 700, 900, -901, 800, 1000, 900}, []int{-901, 500, 6, -277, -901, 8, 5, 20, -105, 7, 104, 5, 200, 3, 4, 289, 700, 900, 300, 800, 1000, 900})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{9, 0, -5, -6, 12, 9}, []int{-6, 0, -5, 9, 12, 9})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{300, 500, 6, 7, 291, 8, -3, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 104, 290, -8}, []int{-3, 500, 6, 7, 291, 8, 104, 289, 20, 104, -277, 8, 290, 200, -8, 300, 900, -901, 700, 1000, 104, 800, -8})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 686, []int{500, 6, 7, -2, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 11, 700, -200, -901, 800, 1000, -277}, []int{-2, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 500, 5, 11, 700, -200, -901, 800, 1000, -277})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20, 20, 7, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 20, 20, 7, 8})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{1, 0, 0, 1, 1, 1, 1, 1}, []int{1, 0, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, 104, 3}, []int{-901, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 104, 700, 900, 290, 800, 1000, 300, 3})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{5, 2, 7, 9, 3, -7, 11, 8, -6, 0, 6, 1, 13, 6, -2, 19}, []int{0, 2, 7, 5, 3, -7, 9, 8, -6, 11, 6, 1, 13, 6, -2, 19})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 1000, 5}, []int{-901, 500, 6, 4, 8, 289, 5, -105, -277, 7, 200, 3, 20, 5, 700, 104, -200, -104, 300, 800, 1000, 900})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{-4, 300, 7, 3, 289, 290, 0, -8, 6, 2, 0, 8, 7, 2, 3, 3}, []int{-4, 300, 7, 0, 289, 290, 2, -8, 6, 3, 0, 8, 3, 2, 3, 7})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 11, 16, 17, 18, 20, 20, 7, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 11, 16, 17, 18, 20, 20, 7, 8})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 801, 1000, -277, 7}, []int{-200, 6, 7, -105, 289, 20, 5, -277, 104, 8, 3, 4, 200, 700, 900, 500, -901, 801, 1000, -277, 7})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, -9, 700, 900, -901, 800, 1000, -901, 104, 899, 17, 3}, []int{4, 6, 7, 20, 8, 289, 104, -105, -277, 290, 200, 3, 300, -9, 700, 899, -901, 800, 900, -901, 104, 1000, 17, 3})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{1, 0, -5, -6, 12, -5}, []int{-6, 0, -5, 1, 12, -5})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{300, 500, 6, 7, 290, 8, 289, 20, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901}, []int{-901, 500, 6, -901, 290, 8, 4, 20, -277, 7, 200, 3, 104, 700, 900, 289, 800, 1000, 300})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{1, 2, 3, -7, -3, 5, 0, -8, -7, 1, -12, 7, 6}, []int{-7, 2, 3, 0, -3, 5, 1, -8, -7, 1, -12, 7, 6})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -8, -901, 800, 1000, -277}, []int{-105, 6, 7, -8, 289, 20, 5, -277, 104, 8, 3, 4, 200, 700, 900, 500, -901, 800, 1000, -277})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
	check(t, 701, []int{5, -9, -9}, []int{5, -9, -9})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{1, 15, 2, 3, 4, 5, 6, 7, 8, 10, 11, 1000, 12, 13, 14, 15, 16, 17, 18, 20, 20, 7, 8}, []int{1, 15, 2, 3, 4, 5, 6, 7, 8, 7, 11, 1000, 10, 13, 14, 12, 16, 17, 15, 20, 20, 18, 8})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{300, 500, 6, 7, 291, 8, -3, 289, 20, 104, -277, 8, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 200}, []int{-3, 500, 6, 7, 291, 8, 104, 289, 20, 200, -277, 8, 200, -8, 700, 300, -901, 800, 900, 290, -8, 1000})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 7, 3, 12, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-200, 500, 6, 3, 8, 289, 5, -105, -277, 7, 8, 7, 20, 12, 4, 104, 700, 900, 300, -901, 800, 1000})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 1}, []int{0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{500, 6, 7, -2, 8, 289, 20, -105, -277, 104, 200, 3, 4, 11, 700, -200, -901, 800, 1000, -277}, []int{-200, 6, 7, -2, 8, 289, 4, -105, -277, 20, 200, 3, 104, 11, 700, 500, -901, 800, 1000, -277})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{0, 0, 0, 1, 0, 0, 1, 1, 1, 1, 1}, []int{0, 0, 0, 1, 0, 0, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, -104, -200, -104, -901, 800, 1000}, []int{-901, 500, 6, -104, 8, 289, 4, -105, -277, 7, 200, 3, 20, 5, 700, 104, -200, -104, 300, 800, 1000})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{300, 500, 300, 6, 289, 290, 8, 289, 20, 104, -277, 104, 200, -8, 700, 900, -901, 800, 1000, 15, -8, 700}, []int{6, 500, 300, 8, 289, 290, 104, 289, 20, 200, -277, 104, 300, -8, 700, 700, -901, 800, 900, 15, -8, 1000})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{-4, 7, 3, -6, 29, 3, 0, -8, 6, 2, 0, 1, 8}, []int{-6, 7, 3, -4, 29, 3, 0, -8, 6, 2, 0, 1, 8})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{500, 6, 6, 8, 289, 20, -105, -277, 104, 200, 3, 20, 4, 5, 700, 900, -200, -901, 800, 1000, -277}, []int{-105, 6, 6, 4, 289, 20, 8, -277, 104, 200, 3, 20, 500, 5, 700, 800, -200, -901, 900, 1000, -277})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{0, 1, 0, 0, 0, 1, 1, 1, 1}, []int{0, 1, 0, 0, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{5, 2, 7, 9, 3, -6, -6, 0, 300, 1, 13, 6, -2, 19}, []int{-6, 2, 7, -2, 3, -6, 1, 0, 300, 5, 13, 6, 9, 19})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 15, 7, 3, 12, 4, 5, 700, 900, 799, -200, -901, 800, 1000, 5, 8}, []int{-901, 500, 6, 4, 8, 289, 5, -105, -277, 7, 8, 15, 7, 3, 12, 20, 5, 700, 104, 799, -200, 300, 800, 1000, 900, 8})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 716, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, -4, 3, 4, 700, 900, -901, 800, 1000, -901}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, -4, 300, 4, 700, 900, -901, 800, 1000, -901})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{5, 2, 7, 9, 3, -7, 11, 8, -6, 0, 1, 6, -2, 19}, []int{-2, 2, 7, 0, 3, -7, 5, 8, -6, 9, 1, 6, 11, 19})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{1, 9, 12, 3, 6, 15, 0, -3, 1000, 18, 30, -9}, []int{0, 9, 12, 1, 6, 15, 3, -3, 1000, 18, 30, -9})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{300, 500, 6, 104, 7, 8, 289, 20, -105, -277, 104, 8, 9, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-277, 500, 6, -200, 7, 8, 5, 20, -105, 9, 104, 8, 104, 3, 4, 289, 700, 900, 300, -901, 800, 1000})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 721, []int{9, 0, -4, 6, -5, 12}, []int{6, 0, -4, 9, -5, 12})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{-4, 7, 3, 290, 3, 0, -8, 6, 2, 0, 1, -9, 8, 0}, []int{-8, 7, 3, -4, 3, 0, 0, 6, 2, 8, 1, -9, 290, 0})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 724, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -7, -1, -3, -4, 800, -5, -6, -7, -8, -9, -11, -2}, []int{-9, 9, 8, -7, 6, 5, -6, 2, 1, -4, -1, -3, 4, 800, -5, 7, -7, -8, 500, -11, -2})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -3, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 290}, []int{-3, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901, 290})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 728, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -276, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 1000}, []int{-276, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901, 1000})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 20, 3, 6, 8}, []int{-901, 6, 7, -901, 8, 289, 4, -105, -277, 6, 200, 3, 20, 700, 900, 104, 800, 1000, 290, 20, 3, 300, 8})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 730, []int{5, 2, 7, 9, 15, 3, 7, -7, 11, 8, 0, 1, 13, 6, -2, 19, 5, 15}, []int{5, 2, 7, 7, 15, 3, 8, -7, 11, 9, 0, 1, 13, 6, -2, 19, 5, 15})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{10, 9, 8, 7, 7, 5, 4, 3, 2, 1, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10}, []int{-9, 9, 8, -6, 7, 5, -3, 3, 2, 1, -1, -2, 4, -4, -5, 7, -7, -8, 10, -10})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{5, 2, 7, 3, -7, 11, 8, -6, 0, 6, 1, 13, 6, -2, 19}, []int{3, 2, 7, 5, -7, 11, 6, -6, 0, 6, 1, 13, 8, -2, 19})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, -901, 0, 1000, 104}, []int{-901, 500, 6, -277, 290, 8, 3, 20, -105, 7, 104, 200, 104, 4, 700, 289, 0, 1000, 300})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{5, 2, 9, 3, -7, 11, 8, -6, 0, 6, 1, 13, 6, -2, 19}, []int{3, 2, 9, 5, -7, 11, 6, -6, 0, 6, 1, 13, 8, -2, 19})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{500, 6, 7, 290, 8, 899, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 291, 800, 1000, 105, 290}, []int{-901, 6, 7, 4, 8, 899, 20, -105, -277, 104, 200, 3, 290, 700, 900, 500, 291, 800, 1000, 105, 290})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 737, []int{500, 6, 7, 1001, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 800, 1000}, []int{-901, 6, 7, -8, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, 500, 700, -2, 1001, 800, 1000})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 7, 3, 12, 4, 5, 700, 900, 799, 6, -200, -901, 800, 1000, 5, 8}, []int{-901, 500, 6, 3, 8, 289, 5, -105, -277, 5, 8, 7, 7, 12, 4, 20, 700, 900, 104, 6, -200, 300, 800, 1000, 799, 8})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{500, 6, 6, 8, 289, 20, 8, -277, 104, 200, 3, 20, 300, 4, 5, 700, 900, -200, -901, 800, 1000, -277}, []int{-901, 6, 6, -277, 289, 20, 8, -277, 104, 8, 3, 20, 200, 4, 5, 300, 900, -200, 500, 800, 1000, 700})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 742, []int{300, 500, 6, 104, 7, 8, 289, 20, -105, -277, 104, 8, 9, 3, 9, 5, 700, 900, -200, -901, 800, 1000, -105}, []int{-277, 500, 6, -200, 7, 8, 5, 20, -105, 9, 104, 8, 104, 3, 9, 289, 700, 900, 300, -901, 800, 1000, -105})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -902, 800, 1000, 103, 3}, []int{-902, 6, 7, 4, 8, 289, 20, -105, -277, 103, 200, 3, 104, 700, 900, 290, 800, 1000, 300, 3})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 12, 1, 8, 7}, []int{-8, 7, 3, -6, 3, 0, -4, 6, 2, 0, 12, 1, 8, 7})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{5, 2, 7, 9, 3, -6, 9, 11, 8, -6, 0, 300, 1, 13, 6, -2, 19}, []int{-6, 2, 7, -2, 3, -6, 1, 11, 8, 5, 0, 300, 9, 13, 6, 9, 19})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{1, 2, 3, -3, 5, 2, 0, -8, 9, -12, 7, 6, -3}, []int{-12, 2, 3, -3, 5, 2, -3, -8, 9, 0, 7, 6, 1})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 748, []int{300, 500, 6, 8, 289, -105, -277, 11, 3, 4, 5, 700, 900, -901, 800, 1000}, []int{-277, 500, 6, 4, 289, -105, 8, 11, 3, 300, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{290, 5, 5}, []int{290, 5, 5})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, []int{301, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 1000, 20}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 20, 104, 200, 289, 4, 700, 301, -901, 800, 900, -901, 1000, 1000})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, -199, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-901, 500, 6, 3, 8, 289, 7, -105, -277, 20, -199, 200, 104, 4, 5, 300, 900, -200, 700, 800, 1000})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 8, 2, 7}, []int{-4, 7, 3, 0, 290, 3, 2, -8, 6, 2, 0, 8, 289, 7})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 754, []int{9, 5, 0, -5, -6, 12, 9, 9}, []int{-5, 5, 0, 9, -6, 12, 9, 9})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{-4, 7, 10, 3, 289, 290, 3, 0, -8, 6, 2, 0, 8, 7, 2, 3}, []int{-4, 7, 10, 3, 289, 290, 3, 0, -8, 3, 2, 0, 6, 7, 2, 8})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 757, []int{1, 2, 3, 4, 5, 6, 7, 8, -901, 10, 11, 12, 13, 14, 15, -276, 17, 18, 20, 20, 7, 8}, []int{-276, 2, 3, 1, 5, 6, 4, 8, -901, 7, 11, 12, 8, 14, 15, 10, 17, 18, 13, 20, 7, 20})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{300, 500, 6, 7, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 1000, 5}, []int{-200, 500, 6, -105, 289, 20, 5, -277, 104, 7, 3, 4, 200, 700, 900, 300, -104, -901, 800, 1000, 5})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{9, 5, 0, -5, -6, 12, 9, 9, -6}, []int{-5, 5, 0, 9, -6, 12, 9, 9, -6})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 2, -8, 700, -2, -901, 800, 1000, 7}, []int{-277, 6, 7, 3, 3, 8, 289, 20, 104, 290, 104, 200, 500, 2, -8, 700, -2, -901, 800, 1000, 7})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{500, 6, 7, -2, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 11, 700, -200, -901, 800, 1000, -277, 289}, []int{-2, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 289, 5, 11, 500, -200, -901, 700, 1000, -277, 800})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 1, 1}, []int{0, 1, 0, 0, 1, 0, 1, 1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{300, 500, 6, 7, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 29, 5}, []int{-200, 500, 6, -105, 289, 20, 5, -277, 104, 7, 3, 4, 200, 700, 900, 300, -104, -901, 800, 29, 5})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, -4, -11, 3, 4, 700, 900, -901, 800, 1000}, []int{-277, 500, 6, -11, 290, 8, 7, 20, -105, 289, 104, -4, 300, 3, 4, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{1, 2, 3, -3, 1, 5, 2, 0, -8, 9, -12, 7, 6, -3}, []int{-3, 2, 3, 1, 1, 5, 2, 0, -8, 6, -12, 7, 9, -3})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 15, 7, 3, 4, 5, 700, 900, 799, -200, -901, 800, 1000, 5, 8, 5}, []int{5, 500, 6, 7, 8, 289, 7, -105, -277, 8, 8, 15, 20, 3, 4, 104, 700, 900, 300, -200, -901, 799, 1000, 5, 800, 5})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{-4, 7, 3, 290, 3, 0, -8, 6, 2, 0, 8, 2, 7, 7}, []int{-8, 7, 3, -4, 3, 0, 0, 6, 2, 7, 8, 2, 290, 7})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{5, -9, -9, 5}, []int{5, -9, -9, 5})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{9, 0, 5, 3, 12}, []int{3, 0, 5, 9, 12})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{1, 9, 12, 3, 6, 15, 0, -3, 1000, 30, -9}, []int{0, 9, 12, 1, 6, 15, 3, -3, 1000, 30, -9})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{9, 900, 0, 4, 6, 12, 3, 12, 9, 12}, []int{3, 900, 0, 4, 6, 12, 9, 12, 9, 12})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{-4, 3, 289, 290, 3, 0, -8, 6, 2, 0, 1, -9, 8}, []int{-8, 3, 289, -4, 3, 0, 0, 6, 2, 8, 1, -9, 290})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{9, 0, 7, 3, 12, 9}, []int{3, 0, 7, 9, 12, 9})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 776, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 18, 1000, 7}, []int{-277, 6, 7, 3, 3, 8, 18, 20, 104, 289, 104, 200, 290, 4, -8, 500, -2, -901, 700, 1000, 7})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{9, 0, -5, 29, -6, 12, 9}, []int{9, 0, -5, 9, -6, 12, 29})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 782, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, -8, 1, 13, 6, -2, 19, 13}, []int{-8, 2, 7, 5, 3, -7, 6, 8, 0, 9, 1, 13, 11, -2, 19, 13})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{1, 2, 3, -3, 1, 5, 2, 0, -8, 9, -12, 7, 6, -3, 9}, []int{-3, 2, 3, 1, 1, 5, 2, 0, -8, 6, -12, 7, 9, -3, 9})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 8, 7, 2, 3, 7}, []int{-4, 7, 3, 0, 290, 3, 2, -8, 6, 7, 0, 8, 7, 2, 3, 289})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 19, 20})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{9, 0, -5, 29, -6, 105, 9}, []int{9, 0, -5, 9, -6, 105, 29})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{500, 6, 7, 290, 8, 289, 20, 104, -277, 200, 3, 4, -8, 700, -2, -901, 800, 1000}, []int{-901, 6, 7, -8, 8, 289, 20, 104, -277, 200, 3, 4, 290, 700, -2, 500, 800, 1000})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{0, 1, 0, 1, 0, 0, 0, 1, 1}, []int{0, 1, 0, 0, 0, 0, 1, 1, 1})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{1, 2, 3, 4, 10, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 6}, []int{1, 2, 3, 4, 10, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 6})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{1, -5, -6, 12, -5}, []int{1, -5, -6, 12, -5})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, -901, 800, 1000, 104, 3}, []int{3, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 290, 700, -901, 300, 1000, 104, 800})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 792, []int{500, 6, 7, 290, 30, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 18, 1000, 7}, []int{-277, 6, 7, 3, 30, 8, 18, 20, 104, 289, 104, 200, 290, 4, -8, 500, -2, -901, 700, 1000, 7})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{5, 5, 6, 5}, []int{5, 5, 6, 5})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{1, 15, 2, 3, 4, 5, 19, 6, 7, 8, 10, 11, 1000, 12, 13, 14, 15, 16, 17, 18, 20, 20, 7, 8}, []int{1, 15, 2, 3, 4, 5, 8, 6, 7, 14, 10, 11, 17, 12, 13, 19, 15, 16, 20, 18, 20, 1000, 7, 8})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 7, 3, 12, 4, 5, 700, 900, -901, 800, 1000}, []int{-901, 500, 6, 3, 8, 289, 5, -105, -277, 7, 8, 7, 20, 12, 4, 104, 700, 900, 300, 800, 1000})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{290, 290, 290}, []int{290, 290, 290})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 799, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 104}, []int{-277, 500, 6, 7, 290, 8, 104, 20, 104, 200, 8, 104, 289, -8, 700, 300, -901, 800, 900, 290, -8, 1000})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 800, []int{-4, 7, 3, 290, 3, 0, -8, 6, 0, 1, -8, 8, 0}, []int{-8, 7, 3, -4, 3, 0, 0, 6, 0, 1, -8, 8, 290})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{5, 2, 7, 9, 3, -6, 500, 8, 21, -6, 0, 300, 13, 6, -2, 19}, []int{-6, 2, 7, 5, 3, -6, 9, 8, 21, 13, 0, 300, 19, 6, -2, 500})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 104, 1000}, []int{-277, 500, 6, 7, 290, 8, 104, 20, 104, 200, 8, 104, 289, -8, 700, 300, -901, 800, 900, 290, -8, 1000, 1000})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{300, 1, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -902, 800, 1000, 103, 1001}, []int{-902, 1, 7, 4, 8, 289, 20, -105, -277, 103, 200, 3, 104, 700, 900, 290, 800, 1000, 300, 1001})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{300, 500, 6, 7, 8, 289, 103, 20, -105, -277, 104, 8, 7, 3, 12, 4, 5, 700, 900, -901, 800, 1000}, []int{-277, 500, 6, 4, 8, 289, 7, 20, -105, 7, 104, 8, 103, 3, 12, 300, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{299, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 104}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 299, 4, 700, 900, -901, 800, 1000, -901, 104})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{9, 0, -5, 29, -6, 900, 9, 29, 9}, []int{9, 0, -5, 9, -6, 900, 29, 29, 9})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{9, -2, -5, 29, -276, -6, 12, 9, -6}, []int{9, -2, -5, 12, -276, -6, 29, 9, -6})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 9, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 1000}, []int{-104, 500, 6, 3, 8, 289, 7, -105, -277, 9, 104, 200, 20, 4, 5, 300, 900, -200, 700, -901, 800, 1000})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{1, 300, -5, -6, 12, -5}, []int{-6, 300, -5, 1, 12, -5})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, -200, 800, 1000, 290, -8, 104, 1000}, []int{-277, 500, 6, -8, 290, 8, 7, 20, 104, 200, 8, 104, 289, -8, 700, 300, -901, -200, 800, 1000, 290, 900, 104, 1000})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{1, 2, 3, -3, 1, 5, 2, 11, 0, -8, 105, 9, -12, 7, 6, 2, -3}, []int{-12, 2, 3, -8, 1, 5, -3, 11, 0, 1, 105, 9, 2, 7, 6, 2, -3})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 813, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 8, 300, 900, -901, 800, 1000, -901, 1000}, []int{4, 6, 7, 20, 8, 289, 104, -105, -277, 290, 200, 3, 300, 700, 8, 300, 900, -901, 800, 1000, -901, 1000})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 15, 7, 3, 4, 5, 700, 900, 799, -200, -901, 800, 1000, 4, 8, 5}, []int{5, 500, 6, 7, 8, 289, 7, -105, -277, 8, 8, 15, 20, 3, 4, 104, 700, 900, 300, -200, -901, 799, 1000, 4, 800, 5})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, -104, -200, -104, -901, 800, 1000, 289}, []int{-901, 500, 6, -104, 8, 289, 4, -105, -277, 7, 200, 3, 20, 5, 700, 104, -200, -104, 289, 800, 1000, 300})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{5, 2, 7, 9, 15, 3, 7, -7, 11, 8, 0, 13, 6, -2, 19, 5, 15}, []int{5, 2, 7, 5, 15, 3, 6, -7, 11, 7, 0, 13, 8, -2, 19, 9, 15})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 818, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 4, 4, 5, 700, 900, -200, -104, -901, 800, 1000, 1000}, []int{-901, 500, 6, 4, 8, 289, 7, -105, -277, 20, 200, 4, 104, 5, 700, 300, -200, -104, 900, 800, 1000, 1000})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{299, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 3, 4, 700, 900, -901, 800, 1000, -901, 104}, []int{-901, 500, 6, -901, 290, 8, -277, 20, -105, 4, 104, 3, 7, 700, 900, 289, 800, 1000, 299, 104})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{300, 500, 6, 7, 8, 289, 20, -105, 104, -199, 200, 3, 4, 5, 700, 900, 699, -200, -901, 800, 1000}, []int{-901, 500, 6, -199, 8, 289, 4, -105, 104, 7, 200, 3, 20, 5, 700, 300, 699, -200, 900, 800, 1000})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{300, 6, 7, 290, -276, 289, 20, -105, -277, 104, 200, 3, 4, -9, 700, 900, -901, 800, 1000, -901, 104, 899, 17, 3}, []int{4, 6, 7, 20, -276, 289, 104, -105, -277, 290, 200, 3, 300, -9, 700, 899, -901, 800, 900, -901, 104, 1000, 17, 3})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{500, 6, 7, 8, 288, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 801, 1000, -277, 7}, []int{-200, 6, 7, -105, 288, 20, 5, -277, 104, 8, 3, 4, 200, 700, 900, 500, -901, 801, 1000, -277, 7})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{300, 500, 7, 8, 289, 20, -105, 104, 200, 3, 4, 5, 700, -104, -200, -104, -901, 800, 1000, 289, 200}, []int{-105, 500, 7, -104, 289, 20, 3, 104, 200, 8, 4, 5, 300, -104, -200, 700, -901, 800, 1000, 289, 200})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 0, 5, 700, -104, -200, -104, -901, 800, 1000}, []int{-104, 500, 6, 4, 8, 289, 7, -105, -277, 20, 200, 3, 104, 0, 5, 300, -104, -200, 700, -901, 800, 1000})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{9, 0, 6, 1000}, []int{9, 0, 6, 1000})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -901, 800}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 800, -200, -901, 900})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{5, 2, 7, 299, 3, -7, 11, 8, 0, 1, 13, 6, -2, 19}, []int{-2, 2, 7, 1, 3, -7, 5, 8, 0, 11, 13, 6, 299, 19})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{300, 500, 6, 7, 9, 8, 289, 20, -105, -277, 700, 103, 200, 7, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-277, 500, 6, 4, 9, 8, 7, 20, -105, 200, 700, 103, 289, 7, 3, 300, 5, 700, 800, -200, -901, 900, 1000})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{1, 15, 2, 3, 4, 5, 19, 6, 7, 8, 10, 1000, 12, 13, 14, 15, 16, 17, 18, 20, 20, 7, 8}, []int{1, 15, 2, 3, 4, 5, 7, 6, 7, 8, 10, 1000, 12, 13, 14, 15, 16, 17, 18, 20, 20, 19, 8})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{-4, 7, -7, -6, 3, 0, -8, 6, 2, 0, 1, 8, 7}, []int{-8, 7, -7, -6, 3, 0, -4, 6, 2, 0, 1, 8, 7})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{-7, 6, 7, 290, 8, 289, 20, 104, -277, 200, 3, 4, -8, 700, -2, -901, 800, 1000}, []int{-901, 6, 7, -8, 8, 289, -7, 104, -277, 20, 3, 4, 200, 700, -2, 290, 800, 1000})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{290, 291, 290}, []int{290, 291, 290})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{9, 0, -5, 29, -6, 105, 9, 9}, []int{9, 0, -5, 9, -6, 105, 29, 9})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, -901, 20, 3, 6, 8}, []int{-901, 6, 7, 4, 8, 289, 8, -105, -277, 20, 200, 3, 20, 700, 900, 104, 800, -901, 290, 3, 6, 300})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{300, 500, 6, 7, 291, 8, -3, 289, 20, 104, -277, 8, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 200, 104}, []int{-3, 500, 6, 7, 291, 8, 104, 289, 20, 200, -277, 8, 200, -8, 700, 300, -901, 800, 900, 290, -8, 1000, 104})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{1, 5, 2, 7, 9, 3, -7, 11, 0, 1, 13, 6, -2, 8, 19}, []int{-7, 5, 2, -2, 9, 3, 1, 11, 0, 1, 13, 6, 7, 8, 19})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{6, 2, 7, 9, 15, 3, 7, -7, 11, 8, 0, 13, 6, -2, 19, 5, 15, 5}, []int{5, 2, 7, 6, 15, 3, 6, -7, 11, 7, 0, 13, 8, -2, 19, 9, 15, 5})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 10, 3, 4, 700, 900, -901, 800, 1000, -901, -277}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 10, 300, 4, 700, 900, -901, 800, 1000, -901, -277})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{-4, 7, 3, -6, 3, 0, -8, 6, 2, 0, 1, 8, -6}, []int{-8, 7, 3, -6, 3, 0, -6, 6, 2, -4, 1, 8, 0})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{300, 500, 7, 290, 8, 289, 20, 104, -277, 900, 8, 6, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 104}, []int{20, 500, 7, 104, 8, 289, 200, 104, -277, 290, 8, 6, 300, -8, 700, 900, -901, 800, 900, 290, -8, 1000})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{-7, 6, 7, 290, 8, 289, 104, -277, 200, 3, 4, -8, 700, -2, -901, 800, 1000, 1000}, []int{-7, 6, 7, 3, 8, 289, 104, -277, 200, 290, 4, -8, 700, -2, -901, 800, 1000, 1000})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 843, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 3, 4, 700, 900, -901, 800, 1000, -901, -277}, []int{-901, 500, 6, -901, 290, 8, -277, 20, -105, 4, 104, 3, 7, 700, 900, 289, 800, 1000, 300, -277})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{9, 900, 0, 4, -105, 12, 3, 12, 12}, []int{3, 900, 0, 4, -105, 12, 9, 12, 12})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{-4, 301, 7, 3, 289, 290, 699, -8, 6, 2, 0, 8, 7, 2, 3, 3}, []int{-4, 301, 7, 2, 289, 290, 3, -8, 6, 3, 0, 8, 7, 2, 3, 699})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{1, 2, 3, 5, 2, 0, -8, 9, -12, 7, 6, -3}, []int{-8, 2, 3, 1, 2, 0, 5, 9, -12, 7, 6, -3})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 847, []int{300, 500, 7, 7, -901, 289, -105, -277, 11, 200, 3, 4, 5, 700, 900, -901, 800, 1000, 7, 7}, []int{-901, 500, 7, -105, -901, 289, 5, -277, 11, 7, 3, 4, 7, 700, 900, 200, 800, 1000, 300, 7})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{1, 15, 2, 3, 4, 5, 19, -276, 7, 8, 10, 11, 1000, 12, 13, 14, 15, 16, 17, 18, 20, 20, 8}, []int{1, 15, 2, 3, 4, 5, 8, -276, 7, 14, 10, 11, 17, 12, 13, 19, 15, 16, 20, 18, 20, 1000, 8})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{5, 2, 7, -1, 9, 0, 3, -6, 9, 11, 8, -6, 0, 300, 1, 13, 6, -2, 19}, []int{-1, 2, 7, 0, 9, 0, 3, -6, 9, 5, 8, -6, 11, 300, 1, 13, 6, -2, 19})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 851, []int{-4, 3, 290, 290, 3, 0, -8, 6, 2, 0, 1, -9}, []int{-8, 3, 290, -4, 3, 0, 0, 6, 2, 290, 1, -9})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{5, 2, 7, -1, 9, 0, 3, -6, 9, 7, 11, 8, -6, 0, 300, 1, 13, 6, -2, 19}, []int{-6, 2, 7, -2, 9, 0, -1, -6, 9, 1, 11, 8, 3, 0, 300, 5, 13, 6, 7, 19})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{1, 0, 0, 1, 1, 1, 1}, []int{1, 0, 0, 1, 1, 1, 1})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{5, 2, 7, 9, 15, 3, 7, -7, 11, 8, 0, 13, 6, -2, 19, 5, 15, 11, 6}, []int{5, 2, 7, 5, 15, 3, 6, -7, 11, 6, 0, 13, 7, -2, 19, 8, 15, 11, 9})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 500, -901}, []int{-901, 500, 6, -277, 290, 8, 3, 20, -105, 7, 104, 200, 289, 4, 700, 300, -901, 800, 900, -901, 500, 1000})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{10, 8, 7, 7, 5, 4, 3, 2, 1, 899, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -4}, []int{-9, 8, 7, -6, 5, 4, -3, 2, 1, 3, -1, -2, 7, -4, -5, 10, -7, -8, 899, -10, -4})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{-4, 3, 3, 290, 3, 0, -8, 6, 2, 0, 8, 2, 19, 7}, []int{-8, 3, 3, -4, 3, 0, 0, 6, 2, 19, 8, 2, 290, 7})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{5, 2, 7, 9, 3, -6, 11, 8, -6, 0, 300, 5, 1, 13, 6, -2, 19}, []int{-2, 2, 7, 0, 3, -6, 1, 8, -6, 5, 300, 5, 9, 13, 6, 11, 19})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{1, -5, 12, -5}, []int{-5, -5, 12, 1})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{300, 500, 6, 7, 290, 8, 289, 20, -7, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, 1000, 289}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -7, 289, 104, 200, 289, 4, 700, 300, -901, 800, 900, -901, 1000, 1000})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, 700, -901, 800, -901, 20, 3, 6, 8, 8}, []int{-901, 6, 7, 4, 8, 289, 6, -105, -277, 20, 200, 3, 104, 700, 900, 290, -901, 800, 300, 20, 3, 700, 8, 8})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{5, 2, 7, 9, 3, -6, 8, -6, 0, 300, 1, 13, 6, -2}, []int{5, 2, 7, 6, 3, -6, 8, -6, 0, 9, 1, 13, 300, -2})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{300, 6, 7, 290, 8, 289, 20, -105, -278, 104, 200, 3, 4, 700, -901, 800, 1000, 104, 3}, []int{3, 6, 7, 4, 8, 289, 20, -105, -278, 104, 200, 3, 290, 700, -901, 300, 1000, 104, 800})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 9, 290, 200, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-901, 500, 6, 3, 8, 289, 7, -105, -277, 9, 290, 200, 20, 4, 5, 300, 900, -200, 700, 800, 1000})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{9, 12, 3, 6, 15, 0, -3, -6, 18, 21, 30, -9, 0}, []int{-3, 12, 3, 0, 15, 0, 6, -6, 18, 9, 30, -9, 21})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{5, 2, 7, -1, 9, 0, 3, -6, 9, 11, 8, -6, 0, 300, 13, 6, -2, 19}, []int{-1, 2, 7, 0, 9, 0, 3, -6, 9, 5, 8, -6, 6, 300, 13, 11, -2, 19})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, -200, -901, 800, 200}, []int{-200, 500, 6, 4, 8, 289, 7, -105, -277, 20, 200, 3, 104, 5, 700, 200, -901, 800, 300})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{500, 6, 7, 1001, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 1000}, []int{-901, 6, 7, -8, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, 500, 700, -2, 1001, 1000})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -6, -1, -3, -4, 800, -5, -6, -7, -8, -9, -11, -2, -1}, []int{-9, 9, 8, -6, 6, 5, -6, 2, 1, -4, -1, -3, -1, 800, -5, 4, -7, -8, 7, -11, -2, 500})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 9, 7, 3, 12, 4, 5, 700, 900, -200, -901, 800, 1000, 7}, []int{-200, 500, 6, 3, 8, 289, 5, -105, -277, 7, 9, 7, 20, 12, 4, 104, 700, 900, 300, -901, 800, 1000, 7})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 872, []int{-4, 7, 3, 2, -6, 3, 0, -8, 6, 2, 0, 1, 8, -4}, []int{-4, 7, 3, 0, -6, 3, 2, -8, 6, 2, 0, 1, 8, -4})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{-4, 7, 3, 289, 290, 3, 0, -8, 6, 2, 0, 1, -9, 8, 7, 0}, []int{-9, 7, 3, -4, 290, 3, 0, -8, 6, 0, 0, 1, 2, 8, 7, 289})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{9, 12, 3, 6, 14, 0, -3, -6, 18, 21, 30, -9, 0}, []int{-3, 12, 3, 0, 14, 0, 6, -6, 18, 9, 30, -9, 21})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{9, 0, 6, -5, 12, 12}, []int{-5, 0, 6, 9, 12, 12})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{9, 0, -5, 29, 20, -6, 105, 9}, []int{9, 0, -5, 29, 20, -6, 105, 9})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -6, -1, -3, -4, 800, -5, -7, -8, -9, -11, -2, -1}, []int{-11, 9, 8, -7, 6, 5, -6, 2, 1, -4, -1, -3, 4, 800, -5, 7, -8, -9, 500, -2, -1})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{10, 8, 7, 7, 5, 4, 3, 2, 1, 899, 0, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -4}, []int{-8, 8, 7, -5, 5, 4, -4, 2, 1, -2, 0, -1, 3, -3, -4, 7, -6, -7, 10, -9, -10, 899})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 880, []int{-4, 3, 3, 290, 3, 0, -8, 6, 2, 0, 8, 2, 19, 7, -4}, []int{-8, 3, 3, -4, 3, 0, 0, 6, 2, 19, 8, 2, 290, 7, -4})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{300, 500, 6, 7, 20, 8, 289, 20, -105, -277, 700, 103, 200, 7, 3, 4, 5, 700, 900, -200, -901, 800, 1000}, []int{-277, 500, 6, 4, 20, 8, 7, 20, -105, 200, 700, 103, 289, 7, 3, 300, 5, 700, 800, -200, -901, 900, 1000})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 2, -8, 700, -2, -901, 800, 1000, 7, 500}, []int{-277, 6, 7, 3, 3, 8, 289, 20, 104, 290, 104, 200, 500, 2, -8, 500, -2, -901, 700, 1000, 7, 800})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 200, 3, 4, -8, 700, -2, -901, 800, 1000}, []int{-277, 6, 7, -2, 3, 8, 4, 20, 104, 289, 200, 3, 290, -8, 700, 500, -901, 800, 1000})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{300, 6, 7, 290, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, 700, -901, 800, -901, 20, 3, 6, 8, 8}, []int{-901, 6, 7, -105, 289, 20, 8, -277, 104, 20, 3, 4, 200, 900, 700, 290, 800, -901, 300, 3, 6, 700, 8})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{-5, 12, -5}, []int{-5, 12, -5})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{300, 500, 6, 7, -901, 8, 289, -105, -277, 5, 200, 3, 4, 5, 700, 900, -901, 800, 1000, 801}, []int{4, 500, 6, 5, -901, 8, 7, -105, -277, 289, 200, 3, 300, 5, 700, 900, -901, 800, 1000, 801})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{-200, 899, 5, 1000}, []int{-200, 899, 5, 1000})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{9, -5, 29, -276, -6, 12, 9, -6}, []int{-276, -5, 29, 9, -6, 12, 9, -6})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{5, 2, 7, 9, 3, -7, 11, 8, 0, 1, -200, 13, 6, -2, 19, 13}, []int{1, 2, 7, 5, 3, -7, 6, 8, 0, 9, -200, 13, 11, -2, 19, 13})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{10, 8, 7, 7, 5, 4, 3, 2, 1, 899, 0, -1, -2, -4, -6, -7, -8, -9, -10, -4}, []int{-10, 8, 7, -7, 5, 4, -2, 2, 1, 3, 0, -1, 7, -4, -6, 10, -8, -9, 899, -4})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 893, []int{500, 6, 7, 290, 3, 8, 289, 20, 104, -277, 104, 200, 3, 4, -8, 700, 290, -2, -901, 18, 1000, 7, 104}, []int{-901, 6, 7, -277, 3, 8, 3, 20, 104, 7, 104, 200, 289, 4, -8, 290, 290, -2, 500, 18, 1000, 700, 104})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{1, 2, 3, -3, 5, 1, 0, -8, 9, -12, 7, 6, 6}, []int{-12, 2, 3, -3, 5, 1, 0, -8, 9, 1, 7, 6, 6})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{300, 500, 6, 7, 8, 289, 103, 20, -105, 104, 3, 7, 3, 12, 5, 700, 900, -901, 800, 1000}, []int{3, 500, 6, 7, 8, 289, 103, 20, -105, 104, 3, 7, 300, 12, 5, 700, 900, -901, 800, 1000})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 897, []int{300, 500, 6, 7, 290, 300, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 8, 900, -901, 800, 1000, -901, 1000}, []int{-901, 500, 6, -901, 290, 300, -105, 289, 20, 7, -277, 104, 8, 3, 4, 200, 8, 900, 300, 800, 1000, 700, 1000})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{1, 300, -5, -6, 12, -5, -5}, []int{-6, 300, -5, -5, 12, -5, 1})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{9, 0, 6, -6, 12, 9}, []int{-6, 0, 6, 9, 12, 9})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
	check(t, 900, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -6, -1, -3, -4, 800, -5, -7, -8, -9, -11, -2, -1, -6}, []int{-11, 9, 8, -7, 6, 5, -6, 2, 1, -6, -1, -3, -4, 800, -5, 4, -8, -9, 7, -2, -1, 500})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 902, []int{1, 2, 3, -3, 1, 5, 2, 11, 0, -8, 105, 9, -12, 7, 6, 2, -3, 1}, []int{-12, 2, 3, -8, 1, 5, -3, 11, 0, 1, 105, 9, 2, 7, 6, 2, -3, 1})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 7, 3, 4, 8, 700, 900, 16, -901, 800, 1000}, []int{-901, 500, 6, 3, 8, 289, 7, -105, -277, 20, 200, 7, 104, 4, 8, 300, 900, 16, 700, 800, 1000})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 904, []int{1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 11, 16, 17, 18, 20, 20, 7, 8, 6}, []int{1, 2, 3, 4, 5, 6, 6, 8, 10, 7, 12, 13, 11, 11, 16, 14, 18, 20, 17, 7, 8, 20})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -276, 104, 200, 3, 4, 700, 800, 1000, -901, 1000}, []int{-276, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 800, 1000, -901, 1000})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 907, []int{5, 2, 7, 9, 3, -6, 11, 8, -6, -11, 0, 300, 5, 1, 13, 6, 19, 19}, []int{-11, 2, 7, 5, 3, -6, 5, 8, -6, 6, 0, 300, 9, 1, 13, 11, 19, 19})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{500, 6, 7, -2, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 11, 700, -200, -901, 800, 1000, -277, 289, -105}, []int{-2, 6, 7, 4, 8, 289, 20, -105, -277, 104, 200, 3, 289, 5, 11, 500, -200, -901, 700, 1000, -277, 800, -105})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{1, -5, -6, -105, 12, -5, -5}, []int{-105, -5, -6, -5, 12, -5, 1})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{5, 2, -199, 7, 9, 3, -7, 11, 8, -6, 0, 1, 6, -2, 19}, []int{-7, 2, -199, -6, 9, 3, 5, 11, 8, 6, 0, 1, 7, -2, 19})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{9, 900, 0, 4, 6, 13, 3, 12, 9, 12}, []int{3, 900, 0, 4, 6, 13, 9, 12, 9, 12})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{5, 2, 7, 9, 3, -7, 11, 8, -6, 0, 1, 6, 19}, []int{0, 2, 7, 5, 3, -7, 9, 8, -6, 11, 1, 6, 19})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 914, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 8, 7, 3, 12, 4, 5, 700, -5, -200, -901, 800, 1000}, []int{-200, 500, 6, 3, 8, 289, 5, -105, -277, 7, 8, 7, 20, 12, 4, 104, 700, -5, 300, -901, 800, 1000})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{1, 2, 3, -3, 3, 1, 5, 2, 11, 0, -8, 105, 9, -12, 7, 6, 2, -3}, []int{-3, 2, 3, 0, 3, 1, 1, 2, 11, 5, -8, 105, 6, -12, 7, 9, 2, -3})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{300, 6, 699, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 19, 104, 3, -901}, []int{-901, 6, 699, 4, 8, 289, 20, -105, -277, 104, 200, 3, 104, 700, 900, 290, 800, 19, 300, 3, -901})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{300, 6, 699, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 801, 19, 104, 3, -901}, []int{-901, 6, 699, 4, 8, 289, 20, -105, -277, 104, 200, 3, 104, 700, 900, 290, 801, 19, 300, 3, -901})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 919, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 800, 1000, 300}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 900, -901, 800, 1000, 300})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{300, 500, 6, 7, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 5, -200, -104, -901, 800, 29, 5}, []int{-200, 500, 6, -105, 289, 20, 5, -277, 104, 7, 3, 4, 200, 700, 5, 300, -104, -901, 800, 29, 5})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{300, 799, 6, 7, 290, 8, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 104}, []int{-277, 799, 6, 7, 290, 8, 104, 20, 104, 200, 8, 104, 289, -8, 700, 300, -901, 800, 900, 290, -8, 1000})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{9, -5, 29, -276, -6, 9, -6}, []int{-276, -5, 29, -6, -6, 9, 9})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{5, 2, 7, 9, 3, -6, -6, 288, 300, 1, 13, 6, -2, 19}, []int{-6, 2, 7, -2, 3, -6, 1, 288, 300, 5, 13, 6, 9, 19})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{300, 6, 7, 290, -276, 289, 20, -105, -277, 104, 200, 3, -8, 4, -9, 700, 900, -901, 800, 1000, -901, 104, 899, 17, 3, 7}, []int{-8, 6, 7, 3, -276, 289, 20, -105, -277, 104, 200, 3, 104, 4, -9, 290, 900, -901, 300, 1000, -901, 700, 899, 17, 800, 7})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{9, 900, 0, 4, 6, 12, 12, 9, 12, 0}, []int{0, 900, 0, 4, 6, 12, 9, 9, 12, 12})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{300, 500, 6, 7, 289, 20, 899, -105, -277, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 29, 5}, []int{-901, 500, 6, 4, 289, 20, 5, -105, -277, 7, 200, 3, 104, 5, 700, 300, -200, -104, 899, 800, 29, 900})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{300, 500, 6, 7, 290, 8, 289, 20, 104, -277, 8, 104, 200, -8, 700, 900, -901, 800, 1000, 290, -8, 104, 800}, []int{-277, 500, 6, 7, 290, 8, 104, 20, 104, 200, 8, 104, 289, -8, 700, 300, -901, 800, 900, 290, -8, 1000, 800})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{29, 9, 8, 7, 6, 5, 4, 2, 0, -6, -1, -3, -4, 800, -5, -7, -8, -9, -11, -2, -1, -6}, []int{-11, 9, 8, -7, 6, 5, -6, 2, 0, -6, -1, -3, -4, 800, -5, 4, -8, -9, 7, -2, -1, 29})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{300, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 289, 3, 4, 700, 8, 300, 900, -901, 800, 1000, -901, 1000}, []int{-901, 6, 7, -901, 8, 289, 3, -105, -277, 8, 200, 289, 20, 4, 700, 104, 300, 900, 290, 800, 1000, 300, 1000})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -1, -2, -4, -1, -5, -6, -7, -8, -9, -11}, []int{-11, 9, 8, -7, 6, 5, -1, 2, 1, -1, -2, -4, 4, -5, -6, 7, -8, -9, 500})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{1, -5, -6, -5}, []int{-5, -5, -6, 1})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{500, 9, 8, 7, 6, 5, 4, 2, 1, -7, -1, -2, -3, -4, -1, -6, -6, -7, -8, -9, -11, 9, 9}, []int{-8, 9, 8, -7, 6, 5, -6, 2, 1, -3, -1, -2, 4, -4, -1, 7, -6, -7, 9, -9, -11, 500, 9})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{-7, 6, 7, 290, 8, 289, 20, -4, 104, -277, 200, 3, 4, -8, 700, -2, -901, 800, 1000}, []int{-277, 6, 7, -7, 8, 289, -2, -4, 104, 4, 200, 3, 20, -8, 700, 290, -901, 800, 1000})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{29, 9, 8, 7, 6, 5, 4, 1, 0, -6, -1, -3, -4, 800, -5, -7, -8, -9, -11, -2, -1, -6, -1}, []int{-11, 9, 8, -7, 6, 5, -6, 1, 0, -6, -1, -3, -4, 800, -5, 4, -8, -9, 7, -2, -1, 29, -1})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{5, 2, 7, 299, 3, -7, 11, 8, 0, 1, 13, 6, -2, 19, 2}, []int{-2, 2, 7, 1, 3, -7, 5, 8, 0, 11, 13, 6, 299, 19, 2})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{5, 2, 7, 9, 3, 7, -7, 11, 8, 0, 1, 13, 6, -2, 19, 5}, []int{-7, 2, 7, 0, 3, 7, 5, 11, 8, 5, 1, 13, 6, -2, 19, 9})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 938, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 900, -901, 3, 800, 1000, 300}, []int{4, 500, 6, 7, 8, 289, 20, -105, -277, 104, 200, 3, 300, 5, 700, 800, -901, 3, 900, 1000, 300})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{5, 2, 7, 7, -1, 9, 0, 3, -6, 9, 7, 11, 8, -6, 0, 300, 1, 13, 6, -2, 19}, []int{0, 2, 7, 5, -1, 9, 6, 3, -6, 7, 7, 11, 8, -6, 0, 9, 1, 13, 300, -2, 19})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 942, []int{9, 900, 0, 4, 6, 3, 12, 9, -4, 12}, []int{4, 900, 0, 9, 6, 3, 12, 9, -4, 12})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{5, 5, 5, 5}, []int{5, 5, 5, 5})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 945, []int{5, 2, 7, 9, 3, -6, 9, 11, 8, 0, 300, 1, 13, 6, -2, 19}, []int{0, 2, 7, 5, 3, -6, 9, 11, 8, 9, 300, 1, 13, 6, -2, 19})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 947, []int{300, 500, 6, 7, 8, 289, 20, -105, -277, 9, 104, 200, 3, 4, 5, 700, 900, -200, -104, -901, 800, 6, 1000}, []int{-104, 500, 6, 3, 8, 289, 6, -105, -277, 7, 104, 200, 9, 4, 5, 20, 900, -200, 300, -901, 800, 700, 1000})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{500, 6, 7, 290, 3, 8, 289, -9, 20, 104, -277, 104, 200, 3, 4, -8, 700, -2, -901, 800, 1000, 7}, []int{-901, 6, 7, -8, 3, 8, 7, -9, 20, 104, -277, 104, 200, 3, 4, 289, 700, -2, 290, 800, 1000, 500})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 950, []int{5, 2, 7, 9, 3, -6, -6, 0, 300, 1, 13, 1, 6, -2, 19}, []int{-6, 2, 7, 1, 3, -6, 5, 0, 300, 6, 13, 1, 9, -2, 19})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{300, 500, 6, 7, 290, 8, 289, 20, -105, -277, 104, 200, 3, 4, 700, 900, -901, 800, 1000, -901, -9}, []int{-277, 500, 6, 3, 290, 8, 7, 20, -105, 289, 104, 200, 300, 4, 700, 900, -901, 800, 1000, -901, -9})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{300, 500, 6, 289, 20, -105, -277, 104, 200, 3, 4, 5, 700, 5, -200, -104, -901, 800, 29, 5}, []int{-277, 500, 6, -104, 20, -105, 3, 104, 200, 29, 4, 5, 289, 5, -200, 300, -901, 800, 700, 5})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{-4, 3, 289, 3, 0, -8, 6, 2, 0, 1, -9, 8}, []int{-4, 3, 289, 1, 0, -8, 3, 2, 0, 6, -9, 8})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{500, 6, 7, 8, 288, 20, -105, -277, 104, 200, 4, 3, 4, 5, 700, 900, -200, -901, 801, 1000, -277, 7}, []int{-105, 6, 7, 4, 288, 20, 7, -277, 104, 8, 4, 3, 200, 5, 700, 500, -200, -901, 801, 1000, -277, 900})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{9, 11, 3, 6, 15, 0, -3, 1001, 21, 30, -9}, []int{-3, 11, 3, 6, 15, 0, 9, 1001, 21, 30, -9})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{300, 6, 7, 290, -276, 289, 20, -105, -277, 104, 200, 3, 4, -9, 700, 900, -901, 800, 1000, -901, 104, 700, 17, 3}, []int{4, 6, 7, 20, -276, 289, 104, -105, -277, 290, 200, 3, 300, -9, 700, 700, -901, 800, 900, -901, 104, 1000, 17, 3})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{29, 9, 8, 7, 6, 5, 4, 1, 0, -6, -1, -3, -4, 800, -5, -7, -8, -9, -11, -2, -1, -6, -1, -1}, []int{-11, 9, 8, -7, 6, 5, -6, 1, 0, -6, -1, -3, -4, 800, -5, 4, -8, -9, 7, -2, -1, 29, -1, -1})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 959, []int{1, 2, -11, 3, -3, 1, 5, 2, 11, 0, -8, 105, 9, -4, -12, 7, 6, 2, -3, 1}, []int{-3, 2, -11, 0, -3, 1, 1, 2, 11, 3, -8, 105, 5, -4, -12, 7, 6, 2, 9, 1})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 961, []int{-4, 7, -7, -6, 3, 8, 0, -8, 6, 2, 0, 1, 8, 7, 1}, []int{-6, 7, -7, -4, 3, 8, 0, -8, 6, 2, 0, 1, 8, 7, 1})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
}
