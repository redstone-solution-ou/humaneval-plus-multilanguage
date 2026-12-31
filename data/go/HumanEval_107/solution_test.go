package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, wantEven, wantOdd int) {
	t.Helper()
	even, odd := EvenOddPalindrome(n)
	if even != wantEven || odd != wantOdd {
		t.Fatalf("case %d: EvenOddPalindrome(%d) = (%d, %d), expected (%d, %d)", c, n, even, odd, wantEven, wantOdd)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 123, 8, 13)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 12, 4, 6)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 3, 1, 2)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 63, 6, 8)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 25, 5, 6)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 19, 4, 6)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 9, 4, 5)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 1, 0, 1)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 1000, 48, 60)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 500, 28, 30)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 777, 38, 48)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 10, 4, 5)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 15, 4, 6)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 27, 5, 6)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 35, 5, 7)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 50, 6, 7)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 89, 8, 9)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 201, 8, 20)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 51, 6, 7)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 11, 4, 6)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 26, 5, 6)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 778, 38, 48)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 88, 8, 9)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 202, 9, 20)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 28, 5, 6)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 200, 8, 20)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 31, 5, 6)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 30, 5, 6)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 999, 48, 60)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 32, 5, 6)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 36, 5, 7)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 87, 7, 9)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 779, 38, 48)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 998, 48, 59)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 203, 9, 20)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 86, 7, 9)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 33, 5, 7)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 14, 4, 6)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 29, 5, 6)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 34, 5, 7)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 24, 5, 6)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 204, 9, 20)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 13, 4, 6)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 23, 5, 6)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 780, 38, 48)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 85, 7, 9)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 781, 38, 48)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 206, 9, 20)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 16, 4, 6)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 499, 28, 30)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 84, 7, 9)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 207, 9, 20)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 17, 4, 6)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 205, 9, 20)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 997, 48, 59)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 199, 8, 20)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 498, 28, 30)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 37, 5, 7)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 776, 38, 47)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 775, 38, 47)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 22, 5, 6)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 52, 6, 7)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 83, 7, 9)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 774, 38, 47)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 782, 38, 48)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 78, 7, 9)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 21, 4, 6)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 208, 9, 20)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 773, 38, 47)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 98, 8, 9)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 209, 9, 20)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 497, 28, 30)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 772, 38, 47)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 996, 48, 59)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 18, 4, 6)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 8, 4, 4)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 53, 6, 7)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 7, 3, 4)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 38, 5, 7)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 79, 7, 9)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 90, 8, 9)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 20, 4, 6)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 771, 38, 47)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 97, 8, 9)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 82, 7, 9)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 6, 3, 3)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 496, 28, 30)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 770, 38, 47)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 77, 7, 9)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 62, 6, 8)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 91, 8, 9)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 783, 38, 48)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 502, 28, 30)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 61, 6, 8)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 210, 9, 20)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 92, 8, 9)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 60, 6, 8)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 93, 8, 9)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 503, 28, 30)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 501, 28, 30)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 76, 7, 8)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 75, 7, 8)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 59, 6, 8)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 888, 47, 50)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 555, 28, 36)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 400, 18, 30)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 978, 48, 57)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 505, 28, 31)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 506, 28, 31)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 401, 18, 30)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 979, 48, 58)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 504, 28, 30)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 96, 8, 9)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 556, 28, 36)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 887, 46, 50)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 507, 28, 31)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 889, 47, 50)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 508, 28, 31)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 554, 28, 35)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 977, 48, 57)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 402, 18, 30)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 399, 18, 30)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 553, 28, 35)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 95, 8, 9)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 890, 47, 50)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 398, 18, 30)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 509, 28, 31)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 886, 46, 50)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 99, 8, 10)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 510, 28, 31)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 511, 28, 31)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 891, 47, 50)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 94, 8, 9)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 552, 28, 35)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 551, 28, 35)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 550, 28, 35)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 397, 18, 30)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 885, 46, 50)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 980, 48, 58)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 396, 18, 30)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 884, 46, 50)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 100, 8, 10)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 512, 28, 31)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 994, 48, 59)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 995, 48, 59)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 57, 6, 8)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 395, 18, 30)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 892, 47, 50)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 557, 28, 36)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 982, 48, 58)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 993, 48, 59)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 80, 7, 9)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 883, 46, 50)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 981, 48, 58)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 983, 48, 58)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 58, 6, 8)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 984, 48, 58)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 403, 18, 30)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 404, 19, 30)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 5, 2, 3)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 976, 48, 57)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 974, 48, 57)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 405, 19, 30)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 985, 48, 58)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 4, 2, 2)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 973, 48, 57)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 975, 48, 57)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 893, 47, 50)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 39, 5, 7)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 494, 28, 30)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 986, 48, 58)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 101, 8, 11)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
}
