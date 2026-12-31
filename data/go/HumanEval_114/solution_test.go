package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, nums []int, expected int) {
	t.Helper()
	result := MinSubArraySum(nums)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{2, 3, 4, 1, 2, 4}, 1)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{-1, -2, -3}, -6)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{-1, -2, -3, 2, -10}, -14)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{-9999999999999999}, -9999999999999999)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{0, 10, 20, 1000000}, 0)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{-1, -2, -3, 10, -5}, -6)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{100, -1, -2, -3, 10, -5}, -6)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{10, 11, 13, 8, 3, 4}, 3)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{100, -33, 32, -1, 0, -2}, -33)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{-10}, -10)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{7}, 7)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{1, -1}, -1)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{2, 4, -1, 3, 5, -4, 1, -2}, -5)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{4, -4, -5, -3, 5, -1, 6}, -12)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{-10, 5, 3, -2, 0, 4, -8}, -10)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{2, 1, -3, 4, -1, 2, 1, -5, 4}, -5)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{-2, -5, -8, -3, -1, -2, -4}, -25)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{3, 2, -5, 4, 1, -3, 2, -2, 5}, -5)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{1, 2, -3, -4, 7, -6, 8, -10}, -10)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{-1, -2, -3, -4}, -10)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{-2, 3, -1, -4, 6, -7, 8, -5}, -7)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{-10, -15, -20, -25, -30}, -100)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{-2, -1, -4, 6, -7, 8, -5}, -8)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{-2, -1, -4, 6, -7, 8, -4, -5}, -9)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{-5, 4, -4, -5, -3, 5, -1, 6}, -13)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{1, 2, -3, -4, 7, -6, 8, -10, -6}, -16)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{-2, 1, -4, 6, -7, -4, -5}, -16)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{-2, 3, -1, -4, -2, 6, 8, -5, 8}, -7)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{-2, 1, -4, 6, -7, -4, -5, 1}, -16)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{-2, -5, -8, -3, -1, 5, -4}, -19)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{3, 2, -5, 4, 2, -3, 2, -2, 5}, -5)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{3, 2, -5, 4, 2, -3, 2, 5}, -5)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{-10, 4, 5, 3, -2, 0, 4, -8}, -10)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{-5, -8, -3, -1, -2, -4, 6, -1}, -23)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{-2, 1, 2, 6, -7, -3, -5, 1, -2}, -16)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{-2, -5, -8, -3, -1, -2, -4, -3}, -28)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{-5, 4, -3, -5, -3, 5, -1, 6}, -12)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{-2, -1, -4, 6, 7, -7, 8, -6}, -7)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{-2, 1, -4, 6, -7, -4, -5, 1, -4}, -19)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{1, 2, -3, 7, -6, 8, -10}, -10)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{-5, -8, -3, -2, -4, 6, -1}, -22)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{-2, 3, -1, -4, 6, 8, -5, -2}, -7)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{-6, -5, 4, -3, -5, -3, 5, -1, 6}, -18)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{1, 2, 7, -6, 8}, -6)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{-5, 2, 4, -1, 3, 3, 5, -4, 1, -2}, -5)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{1, -3, 4, -1, 2, 1, -5, 4}, -5)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{-2, -1, -4, 8, -5, -2, 6}, -7)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{-3, -2, -3, -4}, -12)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{-2, -5, 8, -8, -3, -1, -2, 0, -4}, -18)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{-2, -5, 8, -8, -3, -1, -2, -2, -4}, -20)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{-2, 1, -4, -7, -4, -5, 1, -4}, -24)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{-8, -3, -2, -4, 6, -1}, -17)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{3, 2, -5, 4, 2, -3, 2, -1}, -5)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{-5, -1, -2, -4, 6, -1, -1}, -12)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{1, 2, -6, 8}, -6)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{-5, -1, -2, -2, -4, 6, -1, -1}, -14)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{-5, -8, -3, -2, -3, 6, -1}, -21)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{-5, -1, 3, -2, -4, 6, -1, -1}, -9)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{3, 2, -5, 4, 1, -3, 1, -2, 5}, -5)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{-2, 1, -4, 6, -7, 0, -4, -5, 1}, -16)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{2, 1, -3, -1, 2, 1, -5, 5}, -6)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{-2, -5, -8, -3, -1, -2, -4, -10, -3}, -38)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{-5, 4, -4, -5, -3, 5, -30, 6}, -38)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{-15, 2, -3, -4, 7, 8, -10}, -20)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{-5, -4, -1, -2, -4, 6, -1, -1}, -16)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{-2, 1, -4, 6, -10, 0, -4, -5, 1}, -19)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{-2, 3, -4, -2, 6, 8, -5, 9, -1}, -6)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{-3, -4}, -7)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{-2, 1, -4, 6, -7, 2, -4, -5, 1, -4, -4}, -21)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{-2, 1, 2, 6, -7, -4, -3, -5, 1, -2, 2}, -20)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{-3, -2, -3, 4, -4}, -8)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{3, 2, -5, 4, 2, -3, 2, 5, 4}, -5)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{-5, -8, -3, -1, -2, -4, -1}, -24)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{2, 1, -3, -1, 2, 1, -5, 5, -1}, -6)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{2, 1, 2, -3, -1, 1, -5, 5}, -8)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{-5, -1, -2, -4, 6, 9, -1}, -12)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{-6, 6, 5, 3, -2, 0, 4, -8}, -8)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{-5, 4, -30, -3, 5, -1, 6}, -34)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{-8, -3, -2, -4, 6, -1, -8}, -20)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{-2, 1, 2, 6, -7, -4, -3, -5, 1, -2, 2, 1}, -20)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{-2, -4, 6, -7, -25, -5, 1, -4}, -40)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{-6, 6, 5, 3, -2, -3, 0, 4, 3, -8}, -8)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{1, 2, -3, 7, -6, 8, -10, 1}, -10)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{-2, -5, -8, -3, -1, -2, -4, -4}, -29)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{-5, -8, -3, -2, -3, 6, -3, -1}, -21)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{0, -3, -2, -4, 6, -1, -8, -8}, -20)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{1, 2, -3, -4, 7, -6, 8, -10, -6, -6}, -22)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{-2, -1, -4, 6, -7, 8, -5, -2}, -8)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{0, -7, -2, -3, -4}, -16)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{1, -4, 6, -7, -4, -5}, -16)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{-3, -5, -8, -3, -2, -4, -10, -3}, -38)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{5, -1, -2, -2, -4, 6, -1, -1}, -9)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{2, 4, -1, 3, 5, -4, 1, 5, -2}, -4)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{3, 2, -5, 3, 2, -3, 2, -1}, -5)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{2, 1, 2, -3, -1, 1, -5, 5, 5}, -8)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{-2, 3, -4, -2, 6, 8, -5, 9, -1, -2}, -6)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{-15, 2, -3, -4, 7, 8, -10, -10, 2}, -25)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{-2, 3, -1, -4, 6, 8, -5, -2, 3}, -7)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{-5, -1, -2, -4, 6, -1, -1, -1}, -12)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{2, -5, 4, -1, 3, 5, -4, 1, -2}, -5)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{-3, -5, -8, -3, -2, -4, -10}, -35)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{-2, 3, -4, 6, -5, 9, -6, -2, 3}, -8)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{3, 2, -5, 4, 0, 1, -3, 2, -2, 5}, -5)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{-3, -5, -8, -3, -2, -4, -3}, -28)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{-7, -8, -3, -2, -4, 6, -1, -8, -3}, -30)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{-2, 3, -2, -4, 6, -7, 8, -5}, -7)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{1, 3, 2, -3, 7, -6, 8, -10, 1, 1}, -10)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{-1, -5, -1, -2, -2, -4, 6, -1, -1}, -15)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{-5, -4, -1, -2, -4, 6, -1, -1, -4}, -16)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{-5, -4, -1, -2, -4, 6, -3, -1, -1}, -16)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{-2, 3, -2, -4, 6, -7, 8, -5, -7}, -12)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{-5, 2, 4, -1, 3, 3, 5, -15, -4, 1, -2}, -20)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100}, -100)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000}, -100000)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{-10, 20, -30, 40, -50, 60, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{10, -20, 30, -40, 50, -60, 70, -80, 90, -100}, -100)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10}, -10)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -1}, -55)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{10, -20, 30, -40, 50, -60, 70, -80, 60, 90, -100}, -100)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{-39, 10, -20, 30, -40, 50, -60, -80, 60, 90, -100}, -149)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100}, -101)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{-8, -1, 2, -3, 4, -5, 6, -7, 8, -9, 10}, -13)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 9, -50, 100, 50}, -141)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{-100, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100}, -100)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 2, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -39}, -40)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{-100, 50, -50, 100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100}, -151)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, -100000, 50, -51, 100}, -100151)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 1, 2, -1}, -8)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{-100, 50, -50, 100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100, -100}, -151)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{-1, -8, 2, -3, 4, -5, 6, -7, 8, -9, 10}, -13)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{1, -2, 3, -4, 5, -6, 7, -100, -9, 9, -10}, -110)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{-100, 50, -50, 100, 50, -50, 100, -100, -50, 100, -3, -100, 50, -50, 70, -100, 50, -51, 100, -100}, -184)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{-1, -8, 2, -3, 4, -5, -7, 8, -9, 10}, -19)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 1, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, 50, -51, 100}, -100211)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -4}, -14)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{1, -1, 1, -1, -1, 1, -1, 1, -9, -1, 1, -1}, -11)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{1, -2, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{-39, 10, -20, 30, -40, 50, -60, -80, 4, 90, -100}, -155)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 4, 1, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{-1, 2, -3, 4, 6, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -51, 100}, -100261)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 1, -1, 1, -1}, -101)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100, 100}, -101)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100}, -100)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 1, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10}, -20)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 7}, -10)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{1, -2, 3, -5, 5, -6, 7, -8, 9, 4, 2, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{1, -2, 3, -4, 5, -6, 7, -6, 9, 4, 1, 6, 2, -1, -6}, -7)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 0, 1, -1, 1, -1}, -101)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -51, 100, 50}, -100261)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{1, -2, -4, 5, -6, 8, -8, 9, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{1, -2, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -3)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 49, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100}, -102)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, -100000, 50, -51, 100}, -100261)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{1, -2, 3, -4, 5, -6, -99, 7, -100, -9, 9, -10, 7}, -208)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -51}, -100261)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{-1, -2, 3, -4, 5, -6, 7, -8, 4, 4, 1, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{-1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{-100, 50, -50, 100, -100, -100000, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, -7}, -100158)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{1, -2, 3, -4, 5, -6, 7, -90, -6, 9, 4, 1, 6, 2, -1, -6}, -96)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 1, -1, 1, -1, 1}, -101)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{1, -2, 3, -4, 6, 5, -6, 7, -8, 9, 4, 1, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{10, -20, 30, -40, 50, 1, 70, -80, 60, 90, -100}, -100)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{1, -2, 3, -4, 5, -6, -8, 9, -2, -10}, -17)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, -10}, -30)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{8, -2, 3, -4, 5, -6, 7, -90, -6, 9, 4, 1, 6, 2, -1, -6}, -96)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{1, -2, 3, -4, 4, 5, -6, 7, -8, 9, -10, -4}, -14)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{100000, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{1, -2, -4, -6, 8, -8, 9, 4, -3, 2, -1}, -12)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{-100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100}, -100211)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{1, -2, 3, -30, 5, -6, 7, -8, 9, 4, 4, 1, 6, 2, -1, -6}, -32)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{-1, -8, 2, 4, 4, -5, 6, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, -100000, 50, -51, 100, 50}, -100261)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 10, 4, 1, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{-10, -9, -8, -7, -6, -5, -4, -3, -1}, -53)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, -100, -100000, 50, -51, 100}, -100361)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -200000)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000}, -300000)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{-100, 50, -50, 100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100, -100, 100}, -151)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{3, -2, 3, -4, 5, -6, -8, 9, -2, -10}, -17)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{-1, -8, 2, -3, 4, -5, 6, 5, -4, -7, -8, 8, -9, 10}, -20)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, -8}, -28)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{-100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100}, -100211)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, 3}, -20)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 49999, 50000, -100000, 100000, -50000, 100, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000}, -300000)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []int{-1, -8, 2, 4, 4, -5, 6, -7, 8, -9, 0, 10}, -9)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, 100, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100}, -100101)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100, 50}, -100)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{-8, -1, 2, -3, 4, 6, -7, 8, -9, 10}, -10)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{2, -2, 3, -4, 5, -6, -99, 7, -100, -9, 9, -10, 7}, -208)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, 20, -50, 100, -100, -100000, 50, -51, 101, 50}, -100141)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 2, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -39, -1}, -41)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, 1, -1, 1, -1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{1, -2, 3, 9, -4, 5, -6, -8, 9, -2, -10}, -17)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{1, -2, 3, -4, 6, 5, -6, 2, 7, -8, 9, 4, 1, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -99999, -100000, -100000}, -299999)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{-100, 50, -50, 100, -100, -100000, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50000, -7}, -150107)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{-10, -9, 8, -7, -6, -5, -4, -3, -1, -1}, -38)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{-1, -20, -5, 2, 4, -5, -7, 8, -9, 10}, -33)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{10, -20, 30, -40, 50, -60, 70, -80, 60, -100}, -120)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000}, -300000)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{1, -2, 3, -4, 5, -6, 7, 4, -8, 9, 4, 1, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{-100, -10, -50, 100, 50, -50, -100, -50, 99, -100, -50, 100, -100, -100000, 50, -51, 100, 50, -50}, -100262)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 0, 1, -1, 1, -1, 1, 1}, -101)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 1, 6, 1, -1, -6}, -8)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{-10, -9, -8, -7, -6, -5, -7, -4, -3, -2, -1}, -62)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{1, 3, -30, 5, -6, 7, -8, 9, 4, 4, 1, 6, 2, -1, -6}, -32)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{-100, 50, 8, -50, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100}, -151)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{70, -2, -4, 5, -100000, 8, -8, 9, 4, 2, -1}, -100001)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -3, 2, -1, 5}, -8)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 2, 1, -1, 1, -1, 1}, -101)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{-1, -8, 2, -3, 4, -5, 6, -7, 8, -9, 10, 8}, -13)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{-100, 50, -50, 100, -100, 50, -101, -50, 100, -100, 49, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100}, -203)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, 100, 60, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100}, -100101)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, 60}, -2)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{1, -2, 3, 5, -6, 7, -8, 9, 4, 4, 1, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{1, -2, 3, -4, 5, -6, 7, 4, -8, 9, 1, 4, 1, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, 20, -50, 100, -51, -100, -100000, 50, -51, 101, 50}, -100192)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{1, -2, 3, -4, 4, 5, -6, 7, -8, 9, -10, -4, 1, 7}, -14)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, 1, -1}, -150)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{1, 1, -2, 1, -1, 1, -1, 1, -1, 1, -1, -40, 1, -1, 1}, -42)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{1, -2, 1, -1, -3, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -6)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{1, -2, 1, -1, 1, -99, -1, 1, -1, 1, 0, 1, -1}, -101)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{-1, -2, 3, -4, 5, -6, 7, -8, 4, 4, 1, 6, 2, -1, -6, 7}, -8)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{-1, -8, 2, -3, 4, -5, 6, 49, -7, 8, -9, 10}, -11)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{-100, 49, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -51, 100}, -100251)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, -3, 1, -1, -1}, -154)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, -90, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -200090)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []int{-100, -10, -50, 100, 50, -50, -100, -50, 20, -50, 100, -100, -100000, 50, -51, 101, 50}, -100241)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{1, -2, 3, -4, 5, -6, 7, -8, 0, 9, -10, -10}, -20)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{-3, -2, 3, -4, 5, 50, 7, -8, -3, -10}, -21)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{-100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, 50}, -100211)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, 1, -1, 1, -1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{1, -2, 3, -4, 4, 5, -6, 7, -8, 10, 9, -10, -4}, -14)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{1, -1, 1, -1, 0, 1, -1, 1, -1, -6, 1, -1, 1, -1, 1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -7)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 1, 6, 1, -6}, -8)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{-100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100, 100}, -100211)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{-100, -10, -51, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100, 100}, -100212)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 1}, -2)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{1, -2, 3, -4, 5, -6, 7, -50000, -8, 9, 10, 4, 1, 2, 70, -1}, -50008)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{100000, -50000, 50000, -100000, 100000, -50000, 50001, 100000, -50000, 50000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000}, -300000)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -3, 2, -1, 5, -3}, -8)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, 100, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100, -100}, -100101)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{1, -2, 3, -5, 5, -6, 7, 5, -8, 9, 4, 2, 2, 70, -1, 5}, -8)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{1, -2, 3, -4, 4, 5, -6, 7, 49, 10, 9, -10, -4, -6}, -20)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 10, 4, 1, 2, 70, -1, 9}, -8)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{-100, -50000, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, 50}, -150211)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{-100, 50, 99, -50, 100, -100, -100000, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, -7}, -100158)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, -50, 100, 100}, -150)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{1, -2, 3, -4, 5, -6, 7, -90, -6, 9, 4, 1, 6, 2, -7, -1, -6}, -96)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{2, -2, 1, -1, 1, -99, -1, 1, 1, 0, 1, -1}, -101)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 2, -50, 1, -1, -3, 1, -1, -1}, -153)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{1, -2, -3, 3, -4, 5, -6, 7, -8, 9, -10, -10, -8}, -28)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{1, -1, 1, -1, -1, -2, 1, -1, 1, -9, -1, 1, -1}, -13)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{-3, -2, 3, -4, 5, 50, 7, -8, -50000, -10, 50, 7}, -50018)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{1, 0, 3, -4, 5, -6, 7, -8, 9, -3, 2, -1, 5, -3}, -8)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{1, -2, 3, -4, 5, -7, 7, -8, 9, -3, 2, -1, -4}, -8)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, 0, -3, 1, -1, -1}, -154)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{1, 1, -2, 1, -1, 1, -1, 1, -1, -1, -40, 1, -1, 1}, -43)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 49999, 50000, -100000, 100000, -50000, 100, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000, -100000}, -400000)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{1, 99, 1, -1, -1, 1, -1, 1, -9, -1, 1, -1}, -11)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{1, -2, 3, -4, 5, -6, 7, -50000, -8, 9, 10, 4, 1, 2, 70, -1, 7}, -50008)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, 1, -1, 1}, -150)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{-10, -9, 8, -7, -6, -5, -4, -3, -1, -6, -1}, -44)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{10, -20, 30, -40, 50, 1, 70, -80, 60, 90, -100, 10}, -100)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{3, -2, 3, -4, 5, -6, -8, -1, 9, -2, 4, -10}, -15)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{-100, -10, -50, 100, 50, -50, 100, -100, 100, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100, -100}, -100101)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 1, -1, -3, 1, -1, -1}, -104)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{-1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{-39, 10, -20, 30, -40, 50, -80, 4, 90, -100}, -100)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{-100, 50, -50, 100, -100, 50, -50, 100, -99, 50, -50, 100, -100, 50, 100, -100, 9, -50, 50001, 100, 50}, -141)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{-1, -8, 2, -3, 4, -5, 6, -7, 8, -1, -9, 10, 8}, -14)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{10, -20, 30, -40, 50, 69, -80, 60, -100, 90, -100, 60}, -130)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100, 100}, -100201)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, -100000, 50, 30, -51, 100, 50, -50}, -100260)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, 5}, -20)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{-100, -10, -99999, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100}, -200160)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -10}, -20)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []int{1, -2, -4, 5, -6, 7, -8, 9, 4, 1, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 2, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, -99, 100, 60, 99, 50, -50, 100, -100, -100000, 50, -51, 100}, -100101)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{100000, -50000, 50000, -100000, -9, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -300009)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{1, -2, 3, -4, 6, 5, -6, 2, 7, -8, 9, 4, -10, 2, 70, -1}, -10)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{1, 0, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, 1, -1, 1}, -150)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{1, -2, 3, -4, 4, 5, 2, 7, 49, 10, 9, -10, -4, -6}, -20)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{-100, 50, 99, -50, -99, 100, -100, -100000, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, -7}, -100207)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{-100, -10, -50, 100, 50, -50, 49, -100, -50, 100, -100, 50, 100, -100, -100000, -51, 100}, -100162)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{-3, -2, 3, -4, 5, 50, 7, -8, -50000, -10, 7}, -50018)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -52, 100, 50}, -100262)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{1, -2, 3, 6, 5, -6, 7, -8, 9, -3, 2, -1, 5}, -8)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{-100, -10, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100}, -100201)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{1, -1, 1, -1, 0, 1, -1, 1, -1, -6, 1, 40, -1, 1, -1, 1, 1, -1, 30, -1, -51, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -53)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{-10, 1, -2, 3, -4, 5, -6, 6, -8, -1, 9, -10, -10, -10}, -37)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{1, -2, 3, 9, -4, 5, -6, 9, -2, -10}, -12)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{-100, -39, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100}, -139)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, 99, 50, -51, 100, -50}, -260)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{1, -2, 3, 5, -6, 7, -8, 9, 4, 4, 6, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 9, -50, 100, 50, 100, 50}, -141)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -10, -10}, -30)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{1, -2, 3, -4, 5, -6, -99, 7, -100, -9, 9, -10}, -208)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{-3, -2, 3, -4, 4, 50, 7, -8, -3, -10}, -21)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, 100, -100, -100000, -51, 100}, -100211)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, 2, -1, -1}, -8)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{1, -2, 3, 9, -4, 5, 9, -2, -10}, -12)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{10, -20, 30, -40, 50, 69, -80, 60, -100, -100, 60}, -220)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{-1, -8, 2, 30, 4, 4, -5, 6, -7, 8, -1, -9, 10}, -10)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{-1, -8, 2, 4, 4, -5, 6, -7, 8, -9, 10, 4}, -9)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -3)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, 2, 1, -1, 1, -1, 1, -1, -1}, -101)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{50, -50, 100, -100, 50, -50, 100, -99, 50, -50, 100, -100, 50, 100, -100, 9, -50, 50001, 100, 50}, -141)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{3, -2, 3, -4, 5, -6, -8, -2, 9, -2, 4, -10, 9}, -16)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{1, -2, -8, 1, -1, -3, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -14)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{-1, 1, -1, 1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{-1, -8, 2, -3, 4, -5, 6, -7, 8, -9, 10, -1}, -13)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{1, -2, 3, -4, 5, -7, 7, -8, 9, -3, 2, -1, 6, -4}, -8)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{-1, -8, 2, -7, -3, 4, -5, 6, 5, -4, -7, -8, 8, -9, 10}, -27)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{-39, 10, -20, 30, -40, 50, -60, 4, 90, -100}, -100)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{100000, -50000, 50000, -100000, 100000, -50000, 50001, 100000, -50000, 50000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000}, -300000)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{0, -2, 3, -4, 4, 5, -6, 7, 49, 10, 9, -10, -4, -6}, -20)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{-1, -8, -9, 2, -3, 4, -5, 6, -7, 8, -9, 10}, -22)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, -10, -4, 7}, -34)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{1, 99, 1, -1, 1, -1, 1, -7, -9, -1, 1, -1}, -17)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{1, -2, 1, -1, 1, -1, -1, 1, -1, 1, -1}, -3)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{0, -2, 3, -4, 4, 5, -6, 7, 49, 10, 9, -10, -4, -6, 4}, -20)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []int{1, -2, -2, 3, -4, 5, -6, 7, -8, 9, -10, 7, -2, 7, 7}, -10)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{-1, -8, 2, -3, 4, -5, 6, 5, -4, -7, -8, 8, 10, 8}, -19)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, 101, 99, -100, 100, 50, -50, 100, -100, -100000, 50, -51, 100, -100, -50}, -100151)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{1, 50001, -2, 3, -4, 5, -6, -99, 7, -100, -9, 9, -10}, -208)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{-1, -2, -4, 5, -6, 7, 1, 4, 4, 1, 6, 2, -1, -6, 7}, -8)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{1, -2, 1, -1, 1, -1, 1, -1, 1, -1, 20, 1, -1}, -2)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{1, -1, 1, -1, 1, -20, -1, 1, -100, -1, 1, 0, 1, -1, 1, -1}, -121)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{1, -2, -3, 3, 0, -7, -4, 5, -6, 7, -8, 10, -10, -10, -8}, -33)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{1, 50001, -2, 3, -4, 5, -6, 7, -8, 9, -10, 7, -2, 7}, -10)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -1, 1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{1, -2, 3, -4, 5, -6, 7, -90, -6, 2, 9, 4, 1, 6, 2, -7, -1, -6}, -96)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{1, -2, 3, -4, -6, 7, -50000, -8, 9, 10, 4, 1, 2, 70, -1, 7}, -50011)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{-10, -9, 8, -7, -6, -5, -4, -3, -1, -6, -1, -9}, -53)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{1, -2, -8, 0, 1, -1, -3, -1, 1, -1, 1, -1, 1, -1, 1, -1, 2, 1}, -14)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{1, -1, 1, 1, -1, 1, -100, -1, 1, -50, 1, -1, -3, 1, -1, -1}, -154)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{-100, -39, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -50}, -139)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{0, -2, 3, -4, 4, 5, -6, 7, 99, 10, 9, -10, -4, -6, 4}, -20)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{1, -2, -3, 3, 0, -7, -4, 5, -6, 6, -8, 10, -10, -10, -8}, -34)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{1, -1, 1, -1, 1, -1, -20, -100, -1, 1, -50, 1, -1, 1, -1, 1}, -171)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, -100000, 50, 30, -51, 100, 50, -50, -100}, -100260)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{1, 1, -2, 1, -1, 1, -1, 1, -1, -1, -40, 1, 1, 1}, -43)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{1, -2, 3, -4, 5, -6, -3, -8, 9, -10, -10, -8, -8}, -44)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{1, -1, 1, -1, 1, 9, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -8, 1, 1}, -9)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{1, -1, 1, -1, -99, 0, 1, -1, 1, -1, -6, 1, -2, 1, -1, 1, 1, -80, 30, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -185)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{100000, -50000, 50000, -100001, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, 50000, -100000, 100000, -50000, 50000, -100000, -100000, -100000}, -300000)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{10, -20, 30, -40, 50, 1, 70, -80, 60, 90, -100, 10, -20}, -110)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{100, -10, -50, 100, 50, -50, -100, 100, -100, 49, -50, 100, -100, -100000, -51, 100, -100, 100}, -100202)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -50}, -100)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{0, -2, 3, -4, 4, 5, -6, 7, 49, 10, 9, -10, -4, -6, 10}, -20)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, -50, 1, -1, 1, -1, 1}, -151)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{1, -2, 3, -4, 4, 5, -6, 7, -8, 9, -10, -4, 3}, -14)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -40, -100000, 50, 30, -51, 100, 50, -50, -100, -50}, -100221)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{1, -2, 3, -4, -6, 7, -50000, -8, 9, 10, 70, 4, 1, 2, 70, -1, 7}, -50011)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{-100, -10, -50, 100, 50, -50, -100, -50, 99, -100, -50, 100, -100, -100000, 50, -51, 100, 50, -50, -50}, -100262)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{-1, 1, -1, 1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{1, -2, 3, -4, -6, 7, -8, 9, 4, 4, 1, 6, 5, 2, -1, -6}, -11)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{1, -2, 3, 5, -6, 7, 9, 4, 4, 6, 2, -1, -6}, -7)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{-3, -2, 3, -4, 4, 50, 7, -8, 50, -3, -10}, -13)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{-3, -2, 3, -4, -4, 5, 50, 7, -8, -50000, -10, 7}, -50018)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{1, -2, 3, -4, 5, -6, 7, -90, -7, -6, 9, 4, 1, 6, 2, -7, -1, -6, -6}, -103)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{3, -2, 3, -4, 5, -6, -8, -1, -2, 4}, -17)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{10, -20, 30, -40, 50, 1, 70, -80, 60, 90, -100, 10, -20, 70}, -110)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{1, -1, 1, -1, -1, -2, 1, -1, 1, -1, 1, -1}, -4)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{-3, -2, -4, 4, 50, 7, -8, 50, -3, -10, -99999}, -100012)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{1, -2, 3, -9, -4, -1, 5, -6, 7, -8, 9, -10, -10, -10}, -37)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{-100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100, 100, -100}, -151)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{1, -2, 3, -5, 5, -6, 7, 5, -8, 9, 4, 2, 70, -1, 5, -2}, -8)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100000, 100, -100, -100000, 50, -51, 100}, -100101)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{-100, -10, -50, 100, 50, -50, 100, -100, 100, 99, -100, 50, -50, 100, 9, -100, -100000, 50, -51, 100, -100}, -100101)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []int{1, -1, 1, -1, 0, 1, -1, 1, -1, -6, 1, 40, 1, -1, 1, 1, -1, 30, -1, -51, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -53)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{1, -2, 3, -5, 5, -6, 7, 5, 9, 4, 2, 2, 70, -1, 5}, -6)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{-8, -1, 2, -3, 4, 6, -7, 8, -9}, -10)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{-100, 50, 20, 99, -50, -99, 100, -100, -100000, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, -7, -100}, -100307)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, 0, -1, 0, 1, -1, 1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 2, 1, -1}, -1)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{1, -2, 3, -4, 5, -6, 7, -90, -6, 2, 9, 4, 1, 6, 2, -7, -1, -6, 6}, -96)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{1, -2, 3, 9, 101, 5, -6, 9, -2, -10}, -12)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{1, 1, -1, 1, -99, -1, 1, -1, 1, 0, 1, -1}, -100)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{10, -20, -40, 50, -60, 70, -80, 60, 90, -100}, -100)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{-10, -50, 100, 50, -50, -100, 100, -100, 49, -50, 100, -100, -100000, -51, 100, -100, 100}, -100202)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{1, -2, 3, -4, 4, -6, 7, 49, 10, 9, -10, -4, -6}, -20)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{-10, -9, -8, -7, -6, -5, -4, -3, -1, -1}, -54)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100, 50, 100}, -101)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{1, -1, 1, -1, 1, 9, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{100000, -50000, 50000, -100000, -9, -50000, 50000, -100000, 100000, -50000, 50000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -200009)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{-100, -10, -99999, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, -100}, -200260)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{-10, -50, 100, 50, -50, -100, 101, 100, -100, 49, -50, 100, -100, -100000, -51, 100, -100, 100}, -100152)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{-50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 49999, 50000, -100000, 100000, -50000, 100, 50000, -100000, -50000, 50000, -100000, -100000, -100000, -100000}, -500000)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{1, -2, 3, -4, 5, -6, -99, 7, -100, 9, -10, 7}, -199)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{-1, 1, -2, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{100, -50, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100, 100}, -100201)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{0, -2, 3, -4, 4, -5, 5, -6, 7, 49, 99, 9, -10, -4, -6, 4}, -20)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{-20, 30, -40, 50, 1, 70, -80, 50, 90, 10, -20}, -80)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 30, -1, 1, -1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -39, 1, 1, -1, 1, -1, 1}, -39)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{10, -20, 30, -40, 50, 1, 101, 70, -80, 3, 90, -100, 50}, -100)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 1, -1}, -2)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{50, -100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, -100000, 50, -51, 100, 50}, -100261)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{-100, -39, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100}, -139)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{-3, -2, 3, -4, 60, 5, 50, 7, -8, -3, -10, -8}, -29)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{1, -1, 1, -1, -99, 0, 1, 1, -1, -6, 1, -2, 1, -1, 1, 1, -80, 30, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -184)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{1, 1, 1, 0, 1, 1}, 0)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{1, -2, 3, -30, 5, -6, -8, 9, 4, 4, 1, 6, 2, -1, -6}, -39)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{1, -2, 3, 5, -6, 7, 9, 4, 4, -7, 6, 2, -1, -6}, -7)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{1, -2, 3, -6, 7, -8, 9, 4, 4, 1, 6, 7, 2, -1, -6}, -8)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{99, 1, -1, -1, 1, -1, 1, -9, -1, -1}, -12)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{1, -2, 3, -5, 5, -6, 7, -8, 9, 4, 2, 2, 70, -1, 5, -5}, -8)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{1, -2, 3, -9, -4, -1, 5, -6, 7, -8, 9, -10, 20, -10, 2, -10}, -18)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 99999, 100000, -50000, -90, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -250090)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{-100, -10, -50, 100, 50, -50, -50, 100, -100, 50, -50, 100, -100, -100000, -51, 100, 50, 100}, -100161)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{-100, 50, -50, 100, 50, -99999, -50, 100, -100, -50, 100, -2, -100, 50, -50, 70, -100, 50, 100, -100}, -100131)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{1, -1, -1, 1, 1, -1, 1, 1, -1, 1, 1}, -2)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{-10, -9, -8, -7, -6, -5, -4, -3, -1, -9}, -62)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50, -50, 100, -100, -50, 100, 100}, -150)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{1, -2, 3, -4, 5, -6, -90, -6, 9, 4, 1, 6, 2, -7, -1, -6}, -102)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{-100, -10, -50, 100, 50, -50, 100, -50, 100, -100, 50, -50, 100000, 100, -100, -100000, 50, -51, 100}, -100101)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{1, -2, -4, 5, -6, -8, 9, -10, -10, 5}, -26)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{10, -20, 30, -40, 50, 1, 70, -80, 60, 90, -100, 10, -20, 70, 70}, -110)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{100000, -2, 3, 7, 5, -6, 8, 90, -8, 9, 4, -3, 2, -1, 9}, -8)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, 50001, -1}, -150)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []int{1, -1, 1, -1, 0, 1, -1, 1, -1, -6, 1, 40, 1, -1, 1, 1, -1, 30, -1, -51, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -53)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{-100, 50, -50, 101, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, 80, 100}, -101)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{-100, 50, -50, 100, 50, -50, 100, -100, -50, 100, -3, -100, 50, -50, 70, -100, 50, -51, 100, -100, -100}, -284)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{1, -1, 1, -1, -1, -2, 1, -1, 1, -9, -1, 1, -1, -2}, -15)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, 1, -1, 1, -1, -39, 1, -1, 1, -1, 1}, -40)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{-39, 10, -20, 30, 50, -60, -3, 90, -100}, -100)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -100, 50, 100, -100, -100000, -51, 100}, -100311)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, 1, -1, 1, -1, 1, 30, -1, 1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{1, 50001, -2, 3, -4, 5, -6, -99, 7, -100, -9, 9, -10, 50001}, -208)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{1, -2, 3, -4, 5, -6, 7, -90, -6, 2, 9, 4, 1, 6, 2, -101, -1, -6}, -180)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{1, -2, 3, -4, 5, 9, -2, -10}, -12)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{10, -20, 30, -40, 50, 70, -7, 60, 90, -100, 10}, -100)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{-1, 2, -3, 4, -6, 6, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 1, -50, 1, -1, 0, 50001, -1}, -150)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{-3, -2, 3, -4, 5, 50, 7, -8, -10, 7}, -18)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{-100, 50, -50, 100, -100, -100000, -50, 101, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, -7}, -100157)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{1, -2, 3, -4, 5, -7, 7, -8, 9, -3, 2, -1, 6, -4, 1}, -8)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{-100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, 100}, -100211)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{-1, 1, 1, -1, 1, -1, 1, -1, -1, 1, -1, -1}, -3)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{1, 99, 1, -1, 100, -1, 1, -7, -9, -1, 1, -1}, -17)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{-80, 1, -2, 3, -4, 5, -6, 7, -50000, -8, 9, 10, 4, 1, 2, 70, -99999, 7}, -149987)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{100000, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, -1, 4}, -8)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{-1, -8, 2, 4, -5, 6, 5, -4, -7, 8, 10, 8}, -11)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{-3, -2, 3, -4, 5, 50, 7, -8, -50000, -4, -10, 7, -3}, -50022)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{-100, 9, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100, -50}, -100251)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 30, -1, 1, -1, 1, -1, 1, 1, -39, -2, 1, 1, -1, 1, -1, 1}, -41)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{10, -20, 30, -40, 1, 70, -80, 60, 90, -100}, -100)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{-30, -100, -39, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100}, -169)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, 1, -1, 1, -1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{3, -4, 5, -6, 7, -8, 0, 9, -10, -10}, -20)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{10, -20, 30, -40, 11, 50, -60, 70, -80, 90, -100}, -100)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{99, -1, -39, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100, -100}, -100)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 2, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, -39}, -40)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, 1, -1, 1, -1, 1, 30, -1, 1, 1, -1, 1, -1, -60, 1, -1, 1, 1, -1, 1, 1, -1}, -61)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{-1, -8, 2, 4, 4, -5, 6, -7, 8, 8, -9, 0, 10}, -9)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -50, 100, 100}, -150)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{-1, -2, -4, 5, -6, 7, 1, -100, 4, 4, 1, 6, 2, -1, -6, 7}, -100)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{1, -2, 3, -4, 4, -6, 7, 49, 10, 9, -10, -4, -6, 49}, -20)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{1, -2, -2, 3, 5, -6, 7, -8, 9, -10, 7, -2, 7, 7}, -10)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, 4, 1, 6, 1, -7, -6}, -13)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{0, -1, 1, -1, 1, -1, 1, -100, -1, 2, -50, 1, -1, -3, -1, -50}, -203)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{-3, -2, 3, -4, 4, 50, 7, -8, 7, -10}, -11)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{10, -20, 30, -40, 50, 1, -80, 60, 90, -100, 10, -20, 70, 70}, -110)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{1, -1, 1, -1, 1, -1, 1, -50, -1, 1, -50, 1, -1, 0, 1, -1, -1}, -101)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{-20, 30, -40, 50, 1, 70, -80, 50, 90, 10, 3, -20}, -80)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{1, -2, 1, -1, 1, -1, -1, 1, -1, 1, -1, -2}, -5)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, -1, -1, 1, -1, 1, -1, 1, -1, 1, 60, 1}, -3)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{-100, 50, -100, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, -50, 100, 100}, -250)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{3, -2, 3, -4, 5, -6, -8, -1, -2, 4, 4}, -17)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{61, 10, -20, 30, -40, 50, 70, -7, 60, 90, -100, 10}, -100)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []int{1, 69, 3, -4, 6, 5, -6, 2, 7, -8, 9, 4, 1, 2, 70, -50000}, -50000)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{-10, -9, -8, -9, -7, -6, -5, -4, -3, -2, -1}, -64)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{100, -10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100, 100, -51}, -100201)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 30, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{1, -2, 1, -1, -1, 1, -1, -99999, 1, -1, 1, -1, 1, -1}, -100002)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{-1, -8, 2, -3, 4, -5, 6, 5, -4, -7, 69, -8, 8, -9, 10, 10}, -11)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{1, -2, 3, -4, 6, 5, -6, 7, -8, 9, 4, 1, 2, 70, -1, -1}, -8)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []int{10, -20, 30, -40, 50, 69, -80, 60, -100, -100, 60, -100}, -260)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{-39, -2, 3, -4, 5, -6, 7, -90, -6, 9, 4, 1, 6, 2, -1, -6}, -132)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{1, -1, -1, -1, 1, -1, 1, -9, -1, 1, -1}, -12)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{-10, -50, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, 50, -51, 100, -100}, -100151)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{1, -2, 3, -4, 5, -6, 7, -8, 0, 9, -10, -10, -6}, -26)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{-1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 49999, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -1)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{-100, -10, -50, 100, 50, -50, 100, -100, 100, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100, -100, 100}, -100101)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{-100, 50, 99, -50, -99, 100, -100, -100000, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, -7, -100, -50, -7}, -100364)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, 5, -2}, -20)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{-101, -10, 100, 50, -50, 49, -100, -50, 100, -100, 50, 100, -100, -100000, -51, 100, 100, 100}, -100152)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{1, -2, 3, -4, 5, -6, -99, -100, 9, 7}, -205)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -2, 1, -1, 1, 1, 30, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, 1, -1}, -2)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{99999, 3, -2, 3, -4, 5, -6, -8, 9, -2, -10}, -17)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{-1, 2, -3, 4, 4, -6, 6, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{-10, -50, 100, 50, -50, -100, 100, -100, 7, 50, -50, 100, -100, -100000, 50, -51, 100, -100}, -100144)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{-1, -8, 2, -3, 4, 6, 5, -4, -7, 69, -8, 8, -9, 10, 10, 10}, -11)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{99, 1, -1, -1, 1, -1, 0, -9, -1, -1}, -13)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 2, 1, -1, 30, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, -39, -1}, -42)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{1, -2, 3, -4, 4, 5, -6, 7, -8, 9, -10, -4, 1, -4, 7}, -17)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{1, -1, 1, -1, 0, -90, 1, -1, 1, -1, -6, 1, 40, 1, -1, 1, 1, -1, 30, -1, -60, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, -1, -1}, -97)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{-100, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, -50, 100, 100}, -150)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{-1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 100000, 1, -1, 1, 0, 30, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{1, -2, 3, -4, -6, 7, -8, 9, 4, 49999, 1, 6, 5, 2, -1, -6}, -11)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{40, -2, 3, -5, 5, -6, 7, 5, -8, 9, 4, 2, 70, -1, 5, -2}, -8)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{-1, -8, 2, -3, 4, -5, -7, 8, -8, 10}, -18)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{1, -2, 3, 50001, 4, 5, -6, 7, -8, 9, -10, -4, 1, 7}, -14)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{-100, -39, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100, 100}, -139)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{1, -1, 1, -1, 1, -1, -20, -100, -1, 1, -50, 1, -1, 1, -1, 0, 1}, -171)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 9, -1, 1, -1, 30, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -3)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, -100000, 100000, -50000, 50000, -100000, -100000, 50000}, -250000)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{-1, -8, 2, 4, 4, -5, 6, -7, 8, -9, 9, 4}, -9)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{10, -20, 30, -40, 50, -60, 70, 11, -80, 60, 90, -100}, -100)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{1, -2, -51, -9, -4, -1, 5, -6, 7, -8, 9, -10, 20, -10, 2, -10}, -70)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, 1, -1, 1, -1, -40, 1, -1, 1, -1, 1}, -41)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{2, -2, 3, -4, 5, -6, 7, -8, 9, -10, -10, -8}, -28)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{-8, -1, 2, -3, 4, -5, 3, 6, 8, -9, 10}, -11)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{1, -1, 0, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1}, -2)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{-1, -2, -4, 5, -6, 7, 1, 4, 4, 1, 6, 2, -1, -6, 7, 5}, -8)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 60, 1, 1, -1, 1, -1}, -101)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{-99, -10, -50, 100, 50, -50, 100, -100, -50, 100, 60, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100}, -100101)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{0, -2, 3, -4, 4, 5, -6, 7, 49, 10, 9, -10, -4, -6, 9}, -20)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []int{1, -2, 1, -1, -1, 1, -1, -1, 1, -1, 1, -1}, -4)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{1, -2, -3, 3, -4, 5, -4, -6, 7, -8, 9, -10, -10, -8}, -31)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{-100, -50000, -10, -50, 100, 50, -50, -100, -100, 50, 100, -100, -100000, -51, 100, 50}, -150261)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{-10, 100, 50, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 100, -100}, -100201)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []int{-1, -8, 2, 4, -5, 6, 5, -4, -7, 8, 10, 8, -1}, -11)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{2, -2, 3, 1, 5, -6, 7, -8, 9, -10, -10, -8}, -28)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{1, -2, 3, -4, 5, -6, 7, -6, 9, 4, 1, 6, 2, -1, -6, 9}, -7)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{-1, -8, 2, 4, -5, 6, 5, -4, -7, -8, 8, 10, 8}, -19)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 3, 50, -50, 100}, -100)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{-100, 50, -50, 100, -100, 50, -101, -50, 100, -100, 49, -50, 100, -100, 50, -50, 100, -100, -51, 100}, -253)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{10, -20, 30, 30, -39, 50, 1, 70, -80, 60, 90, -100, 10}, -100)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{1, -2, 3, -4, 6, 5, -6, 2, 7, -8, 9, 1, 4, 1, 2, 70, -1}, -8)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -51, -100}, -100361)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{100000, -50000, 50000, -100000, -9, -50000, 50000, -100000, 100000, -50000, -50001, 50000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -250010)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{-100, 50, 3, 100, -100, 50, -101, -50, 100, 49, -50, 100, -100, 50, -50, 100, -100, 4, -51, 100}, -201)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1, -1, -1, -1}, -3)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{1, -2, 3, -4, 5, -5, 7, -8, 9, -10, -10, 50000, 5, 3}, -20)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{-100, -10, -50, 100, 50, -50, 49, -100, -50, 100, -100, -100, -100000, -51, 100}, -100312)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{-100, -10, -60, -50, 100, 50, -50, -100, -100, 99, -100, -50, 100, -100, -100000, 50, -51, 100, -50}, -100372)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{1, -2, 3, -4, 5, -6, -3, -8, 9, -10, -10, -8, -8, -6}, -50)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{10, -20, 30, -40, 50, -60, 70, 11, -80, 60, 90, -100, 90}, -100)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{1, -2, 3, -4, 4, 5, -6, -8, 9, -10, -4, 1, -4, 7}, -22)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{1, 3, -4, 5, -7, 7, -8, 9, -3, 2, -1, -4}, -8)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{1, 1, -2, 1, -1, 1, -1, 1, -1, -1, -60, -40, 1, -1, 1}, -103)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{-100, -10, -50, 100, 50, -50, -50000, -100, -50, 100, -100, 50, -50, 100, -100, -100000, -51, -100, 100}, -150361)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -10, -10, -10}, -40)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{100000, -2, 3, 7, 5, 8, 90, -8, 9, 4, -3, 2, -1, 9}, -8)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{1, -2, 3, -4, 6, 5, -6, 2, 7, -8, 9, 4, -10, 2, 69, -1}, -10)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{1, -1, -1, -1, 1, -1, 1, -9, -1, 1, -1, -1}, -13)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{1, -1, 1, -1, 1, -1, 1, -100, -1, 0, 1, -1, 1, -1}, -101)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{1, -2, 3, -4, -70, 4, 5, -6, 7, -8, 9, -10, -4, 1, 7}, -77)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{-100, -10, -50, 100, 50, -50, 100, -100, -50, -99, 100, 60, 99, 50, -50, 100, -100, -100000, 50, -51, 100, 99}, -100101)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{-100, -10, -50, 100, -90, -50, -100, 100, -100, 50, -50, 100, -100, -100000, -51, 101, 100, 100}, -100351)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 50, -1, 1, -1, 1, -1, 1, 2, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{-100, -10, -50, 100, 50, -50, 100, -100, 80, -99, 99, -100, 50, -50, 100, -100, -100000, 50, -51, 100, -100}, -100121)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{-1, 1, -1, 1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 30, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{-1, -8, 2, 4, -5, 6, 5, -4, -10, 8, 10, 8, -1}, -14)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{11, 2, -2, 3, 1, 5, -6, 7, -8, 9, -10, -10, -8}, -28)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{1, -2, 3, -4, 5, -7, -99, -100, 9, 7}, -206)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []int{1, -2, 3, 100, 5, -6, 7, -8, 9, -3, 2, 20, -1, 5, -3, -2}, -8)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{-100, -10, -50, 50, -50, 100, -100, -50, -99, 100, 60, 99, 50, -50, 100, -100, -100000, 50, -51, 100, 99}, -100101)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []int{1, -2, 3, -4, 5, -6, 7, 4, -8, 9, -10}, -10)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{-1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -8, -1, 30, -1, 1, -1, 50, -1, 1, -1, 1, -1, 1, 2, -1, 1, 1}, -9)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{1, -2, 3, -5, 5, -6, 7, 5, -8, 9, 4, 2, 70, -1, 5, -2, -2}, -8)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{1, 1, -2, 1, -30, -1, 1, -1, 2, -1, -1, 1, 1, 1}, -32)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{10, -20, 30, -40, 50, -60, -4, 70, -80, 60, -100}, -120)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{-100, -100, -50000, -10, -50, 100, 50, -50, -100, -100, 50, 100, -100, -100000, -51, 100, 50}, -150361)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{-1, -8, 2, -3, 4, -5, 6, 5, -4, -4, -7, -8, 8, 10, 8}, -23)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{0, -1, 1, -1, 1, 1, -100, -1, 2, -50, 1, -1, -3, -1, -50}, -203)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{1, 99, 1, -1, 1, -1, 1, -9, -1, 1, -2, -1}, -12)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []int{101, -100, -10, -50, 100, 50, 49, -100, -50, 100, -100, 50, 100, -100, -100000, -51, 100, -10}, -100151)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{49, -100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -51, 100, 100, -100}, -151)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{1, -1, 50000, -1, 1, -1, 1, -9, -1, 1, -1, -1}, -11)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{1, 9, -2, 3, 5, -6, 7, -8, 9, 4, 4, 6, 2, -6}, -8)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{100000, -50000, 50000, -100000, -9, -50000, 50000, -100000, 100000, -50000, -50001, 50000, 99999, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -100000}, -200010)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{-100, -10, -50, 100, 50, -50, 100, -50, 100, -100, 50, -50, 100000, 100, -100, -100000, 50, -51, 100, -50}, -100101)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{-10, -9, -8, -7, -6, -5, -7, -4, -3, -2, -1, -1}, -63)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{1, -2, 3, -5, 5, -6, 7, -8, 9, 4, 2, 2, 70, -1, 2}, -8)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{-39, 10, -19, 30, -40, 50, -80, 4, 90, -100}, -100)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{-1, -8, 2, -3, 4, -7, 8, -8, 10}, -13)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -100, -100000, 50, -51, 100, -20, 50}, -100261)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{-100, -10, -50, 100, 50, -50, -100, -50, 100, -100, -50, 100, -40, -100000, 50, 30, -51, 100, 50, -50, -100, -50, -50}, -100271)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{-8, -1, 2, -3, 4, 6, -7, -9}, -16)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{1, -2, 3, 9, -4, 5, -6, 9, -10}, -10)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{1, -2, -4, -9, 5, -6, 7, -8, 9, -10, -10, -10, -10}, -48)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []int{-30, -100, -39, 50, 100, -100, 50, -50, 100, -100, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 100, -39, 50}, -169)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []int{-1, -5, 2, 4, -5, -7, 8, -9, 10}, -13)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{-100, 50, -50, 100, 50, -99999, -50, 100, -100, -19, -2, -100, 50, -50, 70, -100, 50, 100, -100, -100}, -100250)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{1, -2, 3, 5, -6, 7, 9, 4, 4, -7, -80, 6, 2, -1, -6}, -87)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{10, -20, -40, 50, -60, 70, -80, 60, 90, -100, -40}, -140)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{0}, 0)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{1, -1, 0}, -1)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{1, -1, -1}, -2)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{1, -1, 1}, -1)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{1, -1, 2}, -1)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{1, -2, 1}, -2)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{1, -1, -1, -1}, -3)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{1, -1, -1, 1}, -2)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{1, -1, -1, 2}, -2)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{1, 3, -4, 5, -6, 7, -8, 9, 4, -2, 2}, -8)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{-10, -9, -8, -7, -6, -5, -100000, -4, -3, -2, -2}, -100056)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{10, -20, 30, -40, 50, 70, -80, 90, -100}, -100)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{-10, -9, -8, -7, -6, -5, -4, -3, -9, -2, -1}, -64)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{-10, -30, -30, 40, -50, 60, -70, 80, -90, 100}, -100)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{-10, -30, -30, 40, -50, 60, -70, 81, -90, 100}, -99)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{-10, -9, -7, -6, -5, -3, -9, -100, -2, -1, -5}, -157)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{1, -2, 3, -4, 5, -80, -6, 7, -8, 9, -10}, -88)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{-8, -9, 20, -30, 40, -50, 60, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -10}, -65)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -7}, -9)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1}, -1)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{-9, -10, -30, -30, 40, -50, 60, 81, -90, 100}, -90)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{1, -2, 3, -4, 4, -6, 7, -8, 9, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{-8, -9, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []int{1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{100, -10, -30, -50000, -30, 40, -50, 60, -70, 80, -90, 100}, -50100)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{-9, 20, -30, 40, -50, 60, -70, 80, -90, 100, -30, -30}, -90)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1}, -72)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 0, 1, -1, 90, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, -1}, -72)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{1, -1, 1, 1, -1, 1, -1, 1, -1, 2, -1}, -1)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000}, -100000)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -10, -8}, -73)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{1, -6, -3, -4, 5, -6, 7, -8, 9, 4, 8, -2, 2}, -15)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{-10, -9, -7, -6, -5, -3, -9, -100, -2, -1, -5, -7}, -164)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{1, -2, 3, -4, 5, -6, 7, -8, 4, -3, 2, -1, 4}, -8)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{-100, 50, -50, 100, -100, 50, 2, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100}, -100)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{-10, 20, -30, 40, -50, 60, 5, 80, -90, 100, 80, 80}, -90)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{50, -50, 100, -100, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100}, -100)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{1, -4, 5, -6, 7, -8, 9, 4, -2, 2}, -8)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{-10, -30, 40, -50, 60, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, 0, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1}, -72)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, 1}, -72)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{-10, -9, -8, -6, -5, -4, -3, -2, -8, -1, -10}, -66)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{-8, -9, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100, 20}, -90)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{1, 0, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{50, -50, 100, -100, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50}, -100)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{-2, 3, -4, 5, -6, 7, -8, -3, 2, -1, 4}, -11)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{1, -30, 1, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -30)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{-4, -10, -30, 40, -50, 60, -70, -70, 80, -89, 100}, -149)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{-9, -9, 20, -30, 40, -50, 60, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1}, -1)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{-1, 2, 4, -5, 6, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{10, -20, 30, -40, 3, 50, -60, 70, -80, 90, -100, 10}, -100)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{1, -4, 30, 5, -6, 7, -8, 9, 4, -2, 2}, -8)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{-10, -29, -30, -50000, -30, 40, -50, 60, -70, 80, -90, 100}, -50129)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{-10, -9, -8, -7, -5, -60, -3, -9, -2, -1, -5}, -119)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{-10, -9, -8, -7, -6, -5, -100000, -4, -3, -2, -2, -9}, -100065)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{1, 1, -1, 1, -1, 1, -1, 1, -20, 1, -1, 1, -1, 1, -1}, -20)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{-2, 3, -4, 50000, 5, -6, 7, -8, -3, 2, -1, 4}, -11)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, -10, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000}, -150010)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{10, -20, 30, -40, 50, 70, -80, 90, -100, 50}, -100)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{-10, -9, -8, -7, -6, -5, -4, -3, -9, -2, -2, -1}, -66)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{-10, -9, -7, -6, -5, -4, -3, -2, -1}, -47)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{1, -70, -1, 1, 1, -1, 1, -1, 1, -1, 2, -1}, -71)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{10, 10, -20, 30, -40, 50, -60, 70, -80, 90, -100}, -100)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{3, -8, -9, -8, -7, -5, -60, -3, -9, -2, -1, -5, -8}, -125)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{-10, -30, -50, 60, -70, 80, -90, 100}, -110)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{1, -1, 1, 1, -1, 1, -1, 1, 7, 2, -1}, -1)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, 1, -1}, -72)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []int{-7, -10, -9, -8, -7, -6, -5, -4, -9, -2, -1, -8}, -76)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -7, 10}, -9)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{1, -29, 3, -4, 5, -6, 7, -8, 9, -10}, -33)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{-8, -9, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100, 80, 20, -50}, -90)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{-1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 0, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{-10, -8, -9, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{100000, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 49, -50, 100, -100, 50, -50, 100, 100}, -101)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -8}, -63)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{-8, -9, 20, -30, 21, 40, -50, 80, 80, -90, 100, 20, 80}, -90)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{-4, 6, 5, -6, 7, -8, 9, 4, -2, 2}, -8)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -8, -8}, -71)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -2)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{-10, -9, -8, -1, -7, -6, -5, -4, -3, -2, -1, -9}, -65)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{-9, -10, -30, -30, 40, -50, 0, 60, 81, -90, 100}, -90)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{10, -20, 30, -40, 3, 50, -60, 70, -21, -80, 90, -100, 10}, -111)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{-10, -28, -30, -50000, -30, 40, -50, 60, -70, 80, -90}, -50128)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{-1, 2, -3, 4, -5, 6, -7, 8, -7, -9, 10, -7}, -16)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{-3, 2, 1, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []int{1, -30, -29, 3, -4, 5, -6, 7, -8, 9, -10}, -63)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{-2, -3, -4, 50000, 5, -6, 7, -8, -3, 2, -1, 4, -8}, -14)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{-10, -9, -8, -7, -6, -5, -4, -3, -9, -2, -2, -1, -6, -5}, -77)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 4, -3, 2, -1, -1}, -8)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{1, 30, 1, -1, 1, -1, -1, 0, -1, 1, -1, 1, -1}, -3)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0}, -1)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{30, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, 49, -50, 100}, -100)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{1, -1, 1, -1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0}, -2)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, 1, -1, 0}, -72)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{100000, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{2, 1, -1, 1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, 6, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000}, -100000)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{1, -29, 3, 4, -4, 5, -6, 7, -8, 9, -10}, -29)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -10, 100000, -50000, 50000, -100000}, -100010)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{-10, -9, -7, -6, -5, -3, -9, -100, -1, -1, -5}, -156)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{-8, -9, 20, -30, 40, -50, -9, 60, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{-10, -10, -9, -7, -6, -5, -3, -9, -100, -2, -1, -5}, -167)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{1, 50, 3, -4, 5, -6, 7, -8, 9, -10}, -10)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{-3, 1, -2, 3, 5, -6, -8, 4, -3, 2, -1}, -14)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, -100000, -100000}, -250000)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{-9, -10, -30, -30, 40, -90, -50, 0, 81, -90, 100}, -188)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{1, -2, 3, -4, 4, -6, 7, -8, 4, -3, 2, -1, -8}, -14)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -10, 100000, -50000, 50000, -100000, -50000}, -150010)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, -30, -1}, -33)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{-10, -9, -8, -1, -7, -6, -5, -4, -3, -2, 100000, -1, -9}, -55)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{-2, 3, -4, 5, -6, 7, -8, -3, -3, 2, -1, 4}, -14)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{-8, -9, 20, -30, 40, -50, 60, -70, 80, 100}, -70)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{0, -1, 1, 1, -2, -1, -1, 1, -1, 1, -1}, -4)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{-10, -9, -8, -7, -6, -5, -4, -3, -29, -2, -1, -8, -8}, -100)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []int{1, -70, -1, 1, 1, 0, -1, 1, -1, 0, -1, 2, -1}, -71)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{-8, -9, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100, 100}, -90)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{-1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 0, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{-10, -9, -8, -1, -7, -6, -5, 49, -3, 50000, -2, 100000, -1, -9}, -46)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []int{20, -30, 40, -50, -9, 60, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{60, 3, -4, 50000, 5, -6, 7, -8, -3, 2, -1, 60}, -11)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{-30, -9, 20, -30, 40, -50, 80, -70, 80, -90, 100, 20}, -90)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{-10, -9, -7, -6, -5, -3, -9, 6, -2, -1, -5}, -51)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{-9, -10, -30, 40, -90, -50, 0, 81, -90, -30}, -188)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{10, -20, 30, 50, 70, -80, 90, -100}, -100)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{1, -1, 1, 1, -1, 0, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{-1, 2, -3, 4, -5, 6, -7, 8, 10, -7}, -7)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{-2, 3, -4, 50000, 5, -6, 7, -8, -3, 2, -1, 4, -6}, -12)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{1, 0, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{1, 1, -1, 1, 1, -1, 1, -20, 1, -1, 1, -1, 1, -1}, -20)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{-9, -9, 20, -30, 40, -50, 60, -70, -50000, -90, 100, 40}, -50160)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{50, -50, 100, -100, -99, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100}, -199)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -10, 100000, -50000, 50000, -100000, -50000, -50000}, -200010)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{-10, -30, -30, 40, -50, 60, -70, -90, 100, -10}, -180)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, -30, -1, -1}, -34)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{-10, -89, -9, -8, -7, -6, -5, -100000, -4, -3, -2, -2, -9}, -100154)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{-10, -9, -8, -7, -6, -5, -4, -99, -3, -2, -1, -8}, -162)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{-3, 2, 1, -2, 3, -4, -50, -6, 7, -8, 9, 4, -3, 2, -1}, -61)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{-1, 2, -3, 4, -5, 6, -7, 8, -7, -9, 10, -7, -9}, -22)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -30, 1, -1, 90, 0, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, 1, -1, 0}, -72)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{30, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -101, 50, 49, -50, 100}, -101)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{3, -8, -9, -8, -7, -5, -3, -9, -2, -1, -5, -8}, -65)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{10, -20, 30, -40, 3, 50, 21, 70, -80, 90, -100, 10}, -100)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{10, -20, 30, -40, 50, 70, -80, -29, -100}, -209)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{10, -20, 30, -40, 3, 50, -60, 70, -80, 90, 10, -100}, -100)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{3, -8, -9, -9, -7, -5, -60, -3, -9, -2, -1, -5, -8}, -126)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 0, -1, 1, -1, 1, -1, 1, -1, -1, 1}, -3)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{50, -50, 100, -100, -99, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50, -50, 100}, -199)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{-10, -2, -8, -7, -6, -5, -4, -3, -9, -2, -1, -2, -1}, -60)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, 0, 1, 1, -1}, -72)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{10, -20, 30, -40, 50, -60, 70, -80, 90, 10}, -80)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{3, -8, -9, -9, -7, -5, -60, -9, -2, -1, -5, -8}, -123)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, 8}, -9)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{1, 0, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, -2, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1}, -3)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{100000, 1, -1, 1, -1, 1, -1, 1, 2, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{2, -1, 0, 1, 1, -1, 1, -100, 1, -1, 1, -1}, -100)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, 2, -1, 9}, -8)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -8, -1, -10}, -73)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{1, -1, 1, 1, -1, 1, -1, 1, -6, 2, -1}, -6)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{-1, -1, 1, -1, 0, 1, -1, 1, -1, 1, -1, 1, -1, 0, -1, 1, -1}, -3)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{3, -8, -9, -7, -5, -60, -9, -2, -1, -5, -8}, -114)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{-10, -9, -7, -6, -5, -9, -9, -100, -2, -1, -5}, -163)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50}, -100)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{-10, -8, -7, -6, -5, -4, -3, -2, 50, -1, -8}, -45)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []int{1, 1, -1, 1, -1, 1, -1, 1, 49, -20, 1, -1, 1, -1, 1, -1}, -20)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{-8, -9, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100, -50}, -90)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{1, -2, 3, 5, -6, 7, -8, 4, -3, 2, -1, 4}, -8)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{1, -2, 3, 3, -4, 4, -6, 7, -8, 9, 4, -3, 2, 3, -1}, -8)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{-1, 2, -3, 4, -6, -5, 6, -7, 8, -9, 10}, -13)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 5, 2, -1}, -8)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{-10, -9, -7, -6, -5, -4, -3, -2, 50, -1, -8}, -46)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -1)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{-10, 50, -30, -5, 40, -50, 60, -70, 81, -90, 100}, -90)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{-8, -9, 20, 40, -50, 60, -70, 80, 100}, -70)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{-100, 50, -21, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50}, -121)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{1, -1, 1, 1, -1, 0, -99, -1, 1, -1, 1}, -101)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{-10, -10, -9, -7, -6, -5, -3, -9, -100, -2, -1, -4}, -166)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{-9, 20, -30, 40, -50, 60, -70, 80, -90, 100, -30, -30, -30}, -90)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{-10, -9, -7, -6, -5, -4, -3, -9, -2, -1}, -56)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{-10, -30, -50, 60, -70, -7, -90, 100}, -197)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{10, -20, 30, -40, 50, 70, -79, 90, -100, 50}, -100)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{1, 2, 2, 5, -80, -6, 7, -8, 9, -10}, -88)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{-4, 6, 5, -6, 6, -8, 9, 4, -2, 2, -4}, -8)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{50, -50, 100, -100, 50, 100, -100, 50, -50, 100, 50, -50, 49, 100, -100, 50, -50}, -100)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, -89, -1, 1, -1, 0, -1, 1, -1, 1, -1, 1, -1, -1, 1}, -93)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{-70, -1, 1, 0, -1, 1, -1, 1, -1, 2, -1}, -71)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{-3, 1, -2, 5, -6, 4, -3, 2, -1, -1}, -6)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{-10, -9, -7, -6, -5, -4, -3, -2, 50, -1, 9, 9}, -46)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{1, -1, 1, 1, -1, 1, -1, 1, -1, -1, 1, -1}, -2)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{1, -1, 1, 1, -1, 1, -1, 1, -6, 2, -1, -1}, -6)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{-8, -9, -30, 40, -50, 60, 80, -70, 80, -90, 100, 100}, -90)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{-10, -89, -9, -8, -7, -6, -5, -100000, -4, -3, -2, -2, -9, -9}, -100163)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{-100, 50, -21, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 51}, -121)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{3, -8, -9, -8, -7, -5, -60, -3, -2, -1, -5, -8, -8}, -124)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{-1, 1, -1, 0, 1, -1, 1, -1, 1, -1, -2, 1, -1, 0, -1, 1, -1}, -4)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{1, 3, -4, 5, -6, 7, -6, -8, 9, 4, -2, 2, 5}, -14)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{10, -20, 30, -40, 50, 70, -80, 90, -100, 50, 50}, -100)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{-10, -30, -50, 60, -70, -7, -90, 100, -70}, -197)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{-10, -9, -7, -6, -5, -3, -70, -100, -2, -1, -5, -7}, -225)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{-8, -9, 20, 40, -50, 60, -70, 80, 100, -9}, -70)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{50, -50, 100, -100, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 99, 50}, -100)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 0, -99, -1, 90, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1}, -100)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{1, -1, 1, 1, -1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{100000, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -7, -1, 1, -1, 1, 0, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -8)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{1, 1, -1, 1, -50000, -1, 1, -1, 1, 0, -1, 1, -1, 1, -1, 1, -1, 1}, -50001)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{-10, -9, -7, -6, -3, -70, -2, -1, -5, -7}, -120)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{1, -1, -1, 1, -1, 1, 1, -1, 1, 0, -99, -1, 90, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, -1, 1}, -100)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 50000, 100000, -50000, -10, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000}, -150010)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{-1, 1, -1, 0, 1, -1, 1, -1, 1, -1, -2, 1, -1, 0, -1, 1, -79, -1}, -83)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -21, -100000, 100000, -50000, -100000, -100000}, -250021)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{-1, 2, -3, 4, -5, 6, -7, 8, -7, -9, 10, -7, 4, 10}, -16)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{10, -20, 30, -21, -40, 50, -60, 70, -21, -80, 90, -100, 10}, -112)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{1, -4, 30, 5, -6, 7, -8, 9, 4, -2, 50}, -8)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []int{1, -2, 3, -4, 4, 100, 7, -8, 4, -3, 2, -1, -8}, -14)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{10, -20, 30, -21, -40, -60, 70, -21, -80, 90, -100, 10}, -162)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{-8, 20, 40, -50, 60, -70, 80, 100}, -70)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{100, -10, -30, -50000, -30, 40, -50, 60, -70, -2, 80, 39, -90, 100, 100}, -50092)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{1, 1, -1, 1, -1, 1, -1, 1, -20, 1, -1, 1, -1, -4, 1, -1}, -24)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{3, -8, -9, -9, -7, -5, -90, -60, -3, -9, -2, -1, -5, -8}, -216)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{-10, -9, -8, -7, -6, -5, -4, -99, -3, -2, -1, 30, -8}, -154)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{60, 3, -4, 5, -6, 7, -5, -8, -3, 2, -1, 60}, -16)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{-10, -9, -7, -7, -6, -5, -4, -50000, -2, -2, -8}, -50060)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{-10, -9, -7, -6, -5, -9, -9, -100, -2, -1, -5, -5, -9}, -177)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{-1, 2, 4, -5, 6, 39, -7, 8, -9, 10}, -9)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{1, 0, -70, -1, 1, 1, 0, 1, -1, 100000, -1, 2, -1}, -71)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{-10, -30, -30, 40, -50, 60, -70, -89, -90, 100, -10}, -269)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{30, -100, 50, -50, 100, -100, 50, 100, -100, 50, -50, 100, 51, -100, 50, -50, 100, -101, 50, 49, -50, 100, 30}, -101)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -70}, -70)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{20, -30, 40, -9, 60, -70, 80, -90, 100, 100}, -90)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, -70, -1, 1, -1, -1, 1, -1, 1, -1, 1, 0, 1}, -73)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{1, -6, -3, -4, 5, -6, 7, -8, 9, 4, 8, -2, 2, -6}, -15)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{-10, 50, -30, -5, 40, -50, 60, 50, -70, 81, -90, 100}, -90)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{-10, -9, -7, -6, -5, 5, -3, -2, 50, -1, -8}, -37)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{1, -2, 3, -4, 5, -6, 7, -8, 4, -3, 2, 4}, -8)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{3, 49, -9, -9, -7, -5, -90, -60, -3, -9, -2, -1, -7, -8}, -210)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{-1, 2, -3, 4, -5, 6, -50, 8, -7, -9, 10, -7}, -58)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{1, -4, 30, 5, -6, 7, -8, 9, 4, -2, 50, 1}, -8)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, -1, 1}, -1)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{-10, -30, -50, 60, -70, -7, -90, 100, 100}, -197)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, 2, -1, 1, -1, 1, -1, 90, -1, -89, -1, 1, -1, 0, -1, 1, -1, 1, -1, 1, -1, -1, 1, 1}, -93)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{10, -20, 30, 70, -78, 90, -100, 50}, -100)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{-70, -1, 1, 0, -1, -8, 1, -1, 1, -1, 2, -1}, -79)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 9, 4, -3, -1}, -8)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{1, -1, 1, -1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 0}, -2)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{20, -30, 40, -9, 60, -70, 39, 80, -90, 100, 100, -90}, -90)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{-1, 0, -1, 0, 1, -1, 1, -1, 1, -1, -2, 1, -1, 0, -1, 1, -1}, -5)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{-3, 1, -2, -4, 5, -6, 7, -8, 4, -3, 2, -1}, -10)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{100000, 1, -1, 1, -2, -1, 1, -1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -7, -1, -70, 1, -1, 1, 0, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -78)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{100000, 1, -1, 1, 1, -1, 1, 2, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{1, -4, 30, 5, 100000, -6, 7, -8, 9, 4, -2, 50}, -8)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{-1, 2, -3, 4, -5, 6, -7, -90, -9, 10}, -106)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{100, -10, -30, -50000, -30, 40, -50, 60, -70, -2, 80, 39, 100, 100}, -50092)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -10, 100000, -50000, 50000, -100000, -50000, -50000, 50000}, -200010)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{-8, -9, 20, -30, 40, -50, 60, 80, -9, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{10, -20, 30, 1, 70, -78, 90, -100, 50}, -100)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{1, -1, 1, 1, -1, 1, -20, 1, -1, 21, 1, -1, 1, -1}, -20)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{-10, -9, -7, -6, -5, -9, -9, -100, -2, -1}, -158)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{-9, -7, -6, -5, 5, -2, 50, -1, -8}, -27)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{1, -1, 1, -1, 1, -1, -1, -1, 1, -1, 1, -1, -1}, -4)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{-10, -9, -8, -7, -5, -60, -3, 1, -2, -1, -5}, -109)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{1, -1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -2)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{10, -4, -20, 30, -40, 50, 70, -80, 90, -100, 50}, -100)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []int{-8, -9, 40, -50, 60, -70, 100, -50}, -70)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{1, -6, -3, -4, 5, -6, 7, -8, 9, 4, 8, -2, 2, 9}, -15)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []int{-1, 2, 4, -5, 6, -7, 8, -7, -9, 10, -7, 4, 10, 2}, -16)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{1, -1, -1, 1, -1, 1, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []int{-20, 30, 50, 70, -80, 90, -100}, -100)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{100000, 1, -1, 1, -2, -1, 1, -1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -7, -1, -70, 1, -1, 1, 100000, 0, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -78)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []int{-100, 50, -21, -50, 100, -100, 50, -50, -99, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50}, -320)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []int{100000, 1, -1, 1, 99, -1, 1, 2, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{100000, -50000, 50000, 100000, -50000, 50000, -100000, 100000, -50000, 50, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, -100000, -100000}, -250000)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, -10, 100000, -3, -50000, 50000, -100000, -50000, -50000}, -200013)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{1, 1, -1, 1, 1, -1, 1, -20, 1, -1, 1, -1, 1, 1, -1}, -20)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{-10, -9, -8, -6, -5, -4, -3, -2, -1, -10, -8, -10}, -76)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{1, -2, 3, 5, -6, 7, -8, 4, -3, 2, -1, 4, -2, 4}, -8)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{10, -20, 30, -40, 50, 70, -80, -29, -100, 50, -29}, -209)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -7, 10, 2}, -9)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, 0, 1, -1, 90, 0, 1, -1, 1, -1, -70, -1, -101, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, -1}, -174)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{1, 1, 1, -1, 1, -20, 1, -1, 21, 1, -1, 1, -1}, -20)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, 6, 4}, -9)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{1, 1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, -4, 1, -1}, -5)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, -1}, -1)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{-10, 50, -30, -5, 40, -50, 60, -70, 81, -2, 100}, -70)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{-10, -9, -7, -6, -5, -3, -9, -100, -2, -1, -7}, -159)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -1, -10, -3}, -68)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{50, -50, 100, -100, -99, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50, -50, 100, -100}, -199)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{10, -20, 30, 50, -60, 70, -80, 90, 10}, -80)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{3, -8, -9, -8, -7, -5, -60, -3, -9, -2, -1, -5, -8, -5, -5}, -135)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 0, 1, -1}, -1)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, -1, 1, -1, 1, -1, 1, -1, 1, 1}, -2)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{-1, 2, -3, 4, -5, 6, -7, 8, -9, 10, -7, 10, 2, 10}, -9)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{-9, -9, 20, -30, 40, -50, 60, -70, -8, -50000, -90, 100, 40, -8}, -50168)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{40, 50, -30, -5, 40, 60, -70, -71, 81, -90, 100}, -150)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{-1, 2, 4, -50, -5, 6, -7, 8, -9, 10, -7, 10, 2}, -57)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{-10, -30, 40, -50, 60, -70, -70, 80, -89, 60}, -149)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{100, -10, -30, -30, -50, 60, -70, -2, 80, 39, 100, 100, -30}, -132)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{10, -101, -20, 30, 1, 70, -100000, 90, -100, 50}, -100030)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{60, 3, -4, 50000, 5, -6, 7, -8, -3, 2, -1, 60, 2}, -11)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{-1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 0, -1, 0, -1}, -3)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{-9, -9, 20, -30, 40, -50, 60, -70, 80, -90, 100, -30}, -90)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{10, -20, 30, -21, -40, 50, -60, 70, -21, -80, 90, -100, 10, 10}, -112)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{100000, -1, 1, -2, -1, 1, -1, 1, -1, 1, -1, 1, -1, 90, 0, 1, -7, -1, -70, 1, -1, 1, 0, 1, -1, 2, -1, 1, -1, 1, -1, 1}, -78)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{1, 50, 3, -4, -10, 5, -6, 7, -8, 9, -10}, -17)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{-8, -49, -9, -30, 40, -50, 60, 80, -70, 80, -90, 100, 100}, -106)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{30, -100, 50, -50, 100, -100, 50, -50, 100, -100, 80, 50, -50, 100, -100, 50, -50, 100, -100, 50, 49, -50, 100}, -100)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{50, -50, 100, -100, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 99, 50, -50}, -100)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{1, -3, -4, 5, 1, -6, 7, -8, 9, 4, -2, 2, 9}, -8)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{-8, -9, 40, -50, 60, -70, -50}, -120)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{-4, 6, 5, -6, -8, 9, 4, -2, 2}, -14)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{100000, -50000, 50000, 100000, -50000, 50000, -100000, 100000, -50000, 50, 50000, -100000, 50000, 100000, -50000, 50000, -100000, 100000, -50000, -100000, -100000}, -250000)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{-10, -9, -7, -6, -5, -4, -3, -2, 50, -1, -8, -6}, -46)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{1, -1, 21, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1}, -1)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []int{-70, -1, 1, 0, -1, -8, 1, -1, 1, -1, 2, -1, -1}, -79)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{1, -1, 1, -1, 1, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 0, 1, -1, 1, -1, -70, -1, 1, -1, 1, -1, 1, -2, -1, 1, -1, 1, 0, 1, 1, -1}, -74)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{1, -1, 1, 1, -1, 1, -20, 1, -1, 21, 10, -1, 1, -1}, -20)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{-1, 2, -3, 4, -5, 6, -7, 10, -7}, -7)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{1, 30, 5, -6, 7, -8, 9, 4, -2, 50}, -8)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{1, -29, 3, -4, 5, -6, 7, -8, 9, -10, -10}, -43)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{1, -1, -1, 1, -1, 1, -1, 1, 1, 2, -1, 1, -1, 1, -1, 90, -1, -89, 0, 1, -1, 0, 0, 1, -1, 1, -1, 1, -1, -1, 1, 1}, -91)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{10, -20, -21, -40, 50, -60, 70, -21, -21, -80, 90, -100, 10}, -153)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{1, -1, 1, 1, -1, -1, 1, -1, 1, -1, 1, 1}, -2)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{2, 1, -1, 1, 1, -1, -8, 1, -1, -1, 1, -1, 1, -1}, -10)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []int{-10, -9, -8, -1, -1, -5, 49, -3, 50000, -9, -2, 100000, -1, -9}, -34)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{-8, 20, -30, 40, -50, 60, -70, 80, 100}, -70)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{10, -20, 30, -21, -39, 50, -60, 70, -21, -80, 90, -100, 10, -100}, -201)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{1, -1, 1, -1, 1, -1, 1, -1, 1, 2, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, 81, 1, -1, 1, -1, 1, -1, 1, -1, -1}, -2)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{50, -50, 100, -100, -99, 50, 100, -100, 50, -50, 100, -100, 50, -50, 100, 50, -50, 100, 50}, -199)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{1, -1, 1, -1, 1, -1, 1, 0, -1, -7, -1, 1, -1, 1}, -9)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{60, 3, -4, 50000, 5, -6, 7, -8, -3, 2, -1, 60, 2, -6}, -11)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{-10, -10, -9, -7, -6, -5, -3, -8, -100, -2, -1, -4}, -165)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{1, -1, 1, 0, -1, 1, 1, -1, 1, -1, 1, -1, 90, 0, 1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 89, 1, 0}, -1)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{1, -2, -4, 5, -6, 7, -8, 9, -10}, -10)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{100, -10, -30, -50000, -30, 40, -50, 60, -70, -2, 80, 39, 100, 100, -50000}, -99773)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{-4, 6, 5, -6, 7, -8, 9, 4, -2, 2, -6}, -8)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{-1, 2, -71, 4, -5, 6, -50, 8, -7, -9, -71, 10, -7}, -195)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{-8, 101, -8, 20, 40, -50, 60, 80, 100, -9}, -50)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{-30, -9, 20, -30, 40, -50, 80, 80, -90, 100, 20}, -90)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []int{3, -8, -9, -9, -7, -5, -60, -3, -9, -2, -1, -5, -8, 3, -9, -2, -8}, -142)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{89, -10, -9, -7, -6, -3, -70, -2, 49, -5, -7}, -107)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []int{100000, 1, -1, 1, -1, 1, -1, 1, -1, 1, -1, 1, -2, -1, 90, 0, 1, -7, -1, 1, -1, 1, 0, 1, -1, 2, -1, 1, -1, 1, -1, 0, 100000}, -8)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []int{-10, -9, -8, -7, -5, -60, -3, -9, -2, 30, -5}, -113)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []int{1, 1, -1, 1, -1, 1, -1, 1, -20, 1, -1, -19, 1, -1, 1, -1}, -39)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []int{-10, -9, -8, -7, -6, -5, -4, -3, -2, -8, -1, -10, -6}, -79)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []int{10, -20, 30, -40, 3, 50, -60, 70, -80, -100, 10}, -180)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []int{20, -30, -50, 60, -70, 80, -90, 100}, -100)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []int{-1, 2, 80, -3, 4, -5, 6, -7, 8, -9, 10, 8, -7}, -9)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []int{-10, -9, -7, -7, -6, -5, -50000, -2, -2, -8}, -50056)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []int{-10, -10, -6, -5, -3, -9, -100, -2, -1, -4}, -150)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []int{3, -8, -9, -9, -7, -5, -60, -9, -2, -1, -5, -8, -60}, -183)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []int{-10, -30, -30, 40, -50, 60, -70, 81, -90}, -99)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []int{20, -50, 60, -70, 80, -90, 100, 20}, -90)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []int{1, 1, -1, 1, -1, 1, -1, 1, 49, -20, 1, -1, 1, -1, 1, -1, 1}, -20)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []int{10, -20, 30, -21, -39, 50, 70, -21, -80, 90, -100, 10, -100, 90}, -201)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []int{-1, 2, 80, -3, 4, -5, 6, -7, 8, -9, 10, 8, -7, -9}, -16)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []int{1, -4, 6, -6, 7, -8, 9, 4, -2, 2}, -8)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []int{10, -20, 30, 50, 70, -80, 90, 90}, -80)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []int{-3, 21, 1, -2, 3, 5, -6, 7, -8, 4, -3, 2, -1}, -8)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []int{60, 3, -4, 5, -6, 7, -5, -8, -3, 2, -1, 60, -6, 3}, -16)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []int{10, -20, 30, -40, 3, 50, 21, 70, -80, 89, -100, 10}, -100)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []int{10, -20, 30, 50, 70, 90, -100}, -100)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []int{-3, 1, -2, 3, -4, 5, -6, 7, -8, 5, 2, -1, -1}, -8)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []int{-100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, 100, -100, 50, -50, -50, 100, -100, 50, -50, 100, 50}, -150)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []int{-10, -10, -9, -7, -6, -5, -3, -9, -100, 7, -1, -5}, -159)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, []int{-8, -9, 20, -30, 40, -9, 60, 89, -70, 80, -90, 100}, -90)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []int{1, -1, 1, 1, -1, 80, 1, -1, 1, -49, 2, -1}, -49)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, []int{21, -1, 1, 1, -1, 0, -1, 1, -1, 1}, -2)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, []int{-3, 21, 1, -2, 3, 5, -8, -6, 7, -8, 4, -3, 2, -1}, -15)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, []int{3, -8, -9, -8, -7, -5, -60, -3, -9, -2, -1, -5, -8, -60}, -185)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, []int{20, -31, 40, -9, 60, -70, 80, -90, 100, 100, -90}, -90)
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
	check(t, 1007, []int{-2, 6, -4, 5, -6, 7, -8, -3, -3, 2, -1, 4}, -14)
	if !t.Failed() { println("ok 1007 HEP_OK_TOKEN") }
	check(t, 1008, []int{20, -8, -10, 20, -30, 40, -50, 60, 80, -70, 80, -90, 100, 80, 20, -50}, -90)
	if !t.Failed() { println("ok 1008 HEP_OK_TOKEN") }
	check(t, 1009, []int{100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 50000, 100000, -50000, -10, -100000, 100000, -50000, 50000, -100000, 100000, -50000, 50000, -100000, 100000}, -150010)
	if !t.Failed() { println("ok 1009 HEP_OK_TOKEN") }
	check(t, 1010, []int{-40, -10, -9, -7, -7, -6, -5, -50000, -2, -2, -8}, -50096)
	if !t.Failed() { println("ok 1010 HEP_OK_TOKEN") }
	check(t, 1011, []int{10, -20, 30, -21, -40, 50, -60, 50000, 70, -21, -80, 90, -100, 10, 10}, -111)
	if !t.Failed() { println("ok 1011 HEP_OK_TOKEN") }
}
