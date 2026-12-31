package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

// check compares the decimal form of the result with the expected value,
// which is given in decimal because it may not fit in an int.
func check(t *testing.T, c int, lst []int, expected string) {
	t.Helper()
	got := SumSquares(lst).String()
	if got != expected {
		t.Fatalf("case %d: got %s, expected %s", c, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{1, 2, 3}, "6")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{1, 4, 9}, "14")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{}, "0")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{1, 1, 1, 1, 1, 1, 1, 1, 1}, "9")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{-1, -1, -1, -1, -1, -1, -1, -1, -1}, "-3")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{0}, "0")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{-1, -5, 2, -1, -5}, "-126")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{-56, -99, 1, 0, -2}, "3030")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{-1, 0, 0, 0, 0, 0, 0, 0, -1}, "0")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{-16, -9, -2, 36, 36, 26, -20, 25, -40, 20, -4, 12, -26, 35, 37}, "-14196")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{-1, -3, 17, -1, -15, 13, -1, 14, -14, -12, -5, 14, -14, 6, 13, 11, 16, 16, 4, 10}, "-1448")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{2, 4, 6, 8, 10, 12}, "1090")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{0, 0, 0, 0, 0, 1, 0, 0, 0, 0}, "1")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10}, "1039")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{3, 6, 9, 12, 15, 18, 21, 24, 27}, "23709")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{-2, 5, -6, 7, -8}, "-460")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 20}, "7534")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10}, "1007")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{3, 6, 9, 12, 15, 18, 21, 24, 27, 30}, "24609")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{0, 1, 0, 1, 0, 1, 0, 1, 0, 1}, "5")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, "0")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, "0")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -8}, "999")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{3, 6, 9, 12, 6, 19, 18, 21, 24, 27}, "15301")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{1, -2, 3, -4, 5, -6, 7, -8, 6, 9, -10}, "465")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{3, 9, 12, 5, 19, 18, 2, 21, 24, 27}, "21510")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{3, 3, 6, 12, 15, 18, 21, 24, 27}, "23703")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 21}, "24630")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{0, 0, 0, 0, 0, 0, 0, 0, 0}, "0")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -8, 5}, "1004")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{3, 6, 9, 12, 18, 21, 24, 27}, "6624")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{6, 18, 12, 15, 18, 21, 24, 27, 30}, "33747")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{2, 4, 6, 8, 10, 12, 10, 10}, "1200")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{3, 6, 9, 12, 18, 21, 24, 28}, "6625")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{1, -2, 3, -4, 5, -6, -8, 6, -10}, "-793")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{3, 3, -8, 6, 12, 15, 18, 21, 24, 27}, "16681")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{3, 6, 9, 22, 12, 18, 21, 24}, "2719")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0}, "2")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{0, 0, 0, 0, 3, 0, 0, 0, 0, 0}, "27")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{3, 9, 12, 5, 19, 18, 2, 21, 24}, "20781")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{1, -2, 3, -4, 5, -6, -9, 7, -8, 9, -10, -8}, "-224")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{3, 6, 9, 12, 15, 18, 21, 24, 27, 30, 21, 24}, "24654")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, "0")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{3, 6, 9, 12, 15, 21, 24, 27, 30}, "31167")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{1, -2, 4, -4, 5, -6, 7, 18, 9, -10, -8, 5}, "1031")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{3, 6, 9, 12, 15, 18, 21, 24, 27, 12}, "23853")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{3, 6, 9, 22, 12, 18, 21, 25}, "2720")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{1, -2, 2, -4, 5, -6, 7, -8, 9, -10, -8}, "998")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{2, 4, 6, 10, 12, 10, 10}, "1952")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{3, 6, 14, 10, 15, 21, 24, 27, 23, 30}, "17195")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{1, -2, 2, -2, 5, -6, 7, -8, 9, -10, -8}, "986")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{1, -2, 3, -4, 5, -6, -9, 7, -8, 9, 7, -8}, "-207")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{1, -2, 3, -4, -6, 7, -8, 9, -10, -8, 5}, "-1049")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{6, 9, 12, 15, 18, 21, 24, 27, 12}, "8466")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{7, 1, -2, 3, -4, -6, 7, -8, 9, -10, 5}, "862")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{23, 6, 8, 10, 12, 10, 10}, "2481")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{1, -2, 4, -4, 5, -6, 7, 18, 9, 0, -8, 5}, "931")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{0, 0, 0, 0, 3, 0, 0, 8, 0, 0}, "35")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{9, 12, 15, 18, 21, 24, 27, 12}, "10458")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{21, 6, 22, 12, 18, 21, 12, 24}, "6634")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{0, 0, 0, 0, 3, 0, 23, 0, 8, 0, -1, 0}, "1067")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{3, 3, 6, 12, 15, 18, 21, 27}, "4023")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, "0")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{2, 30, 6, 9, 12, 18, 21, 24, 28, 28}, "25068")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{0, 0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0}, "6")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{2, 30, 6, 12, 18, 21, 24, 0, 28}, "28565")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{1, 19, 3, -4, -6, 7, -8, 9, -10, -8, 5}, "-1028")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{0, 0, 0, 3, 0, 0, 0}, "9")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{1, -2, 3, -4, 5, -6, -9, 7, -8, 9, 7, -8, -6}, "-171")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -8, 3}, "1002")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{3, 6, 9, 12, -6, 15, 18, 21, 24, 27}, "14865")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{0, 0, 0, 3, 14, 0, 0, 3}, "2756")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{2, 30, 6, 13, 18, 21, 24, 0, 28}, "28590")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{3, 6, 12, 15, 18, 21, 24, 27, 30, 21}, "34149")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{9, 14, 15, 18, 21, 24, 27, 12}, "10460")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{-2, 5, -6, -6, 7, -8, -6}, "410")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{1, 2, -2, 3, 5, -7, 7, -8, 1, 9, -10, -8, 3, 5}, "247")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{1, -2, 4, -4, 5, -6, 7, 18, 9, 0, 5}, "939")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{1, -2, 3, -4, 5, -6, 7, -8, 21, -10, -8, 3}, "9534")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{2, 30, 6, 13, 18, 20, 24, 0, 28}, "28589")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{3, 6, 9, 12, 18, 16, 21, 24, 28}, "28433")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -7, 5}, "1005")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{2, 4, 6, 8, 10, 12, 14, 16, 20}, "9302")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{0, 0, 0, 0, 3, 0, 0, 0, 0, 0, 0}, "27")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{30, 6, 13, 18, 21, 24, 0, 28}, "10556")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{2, 30, 6, 12, 18, 21, 24, 28}, "6641")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{0, 0, 0, 0, 0, 0, 0, 24, 0, 0, 0, 0}, "24")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{0, 0, 0, 3, 14, 24, 19, 0, 0, 3}, "3147")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{0, 0, 0, 27, 3, 0, 23, 0, 8, 0, -1, 0}, "1796")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{1, -2, 3, -4, 5, -6, -9, 7, -8, 9, 7, -8, -6, 3}, "-168")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{3, 6, 9, 8, 12, 15, 18, 21, 24, 30, 21}, "16921")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{3, 6, 9, 22, 11, 18, 21, 24}, "2322")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{2, -9, 6, 8, 12, 18, 21, 24, 28, 28, 12}, "25024")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{3, 10, 6, 9, 8, 12, 15, 18, 21, 24, 30, 21}, "10761")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{3, 6, 2, 22, 12, 18, 21, 25}, "2713")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{1, -2, 2, -4, 5, -6, 7, 9, -10, -8}, "-742")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{13, 3, -8, 6, 12, 15, 18, 21, 24, 27}, "16841")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{1, -2, 3, -4, 5, -6, 7, -8, 21, -10, -8, 8}, "9539")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{1, 2, -4, 5, -6, 7, 9, -10, -8}, "-626")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{10, 6, 9, 8, 12, 15, 18, 21, 24, 30, 21}, "17012")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{0, 0, 3, 0, 3, 0, 0, 0}, "30")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{1, -2, 4, -4, 5, -6, 7, 18, 9, 5}, "959")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{0, 0, 0, 3, 11, 14, 24, 19, 0, 0, 3, 0}, "1952")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{1, -3, 3, -4, 5, -6, 7, -8, 9, -10, -7, 5}, "1004")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{0, 0, 0, 0, 0, 0, 6, 0, 0, 0, 0, 0}, "36")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{2, 4, 6, 13, 10, 12}, "1195")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{1, -2, 4, -4, 5, -6, 7, 18, 0, -8, 5, 0}, "274")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{1, -2, -4, 5, -6, 7, -8, 9, -10, -8}, "-1052")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{3, 2, 22, 12, 18, 21}, "6030")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{21, 5, 22, 12, 18, 21, 12, 24}, "6633")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14}, "1674")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 13, -14}, "1161")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "288")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20}, "-915")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "167")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13}, "-2851")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{3, 6, 1, 7, 0, 8, -9, -3, 10, 11}, "1272")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94}, "722682")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -11}, "-718")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5817")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 20, -14}, "1392")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 18, 19, 20}, "-552")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5817")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14}, "-106")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14, 1}, "-105")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{2, 2, 2, 2, 2, 3, 3, 3, -9, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 3}, "-451")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{1, -2, 3, -4, -2, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14, 1}, "315")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "4197")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{3, 6, 1, 7, 8, -9, -3, 4, 11}, "1912")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50}, "847682")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14}, "-136")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "263")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, 20}, "-1492")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -15, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "484")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 1}, "783899")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, -1, 94, 50}, "839219")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "310")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1}, "5407")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 18, 19, -16, 20}, "7304")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{3, -16, 6, 19, 7, -9, -3, 4, 11}, "2038")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19}, "565")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{3, 6, 1, 8, 0, 8, -9, -3, 10, 11}, "1287")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "328")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "7109")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 9, 5, -10, -12, 13, -14}, "-311")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 7}, "4204")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14, -12}, "38")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{0, -6, 14, -1, 33, 6, -4, 50, -4, 4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13}, "47449")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{1, -2, 3, -4, -2, 5, -6, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1}, "316")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, -16}, "549")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{3, 6, 1, 7, 8, -9, -3, 4, 11, 11}, "2033")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, -11, 5, 6, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "13374")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, 49}, "614")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{6, 7, 8, 9, 37, 10, 11, -13, -14, -15, -16, -17, 49, 19}, "50771")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10}, "-4601")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 9, 5, -10, -12, 13, 20, -6}, "-241")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{3, 6, 1, 8, 7, 0, 8, -9, -3, 10, 10}, "561")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{0, 0, 0, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, -11, 5, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "55805")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, 20, 19}, "-1131")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{3, -16, 6, 19, 7, -9, -3, 4, 11, 4}, "2054")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{1, -2, 3, -4, -2, 5, 7, -5, -8, 9, -10, -12, 14, -14, 1}, "-211")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, 49}, "-1700")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{1, -2, 3, 3, -4, 5, -6, 7, -5, -8, 9, 11, -12, 13, -14, 1, -14}, "-2646")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{-2, -5, 2, -4, 5, -6, 7, -8, 9, 5, -10, -12, 13, 20, -6}, "1092")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{3, 6, 1, 7, 8, -9, -3, 4, 11, 7}, "1961")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{3, 6, 1, 7, 8, -9, -3, 4, 7}, "924")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 49}, "595")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 16, 0}, "6076")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 88}, "1404154")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{37, 3, -4, -2, 5, 7, -5, -8, 9, -10, -12, 14, -14, 1}, "2549")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{6, 7, 8, 9, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10}, "7005")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{70, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 1, 1, 72}, "793983")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "291")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 3, 4, 4, 5, 5, 5, 5, 5}, "288")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 13, -14, -12}, "1149")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{3, 6, 1, 8, 21, 8, -9, -3, 10, 11}, "10548")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50}, "1494139")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13}, "-991")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -14, -15, -16, 0, -17, 18, 19, -16, 20}, "-5019")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{3, 6, 15, 7, 8, -9, -3, 4, 11, 7}, "1975")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14, -4}, "-90")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -14, -15, 12, -16, 0, -17, 18, 19, -16, 20}, "6529")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{0, 0, 0, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11, 0, 0, 1, 2, 3, 4, -11, 5, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "55926")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{1, -2, 3, -14, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14, -12}, "218")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{-15, 1, -2, 3, -14, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, -14, 58, -15}, "192890")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0}, "6156")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, -11, 20}, "-1123")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{3, 6, 1, 8, 21, 8, -9, -3, 10, 11, -9}, "10539")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "323")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 49, -16, 19}, "-595")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 10}, "864")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{3, 6, -10, 1, 8, 21, 8, -9, -3, 10, 11}, "678")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{1, -2, 3, -3, -6, 7, -8, 9, -10, 11, -12, 20, -14}, "-800")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1, 1}, "5408")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13}, "1466")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 16, 0}, "7129")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{3, 94, 6, 1, -4, 8, 21, 8, -9, -3, 10, 11, -9}, "-115")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, -15, 49, 19, 49, -16}, "-3257")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 3, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13}, "10994")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 20, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0}, "13790")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []int{40, -18, 6, 1, 7, 8, -9, -3, 4, 11, 11, 6}, "2220")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 11, 19, 49}, "-1921")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{1, -2, 3, -4, -2, 5, -5, -8, 9, -10, -12, 14, -14, 1}, "1060")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{3, 6, 2, 1, 7, 8, -9, -3, 4, 11, 11}, "643")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{6, 7, 8, 9, 10, 11, -14, -15, -16, -17, -17, 18, 19, -11, 20}, "-2112")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1}, "320")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 88}, "1494227")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{-12, -15, -17, 20, 33, 37, 49, 39, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 88}, "1494226")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 0}, "5797")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{-13, -15, -17, 20, 33, 73, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 45}, "1493213")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{6, 7, 8, 9, 10, 12, 12, -13, -14, -15, -16, -17, -17, 18, 19, -16, 20}, "7305")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{-12, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50}, "875701")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, -1, 94, 50, 50}, "841719")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 17, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13}, "-2818")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{3, -16, 0, 6, 19, 7, -9, -3, 4, 11, 4}, "7162")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{3, 6, 8, 7, 0, 8, -9, -3, 10, 10, 10}, "1268")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, 13, -14, 1, -2}, "-89")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1, 1, -3}, "5405")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{37, 3, -4, -2, 5, 7, -5, -8, -7, 9, -10, -12, 14, -14, 1}, "1420")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 7}, "7920")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 16, 0, 2}, "12709")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 11, -12, 13, -14}, "-117")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{6, 7, 8, -3, 10, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10}, "-4673")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 11, -12, 13, -14, 92, -10}, "778561")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 11, 17, 13, -14, 92, -10}, "778590")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{6, 7, 45, 9, 37, 10, 11, -13, -14, -16, -17, 49, 19, 45}, "48890")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{0, -6, 14, -1, 33, 6, -4, 50, -4, 4, -4, 4, 11, 12, 13, 14, 16, 16, 17, 18, 19, 20, -20, -19, 51, -18, -17, -16, -15, -14, -13}, "47553")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 9, 92, 94, 50}, "1547381")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "7920")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{-12, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 37}, "926354")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0, 0}, "6156")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0}, "6593")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{3, -16, 0, 6, 7, -9, -3, 4, 11, 4}, "1723")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{1, -2, 3, 5, -6, 7, -8, 9, -10, 11, -12, 20, -14}, "-784")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{-13, -15, -17, 20, 33, 73, 37, 40, 45, 48, 49, 72, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 45}, "1493235")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{1, 1, 1, 1, -9, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5}, "778007")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{-17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 37, 50, 50}, "1118516")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{1, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 18, 19, -16, 20}, "7269")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{0, 0, 0, -5, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11, 0, 0, 0, -11, 0, 0, 1, 2, 3, 4, -11, 5, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "10968")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "9765")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{3, 6, 15, 80, 7, 8, -9, -3, 4, 11, 7}, "7051")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20}, "5804")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{3, 6, 1, 8, 0, -9, -3, 10, 11}, "1421")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{-12, -15, -17, 20, 33, 82, 49, 39, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 88}, "1494271")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{6, 7, 45, 9, 37, 10, 11, -13, -14, -16, -17, 49, 19, 45, 45}, "48935")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1, -5}, "315")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -12, -10, 11, -12, 13, -14, 1}, "47")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{7, 8, 9, 10, 11, 48, -13, -14, -15, -16, -17, -17, 49, -16, 19}, "951")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 2}, "335")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{2, 16, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 3, 4, 4, 5, 5, 5, 5, 5}, "302")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []int{1, 7, 8, 9, 10, 11, 12, -13, -14, -16, -17, -17, 18, 19, -16, 20, 7}, "-213")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{2, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "304")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, 20, 19, -17, 10}, "-6034")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, -16, -16, -13}, "-1392")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{1, 6, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1}, "778845")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -14, -15, -16, 20, 0, -17, 18, 18, -16, 20, -14, 6}, "5820")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -15, -4, 11, 12, 13, 14, 15, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13}, "-2716")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, 49, 7}, "663")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 48, 49, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 88, 58, 33}, "836748")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 16, 0}, "6077")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, -11, 20, 20}, "6877")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{6, 7, 8, 9, 10, 11, -13, -15, -16, -17, -17, 94, 49}, "-32")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 12, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0, 0}, "6132")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 0, 70, 64, 72, 80, 82, 88, 92, 94, 50, 88}, "1509640")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{73, 1, 1, 1, 1, -9, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5}, "784094")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -15, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5}, "489")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{1, -2, 3, -3, 7, -8, 9, -10, 11, -12, 20, -14}, "1898")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{2, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 72, 4, 4, 5, 5, 5, 5, 5}, "396")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{1, 6, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 1, -3}, "778817")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 82, 88, -1, 33, 94, 50, 50}, "973146")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, 4, -14, -12}, "-1620")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{1, -2, -5, 2, -4, 6, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 10}, "865")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 49, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50}, "1306988")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{1, 7, -2, 3, -4, -2, 5, -6, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1}, "-2111")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{3, -16, 0, 6, 19, 7, -9, 10, 4, 11, 4}, "7175")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{2, 3, 4, 5, 12, 6, 7, 8, 9, 10, 11, 13, 2}, "2684")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 21, -1, 0, 2, 16, 0}, "10740")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 49, 48, 49, -7, 58, 82, 70, 64, 72, 80, 82, 88, 92, 94, 50}, "1096417")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, -15, 49, 19, 49, -16, 8}, "-3249")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{13, -2, 3, -4, 5, -13, -6, 7, -8, 9, -10, 11, -12, 13, -14, -12, 13}, "2395")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{37, 3, -4, -2, 5, 7, -5, -8, -7, 9, -10, -13, 14, -14, 1}, "1419")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, 18, 19, 20, 19}, "-1420")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{1, 1, 1, 1, 1, 2, 2, 1, 2, -15, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "483")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, -11, 5, 6, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "13374")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "204")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{1, -2, 3, 5, -6, 7, -8, 9, -10, -13, 11, -12, 20, -14}, "-555")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 20, -14, 11}, "1403")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{1, -2, 3, 3, -4, 5, -6, 6, -5, -8, 9, 11, -12, 13, -14, 1, -14}, "-2647")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{-12, -15, -17, 20, 33, 37, 40, 41, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, -1, 94, 50}, "1493246")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{1, 1, 1, 1, 1, 73, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5}, "57")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{73, 6, 1, 7, 8, -9, -3, 4, 11, 7}, "7281")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{1, 6, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 11, 5, 5, 5, 1, -3}, "778938")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -3, -10, 11, -12, 13, 4, -14, -12}, "-2881")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{1, 16, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 10, 11, 17, 13, 92, -10}, "778558")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, -4, -10, 11, -12, 13, -14, 92, -10, -8}, "778616")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{1, 1, 1, 1, 1, 2, 1, 2, 2, 2, -3, -3, 72, -3, -2, -3, -3, -4, -4, -4, 92, 5, 5, 5, 1, 1, -3}, "783907")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, 49, 11, 19, 49}, "-1672")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{-12, -15, -17, 20, 33, 49, 40, 45, 49, 48, 49, 50, 58, 64, 82, 72, 80, 82, 88, 92, 94, 50}, "1519891")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0}, "8608")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{3, 6, 1, 8, 0, -9, -3, 10, 11, 6, 6}, "1463")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []int{6, 7, 8, 9, 10, -13, -14, -15, -16, -17, 18, 19, -11, 20}, "-2329")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{70, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -5, -4, -4, -4, 92, 5, 5, 5, 5, 1, 1, 72}, "793922")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0, 6}, "6629")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{-9, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, -16, -13}, "763")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{1, -14, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1}, "5392")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{-15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, -15, 64, 72, 80, 82, 88, 92, 94, 88, 50}, "1425107")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{6, 7, 8, 9, 49, 10, 11, -13, -14, -15, -16, -17, -17, 49, 49}, "115734")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 17, 0}, "6110")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 17, 18, 19, 20, -20, -19, 13, -18, -17, -16, -15, -14, -13}, "-950")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20}, "4756")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, 20, -15}, "-1267")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{1, -2, 3, 5, -6, 7, -8, -7, 9, -10, -13, 11, -12, 20, -14, 11}, "973")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{6, 7, 8, 9, 49, -13, 10, 11, -13, -14, -15, -16, -17, -17, 49, 49}, "118569")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{-2, -3, -4, -5, -7, -8, -9, -10, -11}, "-1589")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{1, -2, 3, 5, -6, 7, -8, 9, -10, -13, 11, -12, 20, -14, -2, -6, 5}, "-396")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{3, 6, 1, 8, 0, 8, -9, -3, 10, 11, 1}, "1288")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, 49, 11, 19, 49, 49}, "-1623")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{1, 1, 1, 1, -9, 1, 2, 2, 2, 2, 2, -3, -3, -3, 92, -3, -4, 4, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5, 5, 92}, "8039")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{1, -2, 3, -4, -2, 5, 7, -8, 9, -10, -12, 14, -14, 1}, "1084")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{1, 6, 1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -5, 92, 11, 5, 5, 5, 1, -3, 2}, "778938")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -1, 0, 2, 16, 0}, "5819")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{3, 6, 8, 7, 0, 8, -3, 10, 10, 10}, "1199")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{-15, 1, -2, 3, -14, 5, -6, -8, 9, -10, 11, -12, 13, -14, 58}, "-1437")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0, 6}, "6662")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{2, 2, 2, 12, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "431")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{1, -2, 3, -4, 5, -6, 7, -14, -8, 9, -10, 11, -12, 13, -14, 13}, "54")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{-12, -17, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, -17}, "976855")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, 9, -10, 12, -12, 14, -14, 1}, "343")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{2, 6, -10, 1, 8, 21, -9, -3, 10, 11}, "1733")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{1, -2, -5, -4, 6, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 10}, "1259")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -12, -4, 11, 12, 13, 14, 15, 17, 18, 19, 20, -20, -19, 13, -18, -17, -16, -15, -14, -13, -4}, "-4910")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{-12, -15, -13, -17, 20, 33, 82, 49, 39, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 88}, "1251128")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -17, -17, -17, 49, 19, 49, 9}, "728")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 88}, "852811")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, -1, 94, 50, 50, 64}, "841783")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{1, -2, -5, 2, -4, 5, -6, 7, -10, -8, 9, 5, -10, 11, -12, 13, -14}, "-3416")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{6, 7, 8, 9, 14, 11, -13, -14, -15, -16, -17, -17, 49, 13, 7}, "2310")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, 18, 19, 20, 19, 18}, "-1096")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{3, 6, 2, 1, 7, 8, -9, -3, 3, 11, 11}, "606")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{2, 3, 4, 5, 12, 6, 7, 8, 10, 11, 13, 2}, "2963")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{-12, -15, -17, 20, 33, 49, 40, 45, 49, 48, 49, 50, 58, 21, 82, 72, 80, 82, 88, 94, 50}, "811766")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "7960")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{94, 6, 1, -4, 8, 21, 8, -9, -3, 10, -9}, "9511")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{6, 7, 8, 9, 11, -16, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10}, "-4297")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 19, 19, 20, -15}, "-1230")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{6, 7, 8, 9, 10, -13, -14, -15, -16, -17, -17, 49, 19, -14}, "-2128")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{11, 4, 6, 2, 1, 7, 8, -9, -3, 3, 11, 11, -9}, "283")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{6, 15, 7, 8, -9, -3, 4, 11, 7}, "-240")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{1, 1, 1, 1, 2, 48, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "316")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, 19, -15}, "809")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 58, 9, 64, 72, 80, 82, 88, 92, 94, 88}, "852750")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{1, -4, -2, 5, -6, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1}, "839")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{3, 6, -10, 1, 8, 21, 8, -9, -3}, "567")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{6, 7, 8, 9, 10, 12, 12, -14, -15, -16, -17, -17, 18, 19, -16, 20, -16}, "-5248")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{0, 0, 0, -5, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11, 0, 0, 0, -11, 0, 0, 1, 2, 3, 4, -11, 5, 7, 9, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 2}, "10989")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "4568")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{1, -2, -5, -4, 5, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 10, 13}, "3365")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{3, 6, 1, -9, -3, 4, 7}, "123")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 9, 64, 72, 80, 82, 88, 92, 94, 88}, "950912")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{40, -19, 6, 1, 7, 8, -9, -3, 4, 11, 11, 6}, "2219")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{73, 1, 1, 1, 1, -9, 1, 2, 2, 2, 2, 45, 2, -3, -3, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5}, "13845")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 16, 0, 0, 19}, "6437")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{73, 1, 1, 1, 1, -9, 1, 2, 2, 2, 2, 45, 2, -3, -3, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5, -3}, "13818")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{1, -2, -5, -4, 5, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 10, 13, 13}, "3378")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{3, 7, 8, 7, 0, 8, -9, -3, 10, 10}, "1259")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 11, -12, 11, 13, -14, 92, -10, 13}, "-2685")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 9, 72, 80, 82, 88, 9, 92, 94, 50}, "1468798")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 1, 2, 20, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0}, "6213")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 20, -14, -14}, "1378")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 1}, "7110")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{6, 7, 8, 9, 10, 10, -13, -15, -16, -17, -17, 94, 49}, "-33")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 18, 19, -16, 20, -16}, "7288")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{2, 2, 2, 2, 2, 3, 3, 3, -9, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 4, 5, 3}, "-345")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{1, -14, 1, 1, 1, 2, 2, 2, 2, 1, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1}, "5389")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{6, 7, 8, 9, 5, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20}, "-1790")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{1, -2, -5, 2, -4, 5, -6, 7, -10, -8, 9, 5, -10, 11, -12, 13, -14, 2}, "-3414")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20}, "5803")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 58, 9, 64, 72, 80, 82, 88, 92, 94, 88, 50}, "977750")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 64, 72, 80, 82, 88, -1, 94, 50}, "852561")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{1, -2, 3, -4, -2, 5, 7, -8, -10, -12, 14, -14, 1}, "-799")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{1, -2, 3, -4, -2, -5, -8, 9, -10, -12, 14, -14, 1}, "-777")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 0, 70, 64, 72, 80, 82, 19, 92, 94, 50, 88}, "1502257")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0}, "5395")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{-3, 3, 6, 8, 7, 8, -3, 10, 10}, "1452")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{-3, 3, 6, 8, 7, 8, -3, 10, 10, 10}, "1552")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5}, "238")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 18, 19, 20, -17}, "-5465")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{1, -2, 3, 40, -6, 7, -8, -7, 9, -10, -13, 11, -12, 20, -14, 11, -6}, "2332")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{-12, 13, -17, 20, 33, 37, 49, 40, 45, 49, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50}, "1307016")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{6, -10, 1, 8, 21, 8, -9, -3, 8}, "9950")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{0, 0, 0, 0, 0, 0, 0, 0, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "17078")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{3, -16, 0, 6, 19, 1, 7, 6, 10, 4, 11, 4}, "7975")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{2, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14}, "1247")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{0, -5, 14, -1, -11, -15, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 3, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13, 14}, "8346")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{1, -2, 3, -4, 5, -6, 7, 39, -8, 9, -3, -10, 11, -12, 13, 4, -14, -12, 1}, "-2836")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 11, 17, 13, -14, 92, -10, -6}, "778626")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{-12, -15, -17, 20, 33, 37, 49, 39, 45, 48, 49, 50, 58, 70, 64, 72, 80, 46, 82, 88, 92, 94, 50, 88}, "1447656")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{1, 16, 3, -6, 7, -8, 9, -10, 11, -12, 20, -14}, "1943")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{-12, -15, -18, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 9, 72, 80, 82, 88, 9, 92, 94, 50, 58}, "1468855")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 58, 9, 64, 72, 80, 82, 88, 92, 94, 88, 50, 88}, "985494")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []int{1, 6, 1, 1, -3, 1, 1, 2, 2, 2, 2, 2, -3, 72, 20, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1}, "778842")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -14, -15, -16, 20, 0, -17, 18, 18, -16, 20, -14, 6, -17}, "6109")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{1, -4, -2, 5, -6, 20, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1}, "-417")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 2, 16, 0, 12}, "13566")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []int{2, -9, 2, 2, 12, 2, 4, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5}, "2003")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{0, 0, 0, -5, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11, 0, 0, 0, -11, 0, 0, 1, 2, 3, 4, -11, 5, 7, 9, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 2, 21}, "11010")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, -15, 49, 19, 49, -16, -16}, "-3273")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{3, 6, 1, 0, -9, -3, 10, 11}, "-605")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, 4, -14, -12, -5}, "-1625")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{-12, -17, 87, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, -17}, "847962")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -14, -15, 12, -16, 0, -17, 18, 19, -16, 20, 8}, "6537")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{0, 0, 0, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, -11, 5, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "55805")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{-12, -15, -17, 20, -1, 33, 49, 40, 45, 49, 48, 49, 50, 58, 64, 82, 72, 80, 82, 88, 92, 94, 50}, "1273668")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{6, 7, 8, -15, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 49, -16, 19}, "6552")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{1, -2, 3, -4, 5, -12, -6, 7, -8, 9, -10, 11, -12, 20, -14, 11}, "15")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{1, 1, 1, 1, 1, 2, 2, 1, 2, -15, -3, -3, -3, -3, -3, -4, -4, -3, -4, 92, 5, 5, 5, 5, 5}, "484")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{3, 6, 1, -9, -3, 4, 6}, "110")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{1, 1, 1, 1, 2, 48, 2, 2, 1, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "309")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{6, 7, 8, 9, 9, 11, -13, -14, -15, -16, -17, -17, 18, 19, 20}, "-1763")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{1, 1, 2, 1, 2, 14, 48, 2, 2, 1, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "781050")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{6, 7, 8, -3, -18, 10, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10}, "173")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 9, 72, 80, 82, 88, 9, 92, 94, 50, 72}, "1468870")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 71, 64, 72, 80, 82, 88, 92, 93, 50}, "847822")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{-15, -17, 20, 33, 37, 41, 40, 45, 48, 50, 58, 70, -15, 64, 72, 80, 82, 88, 92, 94, 88, 49}, "1417524")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{-12, -17, 20, 33, 37, 40, 45, 48, 50, 58, -18, 64, 72, 80, 82, 88, 92, 94, 50, -17}, "976767")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{3, 0, 6, 19, 7, -9, -3, -4, 11, 4}, "2062")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{-12, -14, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 82, 88, -1, 33, 94, 50, 50}, "973147")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{3, 6, 1, 7, 8, -9, -3, 4, 11, 11, 6}, "2039")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{1, 7, -2, 3, -4, -2, 5, -6, 7, -5, -8, 3, 9, -10, 11, -12, 14, -14, 1}, "3288")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{6, 7, 8, 9, 11, -16, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10, -16}, "-4313")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{3, 6, 2, 1, 7, 8, -9, -3, 4, 11, 11, 3}, "646")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{0, 0, 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 73, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 2, 16, 0, 12}, "18895")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 13, -14, -12, -2}, "1153")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -4}, "163")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5}, "296")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{0, 0, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 8, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20}, "5844")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{1, -2, 3, -4, 5, -6, 7, -8, 5, 9, -10, 11, -12, 7, -14, -12}, "666")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, 88, 9, -10, 11, -12, 14, -14, 1}, "-2350")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 18, 19, -15}, "808")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{13, -2, 3, -4, 5, 7, -8, 9, -10, 11, -12, 13, -14, -13, -12}, "-316")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "6675")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{2, 16, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 3, 4, 4, 5, 5, 5, 5, 5, 4}, "366")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 14, 16, 17, 18, 19, 20, 21, 0}, "7108")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{1, -2, 3, -4, -6, 7, -5, -8, 9, -10, 11, -12, 13, -4}, "819")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{5, -2, 3, -9, -4, 5, -6, 7, -14, -8, 9, -10, 11, -12, 13, -14, 13}, "-75")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -14, -15, -16, 20, -1, -17, 18, 18, -16, 20, -14, 6}, "5819")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{1, -2, -5, -4, 5, -6, 7, -8, 5, -10, 11, -12, 13, -14, 10, 13, 13, 7}, "2932")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{-12, -17, 20, 33, 37, 40, 45, 48, 50, 58, -18, 64, 1, -4, 80, 82, 88, 92, 94, 50, -17}, "874750")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19}, "-1512")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 0, -15, 64, 72, 80, 82, 19, 92, 94, 50, 88, 70}, "1502242")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []int{6, 7, 8, 9, 49, 10, 11, -13, -14, -15, -16, 71, -17, 49, 49, -13}, "115991")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{-2, -3, -4, -5, -7, -12, -8, -10, -10, -11}, "-1158")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{-12, -4, -2, 5, -6, 7, -5, -8, 9, -10, 11, -12, 14, -14, 1, 11}, "1103")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{2, 2, 2, 2, 2, 3, 3, 3, -9, 3, 3, 4, 4, 4, 4, 4, 5, 5, 4, 5, 3}, "-460")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{3, 46, 94, 6, 1, -4, 8, 21, 8, -9, -3, 11, -9}, "949")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{-12, -15, -17, 20, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94}, "874927")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{1, -2, -5, 2, -4, 5, -6, 7, -10, -8, 9, 5, 48, 11, -12, 13, -14}, "-1212")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, -17, 18, 19, 20, 21, 0}, "9123")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{-13, -15, -17, 20, 33, 73, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 94, 50, 45}, "787111")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{6, 8, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, -11, 20, 20}, "6878")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{-12, -17, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, -17, 72}, "1350103")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{6, 7, -17, 50, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 49, -16, 19}, "3572")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{1, 1, 1, 1, 1, 1, 1, 2, 2, 2, -3, -3, 18, 72, -3, -2, -3, -3, -4, -4, -4, 92, 5, 5, 5, 1, 1, -3, 72}, "382088")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 33, 88, 92, 94, 50}, "1554989")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{-12, -15, -17, 20, 33, 36, 49, 39, 45, 48, 49, 50, 58, 70, 64, -13, 80, 46, 82, 88, 92, 94, 50, 88, 36}, "1443936")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{3, -16, 6, 19, 7, -9, -3, 4, 11, 4, -16}, "2038")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 82, 87, -1, 33, 94, 50, 50, 33}, "950210")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{1, -2, 3, -4, 5, -6, 7, 5, -5, -8, 9, -10, 11, -3, 13, -14, -4}, "392")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{-3, 3, 6, 8, 6, 8, -3, 10}, "325")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{1, 7, 8, 9, 10, 12, -13, -14, -16, -17, -17, 18, 19, -16, 20, 7}, "-2128")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{6, 7, 45, 8, 37, 10, 11, -13, -14, -16, -17, 49, 19, 45}, "48873")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{1, -2, 3, -4, 5, -6, 7, 39, -9, 9, -3, -10, 11, -12, 13, 4, -14, -12, 1}, "-3053")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{3, -16, 6, -8, 19, 7, -9, -3, 4, 11, 4, -16}, "7180")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{1, -2, -5, -4, 5, -6, 7, -8, 9, 2, 5, -10, 11, -12, 13, -14, 10, 13}, "2229")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{3, 6, 1, 8, 21, 8, -9, -3, 10, 11, 1}, "10549")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, -20, 20, 10}, "-4331")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{6, 7, 8, 9, 11, 12, -13, -14, -15, -16, -17, -17, -15, -15, 18, 19, -16, 20, 10}, "-4910")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{6, 7, 8, 9, 10, 10, -13, -15, -16, -17, -17, 49}, "-2479")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 81, 82, 88, 92, 94, 50, -17}, "848132")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{3, 6, 1, 8, 0, 8, -9, -3, 10, 11, 0}, "1287")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{1, 1, 2, 2, 2, 14, 48, 2, 2, 1, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5, -3}, "781050")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -16, -4, 11, 12, 13, 14, 15, 17, 18, 19, 20, -20, -14, -19, 13, -18, -17, -16, -15, -14, -13, -4}, "-5442")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{1, -2, -5, 2, -4, 6, -6, 87, 7, -8, 9, 5, -10, 11, -12, -14, 10}, "1779")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{7, 8, 9, 10, 11, -14, -15, -16, -17, -17, 49, 19, 49}, "-463")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{6, 7, 8, 9, 10, 10, -13, -15, -16, -17, -17, 94, -2, 49}, "-2381")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{3, 6, 1, 7, 16, 8, -9, -3, 10, 11}, "5368")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{3, -16, 0, 6, 40, 19, 7, -9, 10, 4, 11, 4}, "65119")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, -11, 20, 20}, "-1371")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 0}, "7128")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10, -13}, "-4614")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{-2, 3, -3, 7, -8, 9, -10, 11, -12, 20, -14}, "-1681")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, 9, -10, 12, -12, 14, -14, 1, 12}, "355")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{0, 0, 73, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, 0, 2, 16, 0, 2}, "7204")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{-12, -17, 20, 33, 37, 40, 45, 48, 50, 58, -18, -6, 1, -4, -13, 82, 88, 92, 94, 50, -17}, "874587")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{6, 7, 8, 9, 37, 11, 11, -13, -14, -15, -16, -17, 49, 19}, "50772")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{-12, -15, -17, 20, 33, 37, 40, 45, 4, 49, 50, 58, 64, 72, 80, 82, 88, -1, 94, 50}, "742033")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -7, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "778724")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{-12, -15, -17, 20, 33, 36, 40, 45, 48, 49, 50, 58, 70, 64, 9, 72, 80, 82, 88, 9, 92, 94, 72, 40}, "1468859")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 10, 5, -10, 11, -12, 13}, "-313")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{3, 6, 8, 7, 0, 8, -9, -3, 10, 10, 10, 7}, "1275")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []int{2, 2, 2, 2, 2, 39, 3, 4, 3, 3, -9, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 3, 4, 3, 5}, "404")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{-15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, -15, 64, 72, 80, 82, 88, 94, 88, 50}, "866501")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 49, 48, 49, -7, 58, 82, 70, 64, 72, 80, 82, 88, -8, 92, 94, 50}, "1090559")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{2, 2, 2, 2, 2, 3, 3, 3, -9, 2, 3, 4, 4, 4, 4, 4, 5, 5, 4, 5, 3}, "-465")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 14, 21, 0, 7, 0}, "1422")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{-12, -15, -17, 20, 33, 37, 39, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 88}, "722597")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{6, -12, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, 49, 19, 49}, "859")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []int{6, 7, 8, 9, 10, 11, 12, 21, -14, -14, -15, -16, 20, 0, -17, 18, 18, -16, 20, -14, 6, -17}, "6143")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{1, -2, 3, 5, -6, 7, -8, 9, -10, -13, 11, 20, -2, -6, 5}, "-906")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 73, 11, 19, 49}, "5650")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 3, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 12, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0}, "6132")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{1, -2, -6, 3, -4, 5, -6, 7, -5, -8, 9, -10, 11, -12, 13, 4, -14, -12, -5, 4, -12, -6}, "-4357")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{6, 1, 8, 21, 8, -9, -3, 10, 11}, "2339")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{6, 7, 8, 9, 10, 11, 41, -13, -14, -15, -16, -17, 18, 19, 20}, "622")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{3, 6, -10, 21, 8, -9, -3, 6}, "964")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 19, 49, 49}, "3015")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{6, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, -17, 49, -16, 19}, "902")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{1, 1, 1, 1, 1, 2, 2, 1, 2, -4, -3, -3, -3, -2, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "275")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{1, 1, 1, -3, 1, 1, 2, 2, 2, 2, 2, -7, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5}, "8465")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{1, -2, 3, 5, -5, 7, -8, -7, 9, -10, -13, 11, 20, -14, 11, 3}, "1199")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{2, 3, 4, 5, 12, 6, 7, 8, 10, 11, 12, 2}, "2962")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{1, -2, -5, -3, 2, -4, 5, -6, 7, -8, 9, 5, -10, -12, 13, 20, -6, -10}, "722")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -4, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0}, "4420")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{1, -2, -5, 7, -4, 5, -6, 7, -8, 10, 5, -10, 11, -12, 13, -14, 92, -10}, "778606")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{6, 7, 8, 9, 10, 11, -13, -15, -16, -17, -17, 18, 19, -11, 20, 20}, "-1739")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{6, 7, 8, -3, -18, 10, 11, 12, -13, -14, -15, -16, -17, -17, -15, 18, 19, -16, 20, 10, -16}, "-3923")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{-12, -15, -17, 20, 33, 49, 40, 45, 48, 49, 48, 49, 50, 58, 64, 82, 72, 80, 82, 88, 92, 94, 50}, "1328293")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{3, 6, 1, 8, 0, -1, 8, -9, -3, 10, 11, 0}, "218")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{1, 6, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 11, 5, 5, 5, 1, -3, 71}, "783979")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{6, 7, 8, 9, 10, 11, -13, -14, -12, -16, -17, -17, -15, 49, 19, 49, -16, -16, -16}, "-1370")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{6, 7, 8, 9, 11, 12, -13, -14, -15, -16, -17, -17, -15, -15, 18, 19, -16, 20, 10, -13}, "-4923")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{-12, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 10}, "876701")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{2, 3, 4, 5, 12, 6, 7, 8, 10, 11, 13}, "2961")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{1, -2, 3, -6, 7, -8, 9, -10, -13, 11, -12, -4, -14, 7}, "-1445")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{2, 2, 2, 12, 2, 3, 3, 3, 3, 11, 4, 4, 4, 4, 4, 5, 5, 5, 5}, "535")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 19, 19, 20, -15, -15, 7, -15}, "-4373")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, -12, 88, 9, -10, 11, -12, 14, -14, 1, 9}, "3043")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{2, 3, 4, 5, 12, 6, 7, 8, 10, 11, 12, 2, 5}, "2987")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{2, 2, 2, 2, 3, 3, 3, -9, 2, 3, 4, 4, 4, 4, 4, 5, 5, 4, 5, 3}, "273")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{3, 6, 7, 0, 8, -9, -3, 10, 11}, "1875")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 4, 5, 6, 7, 8, -16, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 0}, "7395")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "7040")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -1, -1, 2, 17, 0}, "7135")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{2, 3, 11, 4, 5, 12, 6, 7, 8, 10, 11, 12, 2}, "853")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 58, 9, 64, 72, 80, 64, 82, 88, 92, 94, 88, 50, 88}, "1403708")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{1, 14, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -2, -3, -4, -4, -14, -4, -4, -4, 5, 5, 5, 5, 5}, "-13")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{0, 0, 0, -5, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11, 0, 0, 0, -11, 0, 0, 1, 2, 3, 4, -11, 5, 7, 8, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 1}, "10245")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{1, -2, 3, -4, -2, 9, -6, 7, -8, 9, -10, 12, -12, 14, -14, 1, 12}, "1506")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{-2, -3, -4, -5, -7, -8, -9, -9, -11}, "-1588")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{6, 7, 8, 9, 11, 12, -13, -14, -15, -16, -17, -15, -15, 18, 19, -16, 20, 10, -13}, "7176")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []int{1, 1, 37, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "203")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{1, -2, 3, -4, -2, 9, -6, 7, -8, 9, -10, 12, -12, 14, 9, -14, 1, 12}, "9")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 73, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "398574")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 1, 2, 20, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0, 0}, "15391")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 9, 11}, "604")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{1, 7, 8, 9, 10, 7, 12, -13, -16, -17, -17, 18, 19, -16, 20, 7}, "-2157")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 73, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "18980")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{-15, 1, -2, 3, -14, 5, -6, -8, 9, 11, -12, 13, -14, 58}, "-1373")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 4}, "314")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{3, 6, 7, 8, -9, -3, 4, 11}, "-619")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 20, 0, 0, 0, 0, 0, 0, 1, 2, 20, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0}, "6575")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{6, 7, 8, 9, 10, 11, -13, 19, -15, -16, -17, 19, 19, 20, -15, -15, 7, -15}, "-867")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{-13, -15, -17, 20, 33, 73, 37, 40, 45, 48, 49, 50, 70, 64, 72, 80, 82, 88, 94, 50, 45}, "794387")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{1, 1, 1, 1, 1, 2, 1, 2, 2, 2, -3, -3, 72, -3, -2, -3, -3, -4, -4, -4, 92, 5, 5, 5, 1, 1, -3, 1}, "783908")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{1, -2, 3, 3, -4, 5, -6, 7, -5, -8, 9, 11, -12, 13, -14, 1, -14, 7}, "-2639")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{-15, -17, 20, 33, 37, 41, 40, 45, 48, 50, 58, 70, -15, 64, 72, 80, 82, 88, 92, 94, 88, 80, 49}, "1421572")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{1, -2, -5, 2, -4, 5, -6, 7, -8, -8, 9, 5, -10, -12, 13, -14}, "-155")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{1, 6, 1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, 72, -3, -3, -4, -4, -5, 92, 11, 5, 5, 5, 1, -3, 2}, "1527")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{1, -2, 3, -4, -2, 9, -6, 7, -8, 9, -10, 12, -12, 14, 9, -14, 12}, "1724")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -18, -1, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0}, "7919")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{1, -2, -5, -4, 5, -6, 7, -8, 9, 5, -10, 11, -12, 13, -14, 10, 13, 13, 5}, "3403")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{-12, -12, -15, -17, 20, 33, 36, 40, 45, 48, 49, 50, 58, 70, 64, 9, 72, 80, 82, 88, 9, 92, 94, 72, 40, 49}, "498030")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{1, -2, -5, 2, -4, 5, -6, 7, -10, -8, 9, 5, 48, 11, -12, 13, -14, -6}, "-1218")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{2, 3, 4, 5, 12, 6, 16, 8, 10, 11, 12, 2, 5}, "3194")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, -8, 20, 20}, "6880")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, 72, -3, -3, -3, -4, -4, -4, 92, 5, 5, 5, 5, 1, 1, -3, -3}, "8665")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{2, 3, 4, 5, 12, 6, 7, 8, 10, 11, 12, -16, 5, 12}, "2981")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{6, 7, 8, 9, -18, -13, 19, -15, -16, -17, 19, 19, 20, -15, -15, 7, -15}, "-12092")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{6, 15, 7, 8, -9, 4, 11, 7}, "-475")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{-15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, -15, 64, 72, 80, 82, 88, 92, 94, 88, 50, 20}, "1425127")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{1, -2, 3, -4, -2, 9, -6, 7, -5, -8, -10, -12, 88, 9, -10, 11, -12, 14, -14, 1, 9}, "7055")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{-12, -15, -17, 20, 33, 37, 49, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 50, 88, 58, 33}, "836749")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{6, 7, 8, 10, -13, -14, -15, -16, -17, -17, 49, 19, -14}, "-6211")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0, 2}, "6164")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{0, 0, 0, -5, 0, 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -11, 0, 0, 0, -12, 0, 0, 1, 2, 3, 4, -11, 5, 7, 9, 0, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 2, 16}, "11004")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 49, 73, 11, 19, 49, 11}, "6981")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{1, -2, 3, 5, -6, 7, -8, -6, 9, -10, -13, 11, -12, 20, -14, -2, -6, 5}, "646")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{-12, -15, -17, 20, 33, 49, 40, 44, 49, 48, 49, 50, 58, 64, 82, 72, 80, 82, 88, 92, 94, 50}, "1519890")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, -9, 0, 2, 16, 0, 0}, "6157")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, 18, 19, 20, 19, 18}, "-1347")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{-12, -15, -17, 20, 33, 49, 40, 44, 49, 48, 49, 50, 58, 82, 64, 82, 72, 80, 82, 88, 92, 94, 50}, "1336142")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []int{1, -2, 3, 5, -6, 7, -8, 9, -10, -13, 82, 11, 20, -2, -6, 5}, "-430")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{1, -2, 3, 3, -4, 5, -6, 7, -5, -8, 9, 11, -12, 13, -14, 1, -14, 7, 1}, "-2638")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{1, -2, 3, -4, 5, -6, 7, -5, -8, -3, -10, 11, -12, 13, 4, -14, -12}, "-1692")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 20, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0}, "14114")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{1, 6, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 72, -3, -3, -3, -4, -4, -4, 92, 11, 5, 92, 5, 1, -3, 71}, "784066")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{6, 7, 8, 9, 10, 11, -13, -14, -15, -16, -13, -17, -17, 49, 19}, "-1494")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{2, 2, 2, 2, 2, 3, 3, 3, -9, 3, 3, 4, 4, 4, 4, 5, 5, 5, 4, 5, 3}, "-451")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{94, 6, 1, -4, 8, 21, 8, -9, -3, 10, -9, 1}, "9512")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -12, -4, -7, 12, 13, 14, 15, 17, 18, 19, 20, -20, -19, 13, -18, -17, -16, -15, -13, -4}, "-2818")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []int{70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 73, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 0, 7, 0, 0}, "18980")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -12, -4, 11, 12, 13, 14, 15, 17, 18, 19, 20, -20, -19, 13, -18, -17, -16, -15, -14, -13, -4, 14}, "-4714")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{3, 6, -10, 5, 1, 8, 3, 8, -9, -3}, "-664")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{7, 8, 9, 10, 3, 48, -13, -14, -15, -16, -17, -17, 49, -16, 19}, "-353")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{1, 6, 1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, 72, -3, -3, -4, -4, -5, 92, 11, 5, 5, 5, -5, 1, -3, 2}, "1554")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{6, 7, 8, 6, 10, 11, 12, -13, -14, -15, -16, -17, -17, 18, 19, -16, 20, -16}, "7243")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{6, 7, 8, 9, 10, 12, 12, -13, -14, 87, -15, -16, -17, -17, 18, 19, -16, 20, 7}, "2693")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{1, -2, -3, 3, 3, -4, 5, -6, 7, 33, -5, -8, 9, 11, -12, 13, -14, 1, -14, -6}, "-838")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{1, -2, 3, -4, -2, 5, -6, 7, -5, -8, 9, -10, -12, 14, -14, 1}, "141")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{1, 1, 1, 1, 2, 48, 2, 2, 1, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5}, "284")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{3, 6, 1, 8, 0, -9, -3, 11, 11}, "1422")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{7, 8, 9, 10, 11, -13, -14, -15, -16, -17, -17, 18, 19, -11, 20, 20, -13}, "-3568")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{6, 7, 8, 9, 10, 12, -13, -14, -15, -16, -17, -17, 18, 19, 20, 12}, "-1347")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{1, 1, 1, 1, -9, 1, 2, 2, 2, 2, 2, 5, -3, -3, -3, -3, -3, -4, -4, -4, -4, 92, 5, 5, 5, 5, 5, 5}, "7764")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 49, 50, 58, 70, 64, 72, 81, 82, 88, 92, 94, 50, -17, 48}, "848180")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []int{6, 7, 8, 9, 10, 12, -13, -14, -15, -16, -17, -17, 18, 19, 20, 12, 8}, "-835")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []int{1, -2, -5, 3, -4, -2, 5, -5, -8, 9, -12, 14, -14, 1}, "-275")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{3, -16, 0, 6, 40, 19, 7, -9, 10, 4, 11, 4, 19}, "65480")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{3, 6, 1, 8, 0, 8, -9, -2, 10, 1}, "1168")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{2}, "4")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{5}, "25")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{1}, "1")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{-1, -2, -3, -4, -5}, "-113")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{1, -2, 3, -4, 5}, "143")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{1000000000, -1000000000, 2000000000, -2000000000, 3000000000, -3000000000}, "27000000004999999998000000000")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{0, 0, 1}, "1")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{0, -5, 0, -5, 0}, "20")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{1000000, 2, 1000000}, "1000001000002")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2}, "56")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{3, 6, 1, 7, 0, 8, -9, -3, -8, 11, 3}, "-237")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2}, "169")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 4}, "353")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "151")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5227")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 10, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5825")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14}, "-719")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 18}, "5113")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5227")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, -16, -17, 19, 19, 20, -14, 10}, "-2523")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "160")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, 10, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2}, "182")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{1, -2, 3, -4, 5, -6, -6, 7, -8, 9, -10, 11, -12, 13, -14}, "-107")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, -12, 14, 8, -14}, "1196")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{3, 6, 1, 7, 0, 8, -9, -3, -8, 11, 4}, "-236")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "174")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{3, 6, 1, 7, 0, 8, -3, -8, 11, 4}, "1421")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14}, "1852")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{0, -2, 3, -4, 5, -6, -6, 7, -8, 9, -10, 11, -12, 13, -14}, "-108")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13, -16}, "-599")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{1, 7, 0, 8, -3, -8, 11, 4, 7, -3}, "514")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, -16, -17, 19, 19, 20, -14, 10, 12}, "-2379")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5}, "413")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "159")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{0, -2, -4, 5, -6, -6, 7, -8, 9, -10, -12, 13, -14}, "864")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94}, "852723")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{6, 7, 8, 9, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 19}, "-760")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20}, "-5127")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 0, 4, 4, 4, 5, 5, 5, 5, 5, 4}, "405")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{1, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5}, "410")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{6, 1, 7, 0, 8, 1, -3, -8, 11, 4, 3, 1}, "1909")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5088")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{6, -16, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20}, "11401")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{2, 3, 4, 5, 6, 88, 7, 8, 9, 10, 11, 12, 13, 14}, "1432")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9, -11, -11}, "-697")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{3, 6, 1, 0, 8, -9, 5, -8, 11, 4}, "1883")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{-3, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, -3}, "169")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 17}, "6106")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 12, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5792")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{6, 9, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14}, "-2848")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "162")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -16, -17, 19, 19, 20, -14, 10, 11}, "1089")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5088")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{1, -2, 3, -4, 5, -6, 7, -8, 12, 9, -10, 11, -12, -13, 14, 8, -14}, "-547")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{6, 9, -16, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14}, "11492")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{-12, -15, -8, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, -5, 92, 94}, "171135")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{1, 1, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5}, "1164")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{-3, -5, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, -3, -4}, "159")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{40, 3, 6, 1, 0, 8, -9, 5, -8, 11, 4, 8}, "1325")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, -4, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "154")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{6, 9, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 18, -16, -14, -14}, "-5546")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{1, -2, 3, -4, 5, -6, -6, -19, -8, 9, -10, 11, -12, 13, -14}, "-133")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{1, 20, 3, -4, 5, -6, -6, 7, -8, 9, -10, 11, -12, 13, -14, -12}, "59")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{1, 20, 3, -4, 5, -6, -6, 7, -8, 9, -10, 11, -12, 13, -14, -12, 3}, "86")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{3, 6, 1, 7, 0, 7, -9, -3, -8, 11, 3}, "-238")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{40, 3, 1, 0, 8, -9, 5, -8, 11, 4, 8}, "3479")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{1, 7, 0, 8, -3, -8, 11, 4, 7, -3, 1}, "515")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{3, 6, 1, 7, -1, 8, -9, -3, -8, 11, 3}, "-238")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{1, 20, 5, 3, -4, 5, -6, -6, 49, 7, -8, 9, -10, 11, -12, 13, -14, -12, 3, 5}, "115231")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{4, 3, 6, 1, 0, 8, -9, 5, -8, 11, 4}, "-267")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "170")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{3, 6, 2, 7, 0, 7, -9, -3, -8, 11, 3}, "-237")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, 37, 13, -14}, "1210")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 2}, "146")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -9, -17, 18, 19, 20}, "-5120")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -16}, "-858")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "6380")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 4, 4, 0, 4, 4, 4, 5, 5, 5, 5, 5, 4}, "356")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -16, -16, -17, 18, 19, 20}, "2765")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -9, -17, 18, 19, 20, 19}, "1739")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{6, 7, 8, 9, -16, 10, 10, 12, -13, -14, -15, -9, 7, -17, 18, 50, 19, 20, 19}, "3923")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5154")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []int{1, 1, 6, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, 6, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, 1}, "-4")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{72, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "5158")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{3, 6, 1, 7, 0, 8, -3, -8, 11, 4, 0}, "1421")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{0, -2, 3, -4, 5, -6, -6, 7, -8, -8, 9, -6, -10, 11, -12, -14}, "29")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 64}, "984729")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{3, 6, 1, 7, 0, 8, -3, -8, 11, 4, 10, 0}, "1431")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{1, 2, 2, 5, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5}, "445")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{1, 1, 33, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "196")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{1, 7, 0, 8, -3, -8, 11, 4, 7, -3, -3}, "511")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{1, 7, 0, 8, -8, 11, 4, -3, 0}, "-416")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "7108")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "171")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{3, 6, 1, 7, 0, 8, -3, -8, 11, 6}, "1441")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{2, 4, 5, 6, 88, 8, 8, 10, 11, 12, 13, 14}, "683105")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{1, 13, 1, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5, -3}, "102")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -16, -16, -10, 18, 19, 20}, "2772")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9, -11, -11, -1}, "-698")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{1, -2, -4, 5, -6, -6, -19, -8, 9, -10, 11, -12, 13}, "1148")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, -16, -17, 19, 19, 20, -14, 10, 6}, "-2487")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{2, 3, 4, 5, 6, 88, 7, 8, 9, 10, 11, 12, 13, 14, 11}, "1443")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []int{3, 6, 1, 7, 0, -9, -3, -8, 11, 3}, "1397")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, 10, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2}, "245")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{1, -2, 3, -4, 5, -6, 7, -8, -10, 11, -12, -13, 14, 8, -14, 1}, "-535")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{4, -9, 3, 6, 1, 0, 8, -10, 5, -8, 4}, "294")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5890")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{6, 1, 7, 0, 8, 2, 1, -3, -8, 11, 4, 3, 1}, "173")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{6, 7, 8, 9, -16, 10, 10, 12, -13, -14, -15, -8, 7, -17, 18, 50, 19, 20, 19}, "3924")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{72, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, 2}, "5162")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14}, "1673")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 48, 58, 70, 64, 72, 80, 82, 88, 92, 94, 64}, "852591")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "173")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, -4, 5, 5, 5, 5}, "-22")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 7}, "1901")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{3, 6, 1, 7, 0, 8, -9, -3, -8, 11, 3, 1}, "-236")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{1, -2, -7, -4, 5, -6, 7, 9, -10, 11, 37, 13, -14}, "-448")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, 37, 13}, "1224")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 6, 10, 11, 12, 13, 14, 15, 15, 17, 18, 19, 20, 21}, "5108")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{1, 3, -4, 5, -6, 7, -8, 12, 9, -10, 11, -12, -13, 14, 8, -14}, "1107")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 0}, "5869")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{1, 20, 5, 3, -4, 5, -6, -6, 49, 7, -8, 9, -10, 11, -12, 13, -14, -12, 3, 5, -8}, "114719")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{7, 8, 9, 11, 12, -13, 8, -15, -16, -17, 18, 19, 20, -14, 19}, "-1414")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 48, 50, 58, 70, 64, 72, 70, 80, 82, 88, 92, 94, 64}, "1515669")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{3, 6, 1, 7, 0, 8, -9, -3, 72, 11, 3, 1}, "373524")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{-12, -15, 48, -17, 20, 33, 37, 40, 45, 48, 48, 50, 58, 70, 64, 72, 70, 80, 82, 88, 92, 94, 64}, "1249597")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, 1}, "174")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{1, 1, 6, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, 6, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, 1, 2}, "-2")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{2, 4, 5, 6, 88, 8, 8, 10, 11, 12, 13, 14, 88}, "690849")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -16, -16, -10, 18, 19, 20}, "-5317")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2}, "170")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -17, -19, -18, -17, -16, -15, -14, -16}, "1411")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{6, 7, 8, 9, 10, 11, 12, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14, -13}, "-3911")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{1, 2, 2, 5, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5}, "429")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{0, -6, 14, -1, -11, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13, -16, -4}, "2639")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []int{3, 6, 1, 7, 0, 8, -9, -3, 72, 11, 3, 1, 72}, "378708")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -9, -17, 18, 19, 20, 9}, "-4391")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, -3, -3, -3, 0, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, 1}, "174")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{1, 1, 21, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5}, "101")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{3, 6, 1, 7, 0, -9, -3, -8, 11, 3, 7}, "1404")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{1, -2, 3, -4, 5, -6, 7, -8, -10, 11, -12, -13, 14, 8, 1, -8}, "-457")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{1, -2, -4, 5, -6, -6, -19, -8, -10, 11, -12, 13}, "-727")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 3}, "422")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{3, 1, 7, 0, 8, -4, -8, 11, 4}, "664")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{-7, 2, 4, 5, 6, 88, 8, 8, 10, 11, 12, 13, 14, 88}, "1886")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -16, -17, 18, 19, 20, 9}, "-823")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, 20, -16, -17, 19, 19, 20, -14, 10, 6, -17}, "3318")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{1, 1, -18, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5}, "1145")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{1, 1, 33, 1, 1, 1, 3, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "201")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{3, 6, 1, 7, 0, 8, -9, -3, -8, 11, -7, 4}, "-243")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{6, 7, 8, 9, 10, -16, 11, 12, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14, -13, -13}, "5230")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{6, 7, 8, 9, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 19}, "-1337")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 4}, "288")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 11, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5234")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{1, 1, 33, 1, 1, 1, 3, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, -20, 5}, "167")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{2, 3, 4, 5, 6, 88, 7, 8, 9, 10, 11, 12, 13, 58, 14, 11}, "1611")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{49, -2, 3, -4, 5, -6, 7, -8, -10, 11, -12, -13, 14, 8, -14, 1}, "1865")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{3, 6, 1, 7, 8, -9, -3, 72, 11, 3, 1, 72}, "2062")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, 20, -16, -17, 19, 19, 20, 10, 6, -17}, "8168")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{1, -2, 3, 80, 5, -6, 7, -8, 9, -10, 11, -12, 13, -14}, "7545")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -11, -11}, "-729")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{2, 4, 5, 6, 88, 8, 8, 10, 11, 12, 18, 13, 14, 88, 12, 13}, "683574")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{3, 6, 1, 7, 0, 8, -9, -3, 72, 11, 94, 1}, "373615")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{3, 6, 7, 8, -9, -3, 72, 11, 3, 1, 72}, "4649")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5}, "266")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{4, -9, 3, 6, 1, 0, 8, -10, 5, -8, 4, 4}, "298")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{1, 3, -4, 5, -6, 7, -8, 12, 8, -10, 11, -12, -13, 14, 8, -14, -4}, "826")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{3, 6, 1, 7, 0, 8, -9, 9, -3, 72, 6, 11, 3, 1, 72}, "5419")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{1, 1, 1, 18, 1, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5, -3}, "487")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 10, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 40, 20, 21}, "6285")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "7754")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "15940")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{3, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 4}, "293")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{1, 1, 1, 18, 1, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, -9, 5, 5, 5, -3}, "-350")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{3, 6, 1, 7, 0, -9, -3, 40, -8, 11, 3, 7}, "-276")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{0, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13, -16}, "4015")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 2, 2}, "148")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{1, 1, 21, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5, 5}, "126")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{3, 6, 1, 7, 0, 8, -9, -3, 72, 11, 70, 3, 1}, "373594")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, 15, -19, -18, -17, -16, -15, -13}, "-2958")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 48, 58, 70, 64, 72, -1, 80, 82, 88, 92, 94, 64, 72}, "989064")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []int{-12, -15, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, 82, 33, 92, 94}, "967719")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{3, 6, 1, 70, 0, 8, -3, -8, 11, 4, 10, 0}, "6282")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{3, 6, 1, 7, 0, 8, -3, -8, 11}, "1405")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{1, 1, 1, 1, 2, 2, 16, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, 1}, "567")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{3, 6, 1, 7, 0, -9, -3, 40, 11, 3, 7}, "1452")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{3, 1, 7, 0, 8, -4, -8, 11, 4, -3}, "673")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 3, 5, 5, 5, 5, 4}, "331")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{40, 3, 6, 1, 0, 8, -9, 5, -8, 11, 4, 8, 8}, "1389")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{1, -2, 3, 80, 5, -6, 7, -8, 9, -10, 9, 11, -12, 13, -14}, "7554")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "167")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{1, 1, 1, 1, 8, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2}, "493")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{-12, -15, -17, 20, 33, 37, 45, 48, 49, 58, 70, 64, 72, 80, 82, 88, 92, 94, 64, 64}, "955738")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 4, 11, -12, 13, -14}, "1165")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2, 5, -3}, "292")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{3, 6, 2, 7, 0, 7, -9, -3, -8, -6, 3, 2}, "-320")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, 18, -17, 18, 19, 20, -14, 18}, "-3243")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 6, 10, 11, 12, 13, 14, 15, 15, 17, 18, 19, 20, 21}, "13317")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{3, 6, 1, 0, 8, 13, -9, 5, -8, 11, 4}, "240")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{40, 3, 6, 1, -13, 8, -9, 5, -8, 11, 4, 8}, "-872")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{1, 13, 1, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5, -3, -3}, "75")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{3, 6, 1, 7, 8, -9, -3, 72, 3, 1, 72}, "749")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{1, 7, 0, 8, 1, -8, 11, 4, -3, 0}, "163")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{6, 7, -18, -15, 9, -16, 10, 11, 12, -13, -14, -15, -16, -16, -10, 18, 19, 20}, "10375")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, 9, -10, 11, -12, 13, -14}, "903")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{1, 1, 1, 18, 1, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 6, 5, 5, -9, 5, 5, 5, -3}, "-349")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{-12, -15, -17, 20, 33, 37, 40, 48, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94}, "958504")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{3, 6, 1, 7, 8, -3, -8, 11, 4, 10, 0}, "813")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2, 5, 15}, "309")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 6, 10, 11, 12, 13, 14, 15, 15, 17, 18, 19, 20, 21, 0, 6}, "13353")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{6, 7, -15, 8, 9, 10, -16, 11, 12, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14, -13, -13}, "-1023")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 4, 4, 0, 4, 4, 3, 4, 5, 5, 5, 5, 5, 4}, "423")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{0, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13, -16, 14}, "4211")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -9, -17, 18, 19, 20, 6, 12}, "-4892")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -9, -17, -4, 18, 19, 20}, "2818")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 11, 37, 13, -2}, "1222")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, -10, 11, -12, 13, -14}, "730")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, -10, 11, -12, 13, -14, -4}, "746")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{3, 6, 1, 7, 0, 8, -3, -8, 6, 11}, "411")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{88, 4, 3, 6, 1, 0, 8, -9, 5, -8, 11, 4}, "8047")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{3, 6, 1, 7, 0, 8, -9, 9, -3, 82, 11, 4}, "6875")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5380")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{72, 1, 1, 1, 1, 1, 2, 2, 2, 14, 2, -3, -3, -4, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "5350")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{1, -2, -4, 5, -6, -6, -19, -8, -11, 11, -13, 13, -6}, "-1023")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, -4, 5, 5, 5, 4}, "-31")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{1, 1, 33, 1, 1, 1, 3, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, -20, 5, 1}, "168")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{2, 4, 5, 6, 88, 8, 2, 9, 10, 11, 12, 13, 14, 88}, "682972")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{3, 6, 1, 0, 8, 13, -9, 5, -8, -9, 4}, "200")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{3, 6, 1, 7, -3, -8, 6, 11, 7}, "420")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, 15, -19, -18, -17, -16, -15, -13, 15}, "417")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, -10, 11, -12, 13, -14, -4, -12}, "-982")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []int{6, 7, 8, 9, 10, 11, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14, -13}, "-4043")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{8, -2, -4, 5, -6, -6, -19, 9, -10, 11, -12, 13}, "-647")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 11, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5234")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -17, -3, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5}, "436")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{3, 6, 1, 7, 8, -9, -3, 72, 11, 1, 72}, "2053")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{3, 6, 1, 7, 0, 8, -9, -3, -8, 11, 4, 11}, "-225")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -3, -3, -4, -4, -4, -4, -4, 5, 4, 5, 5, 5, 5, -3}, "167")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{2, 2, 2, 2, 4, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5}, "352")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{2, 4, 5, 6, 88, 8, 2, 9, 10, 11, 7, 12, 13, 14, 88}, "682953")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{1, -2, 3, 7, 5, -6, -8, 9, -2, -10, 11, 37, 13, 9}, "561")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{2, 3, 3, 5, 6, 7, 8, 9, 10, 11, 11, 12, 13, 14}, "1658")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{3, 6, 1, 7, 0, -9, -3, -8, 2, 11, 3}, "189")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, -10, 11, -12, 13, -14, -4, -12, 13}, "-969")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{20, -15, -17, 20, 33, 37, 40, 45, 48, 48, 50, 58, 70, 64, 72, 70, 80, 82, 88, 92, 94, 64}, "1515925")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, -16, -17, 19, 19, 20, -14, 10, 12, 8, 19}, "4488")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{1, 1, 1, 1, 1, 2, 2, 1, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, -4, -4, 5, 5, 5, 4}, "139")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{1, 1, 1, 18, 1, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, -1, 5, 5, -3}, "480")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{6, 7, 8, 9, 10, 11, 12, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14, -13, 18, 7}, "-3580")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{3, 6, 1, 7, 0, -9, -3, 40, 11, 3, 7, 6}, "1458")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{-12, -15, 48, -17, 20, 33, 37, 40, 45, 48, 48, 50, 58, 70, 64, 72, 70, 80, 82, 88, 92, 10, 64, 70}, "1240931")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{3, 6, 7, 7, -3, -8, 6, 11, 7}, "426")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{6, 9, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 18, 19, 20, -14, 18, -16, -14, -14, 10}, "-5446")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{1, -2, -7, 5, -6, 7, 9, -10, 11, 37, 13, -14}, "2578")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 6, 10, 11, 12, 13, 14, 15, 15, 17, 18, 19, 20, 21}, "5101")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{1, 1, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5, 1}, "1165")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{2, 4, 14, 5, 6, 88, 8, 2, 9, 10, 11, 7, 12, 13, 14, 88}, "9179")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -17, -16, -10, 18, 19, 20}, "-5318")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 13, -20, -19, -18, -17, -16, -15, -14, -16}, "-1643")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -11, -11, -3}, "-720")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{2, 2, 2, 2, 4, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 2}, "360")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{3, 1, 7, -3, -8, 45, 6, 11, 7}, "-51")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 14, 10, 11, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5966")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{3, 6, 1, 7, 8, 8, -9, -4, -3, 72, 3, 1, 72}, "11007")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{1, 1, 1, 18, 1, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 4, 5, -3}, "478")
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{1, 1, 1, 1, 1, 2, 2, -10, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2}, "-29")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 2}, "270")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, -4, 5, 5, 5, 4, -3}, "-34")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{-1, 3, -4, 5, -6, 7, -8, 12, 8, -10, 11, -12, -13, 14, 8, -14, -4, 8, -1}, "835")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -15, -9, -17, 18, 19, 20, 6, 45, 12}, "-4715")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, 21, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "197")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{6, 8, 9, 10, 11, 19, 12, -13, -14, -15, 20, -16, -17, 19, 19, 20, -14, 10, 6, 11, -17}, "-7754")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, 94, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "9000")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{-20, 6, 1, 7, 0, 8, -9, -3, -8, 11, 4}, "155")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2, -4}, "-4")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{3, 6, 1, 7, 8, -14, -9, -3, 72, 11, 3, 1, 72}, "379198")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 21, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 6, 10, 11, 12, 13, 72, 14, 15, 15, 18, 19, 20, 21}, "375581")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{1, 13, 45, 1, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -11, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5, -3, -3}, "-1234")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{6, 7, 8, -16, 10, 11, 12, -13, -14, -15, -16, -16, -10, 18, 19, 20}, "-565")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, -10, 11, -12, 13, -14, 7}, "779")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{-12, -15, -17, 20, 33, 37, 40, 48, 50, 58, 50, 70, 64, 72, 80, 82, 88, 92, 94}, "867990")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []int{1, 1, 33, 1, 1, 1, 3, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, 5, 5, 5, 5, 5}, "185")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{3, 6, 2, 7, 7, -9, -3, -8, 11, 3}, "1741")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -4, -3, -3, -3, -4, -4, -4, -4, -4, -4, 5, 5, 2, 5, 5}, "-21")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{8, -2, -4, 5, -6, 9, -10, 11, -12, 13}, "-1572")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []int{-3, -5, 1, -4, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, -3, -4, -3}, "166")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, -3, -3, -3, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2, 5, 15}, "229")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []int{40, 3, 6, 1, 0, 8, -9, 5, -8, 11, 4, 8, -8}, "1389")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []int{6, 7, 8, 9, 10, 11, 12, -14, -15, -16, -17, 18, 19, -19, -14, 18, -13}, "-3390")
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, 15, -19, -18, -17, -16, -13, 15}, "-2900")
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{6, 7, 8, 9, 10, -13, 11, 19, -13, -14, -15, -16, -17, 19, 19, 20, -14, 10, 6}, "-2744")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{72, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -4, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3, 2, 1}, "5163")
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5830")
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 5}, "191")
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{-8, 2, 4, 5, 6, 88, 8, 8, 10, 11, 12, 13, 14, 88, 5, 5}, "1931")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{1, -2, 17, 3, -4, 5, -6, 7, -8, 9, -10, 4, 11, -12, 13, -14}, "-110")
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 21}, "5490")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{3, 6, 1, 7, 0, 8, -9, -3, 72, 11, 3, 94, 1, 72, 94}, "373784")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{6, 7, 8, 9, -16, 10, 11, 12, -13, -14, -16, -10, 18, 19, 20}, "-5485")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{3, 6, 1, 7, 0, 8, -3, -8, 11, 4, 0, 8}, "1429")
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{0, 18, -2, 3, -4, 5, -6, -6, 7, -8, -8, 9, -6, -10, 11, -12, -14, 18}, "-2141")
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{3, 1, 7, 0, 8, -3, -8, 6, 11}, "1927")
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{0, 0, 0, 0, 0, 0, -12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5952")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{2, 6, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 3}, "427")
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{0, -2, 3, -4, 5, -6, 7, -6, 7, -8, -10, 11, -12, 13, -14, -14, 7}, "1269")
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{2, 4, 5, 6, 88, 12, 8, 8, 10, 11, 12, 13, 14, 88}, "683035")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{3, 6, 2, 7, 7, -9, -3, -8, -2, 11, 3}, "517")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{4, 2, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 4, 5}, "427")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{1, 1, 1, 1, 8, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 6, 5, 5, 2}, "494")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{88, 4, 3, 6, 1, 0, 8, -9, 5, -8, 11, 4, 4}, "8063")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{6, 7, 8, 9, -16, 10, 11, 12, -14, -15, -9, -17, 18, 19, 20, 6, 45, 12, 6, -17}, "85189")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{3, 7, 1, 7, 0, 8, -3, -8, 11, 6}, "1442")
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, -3, -3, -4, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 5}, "179")
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{6, 7, 8, 9, 10, 11, 12, -20, -14, -15, -16, -17, 18, 19, 20, -14, 18}, "5106")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{6, 7, 8, 9, 10, 11, 19, 12, -13, -14, -15, -16, -17, 19, 19, 20, -14, 10, 12, -13}, "-2392")
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{-3, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 48, 5, 5, -3, -3, 2}, "2454")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{6, 8, 9, 10, 11, 12, -14, -15, -16, -17, 18, 19, 20, -14, 18, -14, -13, -14, -14}, "-3508")
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{3, 11, 1, 7, 0, 8, -9, -3, 72, 11, 3, 1, 72}, "378713")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{1, 1, 1, 1, 8, 2, 2, 2, 2, -3, -3, -4, -3, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, -3}, "674")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, -3, -3, -3, 0, -4, -4, -4, -4, 5, 5, 5, 6, 5, -3, 1, 5}, "190")
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{1, 1, 1, 1, 8, 1, 2, 2, 88, 2, 2, -3, -3, -3, -3, -3, -4, -4, -4, -4, -4, 5, 5, 6, 1, 5, 5, 2}, "681941")
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, -3, -3, -3, -4, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2, 5, 15, 5}, "234")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{6, 7, 8, 9, 10, 11, 12, -14, -15, -16, 18, 19, 20, -14, 18}, "-1405")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{3, 6, 7, 0, 8, -9, -3, 72, 11, 3, 1, 72}, "2019")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 3, 5}, "289")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{2, 4, 5, 6, 88, 8, 8, 10, 11, 12, 13, 14, 88, 6}, "690855")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5890")
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{2, 4, 5, 6, 88, 12, 8, 8, 10, 11, 18, 13, 14, 88, 88}, "683129")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 0, 4, 4, 4, 5, 5, 5, 5, 4}, "328")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{-8, 1, 3, -4, 7, 5, -6, 7, -8, 12, 9, -10, 11, -12, -13, 14, 8, -14}, "896")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{1, 1, 1, 2, 1, 1, 2, -5, 2, 2, -3, -3, 10, -3, -4, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2}, "240")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []int{7, 8, 9, 11, 12, -13, 8, -15, -16, 13, 18, 19, 20, -14, 19}, "-1534")
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 48, 79, 50, 58, 70, 64, 72, 80, 82, 88, 92, 94, 64}, "1514436")
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{1, -2, -7, 5, 7, 9, -10, 11, 37, 13, -14}, "51288")
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{6, 7, 8, 9, 10, 11, 19, 12, -11, -13, -14, -15, 20, -16, -17, 19, 19, 20, -14, 10, 6, -17}, "8643")
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{3, 6, 1, 7, 8, 5, -3, -8, 11, 4, 10, 0}, "1940")
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{1, 17, 3, -4, 5, -6, 7, -8, 9, -10, 4, 11, -12, 13, -14}, "1184")
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{2, 4, 14, 5, 6, 88, 8, 2, 9, 10, 11, 7, 12, 13, 14, 88, 2}, "9187")
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{-7, 2, 4, 5, -16, 6, 88, 8, 8, 10, 11, 12, 13, 14, 88}, "4648")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{6, 7, 8, 9, 10, 11, 12, -14, -15, -16, 18, 19, 20, -14, 18, 19}, "-1044")
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 21, 0, 9}, "5950")
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []int{6, 7, 8, 9, -16, 10, 10, 12, -13, -14, -15, -9, 7, -17, 18, 50, 19, 20, 19, 10}, "3933")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 4}, "282")
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{6, 7, -1, 8, 9, -16, 10, 11, 12, -13, -14, -16, -10, 18, 19, 20}, "3334")
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{72, 1, 1, 1, 1, 2, 2, 2, 14, 2, -3, -3, -4, -4, -3, 10, -4, -4, -4, -4, 5, 5, 5, 5, -3, -3}, "8157")
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{3, 6, 1, 7, 0, 8, -3, -8, 11, 4, 0, -8}, "1413")
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{2, 2, 2, 2, 2, 3, 3, 3, 3, -17, 4, 4, 4, 4, 4, 5, 5, 5, 5}, "563")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{3, 6, 1, 7, 0, 8, -9, -3, -8, 11, 3, 6}, "-231")
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{3, 6, 1, 0, 8, -9, -8, 11, 4, 11}, "779")
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{0, -6, 14, -1, -11, -4, -4, -4, 11, 12, 13, 14, 15, 16, 18, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -16}, "2637")
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{-1, -2, -3, -4, -5, -6, -8, -9, -10, -11, -11}, "-954")
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{-12, -15, -17, 33, 37, 40, 48, 50, 58, 70, 14, 72, 80, 82, 88, 92, 94}, "1099964")
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 10, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 70, 15, 16, 17, 18, 19, 20, 21}, "5881")
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 19}, "6251")
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 4, 4, 2}, "371")
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{4, 3, 1, 0, 8, -9, 5, -8, 11, 4}, "1887")
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []int{1, -2, 3, -4, 2, 5, -6, 7, -8, 9, -10, 11, -12, 14, 8, -14}, "6")
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{-4, -3, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -3, -3, -3, -4, -4, -4, -4, 5, 5, 5, 48, 5, 5, -3, -3, 2}, "232")
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []int{1, 7, 64, 8, -3, -8, 11, 4, -3, -3}, "208")
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []int{13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 10, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21}, "5994")
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, -20, -19, -18, -17, -16, -15, -14, -13, -16, -11}, "-1930")
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []int{2, 2, 3, 2, 2, 3, 3, 3, 3, 4, 4, 0, 4, 4, 3, 4, 4, 5, 5, 5, 5, 4, 2}, "364")
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, -3, -3, -3, -4, -3, -4, -4, -4, -4, 5, 5, 5, 5, 5, 2, -3, 2, 5, 15, 5}, "332")
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 79, 13, -20, -19, -18, -17, -16, -15, -14, -16}, "4532")
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []int{0, -2, 3, -4, 5, -6, 6, -6, 7, -8, 9, -10, 11, -12, 13, -14}, "890")
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []int{2, 3, 1, 7, 0, 8, -4, -8, 11}, "1404")
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []int{0, -2, -4, 5, -6, -6, 7, -8, -10, 13, -14}, "-1007")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0, 0}, "5830")
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []int{1, 1, 21, 70, 1, 1, 1, 2, 2, 2, 10, 2, -3, -3, -3, -3, -3, -4, -2, -4, -4, -4, 5, 5, 5, 5, 5, 5}, "4955")
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, 21, -3, -3, -4, -3, -4, -4, -4, 5, 5, 5, -5, 5, 5, -3}, "211")
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []int{2, 3, 1, 7, 0, 8, -4, -8, 11, -4}, "1420")
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []int{0, -6, 14, -1, -11, -4, -4, -4, -4, -4, 11, 12, 13, 14, 15, 19, 16, 17, 18, 19, 20, -20, 15, -19, -18, -17, -16, -13, 15}, "15907")
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []int{3, 6, 1, 7, 8, 8, -9, -4, -3, 72, 3, 1, 72, 1}, "11008")
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []int{1, 17, 3, -4, 5, -6, 7, -8, 10, -11, 4, 11, -12, 13, -14}, "1476")
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []int{1, 1, 1, 1, 1, 2, 2, 16, 2, -3, 21, -3, 58, -3, -4, -3, -4, -4, -4, 5, 5, 5, -5, 5, 5, -3}, "3553")
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []int{3, 1, 7, 8, -3, -8, 11, 4, 10, 0}, "1171")
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []int{1, 1, 1, 1, 1, 2, 2, 2, 2, 2, -3, -4, -3, -3, -3, -4, -4, -4, -4, -4, -4, 5, 2, 5, 5}, "-26")
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, 48, 79, 50, 58, 70, 64, 21, 72, 80, 82, 88, 92, 94, 64, -17}, "1322806")
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []int{6, 7, 8, 9, 10, 11, 12, -13, -14, -15, -16, -17, 19, 20, -14}, "-911")
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []int{0, 0, 0, 0, 0, 0, -12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 19, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 0}, "5593")
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []int{0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 19, 17, 18, 19, 20, 21}, "14412")
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []int{-12, -15, -17, 20, 33, 37, 40, 45, 48, -10, 48, 58, 70, 64, 72, 80, 82, 88, 92, 94, 64, 40}, "984123")
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, []int{-12, -15, -8, 20, 33, 37, 40, 45, 48, 50, 58, 70, 64, 72, 80, -5, 92, 94}, "934415")
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []int{2, 64, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 4, 5, 5, 5, 5, 2}, "346")
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, []int{3, 6, 1, 7, -9, -3, 72, 3, 1, 72}, "9705")
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, []int{2, 4, 5, 6, 88, 12, 8, 8, 8, 10, 11, 18, 13, 14, 88, 88, 4}, "690325")
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, []int{6, 7, 8, 9, 10, 11, 12, -14, -15, -16, 18, 19, 20, -14, 18, 8}, "-1341")
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, []int{40, 3, 6, 1, 0, -9, 5, -8, 11, 4, 8, -8}, "2965")
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
	check(t, 1007, []int{1, -2, -4, 5, -6, -6, -8, 9, 9, 11, -12, 13}, "722")
	if !t.Failed() { println("ok 1007 HEP_OK_TOKEN") }
}
