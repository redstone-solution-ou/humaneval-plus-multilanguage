package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, arr []int, k int, expected int) {
	t.Helper()
	result := AddElements(arr, k)
	if result != expected {
		t.Fatalf("case %d: got %d, expected %d", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{1, -2, -3, 41, 57, 76, 87, 88, 99}, 3, -4)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{111, 121, 3, 4000, 5, 6}, 2, 0)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{11, 21, 3, 90, 5, 6, 7, 8, 9}, 4, 125)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{111, 21, 3, 4000, 5, 6, 7, 8, 9}, 4, 24)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{1}, 1, 1)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{98, 87, 76, 65, 54, 43, 32, 21, 10}, 5, 380)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{-4, 5, 67, 34, 56, 12, 89, 23, 45}, 7, 259)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{100, 200, 300, 400, 500, 600}, 3, 0)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{10, 20, 30, 40, 50, 60}, 1, 10)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9}, 4, -10)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{9, 10, 11, 100, 200, 300}, 5, 30)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{90, 80, 70, 60, 50, 40, 30}, 3, 240)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{1, 11, 22, 99, 100, 999}, 6, 133)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{5, 10, 15, 20, 25, 30, 35, 40, 45, 50}, 10, 275)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{101, 202, 303}, 2, 0)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{98, 87, 65, 54, 43, 32, 21, 10, 87}, 5, 347)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{100, 199, 300, 400, 500, 600}, 3, 0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{200, 300, 400, 500, 600}, 3, 0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9}, 3, -6)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{100, 199, 300, 400, 500, 600}, 2, 0)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{98, 87, 76, 20, 65, 54, 43, 32, 21, 10}, 5, 346)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{98, 87, 76, 20, 65, 54, 43, 32, 21, 10, 87}, 5, 346)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{100, 199, 400, 500, 600}, 2, 0)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{-4, 5, 67, 34, 56, 12, 23, 87}, 7, 193)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{-1, -2, -3, -4, -5, -6, -7, -8, -10}, 3, -6)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{90, 80, 70, 60, 50, 40, 30, 90}, 3, 240)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{-1, -2, -3, -4, -5, -6, -7, 99, -10}, 3, -6)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{100, 199, 300, 400, 500, 600, 600}, 3, 0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{-4, 5, 67, 34, 56, 12, 23, 87, 67, 34}, 7, 193)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{101, 303}, 2, 0)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{5, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50}, 10, 223)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{9, 10, 11, 101, 200, 300}, 6, 30)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{5, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50, -2}, 10, 223)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{-4, 5, 67, 34, 56, 12, 23, 87, 67}, 7, 193)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{100, 199, 300, 400, 500, 600}, 1, 0)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{100, 199, 400, 9, 500, 600}, 2, 0)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{100, 199, 299, 400, 500, 600}, 3, 0)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50}, 10, 199)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50, 5}, 10, 199)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{100, 199, 300, 400, 500, 600, 300}, 2, 0)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{-1, -2, -3, -4, -5, -6, -7, 99, -10}, 2, -3)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{100, 199, 300, 399, 500, 600, 50, 300}, 1, 0)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{9, 10, 11, 100, 200, 300}, 4, 30)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{101, 23}, 2, 23)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{-7, -1, -2, -3, -4, -5, -6, -7, 99, -10}, 2, -8)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{-1, -2, -3, -4, -5, -6, -7, -8}, 5, -15)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{-1, -2, -3, -4, -5, -6, -7, 99, -10}, 4, -10)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{-4, 5, 67, 34, 56, 12, 89, 23, 11, 45}, 7, 259)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{100, 199, 300, 400, 500, 600, 300}, 7, 0)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{90, 80, 60, 50, 40, 51, 30}, 3, 230)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{-1, -2, -3, -4, -5, -6, 35, -8}, 5, -15)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{304, 101, 303}, 2, 0)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{98, 87, 65, 54, 43, 32, 21, 10, 87, 21}, 6, 379)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{9, 10, 100, 200, 10, 300, 10}, 5, 29)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50, 5, 10}, 11, 244)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{23, 101, 23}, 2, 23)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{90, 80, 70, 60, 50, 40, 30}, 2, 170)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{-1, -2, -3, 12, -5, -6, 35, -8}, 5, 1)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{-4, 5, 67, 34, 56, 12, 89, 23, 11, 45}, 8, 282)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{-4, 5, 67, 34, 56, 12, 23, 87}, 6, 170)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{101, 23}, 1, 0)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{202, 101, 202, 303}, 2, 0)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{-4, 5, 67, 34, 56, 12, 23, 87, 67, -4}, 7, 193)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{-1, -2, -3, -4, -5, -6, -7, -8, -9, -8}, 3, -6)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{5, 21, 10, 20, -2, 25, 30, 35, 40, 45, 50}, 9, 184)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{-5, 5, 67, 34, 56, 12, 23, 87, 67, 34}, 7, 192)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50}, 12, 294)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{90, 80, 70, 60, 50, 40, 30, 90, 70}, 3, 240)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{100, 300, 400, 500, 600, 600}, 1, 0)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{5, 10, 15, 20, 24, 30, 35, 40, 45, 50}, 10, 274)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{100, 199, 400, 9, 600}, 2, 0)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{98, 87, 76, 20, -6, 65, 54, 43, 32, 21, 10, 87}, 5, 275)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{90, 23, 70, 60, 50, 40, 30}, 3, 183)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{100, 35, 199, 400, 500, 600, 300}, 2, 35)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 49}, 11, 244)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{5, 10, 15, 20, -2, 25, 30, 35, 40, 16, 45, 50}, 11, 239)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{100, 199, 300, 400, 500, 600, 600, 199}, 2, 0)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{-1, -2, -3, -4, -6, -7, -8, -9}, 4, -10)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{-1, -2, -3, -4, -6, 16, -8, -9}, 4, -10)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{60, 101, 303}, 2, 60)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{-1, -2, -3, -4, -5, -6, -7, 99, -10}, 5, -15)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{98, 87, 76, 20, -6, 65, 43, 32, 21, 10, 87}, 5, 275)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{100, 199, 300, 400, 500, 600, 300}, 1, 0)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{98, 87, 76, 20, -6, 54, 43, 32, 21, 10, 87}, 5, 275)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{100, 35, 199, 400, 500, 600, 300, 199}, 5, 35)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{5, 21, 10, 20, -2, 25, 30, 35, 40, 45, 50}, 10, 229)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{100, 35, 199, 501, 400, 500, 600, 300}, 1, 0)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{50, 9, 100, 200, 10, 300, 10}, 5, 69)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{100, 35, 199, 400, 500, 600, 500, 300, 199}, 2, 35)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{5, 21, 10, 15, 20, 70, 25, 30, 35, 40, 45, 50}, 10, 271)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{-5, 5, 67, 34, 56, 12, 23, 87, 67, 34, 12}, 6, 169)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50}, 11, 244)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{23, 100, 101, 23}, 2, 23)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{98, 87, 76, 20, 65, 54, 43, 32, 21, 10, 87, 87, 54}, 5, 346)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{-2, -3, -4, -5, -6, -7, 99, -10}, 4, -14)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{5, 21, 10, 15, 20, 70, 25, 30, 35, 40, 45, 50, 40}, 10, 271)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{100, 199, 300, 400, -7, 600, 300}, 7, -7)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{-4, 5, 67, 56, 12, 23, 87, 67}, 7, 246)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{200, 301, 400, 500, 600}, 2, 0)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{-1, -2, -3, -4, -5, -6, 8, 99, -10}, 3, -6)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{100, 199, 300, 32, 400, 500, 600}, 3, 0)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{90, 80, 70, 60, 50, 40, 31}, 3, 240)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 5}, 10, 199)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{5, 21, 10, 15, 20, -2, 25, 30, 35, 40, 45, 50, 5, 25}, 11, 244)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{9, 10, 11, 100, 12, 200}, 4, 30)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10}, 8, 110)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11}, 5, -385)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110}, 7, 280)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{111, 321, 500, 100, 200, 300, 400, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{11, 22, 33, 44, 55, 66, 77, 88, 99}, 9, 495)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -495)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 3, 0)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{1000000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 4, 20)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{10, 20, 31, 40, 50, 60, 70, 80, 90, 100, 110}, 7, 281)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10, 7}, 8, 110)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 4, 0)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 9, 33, 10}, 9, 119)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{1000000, 3, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10, 7}, 8, 113)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{111, 1111, 22, 222, 333, 445, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{-99, -89, -77, -66, -55, -44, -33, -22, -11}, 5, -386)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{1000000, 200, 3, 40, 5000000, 60, 7, 4999999, 8000, 9, 10, 7}, 8, 110)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{10, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 3, 10)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 5, 0)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{-99, -89, -77, -55, 900, -44, -33, -22, -11}, 5, -320)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{8000, 1000000, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10}, 8, 110)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{10, 200, 300, 400, 600, 700, 800, 900, 1000}, 3, 10)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000, 7000}, 4, 0)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{10, 200, 300, 400, 700, 800, 900, 200, 1000}, 3, 10)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{3, 200, 3, 40, 5000000, 7, 8000, 9, 10, 7}, 8, 62)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{10, 20, 31, 40, 50, 60, 70, 1000000, 80, 90, 100, 110}, 6, 211)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -496)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4039, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{-99, -89, -77, -55, 900, -44, -33, -22, -11}, 6, -364)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{2, 200, 3, 40, 5000000, 7, 8000, 9, 10, 7}, 8, 61)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{111, 1111, 22, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, -55, 8000, 9000, 555}, 12, 22)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{111, 1111, 22, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 200}, 3, 0)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 10, 10}, 8, 110)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 333}, 6, 20)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{1000, 20, 101, 300, 39999, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{1000000, 20, 5000000, 40000, 100, 500, 10000, 6000, 70, 800}, 4, 20)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{100, 100, 201, 300, 400, 500, 600, 700, 800, 900, 1000, 200}, 3, 0)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000}, 4, 0)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1000000, 20, 5000000, 40000, 100, 500, 9999, 6000, 70, 801}, 3, 20)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{1000, 20, 101, 300, 39999, 100, 500, 10000, 6000, 70, 40000, 800}, 4, 20)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{80, 8, 200, 3, 40, 5000000, 60, 7, 4999999, 8000, 9, 10, 7}, 8, 198)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4039, 5050, 6000, 4039, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{1000000, 200, 2000, 40, 5000000, 60, 7, 8000, 9, 10}, 8, 107)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{111, 1111, 22, 222, 0, 555, 666, 888, 999, 1000, 2000, 3030, 5050, 6000, 7001, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{-99, -89, -77, -55, 900, -44, -22, -11}, 7, -386)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{-99, -99, -89, -77, -55, 900, -44, -33, -22, -11}, 5, -419)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 444, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{111, 1111, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 6000, 7000, 8000, 9000}, 12, 0)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{1000, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 5, 0)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{3, 201, 3, 40, 5000000, 7, 8000, 9, 10, 7}, 8, 62)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 500, 20}, 4, 20)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{1000, 50, 20, 101, 300, 39999, 100, 500, 10000, 6000, 70, 40000, 800}, 4, 70)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 501, 6000, 70, 40000, 333}, 6, 20)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{-100, -89, -77, -55, 900, -44, -22, -11}, 7, -287)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{1000000, 200, 3, 40, 60, 7, 4999999, 8000, 9, 10, 7}, 8, 110)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{1000, 300, 300, 100, 500, 10000, 6000, 70}, 5, 0)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{10, 20, 31, 40, 50, 60, 70, 80, 90, 100, 111}, 7, 281)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{10, 901, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 3, 10)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 13, 22)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000}, 5, 20)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{1000, 20, 101, 300, 39999, 100, 500, 6000, 40000, 800}, 4, 20)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{10, 20, 31, 40, 50, 60, 71, 1000000, 80, 90, 100, 110}, 6, 211)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{1000001, 200, 3, 40, 5000000, 7, 8000, 9, 10}, 8, 59)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{-99, -88, -77, -55, 900, -44, -22, -11}, 8, -396)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{10, 200, 300, 400, 700, 800, 900, 200, 1000}, 2, 10)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 8000}, 12, 22)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{-99, -99, -89, -77, -55, 900, -44, -33, -22, -11}, 6, -419)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 1111}, 12, 22)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{100, 100, 201, 99, 300, 400, 500, 600, 700, 800, 900, 1000, 200}, 2, 0)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444, 1000}, 10, 22)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{200, 300, 400, 500, 600, 700, 800, 900, 1000}, 3, 0)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 333}, 7, 20)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{1000, 101, 300, 39999, 100, 500, 6000, 40000, 800, 20}, 4, 0)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 90}, 7, 280)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{111, 1111, 0, 222, 333, 300, 444, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 8000}, 12, 0)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{111, 321, 500, 100, 200, 300, 400, 600, 700, 200}, 3, 0)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{1000, 20, 101, 300, 40000, 100, 500, 500, 10000, 501, 6000, 70, 40000, 333}, 6, 20)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{200, 300, 400, 500, 600, 700, 800, 900, 1000, 600}, 3, 0)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{111, 1111, 22, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{1000000, 20, 5000000, 40000, 100, 500, 10000, 6000, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{-99, -99, -89, 7001, -55, 900, -44, -33, -22, -11}, 6, -342)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 444, 7000, 8000, 9000, 111}, 11, 22)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 4040}, 12, 22)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{1000000, 200, 3, 40, 5000000, 60, 7, 11, 8001, 8000, 9, 10, 5000000}, 8, 121)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{10, 20, 31, 40, 50, 60, 70, 80, 90, 100, 111}, 3, 61)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{111, 1111, 22, 333, 444, 555, 71, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 93)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 10, 10, 10}, 8, 110)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{-99, -89, -77, -55, 900, -44, -33, -22, -11, -99}, 6, -364)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 4040}, 11, 22)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{-99, -88, -78, -66, -55, -44, -33, 10000, 600, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -474)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{1000000, 3, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10, 7}, 7, 106)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{100, 200, 300, 400, 501, 600, 700, 800, 900, 1000, 200}, 3, 0)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{111, 1111, 22, 55, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 1111}, 12, 77)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{1000000, 20, 300, 40000, 100, 40001, 500, 10000, 6000, 70, 800}, 3, 20)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{100, 200, 400, 500, 600, 700, 800, 900, 1000, 200}, 3, 0)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{1000, 20, 300, 40000, 100, 500, 100, 6000, 70, 800}, 6, 20)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{1000, 555, 101, 300, -89, 100, 500, 10000, 6000, 70, 40000, 800}, 4, 0)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{20, 200, 3, 40, 5000000, 60, 7, 8000, 10}, 8, 130)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000}, 4, 0)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{1000000, 20, 5000000, 40000, 100, 500, 10000, 6000, 70, 800}, 6, 20)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 4, 55, 66, 77, 88, 99}, 10, -496)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{1000000, 2, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10, 7}, 8, 112)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{1000000, 2, 200, 3, 5000000, 60, 7, 8000, 9, 10, 7}, 8, 72)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 4040, 22}, 12, 22)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4039, 5050, 6000, 4039, 7000, 8000, 8999}, 12, 22)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{200, 3, 40, 60, 7, 8000, 9, 10, 7}, 8, 129)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{10, 20, 31, 40, 50, 60, 71, 1000000, 80, 90, 100, 110, 100}, 6, 211)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{200, 3, 40, 60, 7, 9, 10, 7}, 8, 136)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{111, 1111, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 0)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{-99, -99, -89, -77, -55, 900, -44, -33, -21, -22, -11}, 5, -419)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{1000, 300, 300, 100, 100, 500, 10000, 6000, 70}, 5, 0)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{-99, -99, -89, -77, -55, 900, -44, -21, -22, -11}, 4, -364)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 9, 7, 10, 7, 3}, 9, 119)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{-99, -89, -77, -55, 900, -44, -21, -22, -11}, 4, -320)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000, 111}, 4, 0)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{111, 1111, 22, 222, 333, 444, 111, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 11, 22)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{20, 301, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{1000, 20, 101, 300, 39999, 100, 500, 10000, 6000, 445, 70, 40000, 800, 445}, 4, 20)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{100, 100, 201, 99, 300, 400, 500, 600, 700, 800, 900, 1000, 200, 201}, 2, 0)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 6, 20)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{111, 1111, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 6000, 7000, 8000, 9000}, 13, 0)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000, 100}, 4, 0)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{1000, 20, 300, 40000, 100, 500, 100, 6000, 70, 800, 40000}, 6, 20)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 7000, 8000, 9000, 7000}, 12, 22)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{1000, 20, 300, 6000, 500, 10000, 6000, 70, 40000, 799}, 6, 20)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{111, 1111, 22, 222, 334, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 444, 6999, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{1000, 20, 101, 300, 501, 39999, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 1111}, 11, 22)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []int{111, 1111, 22, 222, 333, 444, 111, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 10, 22)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{1000001, 200, 3, 40, 5000000, 7, 8000, 9, 10}, 9, 69)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{1000001, 200, 3, 40, 5000000, 40, 8000, 9, 10, 8000}, 9, 102)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{1000, 20, 101, 300, 40000, 100, 500, 500, 10000, 501, 6000, 70, 40000, 333, 333}, 6, 20)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 10, 10}, 7, 110)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{-99, -89, -66, -55, -44, -33, -22, -11}, 5, -353)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{1000, 20, 101, 300, 39999, 100, 5, 6000, 40000, 800}, 4, 20)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{1000, 20, 101, 300, 40000, 99, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{111, 321, 500, 100, 200, 300, 400, 99, 700}, 3, 0)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{111, 1111, 22, 222, 333, 445, 555, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 4040}, 13, 22)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 7000, 8000, 9000, 7000, 9000}, 12, 22)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{1000, 555, 101, 300, -89, 100, 500, 10000, 6000, 70, 40000, 800}, 12, -19)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{-99, -99, -89, 7001, -55, -44, -33, -22, -11}, 6, -386)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 110, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800}, 5, 0)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{111, 1111, 0, 222, 333, 300, 444, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 8000}, 11, 0)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{1000, 300, 300, 100, 500, 10000, 6000, 70, 300}, 5, 0)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{200, 3, 40, 60, 7, 8000, 9, 10, 7}, 3, 43)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{111, 1111, 22, 222, 0, 555, 666, 888, 1000, 2000, 3030, 5050, 6000, 7001, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{1000, 20, 4039, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 800, 101}, 5, 20)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 800, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 13, 22)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{111, 1111, 22, 222, 333, 444, 555, 8999, 666, 777, 888, 999, 1000, 2000, 201, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{100, 200, 400, 500, 600, 700, 800, 900, 1000, 101, 200}, 3, 0)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{111, 1111, 22, 7999, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{1000, 20, 300, 20, 6000, 500, 10000, 6000, 70, 40000, 799}, 6, 40)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{1000, 555, 101, 300, -89, 101, 500, 10000, 6000, 70, 40000, 800}, 12, -19)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 7000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{1000000, 200, 2, 40, 5000000, 60, 7, 8000, 10, 10}, 7, 109)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{10, 20, 31, 40, 50, 60, 70, 1000000, 80, 90, 110}, 6, 211)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 112, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{1000, 20, 300, 1000001, 500, 10000, 6000, 70, 40000, 799}, 6, 20)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{10, 200, 300, 400, 700, 800, 900, 200, 1000, 900}, 9, 10)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{111, 799, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444, 1000}, 10, 22)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{-99, -89, -77, -55, 112, 900, -44, -33, -22}, 6, -320)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 34, 44, 55, 66, 77, 88, 99}, 10, -496)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{1000000, 3, 200, 3, 40, 5000000, 60, 7, 6, 8000, 9, 10, 7}, 7, 106)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{1000000, 200, 12, 3, 40, 5000000, 60, 7, 8000, 9, 7, 10, 7, 3}, 9, 122)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{111, 1111, 22, 222, 333, 444, 555, 666, 88, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 110)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 4, 66, 77, 88, 99}, 10, -496)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{1000, 20, 300, 20, 6000, 500, 10000, 6000, 70, 40000, 799}, 5, 40)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{-99, -89, -77, -55, 900, -44, -22, -11}, 4, -320)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{11, 22, 33, 44, 55, 66, 77, 88, 99}, 8, 396)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{111, 1111, 22, 222, 333, 444, 111, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{111, 1111, 22, 112, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{20, 71, 301, 40000, 100, 500, 10000, 6000, 70, 40000, 800, 100}, 5, 91)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{10, 20, 31, 40, 50, 60, 70, 1000000, 80, 90, 100, 110, 1000000}, 6, 211)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{1000, 20, 101, 300, 34, 100, 500, 10000, 6000, 70, -100, 40000, 800}, 5, 54)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []int{100, 200, 400, 500, 600, 700, 800, 900, 1000}, 4, 0)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 6, 20)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{1000, 20, 101, 300, 39999, 100, 5, 6000, 40000, 800, 20}, 4, 20)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{3, 201, 3, 40, 5000000, 7, 8000, 9, 10, 7}, 7, 53)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{1000000, 3, 200, 3, 40, 5000000, 39, 60, 7, 6, 8000, 9, 10, 7}, 4, 6)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000}, 2, 20)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{200, 300, 400, 500, 600, 700, 800, 900, 1000, 600}, 4, 0)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{1000000, 3, 200, 3, 40, 5000000, 39, 60, 7, 6, 8000, 9, 10, 39, 7}, 4, 6)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{111, 1111, 22, 222, 333, 444, 111, 555, 666, 777, 888, 1000, 2000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 34, 44, 55, 66, 77, 88, 99}, 9, -496)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000}, 6, 20)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{-99, -88, -78, -66, -55, -44, -33, 10000, 600, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, 300, -88}, 10, -474)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 110, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{1000000, 200, 222, 3, 40, 5000000, 60, 7, 11, 8001, 8000, 9, 10, 5000000}, 8, 110)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{1000000, 3, 200, 3, 5000000, 39, 60, 7, 6, 8000, 9, 10, 39, 5000000}, 4, 6)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{111, 1111, 22, 222, 333, 444, 555, 666, 88, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 13, 110)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{111, 1111, 22, 222, 333, 444, 111, 555, 666, 777, 888, 1000, 2000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111, 333}, 12, 22)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{111, 1111, 22, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 4040}, 12, 22)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 4, 66, 77, 88, 99}, 11, -485)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 1111}, 11, 22)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{3, 200, 3, 5000000, 7, 8000, 9, 10, 7}, 8, 32)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{111, 1111, 22, 333, 444, 2000, 555, 666, 777, 888, 667, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{2, 9999, 200, 3, 40, 5000000, 7, 8000, 9, 10, 7, 7}, 8, 52)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{200, 3, 40, 60, 7, 8000, 9, 10, 7}, 9, 136)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{1000000, 20, 5000000, 40000, 100, 500, 9999, 7000, 6000, 70, 801}, 3, 20)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 90, 90}, 7, 280)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{1000, 20, 101, 300, 39999, 1111, 100, 500, 10000, 6000, 445, 70, 40000, 800, 445}, 3, 20)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{1000000, 200, 2000, 40, 5000000, 60, 7, 8000, 9, 10}, 9, 116)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{111, 1111, 22, 222, 333, 444, 111, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 13, 22)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{111, 1111, 6999, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{111, 1111, 22, 222, 333, 444, 555, 8999, 666, 777, 888, 999, 1000, 2000, 202, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 66, 4040, 5050, 6000, 7000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 10000}, 5, 0)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{111, 1111, 22, 222, 333, 445, 555, 888, 10000, 999, 1000, 2000, 8000, 4040, -78, 5050, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000, 7000}, 5, 0)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{-99, -99, -89, -78, -55, 900, -44, -22, -22, -11}, 4, -365)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 666, 800}, 5, 20)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{1000001, 200, 3, 40, 5000000, 7, 8000, 9}, 8, 59)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 22, 33, 44, 4, 66, 77, 88, 99}, 11, -474)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{1000, 6000, 19, 300, 40000, 100, 500, 6000, 70, 800}, 7, 19)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{9, 20, 31, 40, 50, 60, 70, 80, 90, 100, 111, 40}, 7, 280)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{-99, -89, -77, -55, 900, -44, -33, -22, -11, -99}, 7, -397)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{100, 200, 400, 500, 599, 600, 700, 800, 900, 1000, 101, 200}, 3, 0)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{1000000, 2, 200, 3, 5000000, 10, 60, 7, 8000, 9, 10, 7}, 8, 82)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{111, 1111, 22, 7, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 23, 6000, 7000, 8000, 9000}, 13, 29)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{111, 1111, 0, 222, 333, 301, 444, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 8000}, 10, 0)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{200, 3, 40, 60, 999, 7, 8000, 9, 10, 7}, 9, 129)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{111, 1111, 22, 222, 333, 445, 555, 888, 10000, 23, 999, 1000, 2000, 8000, 4040, -78, 5050, 7000, 8000, 9000}, 13, 45)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{9, 7, 31, 40, 50, 60, 70, 80, 90, 100, 111, 40}, 7, 267)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []int{111, 444, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{-99, -89, -77, -55, -44, -21, -22, -11}, 4, -320)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, -55, 8000, 9000, 555}, 12, 22)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{200, 3, 40, 60, 7, 8000, 9, 8, 10, 7}, 4, 103)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{41, 1000000, 3, 200, 3, 40, 5000000, 39, 60, 7, 6, 8000, 9, 10, 7}, 4, 44)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 1111}, 12, 22)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000}, 9, 0)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 70}, 5, 0)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{10, 20, 31, 50, 60, 70, 1000000, 80, 90, 100, 110, 1000000}, 5, 171)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{90, 1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 5, 110)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{1000, 20, 300, 20, 6000, 500, 10000, 6000, 70, 40000, 799, 799}, 5, 40)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{10, 901, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 4, 10)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000}, 3, 20)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{1000, 555, 101, 300, -89, 100, 500, 10000, 6000, 70, -89, 800}, 12, -108)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 90, 90, 30}, 7, 280)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{100, 200, 300, 400, 500, 600, 700, 800, 55, 1000, 200}, 3, 0)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 7000, 555, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{111, 1111, 222, 333, 444, 555, 666, 777, 887, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000, 111}, 4, 0)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{1000, 300, 300, 100, 500, 10000, 6000, 70}, 4, 0)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{-99, -88, -78, -66, -55, -44, -33, 333, -11, 0, 22, 33, 44, 4, 66, 77, 88, 99}, 11, -452)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{1000, 20, 300, 20, 6000, 500, 10000, 6000, 40000}, 6, 40)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{100, 100, 201, 300, 400, 500, 600, 700, 900, 1000, 200}, 3, 0)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{100, 200, 300, 400, 500, 600, 700, 800, 55, 1000, 200}, 2, 0)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{1000, 20, 101, 300, 40000, 100, 500, 500, 10000, 501, 6000, 70, 40000, 333, 333}, 5, 20)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 39999, 888, 999, 1000, 2000, 110, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 500, 20}, 5, 20)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444, 1000, 999}, 10, 22)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{-99, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 4, 66, 77, 88, 99, 99}, 10, -496)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{1000, 8, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000, 10000}, 3, 28)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{1000, 555, 9999, 101, 300, -89, 100, 500, 10000, 6000, 70, 40000, 800}, 12, -19)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{1000000, 2, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10, 7}, 7, 105)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{-99, -89, -77, -55, 222, 900, -44, -33, -22, -11}, 6, -320)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{1000000, 200, 2, 7999, 40, 5000000, 60, 7, 8000, 10, 10}, 7, 102)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{111, 799, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444, 1000, 2000, 2000}, 10, 22)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{1000000, 20, 5000000, 40000, 100, 500, 10000, 6000, 70, 800, 70}, 6, 20)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{111, 321, 500, 101, 200, 300, 400, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444, 1000, 999}, 9, 22)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{111, 1111, 22, 112, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 2000}, 12, 22)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{-99, -89, -77, -66, -55, -44, -10, -33, -22, -11, -11}, 5, -386)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{1000000, 200, 2000, 40, 5000000, 60, 7, 8000, 9, 10, 9}, 8, 107)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{111, 1111, 22, 222, 333, 445, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000, 777}, 12, 22)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{111, 1111, 22, 222, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 1111}, 12, 22)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 70}, 4, 0)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{1000001, 200, 3, 39, 5000000, 40, 8000, 9, 10, 8000}, 9, 101)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{1000000, 3, 200, 3, 5000000, 60, 7, 8000, 9, 10, 7}, 8, 73)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4039, 5050, 6000, 4039, 7000, 8000, 8999, 8999}, 12, 22)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{200, 300, 400, 500, 600, 700, 800, 900, 1000, 600}, 2, 0)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{1000, 20, 300, 500, 10000, 6000, 70, 40000, 799, 40000}, 6, 20)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{3, 200, 3, 40, 5000000, 7, 8000, 12, 10, 7, 3}, 8, 65)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{1000000, 200, 2000, 40, 5000000, 60, 7, 8000, 9}, 8, 107)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []int{1000000, 200, 2000, 41, 5000000, 60, 8000, 9, 10}, 8, 110)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{10, 200, 300, 400, 700, 800, 900, 200, 1000, 900}, 8, 10)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{3, 40, 60, 7, 8000, 9, 8, 10, 7}, 4, 110)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{1000, 300, 40000, 9999, 100, 500, 10000, 9999, 6000, 70, 800, 70}, 3, 0)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []int{1000, 300, 40000, 202, 100, 500, 10000, 9999, 6000, 70, 800, 70}, 3, 0)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{1000, 8, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000, 10000, 70}, 3, 28)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 66, 4040, 5050, 6000, 7000, 8000, 9000, 6000}, 11, 22)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{1000, 8, 20, -66, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000, 10000}, 3, 28)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{111, 4999999, 321, 500, 101, 200, 300, 400, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 7000, 8000, 9000, 7000}, 11, 22)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 444, 6999, 8000, 9000, 111, 8000}, 12, 22)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{20, 301, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 3, 20)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{1000000, 20, 5000000, 40000, 100, 500, 9999, 7000, 6000, 70, 801}, 2, 20)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{111, 321, 500, 101, 200, 400, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{299, 1000, 101, 300, 39999, 100, 500, 6000, 40000, 800, 20, 500}, 4, 0)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{1000000, 2, 200, 3, 5000000, 60, 7, 8000, 9, 10, 5000000, 10}, 9, 81)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{111, 1111, 22, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 8, 5050, 6000, 7000, 8000, 4040}, 12, 22)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 10, 10, 1000000, 1000000}, 8, 110)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{4, 201, 3, 40, 5000000, 7, 8000, 9, 10, 7}, 8, 63)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{-99, -88, -78, -66, -55, -44, -33, 10000, 600, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, -33}, 10, -474)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{111, 1111, 22, 222, 333, 555, 666, 888, 999, 1000, 2000, 3030, 4040, 5050, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{-99, -99, -89, -77, -55, 900, -44, -33, -21, -22}, 5, -419)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{-99, -99, -89, 7001, -55, -44, 7001, -33, -22, -11}, 6, -386)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{20, 100, 301, 40000, 100, 500, 10000, 6000, 70, 40000, 800}, 6, 20)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{111, 444, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 6000}, 12, 22)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 5999, 41, 8000, 9000, 4040}, 13, 22)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{111, 1111, 22, 333, 444, 555, 71, 666, 777, 888, 999, 1000, 2000, 8000, 666, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 93)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{1000, 20, 299, 20, 6000, 500, 10000, 6000, 40000}, 6, 40)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 10, 10}, 9, 120)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000, 8000}, 13, 22)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{11, 22, 4, 44, 55, 66, 77, 88, 99}, 8, 367)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{-99, -99, -89, -78, -55, 900, -44, -22, -22, -11, -89}, 4, -365)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{1000000, 200, 2000, 41, 5000000, 8000, 9, 10}, 7, 50)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{20, 200, 3, 40, 5000000, 667, 7, 6, 8000, 10}, 8, 76)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{111, 1111, 22, 900, 222, 333, 445, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{1000, 300, 300, 100, 500, 10000, 6001, 70}, 5, 0)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{11, 22, 33, 44, 55, 66, 88, 1000, 99}, 8, 319)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{100, 200, 300, 500, 600, 700, 800, 900, 1000, 1000}, 9, 0)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 4040, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{111, 1111, 22, 7, 444, 555, 666, 777, 888, 5050, 999, 1000, 2000, 8000, 4040, 5050, 23, 6000, 7000, 8000, 9000}, 13, 29)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 66, 4040, 5050, 6000, 7000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{1000, 20, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000}, 5, 20)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{111, 1111, 22, 222, 333, 444, 555, 666, 88, 777, 888, 999, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 110)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 66, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{200, 3, 40, 60, 999, 7, 8000, 9, 10, 7, 7}, 9, 129)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{100, 200, 300, 500, 600, 700, 799, 800, 900, 1000}, 4, 0)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{111, 1111, 22, 223, 333, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 5050, 6000, 7000, 8000, 9000, 8000}, 14, 22)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{1000000, 200, 90, 40, 5000000, 60, 7, 8000, 10, 10}, 7, 197)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{1000000, 20, 5000000, 40000, 100, 500, 9999, 6000, 70, 801}, 2, 20)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []int{111, 1111, 6999, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 1999, 4040, 5050, 6000, 7000, 8000, 9000}, 9, 22)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{111, 1111, 22, 7, 444, 555, 666, 777, 888, 5050, 999, 1000, 2000, 8000, 4039, 5050, 23, 1000000, 7000, 8000, 9000}, 13, 29)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{99, 1000000, 20, 5000000, 40000, 100, 500, 9999, 6000, 70, 801}, 2, 99)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 500, 20}, 6, 20)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{1000, 20, 300, 20, 6000, 500, 10000, 6000, 70, 40000, 799, 799}, 4, 40)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 3030, 4040}, 13, 22)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{111, 1111, 22, 222, 77, 444, 111, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 13, 99)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{1000001, 3, 40, 5000000, 1000002, 40, 8000, 9, 10, 8000}, 9, 102)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{999, 20, 300, 6000, 500, 10000, 6000, 70, 40000, 799}, 7, 20)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{10, 20, 31, 40, 50, 71, 1000000, 80, 90, 100, 110}, 6, 222)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{111, 1111, 22, 222, 333, 444, 555, 8999, 666, 777, 888, 999, 1000, 2000, 201, 4040, 5050, 5999, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{111, 1111, 22, 222, 333, 444, 554, 8999, 666, 777, 888, 999, 1000, 2000, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{100, 1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 70}, 4, 0)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, -55, 8000, 4040, 5050, 6000, 7000, 8000, 9000, 7000}, 5, 0)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{71, 20, 101, 300, 39999, 100, 500, 10000, 6000, 70, 40000, 800}, 5, 91)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{200, 300, 400, 500, 600, 700, 800, 900, 1000, 600, 600}, 4, 0)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{1000, 300, 300, 100, 500, 10000, 6000, 70, 300}, 4, 0)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000, 10000}, 3, 20)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 111}, 13, 22)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{111, 1111, 22, 7, 444, 555, 666, 777, 888, 5050, 1000, 2000, 8000, 4039, 5050, 23, 1000000, 7000, 8000, 9000}, 13, 29)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{2000, 111, 1111, 22, 222, 0, 555, 666, 888, 999, 1000, 2000, 3030, 5050, 6000, 7001, 8000, 9000, 111}, 13, 22)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{111, 1111, 22, 222, 333, 444, 554, 8999, 666, 777, 888, 999, 1000, 2000, 4040, 5050, 6000, 7000, 9000}, 13, 22)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{1000001, 200, 3, 40, 5000001, 5000000, 7, 8000, 9}, 8, 50)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{80, 8, 200, 3, 40, 5000000, 7, 4999999, 8000, 9, 10, 7}, 8, 138)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{111, 1111, 22, 222, 333, 555, 666, 777, 888, 999, 1000, 334, 3030, 4040, 5050, 5999, 41, 8000, 9000, 4040}, 13, 22)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{200, 400, 500, 600, 700, 800, 900, 1000, 101, 200}, 3, 0)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{111, 1112, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{1000, 555, 14, 101, 300, -89, 100, 500, 10000, 6000, 70, -89, 800}, 2, 0)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 10, 10, 60}, 6, 103)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{1000, 20, 101, 300, 40000, 100, 10000, 6000, 70, 40000, 800}, 5, 20)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800}, 4, 0)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{90, 1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 7000, 800}, 5, 110)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{20, 101, 300, 39999, 100, 5, 6000, 40000, 800, 20}, 4, 20)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{1000, 20, 101, 300, 9000, 100, 500, 10000, 6000, 70, 40000, 333}, 7, 20)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{1000, 8, 20, -66, 40000, 301, 100, 500, 10000, 6000, 70, 10000, 10000}, 3, 28)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{1000, 20, 101, 300, 39999, 19, 100, 5, 6000, 40000, 800, 20}, 4, 20)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{1000, 20, 101, 300, 40000, 500, 10000, 6000, 70, 40000, 333}, 7, 20)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 444, 6999, 8000, 9000, 8000, 444}, 11, 22)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{1000000, 200, 3, 40, 5000000, 60, -89, 7, 8000, 10, 10, 1000000, 1000000}, 8, 21)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{901, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 3, 0)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{100, 200, 300, 400, 501, 600, 700, 800, 900, 1000, 1000}, 4, 0)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 5, 55, 66, 77, 88, 99}, 10, -495)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{111, 1111, 6999, 22, 333, 444, 555, 666, 777, 888, 999, 2000, 8000, 1999, 4040, 5050, 6000, 7000, 8000, 9000}, 8, 22)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{111, 1111, 22, 55, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000, 1111}, 13, 77)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{20, 31, 40, 50, 71, 1000000, 80, 90, 100, 110, 10}, 6, 212)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{111, 1111, 0, 222, 333, 300, 444, 666, 776, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 8000}, 12, 0)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{3, 200, 3, 40, 5000000, 39, 60, 7, 6, 8000, 9, 10, 7}, 4, 46)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 1000, 2000, 3030, 5050, 6000, 444, 7000, 8000, 9000, 111}, 13, 22)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{1000, 20, 5000000, 101, 300, 40000, 500, 10000, 6000, 70, 40000, 333}, 7, 20)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{5000001, 1000, 20, 5000000, 101, 300, 40000, 500, 10000, 6000, 70, 40000, 333, 20}, 6, 20)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []int{20, 71, 301, 40000, 100, 69, 500, 10000, 6000, 70, 40000, 800, 100}, 5, 91)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000}, 5, 0)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{3, 200, 3, 40, 5000000, 39, 60, 7, 6, 8000, 9, 10, 7}, 5, 46)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{3, 200, 3, 40, 5000000, 7, 444, 8000, 9, 7}, 8, 53)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{1000000, 111, 200, 3, 40, 60, 7, 8000, 9, 10, 7, 3}, 8, 110)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{11, 22, 4, 44, 55, 66, 77, 88, 887, 99}, 8, 367)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{1000000, 3, 200, 3, 5000000, 60, 7, 8000, 8, 10, 7, 200}, 8, 73)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []int{1000000, 20, 40000, 100, 500, 9999, 6000, 70, 801}, 2, 20)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{1000000, 20, 5000000, 40000, 100, 500, 10000, 6000, 70, 800, 70}, 4, 20)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 6999, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 11, 22)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{111, 1111, 22, 333, 555, 666, 777, 888, 999, 1000, 2000, 3030, 8, 5050, 6000, 7000, 8000, 4040}, 11, 22)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{99, 1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 7000, 800, 300}, 5, 119)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{111, 1111, 222, 333, 321, 444, 555, 666, 777, 887, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000, 111}, 4, 0)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{1000000, 20, 301, 5000000, 40000, 100, 500, 6000, 70, 800, 70}, 4, 20)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{1000, 300, 300, 100, 299, 500, 10000, 6000, 70}, 4, 0)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{1000000, 200, 3, 40, 5000000, 60, 7, 4999999, 9, 10, 7}, 8, 110)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{99, 2, 1000000, 5000000, 40000, 100, 500, 9999, 6000, 70, 801}, 2, 101)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{901, 200, 300, 400, 500, 555, 700, 800, 900, 1000}, 3, 0)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{1000, 20, 101, 300, 40000, 500, 10000, 6000, 70, 40000, 333, 40000}, 7, 20)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{100, 200, 300, 400, 500, 600, 700, 800, 1000, 1000}, 9, 0)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{1000000, 20, 300, 40000, 100, 500, 10000, 6000, 300, 70, 800}, 4, 20)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{10, 200, 400, 700, 800, 900, 200, 1000}, 2, 10)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{100, 200, 400, 500, 599, 600, 700, 800, 900, 1000, 101, 200, 400}, 3, 0)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{-99, -99, -89, -77, 900, -44, -33, -21, -22}, 5, -364)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{1000000, 200, 12, 3, 40, 5000000, 60, 7, 8000, 8, 7, 10, 7, 3}, 9, 122)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{111, 1111, 222, 333, 444, 555, 666, 777, 888, 999, -33, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000}, 5, 0)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{10, 200, 300, 400, 700, 800, 900, 1000, 900}, 9, 10)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{111, 1111, 33, 22, 222, 333, 444, 555, 666, 777, 888, 999, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 55)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, -1, 11, 22, 33, 44, 5, 55, 66, 77, 88, 99}, 10, -496)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 39999, 800, 101}, 5, 20)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{111, 1111, 22, 222, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{-99, -99, -89, -78, -55, 900, -44, -22, -22, -11, -89}, 5, -420)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, -1, 800, 500, 20}, 5, 20)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{202, 1111, 22, 222, 333, 444, 555, 666, 88, 777, 888, 999, 2000, 3030, 5050, 6000, 8000, 9000}, 12, 110)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, -55, 8000, 9000, 555}, 13, 22)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{1000, 20, 101, 300, 39999, 100, 500, 10000, 6000, 70, 40000, 800}, 3, 20)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 110, 3030, 5050, 6000, 8000, 9000, 222}, 12, 22)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{3, 201, 3, 40, 5000000, 7, 8000, 9, 11, 7}, 8, 62)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 9999}, 4, 0)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{1000, 20, 300, 20, 6000, 500, 10000, 6000, -22}, 6, 40)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{111, 799, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444, 1000}, 9, 22)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{1000000, 200, 90, 40, 5000000, 60, 7, 10, 8000, 10, 10}, 7, 197)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{-99, -99, -89, -77, -56, 900, -44, -33, -21, -22, -11}, 5, -420)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 9999}, 5, 0)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, -1, 800, 500, 20, 800}, 5, 20)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{111, 1111, 22, 222, 0, 555, 666, 888, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 111}, 11, 22)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{1000000, 200, 2000, 41, 5000000, 60, 8000, 4999999, 9, 10}, 8, 101)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{1000, 20, 101, 300, 40000, 100, 500, 10000, 6000, 299, 70, 40000, 800}, 6, 20)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{201, -88, -78, -66, -55, -44, -33, -22, -11, 0, 11, 22, 34, 44, 55, 66, 77, 88, 99}, 9, -397)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, -1, 800, 500, 20}, 5, 20)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 10000, 10000, 6000}, 3, 20)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 12, 8000, 9000, 8000}, 12, 22)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{111, 1111, 22, 7, 444, 555, 80, 777, 888, 5050, 1000, 2000, 8000, 4039, 5050, 23, 1000000, 7000, 8000, 9000}, 13, 109)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []int{1000000, 200, 3, 40, 5000000, 112, 7, 8000, 10, 10}, 7, 50)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 40000, 333}, 6, 20)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{111, 1111, 22, 333, 444, 555, 666, 888, 999, 1000, 2000, 3030, 5050, 6000, 7000, 8000, 3030, 4040, 3030}, 13, 22)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{3, 200, 3, 40, 39, 60, 7, 6, 8000, 9, 10, 7}, 5, 85)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{111, 1111, 222, 333, 444, 555, 776, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000, 111, 6000}, 4, 0)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{1000, 300, 40000, 100, 13, 500, 10000, 6000, 70, 800}, 5, 13)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{10, 901, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 800}, 4, 10)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{111, 799, 22, 222, 333, 300, 555, 666, 777, 888, 3030, 999, 1000, 2000, 3030, 5050, 6000, 8000, 9000, 444}, 9, 22)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{-99, -88, -78, -66, -55, -44, 9000, -33, -22, -11, 0, 22, 33, 44, 4, 66, 77, 88, 99, 0}, 11, -496)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{111, 1111, 4039, 222, 333, 445, 555, 777, 888, 999, 1000, 2000, 8000, 4040, -78, 5050, 6000, 7000, 8000, 9000, 445, 111}, 12, 0)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{111, -33, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 110, 3030, 5050, 6000, 8000, 9000, 5050}, 13, -11)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{1000000, 200, 3, 40, 5000000, 60, 7, 4999999, 8000, 9, 10, 7, 200}, 8, 110)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{111, 1111, 22, 222, 333, 444, 554, 8999, 666, 777, 888, 999, 1000, 2000, 4040, 5050, 6000, 7000, 8999, 9000}, 13, 22)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{111, 40001, 22, 222, 333, 444, 554, 8999, 666, 777, 888, 70, 1000, 2000, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 92)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{9, 7, 31, 101, 50, 60, 70, 80, 90, 100, 111, 40}, 6, 157)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{1000, 20, 300, 40000, 301, 100, 500, 10000, 6000, 70, 800, 500, 20}, 7, 20)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{-99, -88, -77, -66, -55, -33, -22, -11, -1, 11, 22, 33, 44, 5, 55, 66, 77, 88, 99}, 10, -441)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{100, 200, 300, 500, 600, 700, 999, 799, 800, 900, 1000}, 4, 0)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{-99, -89, -77, -55, 900, -44, -22, -11, -77}, 7, -386)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{1000000, 20, 301, 5000000, 40000, 100, 500, 6000, 70, 7, 70}, 4, 20)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{200, 3, 40, 5000000, 7, 8000, 9, 10, 2, 7}, 8, 69)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{10, 20, 31, 40, 50, 60, 70, 1000000, 80, 90, 100, 110, 1000000, 1000000}, 6, 211)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{1000, 20, 299, 20, 6000, 39999, 500, 10000, 6000, 40000}, 6, 40)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{111, 321, 500, 101, 200, 400, 600, 700}, 2, 0)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{299, 1000, 101, 300, 39999, 100, 500, 6000, 40000, 800, 20, 500}, 3, 0)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{111, 1111, 22, 222, 0, 555, 666, 888, 1000, 2000, 3030, 5050, 6000, 44, 8000, 9000, 111}, 12, 22)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{-99, -44, -89, -77, -55, 900, -44, -33, -22, -11}, 6, -364)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{200, 2, 40, 60, 7, 8000, 9, 10, 7}, 3, 42)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{1000, 20, 4039, 300, 40000, 100, 500, 10000, 70, 40000, 800, 40000}, 5, 20)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{111, 1111, 22, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 8000}, 12, 22)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{100, 8999, 200, 300, 400, 501, 600, 700, 800, 900, 1000, 1000}, 4, 0)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{111, 222, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000, 9000}, 5, 0)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{-33, -99, -99, -89, 7001, -55, -44, -33, -22, -11}, 6, -375)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{100, 200, 300, 400, 600, 700, 800, 1000, 1000}, 9, 0)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{-99, -89, -77, -55, 900, -44, -33, -22, -11, -77}, 5, -320)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []int{111, 1111, 22, 222, 333, 300, 444, 555, 666, 777, 40, 999, 1000, 2000, 3030, 5050, 12, 8000, 9000, 8000}, 12, 62)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{71, 20, 31, 40, 50, 60, 70, 80, 90, 100, 111, 100}, 6, 272)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []int{10, 20, 31, 50, 71, 1000000, 80, 90, 100, 110}, 7, 262)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 200, 100}, 3, 0)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{1000000, 200, 2000, 40, 5000000, 60, 8000, 9, 10, 9}, 8, 109)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{200, 12, 40, 60, 999, 7, 8000, 9, 7}, 7, 119)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{10, 200, 300, 400, 700, 800, 900, 1000, 900}, 8, 10)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{111, 1111, 22, 222, 333, 300, 6000, 444, 555, 666, 777, 39999, 888, 999, 1000, 2000, 110, 3030, 5050, 6000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000, 1000}, 4, 0)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{111, 1111, 22, 222, 333, 444, 555, 8999, 666, 777, 888, 999, 4039, 1000, 2000, 202, 4040, 5050, 6000, 7000, 8000, 9000}, 13, 22)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{1000, 20, 101, 300, 40000, 500, 10000, 6000, 70, 40000, 40000, 300}, 7, 20)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []int{111, 1111, 222, 333, 444, 555, 776, 666, 777, 888, 999, 1000, 2000, 8000, 4040, 6000, 7000, 8000, 9000, 7000, 111, 6000}, 7, 0)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{-99, -99, -89, -77, -78, -55, 900, -44, -33, -21, -22}, 5, -442)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{299, 1000, 999, 101, 300, 39999, 100, 500, 6000, 20, 500}, 4, 0)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{1000001, 200, 3, 40, 5000001, -78, 5000000, 7, 8000, 9, 7}, 8, -28)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{9, 7, 6000, 31, 40, 50, 60, 70, 80, 90, 100, 111, 40}, 7, 197)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{11, 22, 33, 44, 55, 66, 88, 1000, 99}, 9, 418)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{-99, -99, -90, 7001, -55, -44, -33, -22, -11}, 6, -387)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{111, 1111, 22, 112, 222, 333, 300, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 5050, 999, 6000, 8000, 9000, 2000}, 12, 22)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{100, 200, 300, 500, 600, 700, 799, 800, 899, 1000}, 4, 0)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{111, 1111, 22, 222, 333, 445, 555, 888, 10000, 23, 999, 1000, 2000, 8000, 4040, -78, 5050, 7000, 8000, 9000, 8000}, 13, 45)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{1000, 20, 300, 40000, 100, 500, 100, 6000, 1000001, 70, 800}, 6, 20)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{445, 1000, 300, 40000, 9999, 100, 500, 10000, 6000, 70, 800, 70}, 4, 0)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{111, 1111, 22, 333, 444, 555, 666, 777, 888, 10000, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 4040, 22}, 11, 22)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{-99, -77, -55, 112, 900, -44, -33, -22}, 6, -275)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{599, 1000, 20, 101, 300, 40000, 100, 500, 10000, 501, 6000, 70, 40000, 333}, 6, 20)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []int{100, 2000, 30000, 400000}, 3, 0)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []int{1, 22, 333, 4444, 55555}, 4, 23)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{1, 2, 3, 4, 5}, 5, 15)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{1234, 5678, 9012, 3456}, 3, 0)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{99}, 1, 99)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{1, 2, 3, 4, 5, 6, 7, 8, 9}, 5, 15)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{12345, 6789, 101112, 131415, 161718}, 3, 0)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{-1, -22, -333, -4444}, 2, -23)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{-1, 2, -3, 4, -5}, 3, -2)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{55}, 1, 55)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{111, 321, 500, 100, 200, 300, 400, 600}, 3, 0)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110}, 6, 210)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 100}, 6, 210)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{11, 22, 33, 44, 55, 66, 77, 88, 99}, 4, 110)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{10, 20, 30, 40, 60, 70, 80, 90, 100, 110, 90}, 5, 160)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{20, 300, 40000, 100, -66, 10000, 6000, 70, 800}, 4, 20)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11}, 6, -429)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{100, 200, 300, 400, 5000000, 700, 800, 900, 1000}, 5, 0)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 20, 66, 77, 88, 99}, 10, -495)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800}, 5, 20)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 6000}, 5, 20)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110}, 5, 150)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 9, -495)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, -44}, 6, -429)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{20, 300, 40000, 5999, 100, 500, 10000, 6000, 80, 800, 6000}, 5, 20)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{112, 321, 500, 100, 200, 300, 400}, 3, 0)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 2000}, 12, 22)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 6000, 10000}, 5, 20)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90}, 3, 0)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{-99, -99, -88, -77, -66, -55, -44, -33, -22, -11}, 5, -429)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{1000, 20, 300, 40000, 100, 500, 10000, 100, 6000, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{200, 3, 40, 5000000, 60, 7, 8000, 9, 10}, 8, 119)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []int{-99, -88, -77, -66, -55, -44, -33, 44, -11, 0, 11, 22, 33, 44, 55, 77, 88, 99}, 10, -429)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{10, 20, 30, 40, 50, 60, 70, 90, 100, 6000, 110}, 6, 210)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{-99, -88, 30, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 20, 66, 77, 88, 99}, 9, -454)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{111, 321, 500, 100, 200, 300, 400, 600, 100}, 3, 0)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500, 900}, 7, 0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{111, 321, 500, 100, 300, 400, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{10, 20, 30, 50, 60, 70, 80, 100, 110, 100}, 6, 240)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99}, 9, -495)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 999}, 12, 22)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{111, 321, 500, 100, 200, 300, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{100, 200, 300, 400, 500, -88, 700, 800, 1000}, 3, 0)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{-99, -88, -77, -66, -55, -44, -33, -22}, 5, -385)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{111, 321, 500, 100, 200, 300, 600, 222, 700}, 3, 0)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{111, 321, 500, 100, 200, 300, 400, 600, 700, 400}, 3, 0)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{-99, -88, -77, -66, -55, -44, -33, -21, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -494)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{112, 321, 500, 100, 200, 300, 400, 321}, 3, 0)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{100, 200, 300, 400, 500, 600, 700, 800, 70, 1000, 500}, 9, 70)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{112, 321, 500, 100, 200, 300, 400}, 2, 0)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{-99, -88, 30, -77, -66, -55, -33, -22, -11, 0, 11, 22, 33, 44, 55, 20, 66, 88, 99}, 9, -421)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000}, 3, 0)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000}, 2, 0)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{1111, 22, 222, 3031, 333, 444, 555, 666, 778, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 999}, 12, 22)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{-99, -77, -66, -55, -44, -33, -22, -22}, 4, -297)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11}, 7, -462)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{111, 500, 100, 200, 300, 600, 700, 200}, 3, 0)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{111, 320, 500, 100, 200, 300, 600, 222, 700}, 4, 0)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{100, 200, 300, 400, 600, 700, 800, 900, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{100, 200, 300, 400, 500, 600, 700, 500, 800, 900, 1000, 1000, 900}, 3, 0)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{101, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{1000, 20, 300, 40000, 21, 100, 500, 10000, 100, 6000, 70, 800}, 5, 41)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{111, 321, 500, 100, 200, 300, 400, 600, 700}, 4, 0)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{-99, -88, -77, -66, -55, -44, -33, 5050, -11, -44, -44}, 6, -429)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{1000, 20, 300, 40000, 666, 100, 500, 10000, 6000, 80, 800}, 5, 20)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{100, 200, 300, 400, 600, 700, 800, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90}, 2, 0)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 600, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 2000}, 12, 22)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000, 300}, 3, 0)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{999, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{100, 200, 300, 400, 10000, 600, 700, 800, 900, 1000, 1000}, 3, 0)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{111, 321, 500, 100, 200, 300, 600, 222, 700}, 2, 0)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{321, 500, 100, 200, 300, 600, 700}, 3, 0)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000, 500}, 2, 0)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 100, 500}, 9, 0)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{100, 200, 300, 400, 500, 600, 700, 800, 70, 5, 101, 1000, 500}, 9, 70)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{10, 20, 40, 50, 60, 70, 80, 90, 100, 110}, 6, 250)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{100, 200, 300, 400, 600, 700, 800, 1000, 1111}, 8, 0)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{100, 200, 300, 400, 500, 600, 700, 800, 1000}, 3, 0)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{200, 2, 40, 5000000, 60, 7, 8000, 9, 10}, 8, 118)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{111, 1111, 22, 222, 3031, 444, 555, 600, 777, 888, 999, 1000, 2000, 3030, 4040, 8000, 5050, 6000, 7000, 8000, 9000, 2000}, 12, 22)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []int{-99, -88, -77, -66, -55, -44, -33, -22}, 7, -462)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []int{112, 321, 500, 100, 199, 300, 400}, 3, 0)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{111, 321, 500, 100, 200, 300, 600, 700}, 7, 0)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{999, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{321, 500, 100, 200, 300, 600, 700}, 2, 0)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 20, 66, 77, 88, 99}, 9, -495)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{321, 77, 100, 300, 66, 600, 700}, 2, 77)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{100, 200, 300, 400, 500, 600, 700, 800, 70, 1000, 500}, 10, 70)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{112, 321, 500, 100, 200, 300, 400, 321, 321, 321}, 4, 0)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{111, 320, 500, 100, 200, 300, 600, 222, 700, 320}, 4, 0)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 2, 0)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{321, 500, 100, 200, 300, 600, 700, 100}, 2, 0)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{20, 300, 40000, 5999, 100, 500, 10000, 80, 800, 6000}, 5, 20)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{1000, 20, 300, 40000, 666, 100, 500, 10000, 6000, 80, 800}, 8, 20)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{100, 200, 300, 400, 500, 600, 700, 800, 70, 1000, 500, 70}, 9, 70)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{1000000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 3, 20)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{1000, 20, 300, 40000, 299, 666, 100, 500, 10000, 6000, 80, 800, 800}, 5, 20)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{10, 20, 30, 40, 60, 70, 80, 90, 100, 110}, 6, 230)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{-99, -88, -77, -66, -55, -44, -33, 5050, -11, -44, -44, 5050}, 6, -429)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{111, 321, 500, 100, 200, 300, 1000, 400, 600, 700}, 4, 0)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{-99, -88, -77, -66, -55, -44, -33, -22}, 6, -429)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []int{200, 300, 400, 5000000, 700, 800, 900, 1000}, 5, 0)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{200, 3, 40, 5000000, 60, 7, 8000, 9, 10}, 9, 129)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{-99, -88, -77, -66, -54, -44, -33, -22}, 7, -461)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{112, 321, 500, 100, 200, 300, 400}, 4, 0)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{200, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 100, 500, 300}, 8, 0)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{-99, -88, -77, -66, -55, -44, -33, -22, -44}, 6, -429)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{2000, -88, -77, -66, -55, -44, -33, -22, -11}, 7, -363)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{100, 200, 300, 400, 500, 600, 700, 500, 800, 900, 1000, 1000, 900}, 11, 0)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 9, -495)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{111, 321, 500, 100, 300, 600, 222, 600}, 3, 0)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{400, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 200}, 2, 0)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{999, 200, 300, 400, 800, 500, 600, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{-99, -88, -77, -66, -55, -44, -33, -11, -88}, 5, -385)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 6000, 10000}, 3, 20)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{10, 20, 30, 40, 50, 333, 70, 80, 90, 100, 110}, 7, 220)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{111, 320, 500, 100, 200, 300, 600, 222, 700}, 3, 0)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{100, 200, 300, 400, 700, 800, 900, 1000, 200}, 5, 0)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{111, 100, 500, 100, 300, 600, 222, 600}, 3, 0)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{321, 77, 100, 300, 66, 321, 600, 700}, 2, 77)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{111, 321, 500, 100, 200, 300, 1000, 400, 600, 700}, 5, 0)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{100, 300, 400, 700, 800, 900, 1000, 200}, 5, 0)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{10, 20, 30, 49, 60, 70, 80, 100, 110, 100}, 6, 239)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{-99, -88, -77, -66, -55, -44, -33, 5050, -11, -44, -44}, 3, -264)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{1000, 20, 300, 40000, 100, 500, 10000, 80, 800, 6000, 10000}, 5, 20)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{1000, 20, 300, 40000, 10000, 100, 500, 10000, 6000, 80, 800, 6000}, 5, 20)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{111, 500, 100, 200, 300, 600, 222, 700}, 3, 0)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{1000, 20, 300, 40000, 100, 500, 10000, 11, 80, 800, 6000, 10000}, 3, 20)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{100, 200, 400, 500, 600, 700, 199, 800, 900, 90}, 3, 0)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []int{800, 500, 100, 200, 300, 600, 700}, 2, 0)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{100, 6, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000, 300}, 3, 6)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{-88, -77, -66, -55, -44, -33, -22, -11}, 6, -363)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{1000, 20, 300, 40000, 100, 500, 10000, 44, 6000, 80, 800}, 5, 20)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 101, 6000, 10000}, 5, 20)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{-99, -88, -77, -66, -55, -44, -33, 5050, -12, -44, -44, 5050}, 5, -385)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{1111, 22, 222, 3031, 333, 444, 555, 666, 778, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 999, 5050}, 12, 22)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{111, 1111, 22, 222, 3031, 444, 555, 600, 776, 775, 888, 999, 1000, 2000, 3030, 4040, 321, 8000, 5050, 6000, 7000, 8000, 9000, 2000}, 22, 22)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{20, 300, 40000, 5999, 100, 500, 10000, 6000, 80, 800, 6000}, 9, 100)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{200, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 100, 500, 111}, 8, 0)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{100, 900, 299, 300, 400, 500, 600, 700, 800, 900, 1000, 1000}, 2, 0)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{100, 200, 300, 400, 500, 600, 320, 800, 70, 1000, 500}, 9, 70)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{111, 500, 100, 200, 300, 600, 222, 112, 700}, 3, 0)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{-99, -88, -77, -66, -55, -44, -33, -11, -44}, 6, -429)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{100, 200, 300, -88, 400, 500, 600, 700, 800, 900, 1000, 1000}, 4, -88)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99}, 10, -495)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{-88, 2000, -77, -66, -55, -44, -22, -11}, 7, -352)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{100, 200, 300, 400, 500, 600, 700, 500, 800, 900, 1000, 1000, 900, 800}, 3, 0)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{-99, -88, -77, -66, -55, -44, -33, -21, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 11, -483)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{-99, -88, -77, -66, -88, -55, -44, -33, -22, -11, -44}, 6, -473)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{100, 200, 300, 400, 600, 700, 800, 900, 1000, 500, 700}, 8, 0)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{112, 321, 500, 100, 199, 299, 300, 400}, 3, 0)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, -22}, 12, -462)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{999, 200, 300, 400, 500, 600, 899, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{111, 321, 500, 100, 200, 300, 400, 600}, 2, 0)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{111, 321, 500, 100, 200, 300, 400, 600, 700, 400, 111}, 3, 0)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{1000, 20, 300, 40000, 111, 500, 10000, 6000, 80, 800, 6000}, 5, 20)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{200, 300, 400, 7000, 600, 700, 800, 900, 101, 1000, 100, 500, 300}, 8, 0)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{111, 500, 100, 200, 300, 600, 222, 700}, 4, 0)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{200, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 100, 500, 111}, 7, 0)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{500, 100, 200, 300, 600, 222, 700}, 3, 0)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{3, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110}, 7, 273)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 110, 100}, 6, 210)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{321, 100, 200, 300, 600, 700, 100}, 2, 0)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{100, 200, 300, 400, 500, 600, 320, 800, 70, 1000, 500, 70}, 9, 70)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{20, 300, 40000, 5999, 100, 500, 10000, 6000, 80, 800, 6000}, 4, 20)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 101, 6000, 10000}, 3, 20)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{1000, 20, 300, 40000, 21, 888, 500, 10000, 100, 6000, 70, 800}, 5, 41)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{111, 1111, 22, 222, 3031, 444, 555, 600, 776, 775, 888, 999, 1000, 2000, 3030, 4040, 321, 8000, 5050, 6000, 7000, 8000, 9000, 2000}, 23, 22)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{-99, -88, -77, -66, -55, -44, -33, 5050, -11, -44, -44, 5050, -99}, 6, -429)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{500, 100, 200, 222, 700, 600}, 2, 0)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{200, 3, 40, 5000000, 60, 7, 8000, 10, 10}, 8, 120)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{200, 300, 400, 5000000, 700, 50, 800, 900, 1000}, 5, 0)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{100, 200, 300, -88, 400, 500, 600, 66, 700, 800, 900, 1000, 1000}, 4, -88)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{100, 200, 300, -88, 400, 500, 600, 700, 800, 801, 900, 1000, 1000}, 4, -88)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 20, 66, 77, 88, 99, 11}, 10, -495)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{999, 200, 1001, 300, 400, 800, 500, 600, 700, 800, 900, 1000, 500}, 7, 0)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 7, 0)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90, 300}, 3, 0)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []int{100, 200, 300, 400, 500, 600, 555, 800, 70, 1000, 500, 320}, 9, 70)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{111, -66, 500, 100, 200, 300, 600, 222, 700, 320}, 4, -66)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{1000000, 200, 3, 40, 5000000, 60, 7, 8000, 9, 10}, 7, 110)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{111, 321, 500, 100, 200, 300, 600, 222, 700, 300}, 3, 0)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{111, 500, 100, 200, 300, 600, 222, 700, 222}, 3, 0)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{-99, -88, -77, -55, -44, -33, 5050, -12, -44, -44, 5050}, 5, -363)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000, 500}, 3, 0)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{-99, -88, -77, -66, 67, -55, -44, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 9, -417)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 101, 6000, 10000}, 4, 20)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{-99, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99}, 10, -396)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{111, 500, 100, 200, 300, 600, 700, 200, 600}, 2, 0)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{10, 20, 40, 50, 60, 70, 80, 90, 100, 110, 110}, 6, 250)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{200, 3, 40, 5000000, 8, 60, 7, 8000, 9, 10}, 9, 127)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{200, 300, 400, 5000000, 700, 800, 900, 5000000}, 5, 0)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{10, 20, 30, 40, 50, 60, 70, 90, 100, 110}, 7, 280)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 776, 1000, 500}, 2, 0)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{111, 500, 100, 200, 300, 600, 222, 112, 700, 200}, 3, 0)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 66, 77, 88, 99, -22, 88}, 12, -462)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{112, 321, 500, 100, 200, 300, 400, 321, 321, 321}, 3, 0)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{999, 200, 300, 400, 500, 600, 1000, 899, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{111, 1111, 22, 222, 3031, 444, 555, 600, 77, 775, 888, 999, 1000, 2000, 3030, 4040, 321, 8000, 5050, 6000, 7000, 8000, 9000, 2000, 999}, 23, 99)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{-88, -77, -66, -55, -44, -33, -22, -11, -77, -11}, 6, -363)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{100, 499, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 100, 500}, 9, 0)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{500, 100, 200, 300, 600, 222, 700}, 5, 0)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{111, 3, 321, 500, 21, 300, 600, 222, 600}, 3, 3)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{111, 320, 500, 100, 200, 300, 600, 222, 112, 700}, 3, 0)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{111, 500, 100, 200, 300, 600, 700, 200, 200}, 3, 0)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{999, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500, 1000}, 8, 0)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6001, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99, -99}, 10, -495)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 110, 100}, 7, 280)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{321, 200, 300, 600, 700, 100}, 2, 0)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{-99, -88, -77, 67, -55, -44, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -362)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{111, 100, 500, 100, 300, 222, 600}, 3, 0)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{1111, 22, 222, 3031, 333, 444, 555, 666, 778, 888, 999, 1000, 2001, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 999}, 12, 22)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{200, 300, 400, 5000000, 700, 800, 900, 5000000}, 4, 0)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 6, 0)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{111, 500, 100, 200, 300, 600, 222, 700}, 5, 0)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{999, 200, 1001, 300, 400, 800, 500, 600, 700, 800, 900, 500}, 7, 0)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{-99, -88, -77, -66, -55, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 9, -451)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{100, 200, 300, 400, 500, 600, 700, 500, 800, 900, 1000, 1000, 900, 800, 100}, 3, 0)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{100, 200, 300, 400, 600, 700, 800, 7000, 500}, 8, 0)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{111, 1111, 22, 222, 3031, 23, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6001, 7000, 8000, 9000}, 12, 45)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{-99, -88, -77, 67, -55, -44, -33, -22, -11, 3030, -88, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -362)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{3, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 80}, 7, 273)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{200, 3, 40, 5000000, 8, 60, 7, 8000, 9, 10, 60}, 9, 127)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{1000, -89, 300, 40000, 666, 100, 500, 10000, 6000, 80, 800, 6000}, 9, -89)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 334, 9000, 2000, 9000}, 12, 22)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 100}, 7, 280)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{200, 300, 400, 500, 600, 700, 800, 900, 101, 1000, 100, 500, 6001}, 7, 0)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []int{-99, -88, -77, -66, -55, -44, -33, -100, -22}, 7, -462)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{1000, 20, 300, 40000, 100, 500, 10000, 45, 6000, 80, 800}, 5, 20)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{100, 200, 300, 400, 10000, 600, 700, 800, 900, 1000, 1000}, 8, 0)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{111, -54, 500, 100, 200, 300, 600, 222, 700, 222}, 3, -54)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{999, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500, 1000, 1000}, 8, 0)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{-99, -99, -88, -66, -55, -44, -33, -22, -11}, 5, -407)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90, 600}, 2, 0)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{111, 321, 500, 100, 200, 300, 400, 444, 600, 700, 400}, 3, 0)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{111, 321, 500, 101, 200, 300, 400, 600, 700, 200}, 3, 0)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{100, 200, 300, 100, 400, 500, 600, 700, 199, 800, 900, 90}, 3, 0)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{111, 321, 500, 100, 200, 300, 400, 600, 700, 400, 111}, 4, 0)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{-99, -88, -77, -87, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99}, 10, -582)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{-99, -88, -77, -66, -88, -55, -44, -33, -22, 777, -44}, 5, -418)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{100, 200, 300, 100, 400, 500, 600, 700, 199, 800, 900, 90, 100}, 3, 0)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{-99, -88, -77, -66, -88, -55, -44, -33, -22, 777, -44, -44}, 5, -418)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{111, 320, 500, 100, 200, 300, 600, 222, 700, 320}, 5, 0)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 88, 99}, 9, -495)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{100, 200, 499, 300, 400, 500, 600, 700, 800, 70, 1000, 500, 499}, 9, 0)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{111, 3, 321, 500, 21, 300, 600, 222, 600, 222}, 3, 3)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{200, 300, 400, 600, 700, 800, 900, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{1000, 20, 300, 40000, 100, 500, 801, 10000, 100, 6000, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 5999, 90, 300}, 2, 0)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{111, 1111, 22, 222, 3031, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 22}, 12, 22)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500, 1000}, 6, 0)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{100, 499, 300, 400, 500, 600, 700, 66, 900, 101, 1000, 100, 500}, 9, 66)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{10, 20, 30, 40, 60, 80, 90, 100, 110}, 6, 240)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{999, 200, 300, 400, 500, 600, 700, 900, 1000, 500, 1000}, 8, 0)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{100, 200, 300, 111, 600, 700, 800, 900, 500, 500}, 9, 0)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{1000, 20, 300, 40000, -11, 100, 500, 10000, 6000, 80, 800, 6000}, 5, 9)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{100, 200, 300, 100, 400, 500, 600, 700, 199, 800, 900, 90, 100}, 2, 0)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{100, 200, 300, 400, 500, 600, 700, 800, 1000, 500}, 3, 0)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{111, 321, 500, 200, 300, 400, 600, 700, 9000, 111}, 3, 0)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{112, -88, -77, -66, 67, -55, -44, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 8, -296)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{111, 321, 500, 100, 200, 300, 400, 600, 700, 400, 100}, 2, 0)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{1111, 22, 222, 889, 3031, 333, 444, 555, 666, 778, 888, 999, 1000, 2000, 400, 3030, 4040, 5050, 6000, 7000, 8000, 9000, 999, 3031}, 12, 22)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{1000, 20, 300, 40000, 100, 500, 10000, 45, 6000, 80, 800}, 6, 20)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{100, 200, 300, 400, 600, 700, 800, 1000}, 7, 0)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{-99, -88, 11, -77, -66, -55, -44, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 9, -473)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{112, 321, 500, 100, 200, 300, 400, 321, 321}, 3, 0)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{200, 300, 400, 5000000, 700, 50, 800, 900, 301, 1000}, 5, 0)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{200, 3, 40, 5000000, 60, 7, 8000, 10, 10, 40}, 9, 130)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{1000, 300, 40000, 666, 100, 500, 10000, 6000, 80, 800}, 6, 0)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{111, 320, 500, 100, 200, 300, 600, 222, 700, 320, 100, 600}, 4, 0)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{100, 300, 400, 700, 800, 900, 1000, 200}, 6, 0)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{200, 300, 5000000, 700, 50, 800, 900, 1000}, 5, 50)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{1000000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 2, 20)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1000}, 11, 0)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{1000, 20, 300, 7000, 40000, 21, 888, 500, 10000, 100, 6000, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{999, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 10, 0)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{111, 321, 500, 200, 300, 400, 778, 600, 700, 9000, 111}, 3, 0)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []int{111, -54, -21, 500, 100, 200, 300, 600, 222, 700, -89}, 3, -75)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{101, 200, 2000, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []int{1000, 20, 300, -88, 40000, 100, 500, 10000, 6000, 80, 800}, 5, -68)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{1000, 20, 300, 40000, 100, 500, 10000, 100, 6000, 70, 800, 300}, 9, 20)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []int{1000, 20, 300, 40000, 10000, 100, 500, 10000, 6000, 80, 800, 6000}, 4, 20)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{-99, -77, -66, -55, -44, -33, -22, -22}, 3, -242)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []int{20, 300, 40000, 5999, 20, 100, 500, 10000, 6000, 80, 800, 6000}, 4, 20)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []int{11, 22, 33, 44, 55, 66, 77, 88, 99, 99}, 4, 110)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{1000, 20, 300, 40000, 100, 500, 10000, 6000, 80, 800, 101, 6000, 10000, 10000}, 5, 20)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{100, 200, 300, 23, 500, 600, 700, 199, 800, 900, 90, 300}, 3, 0)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 3030, 4040, 5050, 6000, 7000, 8000, 334, 9000, 2000, 9000}, 12, 22)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{-99, -88, -77, 30, -55, -44, -33, -22}, 5, -289)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{111, 500, 100, 300, 600, 222, 600}, 3, 0)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{300, 100, 200, 300, 400, 500, 900, 600, 700, 800, 900, 1000, 1000, 500}, 4, 0)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{-99, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99, -22}, 10, -396)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{999, 200, 300, 400, 500, 899, 700, 800, 900, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{-88, -77, -66, 45, -55, -44, -33, -22, 9000, -55}, 6, -285)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{20, 30, 40, 50, 60, 70, 80, 90, 100, 110}, 6, 270)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{100, 200, 300, 400, 500, 600, 401, 700, 800, 900, 1000, 1000}, 2, 0)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{100, 200, 300, 400, 500, 600, 401, 700, 800, 900, 1000, 1000}, 3, 0)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{11, 22, 33, 44, 55, 66, 77, 88, 5050, 99, 99}, 4, 110)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99}, 3, -264)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{112, 321, 500, 100, 200, 300, 400, 321, 321, 321}, 5, 0)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{-99, -88, -77, -66, -55, -44, -33, 5050, -11, -44, -44, 5050, -99}, 7, -462)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{999, 200, 300, 400, 500, 600, 199, 700, 800, 900, 1000, 500, 1000, 1000}, 8, 0)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{-88, 2000, -77, -66, -55, -44, -22, -11}, 8, -363)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{200, 300, 400, 500, 700, 800, 900, 101, 1000, 100, 500, 111}, 7, 0)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{100, 200, 300, 400, 500, 600, 700, 800, 70, 5, 101, 1000, 500}, 8, 0)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{400, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500, 800}, 8, 0)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{999, 200, 300, 400, 800, 500, 600, 700, 800, 900, 1000, 500}, 11, 0)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{111, 320, 500, 100, 200, 300, 222, 600, 222, 112, 700}, 3, 0)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90, 300}, 2, 0)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{100, 499, 300, 400, 500, 600, 700, 800, 101, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{999, 200, 300, 400, 500, 600, 700, 800, 900, 1000}, 8, 0)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{100, 200, 300, 400, 600, 700, 800, 7000, 500, 800}, 8, 0)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{1000, 20, 300, 7000, 40000, 21, 888, 500, 10000, 100, 6000, 70, 800}, 9, 41)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{200, 400, 5000000, 700, 301, 800, 900, 301, 1000}, 5, 0)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{100, 200, 300, 400, 500, 600, 699, 800, 900, 1000, 500}, 7, 0)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{1000, 20, 300, 40000, -11, 100, 500, 10000, 6000, 800, 6000}, 5, 9)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{111, 320, 500, 100, 200, 300, 600, 222, 4, 320, 100, 600}, 4, 0)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{111, -54, 500, 100, 200, 300, 600, 222, 700, -89}, 3, -54)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{100, 200, 300, 400, 600, 700, 800, 7000, 500, 800}, 7, 0)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{111, 1111, 22, 222, 3031, 333, 444, 555, 666, 777, 888, 999, 1000, 2000, 3030, 4040, 5050, 3030, 6001, 7000, 8000, 9000}, 12, 22)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{100, 70, 300, 400, 500, 600, 700, 800, 900, 1000, 500}, 6, 70)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{10, 20, 40, 50, 60, 70, 80, 90, 100, 110, 100}, 6, 250)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90}, 4, 0)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{200, 300, 5000000, 700, 800, 900, 1001, 1000}, 5, 0)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{20, 30, 40, 50, 60, 70, 80, 90, 100, 110, 50}, 6, 270)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{-99, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99, -88}, 10, -396)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{-99, -88, -77, -66, -88, -55, -44, -33, -22, 777, -44}, 4, -330)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []int{100, 200, 300, 400, 500, 600, 320, 800, 70, 1000, 500, 70}, 8, 0)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{-99, -77, -66, -55, -33, -22, -11, 0, 11, 22, 33, 55, 66, 77, 88, 99, -88}, 11, -297)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{1111, 22, 222, 889, 3031, 333, 444, 555, 666, 778, 888, 999, 1000, 2000, 400, 3031, 4040, 5050, 6000, 7000, 8000, 9000, 999, 3031}, 12, 22)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{-99, -88, -66, -54, -44, -33, -22}, 7, -406)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{-99, -88, 11, -77, -66, -55, -44, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -484)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{321, 200, 300, 600, 1000000, 700, 100}, 2, 0)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{999, 200, 300, -22, 500, 600, 700, 800, 900, 1000}, 8, -22)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{100, 200, 300, -88, 1001, 500, 600, 700, 800, 801, 900, 1000, 1000, 1000}, 4, -88)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{-88, -77, -66, 45, -54, -44, -33, -22, 9000, -55}, 6, -284)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{111, 321, 500, 200, 400, 600, 700, 9000, 111}, 3, 0)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []int{10, 20, 30, -89, 40, 60, 80, 90, 100, 110}, 6, 71)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{111, 1111, 22, 222, 3031, 444, 555, 600, 777, 888, 999, 1000, 2000, 3030, 4040, 0, 5050, 6000, 7000, 8000, 9000, 2000}, 12, 22)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{200, 300, 400, 5000000, 700, 800, 900, 1000}, 4, 0)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{20, 300, 40000, 5999, 100, 501, 10000, 5999, 6000, 80, 800, 6000}, 5, 20)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{111, 1111, 22, 222, 3031, 444, 555, 600, 777, 888, 999, 1000, 2000, 3030, 4040, 0, 5050, 6000, 7000, 8000, 9000, 2000, 1000}, 13, 22)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{112, 555, 500, 100, 201, 300, 400}, 2, 0)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{999, 200, 1001, 300, 400, 800, -88, 600, 700, 800, 900, 1000, 500}, 7, -88)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{111, 500, 200, 300, 600, 222, 700, 222}, 3, 0)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{11, 22, 33, 44, 55, 66, 77, 88, 3030, 5050, 99, 99}, 4, 110)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{-99, -88, -77, -66, -55, -44, -33, -11, -89}, 4, -330)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{1000, 300, 40000, 100, 500, 10000, 11, 80, 800, 6000, 10000}, 3, 0)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{-99, -88, -77, -66, -55, -44, -55, -33, 5050, -11, -44, -44}, 3, -264)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{100, 200, 300, 400, 500, 600, 700, 800, 70, -21, 500}, 11, 49)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{100, 499, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 500, 900}, 7, 0)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{800, 500, 100, 200, 300, 600, 700, 100}, 2, 0)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []int{1000, 20, 300, 40000, 100, 500, 10000, 100, 6000, 99, 70, 800}, 5, 20)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{1000, 20, 300, 40000, 100, 10000, 6000, 80, 800, 6000, 10000}, 3, 20)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []int{100, 200, 300, 400, 500, 600, 700, 199, 800, 900, 90}, 9, 0)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []int{-99, -88, -77, -66, -55, -44, -33, -11}, 6, -429)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []int{100, 499, 300, 400, 500, 600, 700, 800, 101, 1000, 500, 100, 100}, 8, 0)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []int{111, 500, 100, 200, 100, 300, 600, 222, 112, 700, 200}, 3, 0)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []int{100, 200, 300, 100, 400, 500, 599, 700, 199, 800, 900, 90, 100}, 3, 0)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []int{100, 200, 300, 400, 599, 500, 600, 320, 800, 70, 1000, 500}, 9, 0)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []int{111, 321, 500, 100, 200, 300, 400, 600, 700, 100}, 5, 0)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []int{112, 321, 500, 100, 200, 300, 400, 321, 321, 321, 112}, 4, 0)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []int{200, 300, 5000000, 700, 50, 800, 900, 1000, 900}, 5, 50)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []int{-99, -88, -77, -66, -55, -44, -33, -22, -22}, 6, -429)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []int{111, 321, 500, 200, 300, 400, 600, 700, 9000, 111}, 4, 0)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []int{100, 200, 300, 400, 500, 600, 800, 70, 1000, 500}, 9, 70)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []int{1000, 20, 300, 40000, 666, 100, 500, 10000, 6000, 80, 800}, 4, 20)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []int{321, 77, 100, 300, 66, 600, 700}, 1, 0)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []int{20, 70, 30, 40, 50, 60, 70, 80, 90, 100, 110, 50}, 6, 270)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []int{100, 200, 300, 600, 700, 800, 1000}, 3, 0)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []int{500, 100, 222, 700, 600}, 2, 0)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []int{111, 321, 500, 100, 200, 300, 600, 222, 700, 321}, 3, 0)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []int{1000, 20, 300, 40000, -11, 100, 500, 10000, 6000, 800, 6000}, 4, 20)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []int{100, 200, 300, -88, 1001, 500, 600, 700, 800, 801, 900, 1000, 1000, 1000, 1000}, 4, -88)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []int{1000, 20, 300, 40000, 100, 500, 6000, 80, 800, 6000, 10000, 10000}, 3, 20)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []int{-99, -88, -77, -66, -55, -33, -22, -11, 3030, 11, 22, 33, 44, 55, 66, 77, 88, 99, 66}, 9, -451)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []int{-99, -88, -77, 67, -55, -44, -33, -22, -11, 3030, -88, 78, 22, 33, 44, 55, 66, 77, 88, 99}, 10, -362)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []int{-99, -88, -77, -66, -55, -44, -33, 888, 44, -11, 0, 11, 22, 33, -12, 44, 55, 77, 88, 99}, 11, -429)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, []int{799, 1000000, 20, 300, 40000, 100, 500, 10000, 6000, 70, 800}, 3, 20)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []int{-99, -88, -77, -66, -55, -44, -33, -22, -11, 0, 11, 22, 33, 44, 55, 20, 66, 77, 88, 99, -44}, 10, -495)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, []int{100, 200, 300, 400, 500, 600, -54, 700, 800, 1000}, 3, 0)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, []int{111, 320, 500, 100, 200, 300, 222, 600, 222, 112, 319, 700}, 3, 0)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
}
