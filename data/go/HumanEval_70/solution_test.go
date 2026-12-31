package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, lst []int, expected []int) {
	t.Helper()
	result := StrangeSortList(lst)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{1, 2, 3, 4}, []int{1, 4, 2, 3})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{5, 6, 7, 8, 9}, []int{5, 9, 6, 8, 7})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{1, 2, 3, 4, 5}, []int{1, 5, 2, 4, 3})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{5, 6, 7, 8, 9, 1}, []int{1, 9, 5, 8, 6, 7})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{5, 5, 5, 5}, []int{5, 5, 5, 5})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{}, []int{})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{1, 2, 3, 4, 5, 6, 7, 8}, []int{1, 8, 2, 7, 3, 6, 4, 5})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{0, 2, 2, 2, 5, 5, -5, -5}, []int{-5, 5, -5, 5, 0, 2, 2, 2})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{111111}, []int{111111})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{-5, 0, 5, 10}, []int{-5, 10, 0, 5})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{10, 9, 8, 7, 6, 5}, []int{5, 10, 6, 9, 7, 8})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{2, 4, 6, 8, 10, 12}, []int{2, 12, 4, 10, 6, 8})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{1, 3, 5, 2, 4, 6}, []int{1, 6, 2, 5, 3, 4})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{100, 200, 300, 150, 75, 35, 10}, []int{10, 300, 35, 200, 75, 150, 100})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{8, 4, 2, 6, 10}, []int{2, 10, 4, 8, 6})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{2, 1, 4, 3, 6, 5}, []int{1, 6, 2, 5, 3, 4})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{-1, 0, 1, 2, 3, 4}, []int{-1, 4, 0, 3, 1, 2})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{8, 8, 8, 8}, []int{8, 8, 8, 8})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{1}, []int{1})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{10, 9, 8, 75, 6, 5}, []int{5, 75, 6, 10, 8, 9})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{-5, 0, 150, 5}, []int{-5, 150, 0, 5})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{10, 9, 8, 150, 6, 5}, []int{5, 150, 6, 10, 8, 9})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{-5, 0, 5, 10, -5}, []int{-5, 10, -5, 5, 0})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{8, 4, 2, 6, 10, 2}, []int{2, 10, 2, 8, 4, 6})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{0, 5, 10, -5}, []int{-5, 10, 0, 5})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{1, 3, 5, 2, 4, 6, 2}, []int{1, 6, 2, 5, 2, 4, 3})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{100, 151, 200, 300, 150, 75, 35, 10}, []int{10, 300, 35, 200, 75, 151, 100, 150})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{0}, []int{0})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{-5, 0, 150}, []int{-5, 150, 0})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{-5, 0, 150, 5, 150}, []int{-5, 150, 0, 150, 5})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{4, 10, 9, 75, 5, 5}, []int{4, 75, 5, 10, 5, 9})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{3}, []int{3})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{-5, 0, 5, 151}, []int{-5, 151, 0, 5})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{-5, 151, 4, 9, -5}, []int{-5, 151, -5, 9, 4})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{2, 4, 6, 8, 1, 10, 12}, []int{1, 12, 2, 10, 4, 8, 6})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{-5, 4, 150, 5, 150}, []int{-5, 150, 4, 150, 5})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{100, 200, 300, 150, 75, 35, 10, 300}, []int{10, 300, 35, 300, 75, 200, 100, 150})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{-5, 151, 4, 9, -5, 151, -5, -5}, []int{-5, 151, -5, 151, -5, 9, -5, 4})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{10, 9, 8, 10, 150, 6, 5}, []int{5, 150, 6, 10, 8, 10, 9})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{-5, -1, 0, 5, 10, 75, -5}, []int{-5, 75, -5, 10, -1, 5, 0})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{-5, 0, 5}, []int{-5, 5, 0})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{8, 4, 2, 6, 10, 2, 2}, []int{2, 10, 2, 8, 2, 6, 4})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{10, 9, 8, 10, 150, 6, 5, 8}, []int{5, 150, 6, 10, 8, 10, 8, 9})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{2, 1, 4, 3, 6, 5, 5}, []int{1, 6, 2, 5, 3, 5, 4})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{-1, -1, 1, 2, 3, 4}, []int{-1, 4, -1, 3, 1, 2})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{200, 300, 150, 75, 35, 10, 300}, []int{10, 300, 35, 300, 75, 200, 150})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{-1, 0, 2, 3, 4}, []int{-1, 4, 0, 3, 2})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{10, 9, 8, 10, 150, 6}, []int{6, 150, 8, 10, 9, 10})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{8, 8, 8}, []int{8, 8, 8})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{0, 0, 75, 0}, []int{0, 75, 0, 0})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{200, 300, 150, 35, 100}, []int{35, 300, 100, 200, 150})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{200, 300, 150, 35, 100, 35}, []int{35, 300, 35, 200, 100, 150})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{-5, 0, 150, 12, 150}, []int{-5, 150, 0, 150, 12})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{10, 9, 8, 10, 150, 6, 5, 10}, []int{5, 150, 6, 10, 8, 10, 9, 10})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{10, 9, 8, 10, 149, 3, 5, 10}, []int{3, 149, 5, 10, 8, 10, 9, 10})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{4, 10, 8, 75, 5, 5}, []int{4, 75, 5, 10, 5, 8})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{8, 8, 8, 9, 8}, []int{8, 9, 8, 8, 8})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{8, 8, 8, 8, 149, 8}, []int{8, 149, 8, 8, 8, 8})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{200, 300, 200, 35, 100}, []int{35, 300, 100, 200, 200})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{-1, 3, 0, 2, 1, 2, 3, 4}, []int{-1, 4, 0, 3, 1, 3, 2, 2})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{-5, 0, 5, 0}, []int{-5, 5, 0, 0})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{4, -5, 9, 75, 5, 5}, []int{-5, 75, 4, 9, 5, 5})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{0, 5, 9, 10}, []int{0, 10, 5, 9})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{-5, 4, 35, 150, 5, 150}, []int{-5, 150, 4, 150, 5, 35})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{7, 3}, []int{3, 7})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{2, 4, 3, 5}, []int{2, 5, 3, 4})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{100, 151, 200, 300, 150, 75, 35, 101, 10}, []int{10, 300, 35, 200, 75, 151, 100, 150, 101})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{-5, 1, 5, 0}, []int{-5, 5, 0, 1})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{100, 151, 200, 300, 150, 75, 35, 10, 75}, []int{10, 300, 35, 200, 75, 151, 75, 150, 100})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{-5, -1, 0, 5, 149, 10, -5}, []int{-5, 149, -5, 10, -1, 5, 0})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{4, 35, 150, 6, 150}, []int{4, 150, 6, 150, 35})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{-1, 0, 2, 4}, []int{-1, 4, 0, 2})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{4, 3}, []int{3, 4})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{0, 300, 100, 35}, []int{0, 300, 35, 100})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{1, 4, 4, 5, 4}, []int{1, 5, 4, 4, 4})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{100, 200, 300, 9, 150, 75, 35, 10}, []int{9, 300, 10, 200, 35, 150, 75, 100})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{100, 151, 200, 300, 150, 75, 35, 10, 99, 75, 35}, []int{10, 300, 35, 200, 35, 151, 75, 150, 75, 100, 99})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{-1, 0, 1, 2, 3, 4, 2}, []int{-1, 4, 0, 3, 1, 2, 2})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{-5, 0, 5, 10, -5, -5}, []int{-5, 10, -5, 5, -5, 0})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{100, 200, 150, 75, 35, 10, 300}, []int{10, 300, 35, 200, 75, 150, 100})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{8, 8, 149, 8, 8}, []int{8, 149, 8, 8, 8})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{8, 4, 35, 150, 5, 150, 35}, []int{4, 150, 5, 150, 8, 35, 35})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{-1, 200, 3}, []int{-1, 200, 3})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{100, 151, 200, 300, 75, 35, 10, 75}, []int{10, 300, 35, 200, 75, 151, 75, 100})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{-5, 149, 0, 150, 5}, []int{-5, 150, 0, 149, 5})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{-1, 0, 1, 2, 149, 4, 4}, []int{-1, 149, 0, 4, 1, 4, 2})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{-5, 4, 150, 5, 150, 150}, []int{-5, 150, 4, 150, 5, 150})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{8, 4, 35, 150, 5, 149, 35, 35, 5}, []int{4, 150, 5, 149, 5, 35, 8, 35, 35})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{4, 35, 150, 6, 6, 150}, []int{4, 150, 6, 150, 6, 35})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{4, 35, 150, 6, 150, 150, 35}, []int{4, 150, 6, 150, 35, 150, 35})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{8, 8, 8, 9, 8, 8}, []int{8, 9, 8, 8, 8, 8})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{150, 8, 4, 35, 150, 5, 149, 35, 35, 5, 150}, []int{4, 150, 5, 150, 5, 150, 8, 149, 35, 35, 35})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{99, 7, 3}, []int{3, 99, 7})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{-5, 4, 150, 5, 101}, []int{-5, 150, 4, 101, 5})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{100, 200, 300, 150, 75, 35, 301, 10, 75}, []int{10, 301, 35, 300, 75, 200, 75, 150, 100})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{-5, 0, 5, -1}, []int{-5, 5, -1, 0})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{3, -1, 0, 3}, []int{-1, 3, 0, 3})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{4, 35, 150, 150}, []int{4, 150, 35, 150})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{-1, 101, 0, 2, 1, 2, 3, 4, 300, 2}, []int{-1, 300, 0, 101, 1, 4, 2, 3, 2, 2})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{8, 4, 35, 150, 149, 35, 35, 5}, []int{4, 150, 5, 149, 8, 35, 35, 35})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{10, 9, 8, 150, 6, 5, 8}, []int{5, 150, 6, 10, 8, 9, 8})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{11, 9, 8, 7, 6, 5, 9}, []int{5, 11, 6, 9, 7, 9, 8})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{-1, -1, 1, 2, 3, 4, 1}, []int{-1, 4, -1, 3, 1, 2, 1})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{4, 35, 5, 6, 150, 150, 35}, []int{4, 150, 5, 150, 6, 35, 35})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{101, 200, 300, 150, 75, 35, 10, 300, 35}, []int{10, 300, 35, 300, 35, 200, 75, 150, 101})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{100, 8, 8, 8, 8}, []int{8, 100, 8, 8, 8})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{100, 200, 299, 150, 75, 35, 10}, []int{10, 299, 35, 200, 75, 150, 100})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{5, 10, 15, 20, 25, 30}, []int{5, 30, 10, 25, 15, 20})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{30, 25, 20, 15, 10, 5}, []int{5, 30, 10, 25, 15, 20})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{10, -5, 0, 15, -10, -15}, []int{-15, 15, -10, 10, -5, 0})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{-15, -10, 0, 10, 15, -5}, []int{-15, 15, -10, 10, -5, 0})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{2, 4, 6, 8, 10, 12, 14, 16}, []int{2, 16, 4, 14, 6, 12, 8, 10})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{2, 16, 4, 14, 6, 12, 8, 10}, []int{2, 16, 4, 14, 6, 12, 8, 10})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{-10, 0, 10, 20, 30, 40, 50, 60, 70, 80}, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40}, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{3, 2, 1, 4, 7, 6, 5}, []int{1, 7, 2, 6, 3, 5, 4})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{-1, 0, -3, 5, 3, 2, 1, 10, 7}, []int{-3, 10, -1, 7, 0, 5, 1, 3, 2})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{2, 4, 6, 8, 10, 12, 14, 16, 4}, []int{2, 16, 4, 14, 4, 12, 6, 10, 8})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{50, -10, 80, 0, 70, 10, 60, 20, 50, 30}, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 50})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{30, 25, 21, 15, 10, 5}, []int{5, 30, 10, 25, 15, 21})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{1, 25, 21, 15, 10, 5}, []int{1, 25, 5, 21, 10, 15})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{0, 25, 21, 15, 80, 5}, []int{0, 80, 5, 25, 15, 21})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40}, []int{-10, 80, 10, 70, 12, 60, 20, 50, 30, 40})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{7, 2, 16, 4, 14, 6, 12, 8, 10}, []int{2, 16, 4, 14, 6, 12, 7, 10, 8})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{-10, 80, 12, 70, 10, 60, 20, 50, 49, 51, 40}, []int{-10, 80, 10, 70, 12, 60, 20, 51, 40, 50, 49})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{5, 10, 14, 21, 25, 30}, []int{5, 30, 10, 25, 14, 21})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 30}, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 50, 30})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{7, 2, 16, 7, 4, 14, 6, 12, 8, 10, 6}, []int{2, 16, 4, 14, 6, 12, 6, 10, 7, 8, 7})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{-10, 80, 0, 70, 10, 60, 50, 30, 30}, []int{-10, 80, 0, 70, 10, 60, 30, 50, 30})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{-10, 79, 80, 12, 70, 10, 60, 20, 50, 30, 40}, []int{-10, 80, 10, 79, 12, 70, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{7, 2, 16, 14, 6, 10, 12, 8, 10}, []int{2, 16, 6, 14, 7, 12, 8, 10, 10})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{1, 25, 21, 15, 10, 5, 10}, []int{1, 25, 5, 21, 10, 15, 10})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{-15, -10, 0, 10, 15, -5, -5}, []int{-15, 15, -10, 10, -5, 0, -5})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10}, []int{-10, 80, -10, 70, 0, 60, 10, 50, 20, 40, 30})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{10, -5, 0, 15, -10, -15, -15}, []int{-15, 15, -15, 10, -10, 0, -5})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{-15, -10, 0, 10, 3, -5}, []int{-15, 10, -10, 3, -5, 0})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, 40}, []int{-10, 80, 10, 70, 12, 60, 20, 50, 30, 40, 40})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{7, 16, 14, 6, 9, 12, 8, 10}, []int{6, 16, 7, 14, 8, 12, 9, 10})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{30, 26, 21, 15, 10, 5}, []int{5, 30, 10, 26, 15, 21})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{30, 25, 21, 15, 10, 5, 21}, []int{5, 30, 10, 25, 15, 21, 21})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, 40, 10}, []int{-10, 80, 10, 70, 10, 60, 12, 50, 20, 40, 30, 40})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{7, 2, 16, 7, 4, 14, 6, 8, 10, 6}, []int{2, 16, 4, 14, 6, 10, 6, 8, 7, 7})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{10, 20, 25, 79, 30}, []int{10, 79, 20, 30, 25})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{30, 25, 21, 15, 10, 5, 21, 25}, []int{5, 30, 10, 25, 15, 25, 21, 21})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{5, 10, 14, 21, 25, 30, 10}, []int{5, 30, 10, 25, 10, 21, 14})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{7, 2, 16, 7, 4, 14, 6, 10, 6}, []int{2, 16, 4, 14, 6, 10, 6, 7, 7})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 21, 50, 30})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{10, -5, 0, 15, -10, -15, -15, -5}, []int{-15, 15, -15, 10, -10, 0, -5, -5})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{0, 25, 12, 21, 15, 80, 5}, []int{0, 80, 5, 25, 12, 21, 15})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{-1, 0, -3, 5, 3, 2, 1, 1, 7}, []int{-3, 7, -1, 5, 0, 3, 1, 2, 1})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{-10, 80, 12, 14, 70, 10, 60, 9, 20, 50, 30, 30, 40, 40, 40}, []int{-10, 80, 9, 70, 10, 60, 12, 50, 14, 40, 20, 40, 30, 40, 30})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{4, 6, 8, 10, 12, 14, 16}, []int{4, 16, 6, 14, 8, 12, 10})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{30, 25, 21, 15, 10, 5, 21, 21}, []int{5, 30, 10, 25, 15, 21, 21, 21})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 30, 80, 30}, []int{-10, 80, 0, 80, 10, 70, 25, 60, 30, 50, 30, 30})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{50, -10, 80, 0, 70, 9, 60, 20, 50, 30, 30}, []int{-10, 80, 0, 70, 9, 60, 20, 50, 30, 50, 30})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1, 24, 25, 21, 15, 10, 5}, []int{1, 25, 5, 24, 10, 21, 15})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, 60}, []int{-10, 80, 0, 70, 10, 60, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{30, 25, 21, 15, 10, 4}, []int{4, 30, 10, 25, 15, 21})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{6, 6}, []int{6, 6})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{-1, 0, -3, 5, 3, 2, 1, 10, 7, -3}, []int{-3, 10, -3, 7, -1, 5, 0, 3, 1, 2})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{1, 24, 25, 21, 15, 10, 5, 21}, []int{1, 25, 5, 24, 10, 21, 15, 21})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10, 80}, []int{-10, 80, -10, 80, 0, 70, 10, 60, 20, 50, 30, 40})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{-15, -10, 0, 10, 15, -5, 15}, []int{-15, 15, -10, 15, -5, 10, 0})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{-10, 80, 0, -1, 10, 51, 20, 50, 30, 40}, []int{-10, 80, -1, 51, 0, 50, 10, 40, 20, 30})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{25, 80, 0, 70, 10, 60, 50, 30, 30, 80, 30}, []int{0, 80, 10, 80, 25, 70, 30, 60, 30, 50, 30})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{-10, 80, 12, 14, 70, 10, 60, 20, 50, 30, 30, 40, 40, 40}, []int{-10, 80, 10, 70, 12, 60, 14, 50, 20, 40, 30, 40, 30, 40})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{69, 50, -10, 80, 0, 70, 10, 60, 20, 50, 30}, []int{-10, 80, 0, 70, 10, 69, 20, 60, 30, 50, 50})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{10, -5, 0, 15, -16, -10, -15, -15, -5}, []int{-16, 15, -15, 10, -15, 0, -10, -5, -5})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{7, 2, 7, 4, 14, 6, 12, 8, 10, 6, 10}, []int{2, 14, 4, 12, 6, 10, 6, 10, 7, 8, 7})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{-10, 80, 0, 70, 10, -9, 60, 50, 30, 30}, []int{-10, 80, -9, 70, 0, 60, 10, 50, 30, 30})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 21, 50, 21, 30})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{21, 60, 25, 21, 15, 10, 5, 21, 21, 25}, []int{5, 60, 10, 25, 15, 25, 21, 21, 21, 21})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{30, 25, 21, 15, 10, 5, 21, 21, 25}, []int{5, 30, 10, 25, 15, 25, 21, 21, 21})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 30, 80, 60, 30}, []int{-10, 80, 0, 80, 10, 70, 25, 60, 30, 60, 30, 50, 30})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{25, 80, 0, 70, 10, 60, 50, 30, 80, 30}, []int{0, 80, 10, 80, 25, 70, 30, 60, 30, 50})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 30, 80, 60, 30, 80, 25}, []int{-10, 80, 0, 80, 10, 80, 25, 70, 25, 60, 30, 60, 30, 50, 30})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{30, 25, 40, 20, 15, 10, 5, 21, 21}, []int{5, 40, 10, 30, 15, 25, 20, 21, 21})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{10, 14, 21, 25, 30, 10}, []int{10, 30, 10, 25, 14, 21})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{-1, -3, 5, 3, 2, 1, 10, 7, -3}, []int{-3, 10, -3, 7, -1, 5, 1, 3, 2})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{-10, 80, 12, 14, 70, 10, 60, 9, 20, 50, 30, 30, 6, 40, 40}, []int{-10, 80, 6, 70, 9, 60, 10, 50, 12, 40, 14, 40, 20, 30, 30})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 0, 21}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 20, 50, 21, 30})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{60, 80, 11, 70, 10, 60, 50, 30, 40, 40, 10}, []int{10, 80, 10, 70, 11, 60, 30, 60, 40, 50, 40})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{50, 80, 70, 9, 60, 20, 50, 30, 30}, []int{9, 80, 20, 70, 30, 60, 30, 50, 50})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 21}, []int{-10, 80, 0, 70, 10, 60, 20, 50, 21, 50, 30})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, 40, 10, 70}, []int{-10, 80, 10, 70, 10, 70, 12, 60, 20, 50, 30, 40, 40})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{30, 25, 21, 10, 4}, []int{4, 30, 10, 25, 21})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{-10, 80, 12, 70, 10, 60, 9, 20, 50, 30, 30, 40, 40, 40}, []int{-10, 80, 9, 70, 10, 60, 12, 50, 20, 40, 30, 40, 30, 40})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{21, 60, 9, 25, 21, 15, 10, 5, 21, 21, 25}, []int{5, 60, 9, 25, 10, 25, 15, 21, 21, 21, 21})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{-1, 0, -3, 5, 3, 2, 8, 1, 7}, []int{-3, 8, -1, 7, 0, 5, 1, 3, 2})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, 60, 51, 40}, []int{-10, 80, 0, 70, 10, 60, 20, 60, 30, 51, 40, 50, 40})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{-1, 0, -3, 3, 2, 8, 1, 69}, []int{-3, 69, -1, 8, 0, 3, 1, 2})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{4, 6, 8, 10, 12, 14}, []int{4, 14, 6, 12, 8, 10})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{7, 2, 16, 4, 14, 12, 8, 10}, []int{2, 16, 4, 14, 7, 12, 8, 10})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 41, -10, 80}, []int{-10, 80, -10, 80, 0, 70, 10, 60, 20, 50, 30, 41})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{-10, 79, 80, 12, 70, 60, 20, 50, 30, 40, 20}, []int{-10, 80, 12, 79, 20, 70, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{69, 3, 50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 70}, []int{-10, 80, 0, 70, 3, 70, 10, 69, 20, 60, 30, 50, 50})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 30, 81, 60, 30, 80, 25}, []int{-10, 81, 0, 80, 10, 80, 25, 70, 25, 60, 30, 60, 30, 50, 30})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{-1, 0, -3, 5, 3, 2, 1, 10, 7, -3, 5}, []int{-3, 10, -3, 7, -1, 5, 0, 5, 1, 3, 2})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{1, -10, 80, 0, 70, 10, 60, 20, 50, 30, 40, 60, 30}, []int{-10, 80, 0, 70, 1, 60, 10, 60, 20, 50, 30, 40, 30})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{50, -10, 71, 80, 0, 70, 10, 20, 50, 30}, []int{-10, 80, 0, 71, 10, 70, 20, 50, 30, 50})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []int{-1, 0, -3, 5, 3, 4, 2, 60, 10, 7}, []int{-3, 60, -1, 10, 0, 7, 2, 5, 3, 4})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{5, 10, 20, 25, 30}, []int{5, 30, 10, 25, 20})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{10, -5, 0, 15, -16, -10, -15, -15, 15, -5}, []int{-16, 15, -15, 15, -15, 10, -10, 0, -5, -5})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{0, 25, 22, 15, 80, 5}, []int{0, 80, 5, 25, 15, 22})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{1, -10, 80, 0, 70, 10, 60, 20, 30, 40, 60, 30}, []int{-10, 80, 0, 70, 1, 60, 10, 60, 20, 40, 30, 30})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 21}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 21, 50, 21, 30, 21})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{30, 25, 40, 20, 41, 10, 5, 21, 21}, []int{5, 41, 10, 40, 20, 30, 21, 25, 21})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{7, 2, 16, 7, 10, 4, 14, 10, 6}, []int{2, 16, 4, 14, 6, 10, 7, 10, 7})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{-10, 80, 0, 70, 10, 60, 20, 50, 59, 30, 40, 60}, []int{-10, 80, 0, 70, 10, 60, 20, 60, 30, 59, 40, 50})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{80, 0, 10, 60, 20, 50, 30, 39, 40, -10, 80}, []int{-10, 80, 0, 80, 10, 60, 20, 50, 30, 40, 39})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{7, 2, 16, 7, 4, 14, 6, 10, 6, 7}, []int{2, 16, 4, 14, 6, 10, 6, 7, 7, 7})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{-1, 0, -3, 5, 3, 2, 1, 10, 7, 1}, []int{-3, 10, -1, 7, 0, 5, 1, 3, 1, 2})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{30, 25, 21, 15, 15, 10, 4}, []int{4, 30, 10, 25, 15, 21, 15})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{10, -5, 0, 15, -10, -15, 10}, []int{-15, 15, -10, 10, -5, 10, 0})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{1, -10, 80, 0, 70, 10, 60, 20, 30, 40, 60, 30, 1, 30}, []int{-10, 80, 0, 70, 1, 60, 1, 60, 10, 40, 20, 30, 30, 30})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 21, 50}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 21, 50, 21, 50, 21, 30})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{21, 29, 25, 21, 15, 10, 16}, []int{10, 29, 15, 25, 16, 21, 21})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{7, 2, 16, 7, 30, 4, 14, 6, 10, 6, 7}, []int{2, 30, 4, 16, 6, 14, 6, 10, 7, 7, 7})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{49}, []int{49})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{30, 25, 21, 15, 10, 5, 21, 21, 5}, []int{5, 30, 5, 25, 10, 21, 15, 21, 21})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{5, 10, 14, 21, 25, 30, 10, 10}, []int{5, 30, 10, 25, 10, 21, 10, 14})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{21, 60, 25, 21, 15, 10, 5, 21, 21, 25, 60}, []int{5, 60, 10, 60, 15, 25, 21, 25, 21, 21, 21})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{7, 1, 16, 14, 6, 10, 12, 8, 10}, []int{1, 16, 6, 14, 7, 12, 8, 10, 10})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{30, 25, 21, 15, 10, 5, 5}, []int{5, 30, 5, 25, 10, 21, 15})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{1, 16, 14, 6, 10, 12, 8, 10}, []int{1, 16, 6, 14, 8, 12, 10, 10})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{50, -10, 80, 0, 70, 5, 10, 60, 21, 50, 26, 30, 0, 7}, []int{-10, 80, 0, 70, 0, 60, 5, 50, 7, 50, 10, 30, 21, 26})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{41, 21, 15, 10, 5, 21, 5}, []int{5, 41, 5, 21, 10, 21, 15})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 21, 50}, []int{0, 80, 0, 70, 10, 60, 21, 50, 21, 50, 21, 30})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 8, 21}, []int{-10, 80, 0, 70, 0, 60, 8, 50, 10, 50, 21, 30, 21})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{6, 7}, []int{6, 7})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{7, 3, 16, 14, 12, 8, 10}, []int{3, 16, 7, 14, 8, 12, 10})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{-10, 22, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10, 80}, []int{-10, 80, -10, 80, 0, 70, 10, 60, 20, 50, 22, 40, 30})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{12, 20, 25, 79, 30}, []int{12, 79, 20, 30, 25})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{-1, -3, 5, 3, 2, 1, 81, 10, 7, -3, -3}, []int{-3, 81, -3, 10, -3, 7, -1, 5, 1, 3, 2})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{10, 21, 25, 70}, []int{10, 70, 21, 25})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{11, 14, 21, 25, 30, 10, 30}, []int{10, 30, 11, 30, 14, 25, 21})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{30, 25, 21, 15, 10, 5, 21, 60, 5}, []int{5, 60, 5, 30, 10, 25, 15, 21, 21})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{2, 4, 6, 10, 12, 14, 16}, []int{2, 16, 4, 14, 6, 12, 10})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{-10, 80, 0, 70, -9, 10, 60, 20, 50, 30, 40, -10}, []int{-10, 80, -10, 70, -9, 60, 0, 50, 10, 40, 20, 30})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{1, -10, 80, 0, 70, 10, 60, 80, 30, 40, 60, 30}, []int{-10, 80, 0, 80, 1, 70, 10, 60, 30, 60, 30, 40})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{20, 80, 0, 70, 10, 60, 50, 30, 80, 30}, []int{0, 80, 10, 80, 20, 70, 30, 60, 30, 50})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{50, -10, 80, 80, 70, 60, 20, 50, 30}, []int{-10, 80, 20, 80, 30, 70, 50, 60, 50})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{9, 80, 12, 70, 10, 60, 20, 50, 40, 40, 10}, []int{9, 80, 10, 70, 10, 60, 12, 50, 20, 40, 40})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{5, 10, 20, 25}, []int{5, 25, 10, 20})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{30, 25, 21, 15, 10, 5, 21, 29, 21}, []int{5, 30, 10, 29, 15, 25, 21, 21, 21})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{30, 25, 21, 10, 4, 21}, []int{4, 30, 10, 25, 21, 21})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{1, 26, 21, 15, 10, 5, 10, 21, 21}, []int{1, 26, 5, 21, 10, 21, 10, 21, 15})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 30, 80, 30, 80, 0, 0}, []int{-10, 80, 0, 80, 0, 80, 0, 70, 10, 60, 25, 50, 30, 30, 30})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 50}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 21, 50, 30, 50})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{-10, 0, 70, 10, 60, 20, 50, 30, 0, 22}, []int{-10, 70, 0, 60, 0, 50, 10, 30, 20, 22})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []int{30, 25, 21, 69, 15, 51, 5, 30}, []int{5, 69, 15, 51, 21, 30, 25, 30})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 50}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 21, 50, 21, 50, 30})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{30, 25, 21, 15, 10, 4, 5}, []int{4, 30, 5, 25, 10, 21, 15})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{50, -10, 71, 80, 0, 70, 10, 8, 50, 30}, []int{-10, 80, 0, 71, 8, 70, 10, 50, 30, 50})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{5, 5, 10, 14, 22, 25, 30, 10}, []int{5, 30, 5, 25, 10, 22, 10, 14})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{20, 21, 60, 9, 25, 21, 15, 5, 21, 21, 25}, []int{5, 60, 9, 25, 15, 25, 20, 21, 21, 21, 21})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{-10, 22, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10, 80, 10, 50}, []int{-10, 80, -10, 80, 0, 70, 10, 60, 10, 50, 20, 50, 22, 40, 30})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{10, -5, 0, 15, -16, -15, -15, -5}, []int{-16, 15, -15, 10, -15, 0, -5, -5})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{-10, 79, 12, -5, 10, 60, 20, 50, 11, 30, 40}, []int{-10, 79, -5, 60, 10, 50, 11, 40, 12, 30, 20})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{80, 12, 70, 10, 60, 9, 20, 50, 30, 30, 40, 40, 40}, []int{9, 80, 10, 70, 12, 60, 20, 50, 30, 40, 30, 40, 40})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{-10, 80, 13, 70, 10, 60, 20, 49, 51, 40}, []int{-10, 80, 10, 70, 13, 60, 20, 51, 40, 49})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{5, 5, 10, 14, 22, 25, 30, 10, 5}, []int{5, 30, 5, 25, 5, 22, 10, 14, 10})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{70, 30, 25, 21, 15, 10, 5, 5}, []int{5, 70, 5, 30, 10, 25, 15, 21})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{7, 2, 16, 7, 4, 14, 6, 8, 10, 6, 8}, []int{2, 16, 4, 14, 6, 10, 6, 8, 7, 8, 7})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{7, 2, 7, 4, 6, 12, 8, 10, 6, 10}, []int{2, 12, 4, 10, 6, 10, 6, 8, 7, 7})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 0, 50, 80}, []int{-10, 80, 0, 80, 0, 70, 10, 60, 21, 50, 50, 50})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{5, 7, 5}, []int{5, 7, 5})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 9, 21}, []int{-10, 80, 0, 70, 0, 60, 9, 50, 10, 50, 21, 30, 21, 21})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{-1, 51, -3, 5, 3, 2, 1, 10, 7}, []int{-3, 51, -1, 10, 1, 7, 2, 5, 3})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{30, 10, 21, 24, 70}, []int{10, 70, 21, 30, 24})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{50, -10, -16, 80, 0, 70, 10, 20, 50, 30}, []int{-16, 80, -10, 70, 0, 50, 10, 50, 20, 30})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{12, 20, 25, 79, 4}, []int{4, 79, 12, 25, 20})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 50, 80}, []int{-10, 80, 0, 80, 10, 70, 21, 60, 50, 50, 50})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{50, -10, -16, 80, 0, 70, 11, 20, 30, 80}, []int{-16, 80, -10, 80, 0, 70, 11, 50, 20, 30})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{-1, 0, -3, 5, 3, 2, 1, 10, 1, 7, -3, 5}, []int{-3, 10, -3, 7, -1, 5, 0, 5, 1, 3, 1, 2})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{-1, -3, 5, 3, 2, 1, 10, 7, -4}, []int{-4, 10, -3, 7, -1, 5, 1, 3, 2})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{-10, 80, 12, 14, 70, 10, 60, 49, 9, 20, 50, 30, 30, 6, 40, 40, 50, 30}, []int{-10, 80, 6, 70, 9, 60, 10, 50, 12, 50, 14, 49, 20, 40, 30, 40, 30, 30})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{7, 2, 16, 7, 30, 4, 14, 6, 10, 29, 6, 7}, []int{2, 30, 4, 29, 6, 16, 6, 14, 7, 10, 7, 7})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{-15, -11, 0, 10, 9, 15, -5, 15}, []int{-15, 15, -11, 15, -5, 10, 0, 9})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{49, 50, -10, 80, 81, 0, 70, 10, 60, 20, 50, 30, 0, 60}, []int{-10, 81, 0, 80, 0, 70, 10, 60, 20, 60, 30, 50, 49, 50})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{5, 10, 14, 21, 24, 25, 30}, []int{5, 30, 10, 25, 14, 24, 21})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{25, 80, 0, 70, 10, 60, 50, 30, 30, 80, 30, 30}, []int{0, 80, 10, 80, 25, 70, 30, 60, 30, 50, 30, 30})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{5, 10, 15, 21, 25, 29, 10, 5}, []int{5, 29, 5, 25, 10, 21, 10, 15})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{30, 25, 21, 15, 10, 4, 5, 30}, []int{4, 30, 5, 30, 10, 25, 15, 21})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{7, 1, 16, 14, 6, 12, 8, 10}, []int{1, 16, 6, 14, 7, 12, 8, 10})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{50, -10, 80, 70, 9, 60, 21, 50, 30, 0, 8, 21}, []int{-10, 80, 0, 70, 8, 60, 9, 50, 21, 50, 21, 30})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{-1, -3, 12, 2, 1, 10, 7, -3}, []int{-3, 12, -3, 10, -1, 7, 1, 2})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{10, -5, 0, 15, -10, -15, 10, -10}, []int{-15, 15, -10, 10, -10, 10, -5, 0})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{5, 10, 14, 21, 25, 31, 10}, []int{5, 31, 10, 25, 10, 21, 14})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 50, 70}, []int{-10, 80, 0, 70, 0, 70, 10, 60, 21, 50, 21, 50, 30, 50})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{5, 10, 14, 21, 24, 24, 25, 30, 25}, []int{5, 30, 10, 25, 14, 25, 21, 24, 24})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{12, 21, 25, 79, 4}, []int{4, 79, 12, 25, 21})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{80, 12, 70, 10, 60, 9, 20, 50, 39, 30, 30, 40, 40, 40}, []int{9, 80, 10, 70, 12, 60, 20, 50, 30, 40, 30, 40, 39, 40})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10, -10}, []int{-10, 80, -10, 70, -10, 60, 0, 50, 10, 40, 20, 30})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{5, 7, 10, 20, 25, 7}, []int{5, 25, 7, 20, 7, 10})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{-10, 79, 12, 10, 60, 20, 50, 11, 30, 40}, []int{-10, 79, 10, 60, 11, 50, 12, 40, 20, 30})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{6, 7, 6}, []int{6, 7, 6})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 21}, []int{-10, 80, 0, 70, 10, 60, 21, 50, 21, 50, 30})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 21, 9, 21, 21}, []int{-10, 80, 0, 70, 0, 60, 9, 50, 10, 50, 21, 30, 21, 21, 21})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 41, -10, 80, 41}, []int{-10, 80, -10, 80, 0, 70, 10, 60, 20, 50, 30, 41, 41})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []int{69, 39, 3, 50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 70}, []int{-10, 80, 0, 70, 3, 70, 10, 69, 20, 60, 30, 50, 39, 50})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{30, 26, 21, 15, 10, 5, 21}, []int{5, 30, 10, 26, 15, 21, 21})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{60, 80, 11, 70, 10, 60, 50, 30, 40, 81, 40, 10}, []int{10, 81, 10, 80, 11, 70, 30, 60, 40, 60, 40, 50})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{70, 30, 25, 21, 13, 10, 5, 5, 21}, []int{5, 70, 5, 30, 10, 25, 13, 21, 21})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{71, 0, -3, 5, 3, 2, 1, 10, 7, -3}, []int{-3, 71, -3, 10, 0, 7, 1, 5, 2, 3})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{-10, 80, 0, 70, -9, 10, 60, 20, 51, 30, 40, -10}, []int{-10, 80, -10, 70, -9, 60, 0, 51, 10, 40, 20, 30})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{10, -5, 0, 15, -16, -15, -15, -5, -15}, []int{-16, 15, -15, 10, -15, 0, -15, -5, -5})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{2, 4, 6, 12, 14, -4, 16}, []int{-4, 16, 2, 14, 4, 12, 6})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{7, 2, 16, 7, 10, 4, 14, 10}, []int{2, 16, 4, 14, 7, 10, 7, 10})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{25, 80, 0, 10, 60, 50, 30, 30, 80, 30}, []int{0, 80, 10, 80, 25, 60, 30, 50, 30, 30})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{30, 25, 20, 15, 10, 5, 10, 10}, []int{5, 30, 10, 25, 10, 20, 10, 15})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{-10, 80, 30, 0, 70, 10, 60, 20, 50, 30, 40, 70}, []int{-10, 80, 0, 70, 10, 70, 20, 60, 30, 50, 30, 40})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{6, 6, 6}, []int{6, 6, 6})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{7, 2, 16, 14, 6, 12, 8, 15, 2}, []int{2, 16, 2, 15, 6, 14, 7, 12, 8})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{-10, 80, 0, -9, 70, 10, 60, 20, 50, 30, 40}, []int{-10, 80, -9, 70, 0, 60, 10, 50, 20, 40, 30})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{10, -5, 0, 15, -1, -15}, []int{-15, 15, -5, 10, -1, 0})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{10, 20, 25, 30, 20}, []int{10, 30, 20, 25, 20})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{5, 10, 14, 21, 25, 4, 30}, []int{4, 30, 5, 25, 10, 21, 14})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{4, 6, 7, 10, 12, 14, 16, 10}, []int{4, 16, 6, 14, 7, 12, 10, 10})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{2, 4, 6, 8, 10, 12, 14, 16, 4, 12}, []int{2, 16, 4, 14, 4, 12, 6, 12, 8, 10})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{50, -10, 80, 70, 60, 20, 50, 30}, []int{-10, 80, 20, 70, 30, 60, 50, 50})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{30, 25, 40, 25, 20, 15, 10, 5, 21}, []int{5, 40, 10, 30, 15, 25, 20, 25, 21})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{5, 10, 10, 14, 21, 25, -16, 10}, []int{-16, 25, 5, 21, 10, 14, 10, 10})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{69, 50, -10, 80, 0, 70, 60, 20, 50, 30, 10}, []int{-10, 80, 0, 70, 10, 69, 20, 60, 30, 50, 50})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 0, 81, 21, 30, 21}, []int{-10, 81, 0, 80, 0, 70, 10, 60, 21, 50, 21, 50, 21, 30, 30})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{10, -5, 0, 13, 15, -1, -15}, []int{-15, 15, -5, 13, -1, 10, 0})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{21, 60, 25, 21, 9, 15, 10, 5, 21, 21, 25}, []int{5, 60, 9, 25, 10, 25, 15, 21, 21, 21, 21})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{7, 2, 16, 7, 4, 14, 6, 8, 6, 10, 6}, []int{2, 16, 4, 14, 6, 10, 6, 8, 6, 7, 7})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{20, 80, 70, 10, 60, 50, 30, 80, 30}, []int{10, 80, 20, 80, 30, 70, 30, 60, 50})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{7, 2, 16, 14, 6, 12, 8, 10}, []int{2, 16, 6, 14, 7, 12, 8, 10})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{7, 14, 6, 9, 12, 8, 10}, []int{6, 14, 7, 12, 8, 10, 9})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{-10, 80, 0, 70, 10, 61, 20, 51, 50, 30, 40, 60, 51, 40}, []int{-10, 80, 0, 70, 10, 61, 20, 60, 30, 51, 40, 51, 40, 50})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{60, 80, 11, 70, 10, 60, 50, 30, 40, 39, 10}, []int{10, 80, 10, 70, 11, 60, 30, 60, 39, 50, 40})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{20, 21, 60, 9, 25, 21, 15, 5, 21, 21, 25, 60}, []int{5, 60, 9, 60, 15, 25, 20, 25, 21, 21, 21, 21})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{50, -10, 71, 80, 0, 70, 10, 20, 50, 69, 30}, []int{-10, 80, 0, 71, 10, 70, 20, 69, 30, 50, 50})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{7, 3, 16, 12, 8, 10, 10}, []int{3, 16, 7, 12, 8, 10, 10})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{-10, 0, 70, -9, 10, 60, 20, 51, 30, 40, -10}, []int{-10, 70, -10, 60, -9, 51, 0, 40, 10, 30, 20})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{6}, []int{6})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{5, 10, 15, 21, 25, 29, 5}, []int{5, 29, 5, 25, 10, 21, 15})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{-1, 4, 0, -3, 5, 3, 2, 8, 1, 7}, []int{-3, 8, -1, 7, 0, 5, 1, 4, 2, 3})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{-1, -3, 5, 40, 3, 2, 1, 10, 7, -3}, []int{-3, 40, -3, 10, -1, 7, 1, 5, 2, 3})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{30, 25, 20, 15, 10, 5, 10, 10, 15}, []int{5, 30, 10, 25, 10, 20, 10, 15, 15})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{50, -10, 80, 59, 70, 60, 20, 50, 30}, []int{-10, 80, 20, 70, 30, 60, 50, 59, 50})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{-1, 0, -3, 5, 3, 6, 2, 1, 10, 7, 1}, []int{-3, 10, -1, 7, 0, 6, 1, 5, 1, 3, 2})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, 40, 10, 70, 80}, []int{-10, 80, 10, 80, 10, 70, 12, 70, 20, 60, 30, 50, 40, 40})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{2, 6, 12, 14, -4, 16}, []int{-4, 16, 2, 14, 6, 12})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, 10, 70, 80}, []int{-10, 80, 10, 80, 10, 70, 12, 70, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{30, 10, 21, 24, 70, 21}, []int{10, 70, 21, 30, 21, 24})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, -16, 40, 40, 10}, []int{-16, 80, -10, 70, 10, 60, 10, 50, 12, 40, 20, 40, 30})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{10, 20, 25, 30, 20, 20}, []int{10, 30, 20, 25, 20, 20})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []int{30, 22, 25, 21, 15, 10, 4}, []int{4, 30, 10, 25, 15, 22, 21})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{-10, 80, 0, 70, 10, 60, 30, 20, 50, 30, 14}, []int{-10, 80, 0, 70, 10, 60, 14, 50, 20, 30, 30})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{25, 22, 15, 80, 5}, []int{5, 80, 15, 25, 22})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{-10, 80, 13, 70, 10, 60, 20, 49, 51, 40, 40}, []int{-10, 80, 10, 70, 13, 60, 20, 51, 40, 49, 40})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{-10, 80, 0, 81, 70, -9, 10, 59, 20, 50, 30, 40, -10, 10}, []int{-10, 81, -10, 80, -9, 70, 0, 59, 10, 50, 10, 40, 20, 30})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{49, -10, 80, 81, 0, 70, 10, 60, 20, 50, 30, 0, 60}, []int{-10, 81, 0, 80, 0, 70, 10, 60, 20, 60, 30, 50, 49})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{30, 25, 20, 15, 10, 5, 10, 10, 15, 5}, []int{5, 30, 5, 25, 10, 20, 10, 15, 10, 15})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{4, 6, 8, 10, 12, 14, 16, 14}, []int{4, 16, 6, 14, 8, 14, 10, 12})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{-3, 6, 3, 2, 10, 7, -3}, []int{-3, 10, -3, 7, 2, 6, 3})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{-10, 79, 80, 12, 70, 10, 60, 20, 50, 30, 40, -10}, []int{-10, 80, -10, 79, 10, 70, 12, 60, 20, 50, 30, 40})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{25, 21, 15, 10, 4, 5}, []int{4, 25, 5, 21, 10, 15})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{1, -10, 80, 0, 70, 10, 60, 20, 30, 40, 60, 30, 71, 30}, []int{-10, 80, 0, 71, 1, 70, 10, 60, 20, 60, 30, 40, 30, 30})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{50, -10, 80, 0, 70, 10, 60, 21, -10, 50, 30, 0, 8, 21}, []int{-10, 80, -10, 70, 0, 60, 0, 50, 8, 50, 10, 30, 21, 21})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{25, 24, 8, 15, 80, 5}, []int{5, 80, 8, 25, 15, 24})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{7, 1, -5, 14, 6, 12, 12, 8, 10, 8}, []int{-5, 14, 1, 12, 6, 12, 7, 10, 8, 8})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{20, 80, 70, 10, 60, 50, 30, 80, 30, 30}, []int{10, 80, 20, 80, 30, 70, 30, 60, 30, 50})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{10, 25, 21, 15, 10, 4, 5, 30, 10}, []int{4, 30, 5, 25, 10, 21, 10, 15, 10})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{50, -10, 80, 0, 70, 10, 60, 21, -10, 60, 30, 0, 8, 21}, []int{-10, 80, -10, 70, 0, 60, 0, 60, 8, 50, 10, 30, 21, 21})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{10, 25, 21, 15, 10, 1, 5, 30, 10, 15}, []int{1, 30, 5, 25, 10, 21, 10, 15, 10, 15})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{7, 2, 16, 14, 6, 10, 12, 8, 10, 10}, []int{2, 16, 6, 14, 7, 12, 8, 10, 10, 10})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{5, 10, 14, 21, 25, -11, 30, 30, 10, 10, 10}, []int{-11, 30, 5, 30, 10, 25, 10, 21, 10, 14, 10})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{1, 25, 21, 10, 5, 10, 5, 5}, []int{1, 25, 5, 21, 5, 10, 5, 10})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{60, 9, 25, 21, 15, 10, 71, 5, 21, 21}, []int{5, 71, 9, 60, 10, 25, 15, 21, 21, 21})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{49, 80, 81, 0, 70, 10, 60, 20, 50, 30, 0, 60}, []int{0, 81, 0, 80, 10, 70, 20, 60, 30, 60, 49, 50})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{-15, 0, 10, 15, -5}, []int{-15, 15, -5, 10, 0})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 21, 21, -1}, []int{-10, 80, -1, 70, 0, 60, 10, 50, 21, 50, 21, 30, 21})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 21, 21, -1, 0}, []int{-10, 80, -1, 70, 0, 60, 0, 50, 10, 50, 21, 30, 21, 21})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{4, 6, 10, 12, 14, 16}, []int{4, 16, 6, 14, 10, 12})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{50, 22, -10, 80, 0, 70, 10, 60, 21, 50, 30, 21, -1, 0}, []int{-10, 80, -1, 70, 0, 60, 0, 50, 10, 50, 21, 30, 21, 22})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{10, 21, 25, 71}, []int{10, 71, 21, 25})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{6, 30, 25, 20, 15, 10, 5, 10, 10}, []int{5, 30, 6, 25, 10, 20, 10, 15, 10})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{-11, 49, -11}, []int{-11, 49, -11})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{1, -10, 80, 0, 70, 10, 26, 20, 30, 40, 60, 30, 1, 30}, []int{-10, 80, 0, 70, 1, 60, 1, 40, 10, 30, 20, 30, 26, 30})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{60, 80, 11, 70, 10, 60, 50, 30, 40, 10}, []int{10, 80, 10, 70, 11, 60, 30, 60, 40, 50})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{7, 2, 16, 7, 10, 0, 4, 14, 10, 6}, []int{0, 16, 2, 14, 4, 10, 6, 10, 7, 7})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{49, 80, 81, 0, 70, 10, 60, 20, 30, 50, 30, 0, 60}, []int{0, 81, 0, 80, 10, 70, 20, 60, 30, 60, 30, 50, 49})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{50, -10, 80, 0, 70, 5, 10, 60, 61, 50, 26, 30, 0, 7}, []int{-10, 80, 0, 70, 0, 61, 5, 60, 7, 50, 10, 50, 26, 30})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, 60}, []int{-10, 80, 10, 70, 12, 60, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{50, -10, 80, 0, 70, 10, 60, 21, 80, 50, 30, 0, 81, 21, 30, 21}, []int{-10, 81, 0, 80, 0, 80, 10, 70, 21, 60, 21, 50, 21, 50, 30, 30})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{10, 25, 21, 15, 10, 1, 5, 30, 10, 15, 15}, []int{1, 30, 5, 25, 10, 21, 10, 15, 10, 15, 15})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{7, 2, 16, 14, 6, 11, 12, 8, 10}, []int{2, 16, 6, 14, 7, 12, 8, 11, 10})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{-1, -4, -15, 0, 10, 15, -5}, []int{-15, 15, -5, 10, -4, 0, -1})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{4, 6, 8, 10, 12, 17}, []int{4, 17, 6, 12, 8, 10})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{30, 61, -4, 21, 69, 15, 51, 6, 30}, []int{-4, 69, 6, 61, 15, 51, 21, 30, 30})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{30, 10, 21, 24, 70, 10}, []int{10, 70, 10, 30, 21, 24})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{7, 2, 16, 80, 10, 4, 14, 10, 6}, []int{2, 80, 4, 16, 6, 14, 7, 10, 10})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{16, 14, 12, 6, 9, 12, 8, 10, 6}, []int{6, 16, 6, 14, 8, 12, 9, 12, 10})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{7, 2, 16, 7, 10, 0, 4, 4, 14, 6}, []int{0, 16, 2, 14, 4, 10, 4, 7, 6, 7})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{49, 50, -10, 80, 81, 0, 70, 10, 60, 20, 50, 30, 0, 60, 10}, []int{-10, 81, 0, 80, 0, 70, 10, 60, 10, 60, 20, 50, 30, 50, 49})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{9, 25, 21, 15, 10, 1, 30, 10, 15, 15}, []int{1, 30, 9, 25, 10, 21, 10, 15, 15, 15})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []int{25, 80, 0, 70, 10, 60, 50, 31, 80, 30}, []int{0, 80, 10, 80, 25, 70, 30, 60, 31, 50})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{10, -5, 0, -16, -5, -15, -15, -5, -15}, []int{-16, 10, -15, 0, -15, -5, -15, -5, -5})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 21, 21, -1, 50}, []int{-10, 80, -1, 70, 0, 60, 10, 50, 21, 50, 21, 50, 21, 30})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{50, -10, 80, 0, 70, 10, 60, 21, 50, 30, 21, 21, 71, -1, 0, 30}, []int{-10, 80, -1, 71, 0, 70, 0, 60, 10, 50, 21, 50, 21, 30, 21, 30})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []int{7, 2, 16, 14, 6, 11, 12, 8, 10, 2}, []int{2, 16, 2, 14, 6, 12, 7, 11, 8, 10})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{-10, 80, 70, 10, 60, 50, 30}, []int{-10, 80, 10, 70, 30, 60, 50})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{50, 80, 80, 70, 60, 80, 29, 50, 30}, []int{29, 80, 30, 80, 50, 80, 50, 70, 60})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{2, 4, 12, 14, -4, 16}, []int{-4, 16, 2, 14, 4, 12})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{39, 70, 30, 25, 21, 13, 10, 5, 5, 21}, []int{5, 70, 5, 39, 10, 30, 13, 25, 21, 21})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{14, 30, 25, 15, 10, 4, 15}, []int{4, 30, 10, 25, 14, 15, 15})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{69, 50, 70, 80, 0, 25, 60, 20, 50, 30, 10}, []int{0, 80, 10, 70, 20, 69, 25, 60, 30, 50, 50})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{7, 2, 16, 7, 71, 30, 4, 14, 6, 10, 29, 6, 7, 30, 71}, []int{2, 71, 4, 71, 6, 30, 6, 30, 7, 29, 7, 16, 7, 14, 10})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{50, -10, 80, 80, 70, 60, 20, 30, 70}, []int{-10, 80, 20, 80, 30, 70, 50, 70, 60})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{2, 16, 4, 14, 6, 12, 8, 10, 8, 2}, []int{2, 16, 2, 14, 4, 12, 6, 10, 8, 8})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{7, 2, 16, 7, 10, 4, 10}, []int{2, 16, 4, 10, 7, 10, 7})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{-5, 0, 15, -10, -15, -15, -5}, []int{-15, 15, -15, 0, -10, -5, -5})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{1, -10, 80, 0, 70, 10, 60, 30, 40, 60, 30, 71, 31}, []int{-10, 80, 0, 71, 1, 70, 10, 60, 30, 60, 30, 40, 31})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{25, -10, 80, 0, 10, 60, 50, 30, 30, 81, 60, 30, 80, 25}, []int{-10, 81, 0, 80, 10, 80, 25, 60, 25, 60, 30, 50, 30, 30})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{10, -5, 0, 16, 15, -16, -15, -15, -5}, []int{-16, 16, -15, 15, -15, 10, -5, 0, -5})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{30, 25, 40, 20, 15, 10, 5, 21, 59, 21, 59}, []int{5, 59, 10, 59, 15, 40, 20, 30, 21, 25, 21})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{2, 7, 1, 16, 14, 6, 12, 8, 10}, []int{1, 16, 2, 14, 6, 12, 7, 10, 8})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{49, 50, 80, 81, 0, 70, 60, 20, 50, 30, 0, 60, 10}, []int{0, 81, 0, 80, 10, 70, 20, 60, 30, 60, 49, 50, 50})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{-11, 12, 20, 25, 0, 30}, []int{-11, 30, 0, 25, 12, 20})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{30, 25, 21, 15, 10, 5, 21, 29, 21, 15}, []int{5, 30, 10, 29, 15, 25, 15, 21, 21, 21})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{10, -5, 14, 0, 13, 15, -1, -15}, []int{-15, 15, -5, 14, -1, 13, 0, 10})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{10, -5, 0, 15, -16, -15, -15, -5, -5, -5}, []int{-16, 15, -15, 10, -15, 0, -5, -5, -5, -5})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{5, 4, 10, 14, 21, 25, 4, 30}, []int{4, 30, 4, 25, 5, 21, 10, 14})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{49, 80, 81, -1, 70, 10, 60, 20, 50, 30, 0, 60}, []int{-1, 81, 0, 80, 10, 70, 20, 60, 30, 60, 49, 50})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{5, 10, 14, 21, 25, -11, 30, 30, 10, 10, 10, 10, 5}, []int{-11, 30, 5, 30, 5, 25, 10, 21, 10, 14, 10, 10, 10})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{60, 11, 70, 81, 10, 60, 50, 30, 40, 81, 40, 10}, []int{10, 81, 10, 81, 11, 70, 30, 60, 40, 60, 40, 50})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{50, -10, 80, 0, 70, 10, 26, 60, 21, 50, 30, 21, 21, -1, 0}, []int{-10, 80, -1, 70, 0, 60, 0, 50, 10, 50, 21, 30, 21, 26, 21})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{12, 21, 25, 79, 22, 4}, []int{4, 79, 12, 25, 21, 22})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{2, 3, 6, 12, 14, -4, 16}, []int{-4, 16, 2, 14, 3, 12, 6})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{50, -10, 80, 0, 13, 70, 10, 60, 20, 50, 30, 21}, []int{-10, 80, 0, 70, 10, 60, 13, 50, 20, 50, 21, 30})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{2, 4, 6, 8, 10, 12, 16, 4, 12}, []int{2, 16, 4, 12, 4, 12, 6, 10, 8})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{-1, 0, -2, 5, 3, 2, 1, 10, 7}, []int{-2, 10, -1, 7, 0, 5, 1, 3, 2})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{7, 2, 16, 7, 4, 14, 6, 7, 10, 6, 7, 2}, []int{2, 16, 2, 14, 4, 10, 6, 7, 6, 7, 7, 7})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{5, 6, 6}, []int{5, 6, 6})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{7, 8, 2, 16, 7, 4, 14, 6, 8, 6, 10, 6}, []int{2, 16, 4, 14, 6, 10, 6, 8, 6, 8, 7, 7})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{5, 10, 14, 21, 25, 30, 10, 10, 10}, []int{5, 30, 10, 25, 10, 21, 10, 14, 10})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{2, 16, 4, 14, 6, 12, 8, 10, 8, 2, 12}, []int{2, 16, 2, 14, 4, 12, 6, 12, 8, 10, 8})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{-1, -3, 5, 40, 3, 2, 1, 10, 7, -3, 2}, []int{-3, 40, -3, 10, -1, 7, 1, 5, 2, 3, 2})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{69, 3, 50, 39, -10, 80, 0, 70, 10, 60, 20, 50, -11, 30, 70}, []int{-11, 80, -10, 70, 0, 70, 3, 69, 10, 60, 20, 50, 30, 50, 39})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{-2, 70, 30, 25, 21, -15, 70, 10, 5, 5, 21}, []int{-15, 70, -2, 70, 5, 30, 5, 25, 10, 21, 21})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{10, -5, 0, 15, -16, -10, -15, -15, 15, -5, -5}, []int{-16, 15, -15, 15, -15, 10, -10, 0, -5, -5, -5})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{30, 25, 21, 15, 10, 5, 21, 21, 30}, []int{5, 30, 10, 30, 15, 25, 21, 21, 21})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{-10, 80, 12, 29, 10, 60, 20, 50, 30, 40, 40, 10}, []int{-10, 80, 10, 60, 10, 50, 12, 40, 20, 40, 29, 30})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{-10, 80, 12, 14, 70, 10, 60, 49, 9, 20, 50, 30, 30, 6, 40, 40, 50, 30, 20}, []int{-10, 80, 6, 70, 9, 60, 10, 50, 12, 50, 14, 49, 20, 40, 20, 40, 30, 30, 30})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{-15, -10, 10, 15, -5, -5}, []int{-15, 15, -10, 10, -5, -5})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{-15, 0, 10, 16, -5}, []int{-15, 16, -5, 10, 0})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []int{-15, -10, 10, 15, -5}, []int{-15, 15, -10, 10, -5})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{30, 25, 40, 20, 41, 39, 10, 5, 21, 21}, []int{5, 41, 10, 40, 20, 39, 21, 30, 21, 25})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{-1, -3, 5, 40, 3, 2, 1, 10, 7, -3, 2, 2}, []int{-3, 40, -3, 10, -1, 7, 1, 5, 2, 3, 2, 2})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{5, 5, 10, 14, 26, -5, 30, 10}, []int{-5, 30, 5, 26, 5, 14, 10, 10})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{-10, 41, 12, -5, 10, 60, 20, 50, 11, 30, 40}, []int{-10, 60, -5, 50, 10, 41, 11, 40, 12, 30, 20})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{-10, 80, 12, 14, 70, 10, 60, 49, 9, 50, 30, 30, 6, 40, 40, 50, 30, 30}, []int{-10, 80, 6, 70, 9, 60, 10, 50, 12, 50, 14, 49, 30, 40, 30, 40, 30, 30})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 80, 30}, []int{-10, 80, 0, 80, 10, 70, 25, 60, 30, 50, 30})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{-10, 80, 12, -5, 70, 10, 60, 20, 50, 30, 40, 10, 70, 80}, []int{-10, 80, -5, 80, 10, 70, 10, 70, 12, 60, 20, 50, 30, 40})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{10, 25, 21, 15, 10, 1, 5, 30, 10, 71, 15}, []int{1, 71, 5, 30, 10, 25, 10, 21, 10, 15, 15})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{-1, 0, 22, 5, 3, 2, 1, 10, 7, 41, 2}, []int{-1, 41, 0, 22, 1, 10, 2, 7, 2, 5, 3})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{50, -10, 80, 0, 70, 60, 21, 50, 0, 50, 80}, []int{-10, 80, 0, 80, 0, 70, 21, 60, 50, 50, 50})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{-10, 22, 80, 0, 70, 30, 10, 60, 20, 50, 30, 40, -10, 80}, []int{-10, 80, -10, 80, 0, 70, 10, 60, 20, 50, 22, 40, 30, 30})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{-5, 0, 15, 31, -15, -15, -5}, []int{-15, 31, -15, 15, -5, 0, -5})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{50, -10, 71, 80, 0, 70, 10, 8, 30, 0}, []int{-10, 80, 0, 71, 0, 70, 8, 50, 10, 30})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{5, 10, 14, 21, 25, 24, 25, 30, 25}, []int{5, 30, 10, 25, 14, 25, 21, 25, 24})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{10, -5, 0, 15, -16, -15, 50, -5, -15}, []int{-16, 50, -15, 15, -15, 10, -5, 0, -5})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{-1, 0, -3, 5, 3, 2, 1, 31, 10, 7, -3, 5}, []int{-3, 31, -3, 10, -1, 7, 0, 5, 1, 5, 2, 3})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{30, 25, 61, 15, 10, 5, 21, 25, 5}, []int{5, 61, 5, 30, 10, 25, 15, 25, 21})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{25, -10, 80, 0, 70, 10, 60, 50, 30, 30, 81, 5, 60, 30, 80, 25, 60}, []int{-10, 81, 0, 80, 5, 80, 10, 70, 25, 60, 25, 60, 30, 60, 30, 50, 30})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{0, 22, 15, 80, 5}, []int{0, 80, 5, 22, 15})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{10, -16, 25, 79, 30}, []int{-16, 79, 10, 30, 25})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{9, -10, 41, 12, -5, 10, 60, 20, 50, 11, 30, 40}, []int{-10, 60, -5, 50, 9, 41, 10, 40, 11, 30, 12, 20})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{25, 22, 80, 5}, []int{5, 80, 22, 25})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{25, 20, 15, 10, 5, 10, 10, 15}, []int{5, 25, 10, 20, 10, 15, 10, 15})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{-1, 70, 30, 21, 13, 10, 5, 5, 21}, []int{-1, 70, 5, 30, 5, 21, 10, 21, 13})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{-5, 0, 13, 20, -1, -15}, []int{-15, 20, -5, 13, -1, 0})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{25, 20, 15, 10, 5, 10, 10, 15, 25}, []int{5, 25, 10, 25, 10, 20, 10, 15, 15})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{7, 8, 2, 16, 7, 4, 14, 6, 8, 6, 10, 6, 7}, []int{2, 16, 4, 14, 6, 10, 6, 8, 6, 8, 7, 7, 7})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{-10, 79, 80, 12, 70, 10, 60, 20, 50, 30, 40, -10, 79}, []int{-10, 80, -10, 79, 10, 79, 12, 70, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{14, 30, 25, 15, 10, 4, 15, 10, 30}, []int{4, 30, 10, 30, 10, 25, 14, 15, 15})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{-15, -10, 0, 10, -11, 3, -5, -10}, []int{-15, 10, -11, 3, -10, 0, -10, -5})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{-10, 80, 30, 0, 70, 10, 60, 20, 50, 29, 30, 40, 70}, []int{-10, 80, 0, 70, 10, 70, 20, 60, 29, 50, 30, 40, 30})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{50, -10, 80, 3, 0, 70, 10, 60, 21, 50, 30, 0, 21, 9, 21}, []int{-10, 80, 0, 70, 0, 60, 3, 50, 9, 50, 10, 30, 21, 21, 21})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{-10, 80, 12, 70, 60, 20, 50, 49, 51, 40}, []int{-10, 80, 12, 70, 20, 60, 40, 51, 49, 50})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{21, 60, 25, 21, 15, 10, 5, 21, 21, 25, 5}, []int{5, 60, 5, 25, 10, 25, 15, 21, 21, 21, 21})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{-1, 0, 3, 2, 8, 1, 69}, []int{-1, 69, 0, 8, 1, 3, 2})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{10, -5, 0, 15, -10, -15, 10, -15}, []int{-15, 15, -15, 10, -10, 10, -5, 0})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{50, -10, 71, 50, 0, 70, 10, 20, 24, 50, 30, 10}, []int{-10, 71, 0, 70, 10, 50, 10, 50, 20, 50, 24, 30})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{9, -10, 41, 12, -5, 10, 20, 50, 11, 30, 40}, []int{-10, 50, -5, 41, 9, 40, 10, 30, 11, 20, 12})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{-15, -10, 0, 10, 15, 15}, []int{-15, 15, -10, 15, 0, 10})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{30, 25, 21, 15, 10, 6, 21, 29, 21}, []int{6, 30, 10, 29, 15, 25, 21, 21, 21})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{11, 14, 51, 21, 25, 22, 30, 10, 30}, []int{10, 51, 11, 30, 14, 30, 21, 25, 22})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{1, -1, 0, 22, 5, 3, 1, 10, 7, 41, 2}, []int{-1, 41, 0, 22, 1, 10, 1, 7, 2, 5, 3})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{81, 0, 9, 70, 10, 60, 50, 30, 80, 30}, []int{0, 81, 9, 80, 10, 70, 30, 60, 30, 50})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{26, -10, 80, 0, 70, 10, 60, 50, 30, 30, 80, 30, 80, 0, -1}, []int{-10, 80, -1, 80, 0, 80, 0, 70, 10, 60, 26, 50, 30, 30, 30})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{-10, 80, 0, -9, 79, 10, 60, 20, 50, 30, 40, -10, 60}, []int{-10, 80, -10, 79, -9, 60, 0, 60, 10, 50, 20, 40, 30})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{50, -10, -16, 80, 0, 70, 11, 20, 80, 12}, []int{-16, 80, -10, 80, 0, 70, 11, 50, 12, 20})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{7, 8, 2, 16, 7, 4, 14, 6, 8, 6, 10, 5, 6}, []int{2, 16, 4, 14, 5, 10, 6, 8, 6, 8, 6, 7, 7})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{2, 7, 16, 14, 6, 12, 8, 10}, []int{2, 16, 6, 14, 7, 12, 8, 10})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{-10, 80, 12, 14, 70, 10, 60, 49, 9, 20, 50, 30, 30, 6, 40, 40, 80, 30, 20, -10}, []int{-10, 80, -10, 80, 6, 70, 9, 60, 10, 50, 12, 49, 14, 40, 20, 40, 20, 30, 30, 30})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []int{-1, -4, -16, 0, 10, 15, -5}, []int{-16, 15, -5, 10, -4, 0, -1})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{5, 10, 14, 21, 40, 25, 24, 25, 30, 25}, []int{5, 40, 10, 30, 14, 25, 21, 25, 24, 25})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30}, []int{-10, 80, 10, 70, 12, 60, 20, 50, 30})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{-10, 80, 12, 70, -9, 10, 60, 20, 50, 30, 40, 40, 10, 10}, []int{-10, 80, -9, 70, 10, 60, 10, 50, 10, 40, 12, 40, 20, 30})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{4, 6, 8, 10, 12, 17, 4}, []int{4, 17, 4, 12, 6, 10, 8})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{30, 25, 20, 15, 10, 5, 10, 10, 15, 10}, []int{5, 30, 10, 25, 10, 20, 10, 15, 10, 15})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{26, -10, 80, 0, 70, 10, 60, 50, 30, 30, 61, 30, 80, 0, -1}, []int{-10, 80, -1, 80, 0, 70, 0, 61, 10, 60, 26, 50, 30, 30, 30})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []int{0, 70, 30, 21, 13, 10, 5, 5, 21}, []int{0, 70, 5, 30, 5, 21, 10, 21, 13})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{2, 7, 1, 16, 24, 6, 12, 8, 10}, []int{1, 24, 2, 16, 6, 12, 7, 10, 8})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{30, 25, 21, 15, 10, 5, 21, 29, 21, 15, -16, 21, 10}, []int{-16, 30, 5, 29, 10, 25, 10, 21, 15, 21, 15, 21, 21})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{2, 4, 6, 12, 14, -4, 16, 2}, []int{-4, 16, 2, 14, 2, 12, 4, 6})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{50, -10, 71, 80, 0, 70, 10, -16, 50, 30}, []int{-16, 80, -10, 71, 0, 70, 10, 50, 30, 50})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{50, -10, 80, 0, 70, 5, 10, 60, 21, 50, 26, 30, 0, 7, -10}, []int{-10, 80, -10, 70, 0, 60, 0, 50, 5, 50, 7, 30, 10, 26, 21})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{1, 10, 5, 3, 1, 10, 7, 41, 2}, []int{1, 41, 1, 10, 2, 10, 3, 7, 5})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{4, 6, 8, 10, 8, 12, 14}, []int{4, 14, 6, 12, 8, 10, 8})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{49, 50, -10, 80, 81, 0, 70, 10, 72, 20, 50, 80, 30, 0, 10}, []int{-10, 81, 0, 80, 0, 80, 10, 72, 10, 70, 20, 50, 30, 50, 49})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{50, -10, 71, 80, 0, 70, 10, -16, 8, 50, 30}, []int{-16, 80, -10, 71, 0, 70, 8, 50, 10, 50, 30})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{0, 0, -3, 5, 3, 2, 1, 10, 7}, []int{-3, 10, 0, 7, 0, 5, 1, 3, 2})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{7, 2, 7, 4, 21, 12, 8, 10, 6, 10}, []int{2, 21, 4, 12, 6, 10, 7, 10, 7, 8})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{69, 50, -10, 80, 0, 70, 60, 40, 71, 20, 50, 30, 10}, []int{-10, 80, 0, 71, 10, 70, 20, 69, 30, 60, 40, 50, 50})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{25, 20, 30, 10, 5, 10, 10, 15, 25}, []int{5, 30, 10, 25, 10, 25, 10, 20, 15})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{30, 25, 21, 15, 10, 5, 10, 21, 21}, []int{5, 30, 10, 25, 10, 21, 15, 21, 21})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{50, 22, -10, 80, 0, 70, 10, 22, 60, 21, 50, 30, 21, -1, 0, 10}, []int{-10, 80, -1, 70, 0, 60, 0, 50, 10, 50, 10, 30, 21, 22, 21, 22})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{-1, 4, 0, -3, 5, 3, 2, 8, 1, 7, 3}, []int{-3, 8, -1, 7, 0, 5, 1, 4, 2, 3, 3})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{50, -10, 80, 0, 70, 80, 10, 60, 21, 50, 30, 0, 50, 80}, []int{-10, 80, 0, 80, 0, 80, 10, 70, 21, 60, 30, 50, 50, 50})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{69, 3, 50, -10, 80, 0, 70, 10, 60, 20, 50, -11, 30, 70}, []int{-11, 80, -10, 70, 0, 70, 3, 69, 10, 60, 20, 50, 30, 50})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{69, 50, 80, 0, 70, 60, 40, 71, 20, 50, 30, 10}, []int{0, 80, 10, 71, 20, 70, 30, 69, 40, 60, 50, 50})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{-10, 80, 12, 70, 10, 60, 20, 50, 30, 40, -10}, []int{-10, 80, -10, 70, 10, 60, 12, 50, 20, 40, 30})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{49, -10, 80, 81, 0, 10, 60, 20, 50, 30, 0, 60}, []int{-10, 81, 0, 80, 0, 60, 10, 60, 20, 50, 30, 49})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{7, 2, 7, 71, 30, 4, 14, 6, 10, 29, 6, 7, 30, 71}, []int{2, 71, 4, 71, 6, 30, 6, 30, 7, 29, 7, 14, 7, 10})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{-1, -4, -16, 0, 10, 15}, []int{-16, 15, -4, 10, -1, 0})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{50, -10, 80, 0, 70, 10, 21, 50, 30, 21, 21, 71, -1, 0, 30, 30}, []int{-10, 80, -1, 71, 0, 70, 0, 50, 10, 50, 21, 30, 21, 30, 21, 30})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{22, 25, 21, 15, 10, 4}, []int{4, 25, 10, 22, 15, 21})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{30, 25, 21, 69, 15, 51, 5, 30, 30}, []int{5, 69, 15, 51, 21, 30, 25, 30, 30})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{50, -10, 80, 0, 70, 60, 21, 50, 0, 50, 22, 80}, []int{-10, 80, 0, 80, 0, 70, 21, 60, 22, 50, 50, 50})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{8, -10, 41, 12, -5, 10, 60, 20, 50, 11, 30, 41, 40}, []int{-10, 60, -5, 50, 8, 41, 10, 41, 11, 40, 12, 30, 20})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{30, 25, 21, 15, 10, 5, 21, 21, 21}, []int{5, 30, 10, 25, 15, 21, 21, 21, 21})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{30, 25, 15, 10, 5}, []int{5, 30, 10, 25, 15})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{25, 21, -2, 15, 51, 5, 21}, []int{-2, 51, 5, 25, 15, 21, 21})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{-10, 80, -1, -1, 10, 51, 20, 30, 40, 80}, []int{-10, 80, -1, 80, -1, 51, 10, 40, 20, 30})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10, -10, 70}, []int{-10, 80, -10, 70, -10, 70, 0, 60, 10, 50, 20, 40, 30})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{25, 21, 15, 10, 5, 60, 21, 21, 5}, []int{5, 60, 5, 25, 10, 21, 15, 21, 21})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{-9, 1, -10, 80, 0, 70, 10, 60, 20, 30, 40, 60, 30}, []int{-10, 80, -9, 70, 0, 60, 1, 60, 10, 40, 20, 30, 30})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{30, 25, 30, 21, 15, 10, 4}, []int{4, 30, 10, 30, 15, 25, 21})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{4, 6, 8, 10, 12, 17, 4, 8}, []int{4, 17, 4, 12, 6, 10, 8, 8})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{2, 4, 6, 8, 10, 16, 4, 12}, []int{2, 16, 4, 12, 4, 10, 6, 8})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{-1, 0, -3, 2, 10, 3, 6, 2, 1, 10, 7, 1}, []int{-3, 10, -1, 10, 0, 7, 1, 6, 1, 3, 2, 2})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{30, 25, 30, 25, 21, 15, 15, 10, 4}, []int{4, 30, 10, 30, 15, 25, 15, 25, 21})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{0, 0, -3, 5, 3, 3, -1, 1, 10, 7}, []int{-3, 10, -1, 7, 0, 5, 0, 3, 1, 3})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{7, 3, 16, 14, 12, 8, 10, 8}, []int{3, 16, 7, 14, 8, 12, 8, 10})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []int{7, 1, -5, 14, 6, 13, 12, 8, 13, 8}, []int{-5, 14, 1, 13, 6, 13, 7, 12, 8, 8})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{50, -10, 80, 81, 0, 70, 10, 61, 21, 50, 30, 21, 21, -1, 0}, []int{-10, 81, -1, 80, 0, 70, 0, 61, 10, 50, 21, 50, 21, 30, 21})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{5, 10, 14, 21, 25, -11, 30, 30, 10, 10, 10, 10}, []int{-11, 30, 5, 30, 10, 25, 10, 21, 10, 14, 10, 10})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{16, -10, 80, 70, -4, 10, 60, 50, 30, 50}, []int{-10, 80, -4, 70, 10, 60, 16, 50, 30, 50})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []int{16, -10, 80, -4, 10, 60, 50, 1, 30, 50}, []int{-10, 80, -4, 60, 1, 50, 10, 50, 16, 30})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{50, -10, 71, 50, 0, 0, 70, 10, 20, 24, 50, 30, 10, 50}, []int{-10, 71, 0, 70, 0, 50, 10, 50, 10, 50, 20, 50, 24, 30})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{-15, -10, 0, 60, 15, 15}, []int{-15, 60, -10, 15, 0, 15})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{5, 5, 10, 14, 26, 24, -5, 30, 10}, []int{-5, 30, 5, 26, 5, 24, 10, 14, 10})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{30, 25, 40, 25, 20, 15, 10, 5, 21, 20, 25}, []int{5, 40, 10, 30, 15, 25, 20, 25, 20, 25, 21})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{-10, 80, 0, 81, 40, 70, -9, 10, 59, 20, 40, 50, 30, 40, -10, 10}, []int{-10, 81, -10, 80, -9, 70, 0, 59, 10, 50, 10, 40, 20, 40, 30, 40})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{-1, -3, 12, 2, 1, 10, 7, -2, -3}, []int{-3, 12, -3, 10, -2, 7, -1, 2, 1})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{-1, 0, -3, 5, 3, 2, 1, 10, 7, -3, 10}, []int{-3, 10, -3, 10, -1, 7, 0, 5, 1, 3, 2})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{7, 2, 16, 7, 4, 14, 6, 8, 10, -2}, []int{-2, 16, 2, 14, 4, 10, 6, 8, 7, 7})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{7, 14, 9, 12, 8, 10}, []int{7, 14, 8, 12, 9, 10})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{10, -5, 0, 15, -16, -10, -15, -15, -5, -5}, []int{-16, 15, -15, 10, -15, 0, -10, -5, -5, -5})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{-10, 26, 0, 10, 20, 40, 50, 60, 70, 80, 10}, []int{-10, 80, 0, 70, 10, 60, 10, 50, 20, 40, 26})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{-1, 70, 30, 21, 13, 10, 5, 5, 21, 5}, []int{-1, 70, 5, 30, 5, 21, 5, 21, 10, 13})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{9, 25, 21, 15, 10, 1, 30, 15}, []int{1, 30, 9, 25, 10, 21, 15, 15})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{30, 25, 40, 20, 15, 10, 5, 21, 59, 21, 59, 25, 21}, []int{5, 59, 10, 59, 15, 40, 20, 30, 21, 25, 21, 25, 21})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{7, 2, 7, 10, 14, 10, 6}, []int{2, 14, 6, 10, 7, 10, 7})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{30, 25, 40, 6, 20, 15, 10, 5, 21}, []int{5, 40, 6, 30, 10, 25, 15, 21, 20})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{-1, 0, -3, 5, 3, 2, 1, 11, 2, 7}, []int{-3, 11, -1, 7, 0, 5, 1, 3, 2, 2})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{-1, 6, -3, 5, 3, 2, 1, 81, 10, 7, -3, -3}, []int{-3, 81, -3, 10, -3, 7, -1, 6, 1, 5, 2, 3})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{-1, -3, 5, 3, 2, 1, 10, 7, 1}, []int{-3, 10, -1, 7, 1, 5, 1, 3, 2})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 71, 11, 41, -10, 80}, []int{-10, 80, -10, 80, 0, 71, 10, 70, 11, 60, 20, 50, 30, 41})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 10}, []int{-10, 80, 0, 70, 10, 60, 10, 50, 20, 50, 30})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{-1, 0, -3, 5, 3, 2, 1, 10, 7, 1, 0}, []int{-3, 10, -1, 7, 0, 5, 0, 3, 1, 2, 1})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{9, 80, 12, 70, 10, 60, 20, 50, 40, 9, 40, 10}, []int{9, 80, 9, 70, 10, 60, 10, 50, 12, 40, 20, 40})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{20, 21, 60, 9, 25, 21, 15, 5, 21, 25, 60, 60}, []int{5, 60, 9, 60, 15, 60, 20, 25, 21, 25, 21, 21})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{30, 25, 21, 15, 10, 5, 21, 29, 21, 15, 21, 5}, []int{5, 30, 5, 29, 10, 25, 15, 21, 15, 21, 21, 21})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{30, 25, 21, 15, 59, 10, 5, 21, 29, 21, 15, -16, 21, 10}, []int{-16, 59, 5, 30, 10, 29, 10, 25, 15, 21, 15, 21, 21, 21})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{60, 80, 11, 70, 10, 60, 50, 30, 40, 10, 60}, []int{10, 80, 10, 70, 11, 60, 30, 60, 40, 60, 50})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{10, -16, 25, 79, 26, 30, 25}, []int{-16, 79, 10, 30, 25, 26, 25})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{20, 80, 10, 60, 50, 30, 80, 30, 30, 30}, []int{10, 80, 20, 80, 30, 60, 30, 50, 30, 30})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{50, -10, 51, 80, 70, 60, 61, 20, 50, 30, 0, 21}, []int{-10, 80, 0, 70, 20, 61, 21, 60, 30, 51, 50, 50})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{69, 70, 80, 0, 25, 4, 20, 50, 30, 10}, []int{0, 80, 4, 70, 10, 69, 20, 50, 25, 30})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{6, 49, 6}, []int{6, 49, 6})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{50, -10, 80, 1, 0, 70, 10, 60, 21, 50, 30, 0, 8, 21}, []int{-10, 80, 0, 70, 0, 60, 1, 50, 8, 50, 10, 30, 21, 21})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{50, 80, 9, 60, 20, 50, 30, 30}, []int{9, 80, 20, 60, 30, 50, 30, 50})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []int{-1, 0, -3, 5, 3, 2, 1, 70, 10, 7, -3, 10}, []int{-3, 70, -3, 10, -1, 10, 0, 7, 1, 5, 2, 3})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{5, 10, 14, 21, 25, 31, 6, 10}, []int{5, 31, 6, 25, 10, 21, 10, 14})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []int{6, 7, 2, 16, 7, 4, 14, 6, 12, 8, 10, 6}, []int{2, 16, 4, 14, 6, 12, 6, 10, 6, 8, 7, 7})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{50, -10, 80, 0, 70, 10, 60, 20, 50, 30, 20}, []int{-10, 80, 0, 70, 10, 60, 20, 50, 20, 50, 30})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{50, -10, 80, 0, 70, 22, 10, 60, 21, 50, 30, 0, 21, 50, 10}, []int{-10, 80, 0, 70, 0, 60, 10, 50, 10, 50, 21, 50, 21, 30, 22})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{10, 20, 25, 79, -3}, []int{-3, 79, 10, 25, 20})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{20, 21, 60, 9, 25, 61, 21, 15, 5, 21, 21, 25, 60, 21}, []int{5, 61, 9, 60, 15, 60, 20, 25, 21, 25, 21, 21, 21, 21})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{-10, 80, 0, -9, 70, 10, 60, 20, 41, 30, 40}, []int{-10, 80, -9, 70, 0, 60, 10, 41, 20, 40, 30})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{1, -10, 80, 0, 70, 10, 26, 20, 30, 40, 60, 30, 1, 30, 80}, []int{-10, 80, 0, 80, 1, 70, 1, 60, 10, 40, 20, 30, 26, 30, 30})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{80, 12, 70, 10, 60, 9, 20, 50, 30, 30, 40, 41, 40, 40}, []int{9, 80, 10, 70, 12, 60, 20, 50, 30, 41, 30, 40, 40, 40})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{6, 8, 10, 12, 17}, []int{6, 17, 8, 12, 10})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []int{5, 20, 25, 30}, []int{5, 30, 20, 25})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{10, 14, 21, 25, 30, 10, 14}, []int{10, 30, 10, 25, 14, 21, 14})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{-10, 80, 0, 70, 10, 60, 20, 50, 30, 40, -10, -10, 70, 40}, []int{-10, 80, -10, 70, -10, 70, 0, 60, 10, 50, 20, 40, 30, 40})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5}, []int{5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{0, 0, 0, 0, 0, 1, 1, 1, 1, 1}, []int{0, 1, 0, 1, 0, 1, 0, 1, 0, 1})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 4}, []int{4, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5, 5})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{1, 2, 3, 4, 5, 6, 7, 1, 2, 3, 4, 5, 6, 7}, []int{1, 7, 1, 7, 2, 6, 2, 6, 3, 5, 3, 5, 4, 4})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{7, 6, 5, 4, 3, 2, 1, 7, 6, 5, 4, 3, 2, 1}, []int{1, 7, 1, 7, 2, 6, 2, 6, 3, 5, 3, 5, 4, 4})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, []int{2, 2, 2, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{1, 2}, []int{1, 2})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{10000000000, 0, -10000000000}, []int{-10000000000, 10000000000, 0})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{-1, 0, -3, 3, 2, 1, 7, 3}, []int{-3, 7, -1, 3, 0, 3, 1, 2})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{-5, 0, 15, -10, -15}, []int{-15, 15, -10, 0, -5})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{5, 10, 14, 20, 25, -10}, []int{-10, 25, 5, 20, 10, 14})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{-5, 0, 15, -1, -15}, []int{-15, 15, -5, 0, -1})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []int{2, 16, 4, 15, 14, 6, 12, 8, 20, 10, 6}, []int{2, 20, 4, 16, 6, 15, 6, 14, 8, 12, 10})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []int{-15, -10, 0, 10, 15, -5, 10}, []int{-15, 15, -10, 10, -5, 10, 0})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{10, 0, 15, -10, -15}, []int{-15, 15, -10, 10, 0})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{30, 25, 20, 15, 10, 7, 5, 7}, []int{5, 30, 7, 25, 7, 20, 10, 15})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{10, 0, 15, -10, 1, -15}, []int{-15, 15, -10, 10, 0, 1})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{5, 2, 1, 4, 7, 6, 5, 8, 4}, []int{1, 8, 2, 7, 4, 6, 4, 5, 5})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{-5, 0, 15, -1, -15, -6, -5}, []int{-15, 15, -6, 0, -5, -1, -5})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{3, 10, 1, 4, 7, 6, 5, 4}, []int{1, 10, 3, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{-1, 0, -3, 3, 2, 1, 10, 7}, []int{-3, 10, -1, 7, 0, 3, 1, 2})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{-1, 0, -3, 3, 2, 1, 10, 7, 7}, []int{-3, 10, -1, 7, 0, 7, 1, 3, 2})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{-1, 0, -3, 2, 1, 10, 7, 7}, []int{-3, 10, -1, 7, 0, 7, 1, 2})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{-5, 0, 15, -1, -15, -6, -5, -15, -2, -5}, []int{-15, 15, -15, 0, -6, -1, -5, -2, -5, -5})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{-10, 80, 0, 70, 60, 20, 50, 30, 40}, []int{-10, 80, 0, 70, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{-5, 15, -1, -15, -6, -5}, []int{-15, 15, -6, -1, -5, -5})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{3, 2, 1, 4, 7, 6, 5, 3}, []int{1, 7, 2, 6, 3, 5, 3, 4})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{-5, 0, 10, 15, -1, -15}, []int{-15, 15, -5, 10, -1, 0})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{3, 10, 1, 4, 7, -1, 6, 5, 4}, []int{-1, 10, 1, 7, 3, 6, 4, 5, 4})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{16, 4, 14, 6, 12, 8, 10, 6}, []int{4, 16, 6, 14, 6, 12, 8, 10})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{-9, 80, 0, 70, 60, 20, 50, 30, 40}, []int{-9, 80, 0, 70, 20, 60, 30, 50, 40})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{-1, 0, -3, 3, 2, 1, 7, 7}, []int{-3, 7, -1, 7, 0, 3, 1, 2})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{-10, 0, 10, 20, 30, 40, 50, 70, 80}, []int{-10, 80, 0, 70, 10, 50, 20, 40, 30})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{-1, 3, 0, -3, 3, 2, 1, 7, 3, 1}, []int{-3, 7, -1, 3, 0, 3, 1, 3, 1, 2})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{-5, 0, 15, -1, -15, -1}, []int{-15, 15, -5, 0, -1, -1})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{10, 0, 15, -10, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 0, -10})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{5, 14, 80, 20, 25, -10, 25}, []int{-10, 80, 5, 25, 14, 25, 20})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{30, 25, 20, 15, 10, 6}, []int{6, 30, 10, 25, 15, 20})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{4, 6, 8, 10, 12, 14, 3, 16}, []int{3, 16, 4, 14, 6, 12, 8, 10})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{10, 0, 50, -10, -15, -15, -15}, []int{-15, 50, -15, 10, -15, 0, -10})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{-15, -10, 0, 10, 15, 10}, []int{-15, 15, -10, 10, 0, 10})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{-1, 3, 0, -3, 3, 2, 2, 1, 7, 3, 1}, []int{-3, 7, -1, 3, 0, 3, 1, 3, 1, 2, 2})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{-1, 3, 0, -3, 2, 1, 7, 3, 1, 0, -3}, []int{-3, 7, -3, 3, -1, 3, 0, 2, 0, 1, 1})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{-1, 0, -2, -3, 3, 2, 1, 7, 3}, []int{-3, 7, -2, 3, -1, 3, 0, 2, 1})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{-1, 20, 0, -3, 3, 2, 1, 10, 7, 7, 2}, []int{-3, 20, -1, 10, 0, 7, 1, 7, 2, 3, 2})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{4, 6, 9, 10, 12, 14, 3, 16, 4, 16}, []int{3, 16, 4, 16, 4, 14, 6, 12, 9, 10})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{-1, 0, -3, 3, 2, 10, 7}, []int{-3, 10, -1, 7, 0, 3, 2})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []int{-15, -10, 0, 10, 15, -5, 70}, []int{-15, 70, -10, 15, -5, 10, 0})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{0, -3, 3, 2, 10, 7}, []int{-3, 10, 0, 7, 2, 3})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{-9, 80, 0, 9, 70, 8, 20, 50, 30, 40}, []int{-9, 80, 0, 70, 8, 50, 9, 40, 20, 30})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{0, -3, 3, 1, 10, 7}, []int{-3, 10, 0, 7, 1, 3})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{-1, 0, -3, 3, 2, 1, 20, 3, 1}, []int{-3, 20, -1, 3, 0, 3, 1, 2, 1})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{-5, 15, -1, -15, 15, -5}, []int{-15, 15, -5, 15, -5, -1})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{2, 4, 6, 8, 10, 12, 14, 16, 8}, []int{2, 16, 4, 14, 6, 12, 8, 10, 8})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{12, 81, 5, 14, 80, 20, 25, -10}, []int{-10, 81, 5, 80, 12, 25, 14, 20})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{-1, 0, -3, 3, 2, 1, 7, 80}, []int{-3, 80, -1, 7, 0, 3, 1, 2})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{-15, -10, 0, 0, 10, 15, 10}, []int{-15, 15, -10, 10, 0, 10, 0})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{2, 16, 4, 14, 12, 8, 10}, []int{2, 16, 4, 14, 8, 12, 10})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{2, 4, 6, 8, 10, 12, 14, 16, 8, 8}, []int{2, 16, 4, 14, 6, 12, 8, 10, 8, 8})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{-10, 0, 10, 20, 30, 40, 50, 70, 80, 80}, []int{-10, 80, 0, 80, 10, 70, 20, 50, 30, 40})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{-5, 0, 15, -1, -15, -6, -5, -15, -2, -5, 0}, []int{-15, 15, -15, 0, -6, 0, -5, -1, -5, -2, -5})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{-10, 80, 0, 70, 10, 60, 20, 30, 40}, []int{-10, 80, 0, 70, 10, 60, 20, 40, 30})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{3, -5, 1, 4, 7, 6, 5, 4}, []int{-5, 7, 1, 6, 3, 5, 4, 4})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{-10, 80, 0, 70, 60, 20, 50, 30, 30, 40}, []int{-10, 80, 0, 70, 20, 60, 30, 50, 30, 40})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{25, 20, 15, 10}, []int{10, 25, 15, 20})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{-1, 0, -3, 3, -10, 2, 1, 20, 3, 1}, []int{-10, 20, -3, 3, -1, 3, 0, 2, 1, 1})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{9, -5, 0, 15, -10, -5, -5}, []int{-10, 15, -5, 9, -5, 0, -5})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []int{10, 50, 0, 15, -10, -15, -15, -15}, []int{-15, 50, -15, 15, -15, 10, -10, 0})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{-5, 0, 15, 16, -1, -14, -1, 0}, []int{-14, 16, -5, 15, -1, 0, -1, 0})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{-1, 0, -3, 3, 2, 1, 10, 7, 7, 7}, []int{-3, 10, -1, 7, 0, 7, 1, 7, 2, 3})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{0, 10, 0, 15, -10, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 0, -10, 0})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{-10, 10, 20, 30, 40, 50, 70, 80, 80}, []int{-10, 80, 10, 80, 20, 70, 30, 50, 40})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{25, 20, 15, 10, 6}, []int{6, 25, 10, 20, 15})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{3, 2, 1, 4, 7, 5, 3}, []int{1, 7, 2, 5, 3, 4, 3})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{-5, 0, 15, -1, -15, -6, -5, -15, -2, -5, -3, 0}, []int{-15, 15, -15, 0, -6, 0, -5, -1, -5, -2, -5, -3})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{30, 25, 20, 15, 9, 5}, []int{5, 30, 9, 25, 15, 20})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{-1, 3, 0, -3, 3, 10, 2, 1, 7, 3}, []int{-3, 10, -1, 7, 0, 3, 1, 3, 2, 3})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{16, 14, 6, 12, 8, 10, 6}, []int{6, 16, 6, 14, 8, 12, 10})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{2, 4, 6, 8, 10, 12, 14, 16, 8, 6}, []int{2, 16, 4, 14, 6, 12, 6, 10, 8, 8})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{10, 0, -3, 4, 2, 1, 20, 3, 1, 3}, []int{-3, 20, 0, 10, 1, 4, 1, 3, 2, 3})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{-1, 0, -3, 3, 2, 1, 10, 7, 1}, []int{-3, 10, -1, 7, 0, 3, 1, 2, 1})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{9, -5, 1, 15, -10, -5, -5}, []int{-10, 15, -5, 9, -5, 1, -5})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{-5, 0, 15, -15, -1}, []int{-15, 15, -5, 0, -1})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{-10, 80, 0, 70, 60, 50, 30, 40}, []int{-10, 80, 0, 70, 30, 60, 40, 50})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{-1, 0, -3, 3, 2, 1, 20, 3}, []int{-3, 20, -1, 3, 0, 3, 1, 2})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{9, -5, 50, 2, 15, -10, -5, -5}, []int{-10, 50, -5, 15, -5, 9, -5, 2})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{-5, 0, 15, -6, -1, -15, -6, -5, -15, -2, -5, -15, -15}, []int{-15, 15, -15, 0, -15, -1, -15, -2, -6, -5, -6, -5, -5})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{10, 50, 0, 15, -10, -15, -15, -15, -15}, []int{-15, 50, -15, 15, -15, 10, -15, 0, -10})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{-5, 15, -1, -15, -6}, []int{-15, 15, -6, -1, -5})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{-10, 80, 0, 40, 0, 70, 60, 50, 30, 40}, []int{-10, 80, 0, 70, 0, 60, 30, 50, 40, 40})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{10, -5, -10, 15, -10, -15}, []int{-15, 15, -10, 10, -10, -5})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{-5, 0, 15, 20, -15, -6, -5, -15, -2, -5, -3, 0}, []int{-15, 20, -15, 15, -6, 0, -5, 0, -5, -2, -5, -3})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{-1, 0, -3, 3, 2, 1, 7, 7, -1, -1, -1}, []int{-3, 7, -1, 7, -1, 3, -1, 2, -1, 1, 0})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{2, 4, 6, 8, 8, 10, 12, 14, 16, 8}, []int{2, 16, 4, 14, 6, 12, 8, 10, 8, 8})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{2, 4, 6, 8, 10, 12, 14, 16, 8, 8, 16}, []int{2, 16, 4, 16, 6, 14, 8, 12, 8, 10, 8})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{4, 6, 8, 10, 12, 14, 16, 8, 8, 16, 16}, []int{4, 16, 6, 16, 8, 16, 8, 14, 8, 12, 10})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{3, 10, 1, 4, 7, 6, 5, 4, 3}, []int{1, 10, 3, 7, 3, 6, 4, 5, 4})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []int{12, 81, 14, 80, 20, 25, -10, 14}, []int{-10, 81, 12, 80, 14, 25, 14, 20})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []int{10, 50, 0, 15, -10, -15, -15, -15, -15, 50}, []int{-15, 50, -15, 50, -15, 15, -15, 10, -10, 0})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{-9, 80, 0, 9, 70, 8, 20, 50, 30, 40, 30}, []int{-9, 80, 0, 70, 8, 50, 9, 40, 20, 30, 30})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{-5, 0, 15, 20, -15, -6, -1, -5, -15, -2, -5, -3, 0}, []int{-15, 20, -15, 15, -6, 0, -5, 0, -5, -1, -5, -2, -3})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{-1, 0, -3, 3, 2, 1, 10, 7, 8, 7, 7}, []int{-3, 10, -1, 8, 0, 7, 1, 7, 2, 7, 3})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{30, 25, 15, 9, 5}, []int{5, 30, 9, 25, 15})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{3, 10, -5, 4, 7, 6, 5, 4}, []int{-5, 10, 3, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{0, -6, 2, 10, 7}, []int{-6, 10, 0, 7, 2})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{-15, -10, 0, 8, 15, -5, 10, 15}, []int{-15, 15, -10, 15, -5, 10, 0, 8})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{3, 1, 4, 7, 6, 5, 4}, []int{1, 7, 3, 6, 4, 5, 4})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{-1, 0, -4, 3, 2, 10, 7, -3}, []int{-4, 10, -3, 7, -1, 3, 0, 2})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{0, -3, 3, -6, 10, 7, -3}, []int{-6, 10, -3, 7, -3, 3, 0})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{4, 5, 9, 10, 12, 14, 3, 16, 4, 16}, []int{3, 16, 4, 16, 4, 14, 5, 12, 9, 10})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{30, 25, 20, 14, 10, 7, 5, 7}, []int{5, 30, 7, 25, 7, 20, 10, 14})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{-5, -10, 0, 10, 15, -1, -15, 10}, []int{-15, 15, -10, 10, -5, 10, -1, 0})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{9, -5, 0, 15, -10, -5, -5, 9}, []int{-10, 15, -5, 9, -5, 9, -5, 0})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{2, 16, 4, 14, 8, 10}, []int{2, 16, 4, 14, 8, 10})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{3, 10, -5, 4, 7, 6, 5, 5, 4}, []int{-5, 10, 3, 7, 4, 6, 4, 5, 5})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{-1, 0, -3, 5, 3, 2, 1, 10, 6, 7}, []int{-3, 10, -1, 7, 0, 6, 1, 5, 2, 3})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{-1, 0, -3, 3, 2, 1, 20, 8, 80, 80}, []int{-3, 80, -1, 80, 0, 20, 1, 8, 2, 3})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{16, 4, -15, 14, 12, 8, 10}, []int{-15, 16, 4, 14, 8, 12, 10})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []int{2, 4, 6, 8, 10, 12, 14, 16, 8, 8, 14}, []int{2, 16, 4, 14, 6, 14, 8, 12, 8, 10, 8})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{2, 16, 4, 14, 12, 8, 10, 14}, []int{2, 16, 4, 14, 8, 14, 10, 12})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{12, 82, 5, 14, 80, 20, 25, -10}, []int{-10, 82, 5, 80, 12, 25, 14, 20})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{16, 4, 25, 20, 6, 12, 8, 10, 6}, []int{4, 25, 6, 20, 6, 16, 8, 12, 10})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{-1, 0, -3, 3, 2, 4, 1, 7, 3}, []int{-3, 7, -1, 4, 0, 3, 1, 3, 2})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{0, 3, 1, 10, 7}, []int{0, 10, 1, 7, 3})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{-5, 0, 15, 20, 14, -6, -1, -5, -15, -2, -5, -3, 0}, []int{-15, 20, -6, 15, -5, 14, -5, 0, -5, 0, -3, -1, -2})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{10, 0, -3, 4, 5, 1, 20, 3, 1}, []int{-3, 20, 0, 10, 1, 5, 1, 4, 3})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{-11, 10, 20, 30, 39, 50, 70, 80, 80, 80}, []int{-11, 80, 10, 80, 20, 80, 30, 70, 39, 50})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{30, 25, 20, 15, 10, 7, 5, 7, 30}, []int{5, 30, 7, 30, 7, 25, 10, 20, 15})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{-5, 3, 10, 1, 4, 7, 6, 5, 4, 3}, []int{-5, 10, 1, 7, 3, 6, 3, 5, 4, 4})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{-1, 0, -3, 2, 1, 7, 7, -2, -1, -1}, []int{-3, 7, -2, 7, -1, 2, -1, 1, -1, 0})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{-1, 0, -3, 3, 2, 1, 7, 80, -1, 0, -1}, []int{-3, 80, -1, 7, -1, 3, -1, 2, 0, 1, 0})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{12, 0, 14, 80, 20, -10, 25, -10, 14}, []int{-10, 80, -10, 25, 0, 20, 12, 14, 14})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{50, 15, -1, -15, -6, -1}, []int{-15, 50, -6, 15, -1, -1})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{9, -5, 1, 15, -10, -5, -5, 9, 1}, []int{-10, 15, -5, 9, -5, 9, -5, 1, 1})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{-1, 1, 3, 0, -3, 3, 2, 2, 1, 7, 3, 1, 0, 3, 0}, []int{-3, 7, -1, 3, 0, 3, 0, 3, 0, 3, 1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{9, -5, 50, 2, 15, -10, -5, -5, -5, 9}, []int{-10, 50, -5, 15, -5, 9, -5, 9, -5, 2})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{-5, 0, 15, -1, -15, -6, -5, -15, -2, -2, 0}, []int{-15, 15, -15, 0, -6, 0, -5, -1, -5, -2, -2})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{25, 20, 15, 10, 4}, []int{4, 25, 10, 20, 15})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{0, -3, 40, 3, 20, -6, 10, 7, -3}, []int{-6, 40, -3, 20, -3, 10, 0, 7, 3})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{5, 10, 14, 20, 25}, []int{5, 25, 10, 20, 14})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{10, 0, 15, -10, -15, -10}, []int{-15, 15, -10, 10, -10, 0})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{-1, 0, -3, 3, 2, 1, 7}, []int{-3, 7, -1, 3, 0, 2, 1})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{-10, 0, 0, 10, 15, 80, 10}, []int{-10, 80, 0, 15, 0, 10, 10})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{-5, -10, 0, 10, 15, -1, 10}, []int{-10, 15, -5, 10, -1, 10, 0})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{5, 10, 15, 82, 25, 30}, []int{5, 82, 10, 30, 15, 25})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{9, -5, 1, 15, -10, -5, -5, 9, 1, -10}, []int{-10, 15, -10, 9, -5, 9, -5, 1, -5, 1})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{9, -5, 50, 2, -10, -5, 50, -5, -5, 9}, []int{-10, 50, -5, 50, -5, 9, -5, 9, -5, 2})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []int{10, -5, 1, 15, -10, -5, -5}, []int{-10, 15, -5, 10, -5, 1, -5})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{-1, 0, -14, 3, 2, 1, 7, 7, -1, -1, -1}, []int{-14, 7, -1, 7, -1, 3, -1, 2, -1, 1, 0})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{10, 0, -2, 4, 2, 1, 20, 3, 1, 3}, []int{-2, 20, 0, 10, 1, 4, 1, 3, 2, 3})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{-1, 0, 0, -3, 3, 2, 4, 1, 7, 3, 20}, []int{-3, 20, -1, 7, 0, 4, 0, 3, 1, 3, 2})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []int{2, 4, 6, 8, 10, 12, 14, 16, 8, 8, 1, 14}, []int{1, 16, 2, 14, 4, 14, 6, 12, 8, 10, 8, 8})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{2, 16, 4, 14, 12, 8, 14, 10, 14}, []int{2, 16, 4, 14, 8, 14, 10, 14, 12})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{10, 0, -15, 50, -10, -15, -15, -15, -15}, []int{-15, 50, -15, 10, -15, 0, -15, -10, -15})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{10, -5, 1, 15, -10, -5, -5, -5, 10}, []int{-10, 15, -5, 10, -5, 10, -5, 1, -5})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{3, 2, 1, 4, 7, 6, 2, 5}, []int{1, 7, 2, 6, 2, 5, 3, 4})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{10, 50, 0, 15, -10, -15, -2, -15, -15, -15}, []int{-15, 50, -15, 15, -15, 10, -15, 0, -10, -2})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{-10, -1, 80, 0, 70, 10, 60, 20, 50, 30, 40}, []int{-10, 80, -1, 70, 0, 60, 10, 50, 20, 40, 30})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{2, 16, 4, 50, 14, 40, 12, 8, 10, 9, 4}, []int{2, 50, 4, 40, 4, 16, 8, 14, 9, 12, 10})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{4, 5, 10, 10, 12, 14, 3, 16, 4, 16}, []int{3, 16, 4, 16, 4, 14, 5, 12, 10, 10})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{-1, 0, -3, 3, 60, 2, 1, 20, 1}, []int{-3, 60, -1, 20, 0, 3, 1, 2, 1})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{12, 82, 5, 14, 80, 20, 25, -10, 82}, []int{-10, 82, 5, 82, 12, 80, 14, 25, 20})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{2, 4, 6, 8, 10, 12, 14, 25, 8, 8, 16}, []int{2, 25, 4, 16, 6, 14, 8, 12, 8, 10, 8})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{-5, 0, 15, -1, -15, -6, -5, -15, -2, -5, 15, -6}, []int{-15, 15, -15, 15, -6, 0, -6, -1, -5, -2, -5, -5})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{-1, 20, -3, 3, 2, 1, 10, 7, 7, 2}, []int{-3, 20, -1, 10, 1, 7, 2, 7, 2, 3})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{-10, 0, 10, -3, 30, 40, 50, 70, 80, 80}, []int{-10, 80, -3, 80, 0, 70, 10, 50, 30, 40})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{30, 7, 50, 0, 15, -10, -15, -2, -15, -15}, []int{-15, 50, -15, 30, -15, 15, -10, 7, -2, 0})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{12, 81, 5, 14, 80, 20, 25, -10, 12}, []int{-10, 81, 5, 80, 12, 25, 12, 20, 14})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{-15, -10, 0, 10, 15, -5, 70, 15}, []int{-15, 70, -10, 15, -5, 15, 0, 10})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{-1, 6, -3, 2, 1, 10, 7, 7}, []int{-3, 10, -1, 7, 1, 7, 2, 6})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{-15, 0, 10, 0, 15, -10, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 0, -15, 0, -10})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{-10, 80, 0, 70, 59, 60, 20, 50, 30, 40}, []int{-10, 80, 0, 70, 20, 60, 30, 59, 40, 50})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{-5, 14, -10, 0, 10, 15, -1, 10}, []int{-10, 15, -5, 14, -1, 10, 0, 10})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{3, 10, 1, 4, 7, -1, 6, 5, -3}, []int{-3, 10, -1, 7, 1, 6, 3, 5, 4})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{-15, 0, 10, 0, 15, -10, -15, -1, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 0, -15, 0, -15, -1, -10})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{9, -5, 1, 15, -10, -10, -5, 8, -5, 9, 1, -10}, []int{-10, 15, -10, 9, -10, 9, -5, 8, -5, 1, -5, 1})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{12, 81, 82, 5, 14, 80, 20, 25, 82}, []int{5, 82, 12, 82, 14, 81, 20, 80, 25})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{10, 0, 15, 4, 82, -10}, []int{-10, 82, 0, 15, 4, 10})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{5, 10, 14, 20, 25, -10, 14}, []int{-10, 25, 5, 20, 10, 14, 14})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{2, 16, 4, 14, 12, 8, 14, 16}, []int{2, 16, 4, 16, 8, 14, 12, 14})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{-1, 0, -3, 3, 2, 1, 7, 7, 7}, []int{-3, 7, -1, 7, 0, 7, 1, 3, 2})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{-10, 80, 0, 70, 59, 60, 20, 50, 30, 39}, []int{-10, 80, 0, 70, 20, 60, 30, 59, 39, 50})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{-5, -10, 0, 10, 15, -9, -1, -15, 10}, []int{-15, 15, -10, 10, -9, 10, -5, 0, -1})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{-1, 0, 0, 25, -3, 3, 2, 4, 1, 7, 3, 20}, []int{-3, 25, -1, 20, 0, 7, 0, 4, 1, 3, 2, 3})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{16, 4, 25, 20, 6, 12, 8, 6}, []int{4, 25, 6, 20, 6, 16, 8, 12})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{5, 10, 15, 20, 25, 30, 20}, []int{5, 30, 10, 25, 15, 20, 20})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{3, 10, 1, 4, 3, 7, 5, 4, 3, 5}, []int{1, 10, 3, 7, 3, 5, 3, 5, 4, 4})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{-1, 0, -14, 3, 2, 1, 7, 7, -1, 80}, []int{-14, 80, -1, 7, -1, 7, 0, 3, 1, 2})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{-15, -10, 0, 10, 15, -5, 0}, []int{-15, 15, -10, 10, -5, 0, 0})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{12, 81, 5, 14, 80, 20, 25, -10, 81}, []int{-10, 81, 5, 81, 12, 80, 14, 25, 20})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{10, 16, 0, 15, -10, -15, -2, -15, -15}, []int{-15, 16, -15, 15, -15, 10, -10, 0, -2})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{30, -10, 0, 10, 20, 30, 40, 50, 70, 80}, []int{-10, 80, 0, 70, 10, 50, 20, 40, 30, 30})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{2, 16, 4, 14, 6, 8, 10}, []int{2, 16, 4, 14, 6, 10, 8})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{-9, 0, 70, 60, 20, 50, 30, 40, -10, 50}, []int{-10, 70, -9, 60, 0, 50, 20, 50, 30, 40})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{2, 16, 4, 14, -1, 6, 12, 10}, []int{-1, 16, 2, 14, 4, 12, 6, 10})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{0, 3, 1, 10, 7, 3, 3}, []int{0, 10, 1, 7, 3, 3, 3})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{2, 16, 4, 14, 12, 10}, []int{2, 16, 4, 14, 10, 12})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []int{-15, 0, 10, 0, 15, -10, -15, -15, -15, 0}, []int{-15, 15, -15, 10, -15, 0, -15, 0, -10, 0})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{9, -5, 0, 70, -10, -5, -5, 9, -5}, []int{-10, 70, -5, 9, -5, 9, -5, 0, -5})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{-5, 0, 15, 20, -15, -6, -1, -5, -15, -2, -5, -3, 0, -15}, []int{-15, 20, -15, 15, -15, 0, -6, 0, -5, -1, -5, -2, -5, -3})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{2, 16, 4, 14, 12, -5, 10, 2, 14}, []int{-5, 16, 2, 14, 2, 14, 4, 12, 10})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{2, 5, 10, 15, 20, 25, 30}, []int{2, 30, 5, 25, 10, 20, 15})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{3, 10, 1, 4, 3, 5, 4, 3, 5, 5}, []int{1, 10, 3, 5, 3, 5, 3, 5, 4, 4})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{0, 10, 0, -15, 15, -10, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 0, -15, 0, -10})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{-5, 2, -10, 0, 10, 15, -9, -1, -15, 10}, []int{-15, 15, -10, 10, -9, 10, -5, 2, -1, 0})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{10, -15, 0, 10, 1, 0, 15, -10, -15, -1, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 10, -15, 1, -15, 0, -10, 0, -1})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{-1, 0, -3, 3, 2, 1, 10, 7, 1, 7, 3}, []int{-3, 10, -1, 7, 0, 7, 1, 3, 1, 3, 2})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{0, -3, 3, 60, 2, 1, 20, 1, 20}, []int{-3, 60, 0, 20, 1, 20, 1, 3, 2})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{-1, 0, -14, 3, 2, 1, 7, 7, -1, -1, -14, -1}, []int{-14, 7, -14, 7, -1, 3, -1, 2, -1, 1, -1, 0})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{10, 1, 4, 7, -1, 6, 5, 4}, []int{-1, 10, 1, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{-10, 10, 20, 30, 40, 50, 70, 80, 80, 30}, []int{-10, 80, 10, 80, 20, 70, 30, 50, 30, 40})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{-1, 3, 0, -3, 2, 1, 7, 3, 1, 0, -3, 0}, []int{-3, 7, -3, 3, -1, 3, 0, 2, 0, 1, 0, 1})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{3, 20, 1, 4, 7, 6, 5, 4}, []int{1, 20, 3, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{10, -5, 1, -9, -5, -5, -5, 10}, []int{-9, 10, -5, 10, -5, 1, -5, -5})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{16, 2, 16, 4, 15, 14, 6, 12, 8, 20, 10, 6}, []int{2, 20, 4, 16, 6, 16, 6, 15, 8, 14, 10, 12})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{-1, 3, 0, -3, 3, 10, 1, 7, 3}, []int{-3, 10, -1, 7, 0, 3, 1, 3, 3})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{30, 25, 15, 9, 5, 9}, []int{5, 30, 9, 25, 9, 15})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{10, 50, 1, 16, -10, -15, -15, -15}, []int{-15, 50, -15, 16, -15, 10, -10, 1})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{-1, 3, 0, -3, 2, 1, 7, -6, 3, 1, 0, -3}, []int{-6, 7, -3, 3, -3, 3, -1, 2, 0, 1, 0, 1})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{2, 4, 6, 10, 12, 14, 16, 8}, []int{2, 16, 4, 14, 6, 12, 8, 10})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{6, 10, 0, -2, 4, 2, 1, 20, 3, 15, 1, 3}, []int{-2, 20, 0, 15, 1, 10, 1, 6, 2, 4, 3, 3})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{10, -5, 1, -9, -5, -8, -5, -5, 10}, []int{-9, 10, -8, 10, -5, 1, -5, -5, -5})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{10, 16, 0, 15, -10, -14, -2, -15, -15}, []int{-15, 16, -15, 15, -14, 10, -10, 0, -2})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{10, 8, 0, 15, -10, -15, -15, -15}, []int{-15, 15, -15, 10, -15, 8, -10, 0})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{16, 4, 25, -1, 6, 12, 8, 6}, []int{-1, 25, 4, 16, 6, 12, 6, 8})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{-1, 0, -14, 3, 50, 1, 7, 7, -1, 80}, []int{-14, 80, -1, 50, -1, 7, 0, 7, 1, 3})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{5, 2, -4, 1, 4, 7, 6, 5, -2, 8, 4}, []int{-4, 8, -2, 7, 1, 6, 2, 5, 4, 5, 4})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{-10, 2, -3, 1, 4, 7, 6, 5, -2, 8, 4, 4, 5}, []int{-10, 8, -3, 7, -2, 6, 1, 5, 2, 5, 4, 4, 4})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{-1, 3, 0, -3, 3, 10, 1, 7, 3, 1}, []int{-3, 10, -1, 7, 0, 3, 1, 3, 1, 3})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{-5, 15, -1, 15}, []int{-5, 15, -1, 15})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{30, 20, 15, 10, 7, 5, 11, 7, 30, 11}, []int{5, 30, 7, 30, 7, 20, 10, 15, 11, 11})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{0, -3, 40, 3, 20, -6, 10, 7, -3, -3}, []int{-6, 40, -3, 20, -3, 10, -3, 7, 0, 3})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{12, 81, 5, 14, 20, 25, -10}, []int{-10, 81, 5, 25, 12, 20, 14})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{9, -5, 50, 2, 15, -10, -5, -5, -5, 9, 15}, []int{-10, 50, -5, 15, -5, 15, -5, 9, -5, 9, 2})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{49, -10, 0, 10, 30, 40, 50, 70, 80, 80}, []int{-10, 80, 0, 80, 10, 70, 30, 50, 40, 49})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{2, 16, 4, 12, -5, 10, 2, 14}, []int{-5, 16, 2, 14, 2, 12, 4, 10})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{2, 20, 1, 4, 7, 6, 5, 4}, []int{1, 20, 2, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{-1, 1, 3, 0, -3, 3, 2, 2, 1, 7, 3, 1, 0, 3, 0, -3}, []int{-3, 7, -3, 3, -1, 3, 0, 3, 0, 3, 0, 2, 1, 2, 1, 1})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{10, 15, -10, -15, -15, -15}, []int{-15, 15, -15, 10, -15, -10})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{9, -5, 50, 2, 15, -10, -5, -5, -5}, []int{-10, 50, -5, 15, -5, 9, -5, 2, -5})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{-10, 0, 10, 15, -1, -15, -5}, []int{-15, 15, -10, 10, -5, 0, -1})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{-5, 2, -10, 0, 10, 15, -1, -15, 10}, []int{-15, 15, -10, 10, -5, 10, -1, 2, 0})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{3, 1, 6, 4, 7, 6, 5, 4}, []int{1, 7, 3, 6, 4, 6, 4, 5})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{-1, 0, 50, 4, 0, -3, 10, 3, 2, 4, 1, 7, 3, 20, 3}, []int{-3, 50, -1, 20, 0, 10, 0, 7, 1, 4, 2, 4, 3, 3, 3})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{9, -5, -11, 15, -10, -5, -6, -5}, []int{-11, 15, -10, 9, -6, -5, -5, -5})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{16, 2, 16, 4, 15, 14, 6, 12, 8, 20, 10, 30, 6}, []int{2, 30, 4, 20, 6, 16, 6, 16, 8, 15, 10, 14, 12})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{-1, 0, -3, 2, 1, 10, 7, 7, 2}, []int{-3, 10, -1, 7, 0, 7, 1, 2, 2})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []int{2, 16, 4, 6, 12, 8, 10}, []int{2, 16, 4, 12, 6, 10, 8})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{30, 25, -14, 15, 9, 5}, []int{-14, 30, 5, 25, 9, 15})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{-5, 0, 15, 20, -15, -9, -1, -5, -15, -2, -5, 5, -3, 0}, []int{-15, 20, -15, 15, -9, 5, -5, 0, -5, 0, -5, -1, -3, -2})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{-5, 0, 15, -1, -15, -6, -5, -15}, []int{-15, 15, -15, 0, -6, -1, -5, -5})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{-1, 0, -14, 3, 50, 1, 7, 7, -1, 80, 0}, []int{-14, 80, -1, 50, -1, 7, 0, 7, 0, 3, 1})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{10, -5, 0, 15, -10, -15, 15}, []int{-15, 15, -10, 15, -5, 10, 0})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{10, 8, 0, 15, -10, -15, -15}, []int{-15, 15, -15, 10, -10, 8, 0})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{16, 4, 25, 20, 6, 12, 8, 5, 12}, []int{4, 25, 5, 20, 6, 16, 8, 12, 12})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{30, -10, 0, 10, 20, 30, 40, 50, 70, 80, 50}, []int{-10, 80, 0, 70, 10, 50, 20, 50, 30, 40, 30})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{9, -5, 1, 15, -10, -6, -5, -5}, []int{-10, 15, -6, 9, -5, 1, -5, -5})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{3, 10, 4, 7, 6, 5, 4, 3}, []int{3, 10, 3, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{-9, 80, 0, 70, 60, 20, 50, 30, 39}, []int{-9, 80, 0, 70, 20, 60, 30, 50, 39})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{10, 0, 15, 4, 82}, []int{0, 82, 4, 15, 10})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{12, 81, 5, 14, 80, 20, 25, -10, 81, 25}, []int{-10, 81, 5, 81, 12, 80, 14, 25, 20, 25})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{10, 16, 0, 15, -10, -15, -2, -15, -15, -15, 15}, []int{-15, 16, -15, 15, -15, 15, -15, 10, -10, 0, -2})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{10, 50, 0, 15, -10, -15, -15, -15, 50}, []int{-15, 50, -15, 50, -15, 15, -10, 10, 0})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{9, -5, 0, -1, 15, -10, -5, -5, 9}, []int{-10, 15, -5, 9, -5, 9, -5, 0, -1})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{-1, 0, -3, 3, 2, 1, 20, 8, 80, 80, 0}, []int{-3, 80, -1, 80, 0, 20, 0, 8, 1, 3, 2})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{2, 4, 6, 8, 10, 12, 16, 8, 8, 1, 14}, []int{1, 16, 2, 14, 4, 12, 6, 10, 8, 8, 8})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{2, 4, -2, 8, 10, 12, 14, 16, 8, 8, 14}, []int{-2, 16, 2, 14, 4, 14, 8, 12, 8, 10, 8})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{-1, 0, -3, 5, 3, 2, 1, 10, 25, 6, 7}, []int{-3, 25, -1, 10, 0, 7, 1, 6, 2, 5, 3})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{9, -5, 50, 2, 15, -10, -5, -5, 16, 9}, []int{-10, 50, -5, 16, -5, 15, -5, 9, 2, 9})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{40, 10, -15, 0, 10, 15, -5}, []int{-15, 40, -5, 15, 0, 10, 10})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{-10, 80, 0, 70, 10, 60, 30, 40}, []int{-10, 80, 0, 70, 10, 60, 30, 40})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{-1, 3, 0, -3, 3, 10, 1, 7, 3, 1, 1}, []int{-3, 10, -1, 7, 0, 3, 1, 3, 1, 3, 1})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{-15, 1, -10, 0, 10, 15, -5}, []int{-15, 15, -10, 10, -5, 1, 0})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{10, 0, -3, 4, 2, 1, 20, 1, 3}, []int{-3, 20, 0, 10, 1, 4, 1, 3, 2})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{0, -3, 3, 60, 2, 1, 20, 0, 1, 20}, []int{-3, 60, 0, 20, 0, 20, 1, 3, 1, 2})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{-1, 3, 0, -3, 3, 3, 10, 1, 7, 3, 1, 1}, []int{-3, 10, -1, 7, 0, 3, 1, 3, 1, 3, 1, 3})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{11, 4, 7, 6, 5, 4, 3}, []int{3, 11, 4, 7, 4, 6, 5})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{10, 0, 15, -10, -15, 25}, []int{-15, 25, -10, 15, 0, 10})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{-5, 15, 16, -1, -14, -1, 0}, []int{-14, 16, -5, 15, -1, 0, -1})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{-1, 0, -3, 3, 2, 1, 20, 80, 8, 80, 80, 8}, []int{-3, 80, -1, 80, 0, 80, 1, 20, 2, 8, 3, 8})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{30, 21, 25, 20, 15, 10, 6, 20}, []int{6, 30, 10, 25, 15, 21, 20, 20})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{-10, 80, 0, 71, 10, 30, 40}, []int{-10, 80, 0, 71, 10, 40, 30})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{-5, 0, -2, -1, -15}, []int{-15, 0, -5, -1, -2})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{4, 5, 9, 10, 12, 14, 3, 11, 16, 4, 16, 16}, []int{3, 16, 4, 16, 4, 16, 5, 14, 9, 12, 10, 11})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{2, 16, 3, 14, 8, 10, 14}, []int{2, 16, 3, 14, 8, 14, 10})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{-10, 80, 0, 70, 59, 60, 20, 50, 30, 39, 0}, []int{-10, 80, 0, 70, 0, 60, 20, 59, 30, 50, 39})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{0, 3, 10, 7}, []int{0, 10, 3, 7})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{-1, 1, 3, 0, -2, 3, 2, 2, 1, 7, 3, 1, 0, 3, 0}, []int{-2, 7, -1, 3, 0, 3, 0, 3, 0, 3, 1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{9, -5, 2, -10, -5, -5, -5, 9, 15, 9}, []int{-10, 15, -5, 9, -5, 9, -5, 9, -5, 2})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{12, 81, 14, 80, 20, 25, -10, 14, 14, 14}, []int{-10, 81, 12, 80, 14, 25, 14, 20, 14, 14})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{2, 4, 3, 6, 8, 10, 12, 14, 16, 8, 8, 14, 14, 14}, []int{2, 16, 3, 14, 4, 14, 6, 14, 8, 14, 8, 12, 8, 10})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{30, -10, 0, 10, 19, 30, 40, 50, 70, 80, 50}, []int{-10, 80, 0, 70, 10, 50, 19, 50, 30, 40, 30})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{3, 2, 1, 4, 7, 5, 3, 7}, []int{1, 7, 2, 7, 3, 5, 3, 4})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{11, -4, 15, -10, -15, 15}, []int{-15, 15, -10, 15, -4, 11})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{2, 16, 4, 14, 12, -5, 10, 2, 14, 2}, []int{-5, 16, 2, 14, 2, 14, 2, 12, 4, 10})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{0, -3, 40, 81, 3, 20, -6, 10, 7, -3}, []int{-6, 81, -3, 40, -3, 20, 0, 10, 3, 7})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{10, -5, 16, 0, 15, -10, -15, 15}, []int{-15, 16, -10, 15, -5, 15, 0, 10})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []int{10, 0, -3, 4, 5, 1, 20, 3, 1, -3}, []int{-3, 20, -3, 10, 0, 5, 1, 4, 1, 3})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{3, 1, 4, 7, 6, 5, 4, 7}, []int{1, 7, 3, 7, 4, 6, 4, 5})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []int{9, -5, 0, 70, -10, 39, -5, -5, 9, -5}, []int{-10, 70, -5, 39, -5, 9, -5, 9, -5, 0})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{-1, 0, -3, 2, 10, 7, 7, 2}, []int{-3, 10, -1, 7, 0, 7, 2, 2})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []int{16, 9, 4, 25, -1, 6, 9, 12, 8, 6}, []int{-1, 25, 4, 16, 6, 12, 6, 9, 8, 9})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{-1, 0, 50, 4, 0, 10, 3, 2, 4, 1, 7, 3, 20, 3, 50}, []int{-1, 50, 0, 50, 0, 20, 1, 10, 2, 7, 3, 4, 3, 4, 3})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []int{-1, 3, 0, -3, 2, 59, 1, 7, 3, 25, 0, -3}, []int{-3, 59, -3, 25, -1, 7, 0, 3, 0, 3, 1, 2})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []int{-1, 0, -3, 3, 2, 1, 7, 80, -1, 12, 0, -1}, []int{-3, 80, -1, 12, -1, 7, -1, 3, 0, 2, 0, 1})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{81, 30, 25, 15, 9, 5, 9}, []int{5, 81, 9, 30, 9, 25, 15})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{-1, 3, 2, 0, -3, 3, 3, -8, 1, 7, 3, 1, 1}, []int{-8, 7, -3, 3, -1, 3, 0, 3, 1, 3, 1, 2, 1})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{3, 2, 4, 7, 6, 5}, []int{2, 7, 3, 6, 4, 5})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{2, -1, 0, -3, 3, 2, 1, 7}, []int{-3, 7, -1, 3, 0, 2, 1, 2})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{-5, 0, 14, 20, 14, -6, -5, -15, -2, -5, -3, 0}, []int{-15, 20, -6, 14, -5, 14, -5, 0, -5, 0, -3, -2})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{5, 10, 15, 6, 20, 25, 30, 20}, []int{5, 30, 6, 25, 10, 20, 15, 20})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{2, 4, 6, 8, 71, 2, 16, 8, 8, 1, 14}, []int{1, 71, 2, 16, 2, 14, 4, 8, 6, 8, 8})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{80, -1, 70, 10, 60, 20, 30, 40}, []int{-1, 80, 10, 70, 20, 60, 30, 40})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{25, 20, 30, 15, 10, 4, 4}, []int{4, 30, 4, 25, 10, 20, 15})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{9, -5, 0, 70, -10, 39, -5, -5, 9, -5, 9}, []int{-10, 70, -5, 39, -5, 9, -5, 9, -5, 9, 0})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{-1, 0, -3, 3, -10, 2, 1, 20, 3, 1, -10}, []int{-10, 20, -10, 3, -3, 3, -1, 2, 0, 1, 1})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{2, 15, 14, -1, 6, 12, 10, 14}, []int{-1, 15, 2, 14, 6, 14, 10, 12})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{10, 50, 0, 15, -10, -15, -2, -15, -15}, []int{-15, 50, -15, 15, -15, 10, -10, 0, -2})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{10, 21, 16, 0, 15, -10, -14, -2, -15, -15, 16}, []int{-15, 21, -15, 16, -14, 16, -10, 15, -2, 10, 0})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{-1, 0, -3, 3, 2, 1, 7, 3, 0}, []int{-3, 7, -1, 3, 0, 3, 0, 2, 1})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{30, 25, 20, 15, 10, 7, 7, 30}, []int{7, 30, 7, 30, 10, 25, 15, 20})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{12, 81, 14, 80, 20, 25, -10, 14, 14, 14, 25}, []int{-10, 81, 12, 80, 14, 25, 14, 25, 14, 20, 14})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{-10, 80, 0, 59, 60, 20, 50, 30, 40, 20}, []int{-10, 80, 0, 60, 20, 59, 20, 50, 30, 40})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{2, 16, 4, 14, 12, -8, -5, 10, 2, 14}, []int{-8, 16, -5, 14, 2, 14, 2, 12, 4, 10})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{4, 6, 8, 10, 12, 59, 16, 8, 8, 16, 16}, []int{4, 59, 6, 16, 8, 16, 8, 16, 8, 12, 10})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{2, 16, 4, 14, 12, 8, 8, 10, 14}, []int{2, 16, 4, 14, 8, 14, 8, 12, 10})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{16, 2, 16, 4, 15, 14, 6, 12, 8, 20, 10, 6, 4}, []int{2, 20, 4, 16, 4, 16, 6, 15, 6, 14, 8, 12, 10})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{0, -3, 3, 2, 10, 7, 7}, []int{-3, 10, 0, 7, 2, 7, 3})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{11, -15, 40, -10, 0, 10, 15, 10}, []int{-15, 40, -10, 15, 0, 11, 10, 10})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{31, -10, 80, 0, 70, 60, 20, 50, 30, 30, 40}, []int{-10, 80, 0, 70, 20, 60, 30, 50, 30, 40, 31})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{3, 10, -5, 4, -9, 7, 6, 5, 4}, []int{-9, 10, -5, 7, 3, 6, 4, 5, 4})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{-1, 14, 0, -3, 3, 10, 1, 7, 3, 1}, []int{-3, 14, -1, 10, 0, 7, 1, 3, 1, 3})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{-1, 0, -3, 3, 1, 10, 7, 8, 8, 7}, []int{-3, 10, -1, 8, 0, 8, 1, 7, 3, 7})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{3, 1, 10, 7, 3, 3}, []int{1, 10, 3, 7, 3, 3})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{17, 4, 6, 12, 8, 10, 6}, []int{4, 17, 6, 12, 6, 10, 8})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{6, 10, 0, -2, 4, 2, 1, 20, 3, 15, 3}, []int{-2, 20, 0, 15, 1, 10, 2, 6, 3, 4, 3})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{30, 21, 25, 20, 15, 10, -8, 21, 20, 19}, []int{-8, 30, 10, 25, 15, 21, 19, 21, 20, 20})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{-1, 0, -14, 3, 11, 1, 7, 7, -1, -1, -1}, []int{-14, 11, -1, 7, -1, 7, -1, 3, -1, 1, 0})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{-5, 0, 15, -1, 17, -6, -5, -11, -15, -2, -5}, []int{-15, 17, -11, 15, -6, 0, -5, -1, -5, -2, -5})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{10, 50, 0, 15, -10, -15, 21, -15, -15, -15, 50}, []int{-15, 50, -15, 50, -15, 21, -15, 15, -10, 10, 0})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{-1, 0, -3, -8, 3, 2, 20, 79, 8, 80, 80, 0}, []int{-8, 80, -3, 80, -1, 79, 0, 20, 0, 8, 2, 3})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{16, 4, 14, 12, 8, 14, 10, 14, 10}, []int{4, 16, 8, 14, 10, 14, 10, 14, 12})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{3, 11, 4, 10, 6, 5, 4, 3}, []int{3, 11, 3, 10, 4, 6, 4, 5})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{9, -5, 0, -10, -10, 39, -5, -5, 9, -5}, []int{-10, 39, -10, 9, -5, 9, -5, 0, -5, -5})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{2, 16, 4, 14, 11, 8, 14, 16}, []int{2, 16, 4, 16, 8, 14, 11, 14})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{10, 50, 0, 15, -10, -15, -15, -15, 50, 50}, []int{-15, 50, -15, 50, -15, 50, -10, 15, 0, 10})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{6, 0, 15, -1, -15}, []int{-15, 15, -1, 6, 0})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []int{16, 2, 16, 4, 14, 6, 12, 8, 20, 10, 30, 6}, []int{2, 30, 4, 20, 6, 16, 6, 16, 8, 14, 10, 12})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{10, 0, 40, -15, 50, -10, -15, -15, -15, -15, -15}, []int{-15, 50, -15, 40, -15, 10, -15, 0, -15, -10, -15})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{-1, 0, -3, 10, 7, 7, 2}, []int{-3, 10, -1, 7, 0, 7, 2})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{-5, 0, -2, -1, -15, -1}, []int{-15, 0, -5, -1, -2, -1})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{-1, 0, -2, 3, 2, 1, 7, 3}, []int{-2, 7, -1, 3, 0, 3, 1, 2})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{3, 10, -5, 4, 7, 6, 5, 5, 4, 5}, []int{-5, 10, 3, 7, 4, 6, 4, 5, 5, 5})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{49, -10, 10, -3, 0, 10, 30, 40, 50, 70, 80, 80}, []int{-10, 80, -3, 80, 0, 70, 10, 50, 10, 49, 30, 40})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{-1, 0, 31, 3, 2, 1, 7, 3}, []int{-1, 31, 0, 7, 1, 3, 2, 3})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{12, -15, 81, 82, 5, 14, 80, 20, 25, 82}, []int{-15, 82, 5, 82, 12, 81, 14, 80, 20, 25})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{30, 25, 20, 9, 15, 10, 5}, []int{5, 30, 9, 25, 10, 20, 15})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []int{10, 1, 15, -10, -5, -5, -5, 10}, []int{-10, 15, -5, 10, -5, 10, -5, 1})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{3, 10, 1, 4, 3, 5, 4, 3, 17, 5, 5, 5}, []int{1, 17, 3, 10, 3, 5, 3, 5, 4, 5, 4, 5})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{-1, 8, 0, -3, 2, 1, 10, 7, 7}, []int{-3, 10, -1, 8, 0, 7, 1, 7, 2})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{2, 4, 6, 10, 12, 14, 16, 9}, []int{2, 16, 4, 14, 6, 12, 9, 10})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{-5, 0, 15, -11, 8, -15, -6, -5, 50, -2, -5}, []int{-15, 50, -11, 15, -6, 8, -5, 0, -5, -2, -5})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{49, -10, 0, 10, 15, 10}, []int{-10, 49, 0, 15, 10, 10})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{10, 0, -3, 4, 5, 20, 3, 1, -3}, []int{-3, 20, -3, 10, 0, 5, 1, 4, 3})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{-1, 1, 3, 0, -3, 3, 1, 2, 1, 7, 3, 1, -11, 3, 0, -3}, []int{-11, 7, -3, 3, -3, 3, -1, 3, 0, 3, 0, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{4, 5, 10, 10, 12, 3, 16, 4, 16}, []int{3, 16, 4, 16, 4, 12, 5, 10, 10})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{-5, 0, 15, -1, -15, -6, -15}, []int{-15, 15, -15, 0, -6, -1, -5})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{-1, 0, -3, -2, 3, -2, 2, 2, 20, 80, 8, 80, 80, 8}, []int{-3, 80, -2, 80, -2, 80, -1, 20, 0, 8, 2, 8, 2, 3})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{-15, -10, 9, 15, 10}, []int{-15, 15, -10, 10, 9})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{-9, 80, 0, 9, 70, 8, 20, 50, 30, 40, 40}, []int{-9, 80, 0, 70, 8, 50, 9, 40, 20, 40, 30})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{81, 39, 1, 10, 7}, []int{1, 81, 7, 39, 10})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{6, 0, 15, 0, -15, 0, 0}, []int{-15, 15, 0, 6, 0, 0, 0})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []int{10, 20, 30, 39, 50, 70, 80, 80, 80}, []int{10, 80, 20, 80, 30, 80, 39, 70, 50})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{25, 20, 30, 15, 25, 10, 4, 4}, []int{4, 30, 4, 25, 10, 25, 15, 20})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []int{10, 0, -3, 4, 2, 0, 20, 1, -1, 3, 4}, []int{-3, 20, -1, 10, 0, 4, 0, 4, 1, 3, 2})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []int{39, 1, 7, 10, 7}, []int{1, 39, 7, 10, 7})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []int{3, 4, 7, 6, 5, 3}, []int{3, 7, 3, 6, 4, 5})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []int{-15, 10, 0, 15, -15, -15, -15, 0}, []int{-15, 15, -15, 10, -15, 0, -15, 0})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []int{-1, 0, -3, 3, 2, 1, 20, 8, 80, 80, 0, 1}, []int{-3, 80, -1, 80, 0, 20, 0, 8, 1, 3, 1, 2})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []int{-1, 10, -5, 4, -9, 59, 6, 5, 4}, []int{-9, 59, -5, 10, -1, 6, 4, 5, 4})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
}
