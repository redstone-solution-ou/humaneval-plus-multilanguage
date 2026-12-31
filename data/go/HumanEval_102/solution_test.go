package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, x, y, expected int) {
	t.Helper()
	if got := ChooseNum(x, y); got != expected {
		t.Fatalf("case %d: ChooseNum(%d, %d) = %d, expected %d", c, x, y, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 12, 15, 14)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 13, 12, -1)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 33, 12354, 12354)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 5234, 5233, -1)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 6, 29, 28)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 27, 10, -1)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 7, 7, -1)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 546, 546, 546)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 20, 30, 30)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 30, 30, 30)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 50, 60, 60)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 12, 14, 14)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 10, 12, 12)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 3, 5, 4)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 6, 20, 20)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 100, 200, 200)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 1, 2, 2)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 30, 35, 34)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 100, 6, -1)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 6, 30, 30)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 101, 6, -1)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 21, 3, -1)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 14, 14, 14)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 100, 100, 100)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 100, 35, -1)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 35, 101, 100)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 60, 60, 60)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 35, 35, -1)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 5, 6, 6)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 2, 35, 34)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 60, 50, -1)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 28, 1, -1)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 35, 200, 200)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 200, 5, -1)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 60, 6, -1)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 20, 20, 20)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 30, 6, -1)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 28, 35, 34)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 200, 200, 200)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 20, 36, 36)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 1, 6, 6)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 30, 1, -1)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 21, 5, -1)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 35, 199, 198)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 11, 14, 14)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 201, 201, -1)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 6, 5, -1)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 13, 10, -1)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 12, 16, 16)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 199, 12, -1)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 14, 13, -1)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 1, 1, -1)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 60, 11, -1)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 13, 35, 34)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 100, 30, -1)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 12, 12, 12)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 15, 14, -1)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 5, 5, -1)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 36, 29, -1)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 12, 11, -1)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 100, 15, -1)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 27, 28, 28)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 200, 201, 200)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 11, 201, 200)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 10, 11, 10)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 100, 13, -1)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 15, 29, 28)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 200, 101, -1)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 3, 3, -1)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 101, 15, -1)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 36, 35, -1)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 34, 101, 100)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 101, 101, -1)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 1, 14, 14)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 30, 21, -1)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 12, 3, -1)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 10, 4, -1)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 2, 2, 2)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 21, 20, -1)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 30, 50, 50)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 200, 199, -1)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 3, 101, 100)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 6, 15, 14)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 50, 59, 58)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 11, 11, -1)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 12, 13, 12)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 29, 35, 34)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 30, 201, 200)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 99, 5, -1)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 60, 21, -1)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 20, 5, -1)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 6, 35, 34)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 6, 36, 36)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 100, 98, -1)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 5, 200, 200)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 31, 50, 50)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 60, 59, -1)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 59, 21, -1)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 101, 34, -1)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 1, 15, 14)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 201, 1, -1)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 35, 50, 50)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 50, 3, -1)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 10, 35, 34)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 14, 30, 30)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 201, 200, -1)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 201, 199, -1)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 61, 60, -1)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 23, 27, 26)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 8, 10, 10)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 10, 17, 16)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 999, 998, -1)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 7, 20, 20)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 17, 21, 20)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 31, 99, 98)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 1000, 2000, 2000)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 2, 20, 20)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 24, 27, 26)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 17, 24, 24)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 18, 31, 30)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 998, 998, 998)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 31, 1, -1)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 20, 21, 20)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 1, 7, 6)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 23, 100, 100)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 100, 23, -1)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 101, 100, -1)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 18, 32, 32)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 99, 99, -1)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 101, 18, -1)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 998, 31, -1)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 7, 24, 24)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 2000, 21, -1)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 19, 20, 20)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 1000, 2, -1)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 2, 3, 2)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 8, 1, -1)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 31, 999, 998)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 1, 23, 22)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 18, 33, 32)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 10, 2, -1)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 100, 998, 998)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 10, 20, 20)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 31, 20, -1)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 8, 24, 24)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 24, 24, 24)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 32, 1, -1)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 18, 18, 18)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 20, 19, -1)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 2, 100, 100)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 99, 31, -1)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 100, 1000, 1000)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 1, 19, 18)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 31, 31, -1)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 32, 7, -1)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 20, 27, 26)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 2, 31, 30)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 32, 6, -1)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 10, 10, 10)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 2, 5, 4)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 2000, 998, -1)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 24, 33, 32)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 17, 17, -1)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 8, 9, 8)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 33, 2000, 2000)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 20, 31, 30)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 1, 8, 8)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 102, 22, -1)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 1000, 24, -1)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 9, 10, 10)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 18, 6, -1)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 24, 99, 98)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 10, 101, 100)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 100, 10, -1)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 24, 7, -1)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 2, 17, 16)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 1000, 22, -1)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 20, 22, 22)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 23, 21, -1)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 9, 24, 24)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 32, 3, -1)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 9, 5, -1)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 3, 1, -1)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 2000, 2000, 2000)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 22, 32, 32)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 8, 7, -1)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 3, 2, -1)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 31, 32, 32)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 27, 6, -1)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 7, 2000, 2000)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 27, 101, 100)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 20, 7, -1)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 2, 1, -1)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 17, 33, 32)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 10, 24, 24)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 33, 33, -1)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 100, 31, -1)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 23, 18, -1)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 99, 998, 998)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 23, 31, 30)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 21, 21, -1)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 99, 32, -1)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 1000, 10, -1)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 1000, 1, -1)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 100, 22, -1)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 23, 6, -1)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 2, 21, 20)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 18, 8, -1)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 17, 32, 32)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 2, 28, 28)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 33, 32, -1)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 4, 7, 6)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 23, 23, -1)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 2001, 2000, -1)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 22, 99, 98)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 1000, 28, -1)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 1, 2001, 2000)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 22, 4, -1)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 8, 2, -1)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 11, 10, -1)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 8, 8, 8)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 32, 22, -1)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 1999, 2000, 2000)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 23, 32, 32)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 5, 24, 24)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 17, 102, 102)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 32, 32, 32)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 7, 18, 18)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 29, 28, -1)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 99, 10, -1)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 22, 31, 30)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 2, 4, 4)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 99, 100, 100)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 7, 1, -1)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 6, 1999, 1998)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 10, 25, 24)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 28, 28, 28)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 1000, 2001, 2000)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 17, 7, -1)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 1999, 28, -1)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 27, 27, -1)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 21, 19, -1)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 998, 100, -1)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 32, 33, 32)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 24, 10, -1)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 33, 24, -1)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 99, 6, -1)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 998, 32, -1)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 32, 34, 34)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 25, 20, -1)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 33, 3, -1)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 998, 1999, 1998)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 24, 28, 28)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 24, 1999, 1998)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 31, 18, -1)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 22, 17, -1)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 99, 3, -1)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 11, 5, -1)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 999, 102, -1)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 4, 2, -1)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 23, 24, 24)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 24, 9, -1)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 8, 998, 998)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 99, 20, -1)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 11, 9, -1)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 32, 11, -1)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 20, 1999, 1998)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 19, 24, 24)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 1000, 6, -1)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 1999, 1, -1)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 19, 19, -1)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 29, 1, -1)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 5, 31, 30)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 1001, 18, -1)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 29, 18, -1)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 8, 20, 20)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 4, 4, 4)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 2000, 99, -1)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 32, 18, -1)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 1, 18, 18)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 10, 1, -1)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 6, 7, 6)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 6, 34, 34)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 26, 25, -1)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 24, 25, 24)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 9, 9, -1)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 32, 1001, 1000)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 28, 2, -1)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 9, 20, 20)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 4, 27, 26)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 1, 10, 10)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 2000, 16, -1)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 20, 32, 32)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 1999, 1999, -1)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 102, 10, -1)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 999, 18, -1)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 9, 8, -1)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 5, 10, 10)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 9, 6, -1)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 999, 999, -1)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 2000, 101, -1)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 10, 29, 28)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 22, 8, -1)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 16, 6, -1)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 10, 32, 32)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 17, 34, 34)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 10, 28, 28)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 7, 102, 102)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 1001, 1001, -1)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 25, 33, 32)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 101, 20, -1)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 27, 100, 100)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 23, 101, 100)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 18, 17, -1)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 10, 5, -1)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 22, 21, -1)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 21, 998, 998)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 22, 22, 22)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 2, 16, 16)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 999, 24, -1)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 18, 21, 20)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 1000, 1000, 1000)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 22, 10, -1)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 99, 999, 998)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 7, 6, -1)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 99, 26, -1)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 11, 102, 102)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 998, 999, 998)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 1, 99, 98)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 102, 20, -1)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 6, 1000, 1000)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 17, 1000, 1000)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 103, 7, -1)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 1999, 21, -1)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 1999, 997, -1)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 7, 9, 8)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 1003, 1002, -1)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 28, 998, 998)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 2, 1002, 1002)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 19, 31, 30)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 32, 10, -1)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 1, 999, 998)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 7, 3, -1)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 31, 16, -1)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 7, 99, 98)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 7, 17, 16)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 99, 98, -1)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 100, 21, -1)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 100, 11, -1)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 20, 25, 24)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 9, 99, 98)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 25, 100, 100)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 2, 32, 32)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 100, 101, 100)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 33, 2001, 2000)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 98, 32, -1)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 2001, 2001, -1)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 6, 21, 20)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 24, 6, -1)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 4, 20, 20)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 1003, 1001, -1)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 100, 2000, 2000)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 1999, 1000, -1)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 30, 7, -1)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 103, 998, 998)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 999, 99, -1)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 34, 25, -1)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 19, 3, -1)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 1002, 1003, 1002)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 34, 4, -1)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 17, 99, 98)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 23, 1001, 1000)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 1, 3, 2)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 22, 23, 22)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 7, 2, -1)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 1999, 19, -1)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 3, 32, 32)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 6, 18, 18)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 23, 997, 996)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 17, 29, 28)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 27, 62, 62)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 26, 28, 28)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 1001, 7, -1)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 22, 5, -1)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 997, 998, 998)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 29, 100, 100)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 22, 100, 100)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 22, 6, -1)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 62, 62, 62)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 34, 34, 34)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 32, 21, -1)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 29, 6, -1)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 16, 3, -1)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 998, 10, -1)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 1999, 99, -1)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 27, 7, -1)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 17, 98, 98)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 34, 5, -1)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 30, 99, 98)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 17, 30, 30)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 104, 7, -1)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 100, 62, -1)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 28, 27, -1)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 100, 3, -1)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 4, 998, 998)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 3, 21, 20)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 10, 98, 98)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 1002, 1999, 1998)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 98, 21, -1)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 4, 10, 10)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 25, 17, -1)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 24, 23, -1)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 2000, 2001, 2000)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 1003, 998, -1)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 998, 997, -1)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 32, 1002, 1002)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 28, 1001, 1000)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 22, 1, -1)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 24, 26, 26)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 27, 104, 104)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 103, 1001, 1000)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 11, 12, 12)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 6, 8, 8)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 101, 32, -1)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 1000, 999, -1)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 10, 21, 20)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 999, 28, -1)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 100, 99, -1)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 34, 33, -1)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 5, 20, 20)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 20, 34, 34)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 33, 1002, 1002)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 30, 3, -1)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 1000, 29, -1)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 12, 29, 28)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 4, 24, 24)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 20, 102, 102)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 29, 98, 98)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 70, 70, 70)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 18, 62, 62)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 18, 19, 18)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 5, 16, 16)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 1002, 1002, 1002)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 11, 93, 92)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 18, 3, -1)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 98, 7, -1)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 29, 29, -1)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 16, 17, 16)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 34, 2, -1)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 9, 93, 92)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 30, 103, 102)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 1001, 70, -1)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 23, 1999, 1998)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 1001, 998, -1)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 26, 99, 98)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 21, 18, -1)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 998, 8, -1)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 21, 22, 22)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 23, 1, -1)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 1003, 1003, -1)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 23, 998, 998)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 2000, 3, -1)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 25, 28, 28)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 2, 27, 26)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 102, 102, 102)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 1004, 1003, -1)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 103, 99, -1)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 70, 100, 100)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 32, 104, 104)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 1003, 7, -1)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 5, 3, -1)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 18, 98, 98)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 25, 27, 26)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 22, 1000, 1000)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 103, 103, -1)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 1000, 1001, 1000)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 1002, 1001, -1)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 4, 31, 30)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 102, 101, -1)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 2000, 1004, -1)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 21, 8, -1)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 99, 70, -1)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 3, 1002, 1002)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 20, 8, -1)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 1003, 1004, 1004)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 33, 30, -1)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 6, 6, 6)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 25, 9, -1)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 31, 4, -1)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 70, 5, -1)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 31, 28, -1)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 19, 33, 32)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 3, 4, 4)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 5, 9, 8)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 1999, 1004, -1)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 104, 29, -1)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 62, 998, 998)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 25, 99, 98)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 21, 1999, 1998)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 33, 34, 34)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 997, 4, -1)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 102, 998, 998)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 1000, 19, -1)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 23, 10, -1)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 1004, 1004, 1004)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 997, 2001, 2000)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 998, 6, -1)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 30, 29, -1)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 10, 998, 998)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 4, 9, 8)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 70, 32, -1)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 27, 20, -1)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 102, 21, -1)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 8, 3, -1)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 19, 4, -1)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 33, 6, -1)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 12, 23, 22)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 1, 17, 16)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 29, 99, 98)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 102, 99, -1)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 24, 29, 28)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 7, 22, 22)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 28, 12, -1)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 1001, 99, -1)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 22, 71, 70)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 3, 27, 26)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 999, 23, -1)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 7, 10, 10)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 18, 1, -1)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 63, 102, 102)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 25, 29, 28)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 103, 6, -1)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 8, 6, -1)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 28, 25, -1)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 99, 12, -1)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 10, 27, 26)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 32, 30, -1)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 21, 30, 30)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 996, 2001, 2000)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 104, 27, -1)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 28, 17, -1)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 999, 1000, 1000)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 103, 104, 104)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 16, 34, 34)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 11, 8, -1)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 2000, 24, -1)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 16, 35, 34)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 32, 31, -1)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 26, 23, -1)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 27, 26, -1)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 9, 21, 20)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 18, 20, 20)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 29, 17, -1)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 2, 33, 32)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 32, 23, -1)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 22, 9, -1)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 17, 5, -1)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 10, 22, 22)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 34, 20, -1)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 9, 2, -1)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 11, 998, 998)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 35, 1, -1)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 23, 102, 102)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 22, 2001, 2000)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 2000, 23, -1)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 24, 30, 30)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 2000, 62, -1)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 100, 63, -1)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 996, 4, -1)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 18, 4, -1)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 101, 71, -1)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 1003, 20, -1)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 70, 21, -1)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 10, 3, -1)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 72, 71, -1)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 27, 1002, 1002)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 31, 17, -1)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 1998, 1999, 1998)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 62, 21, -1)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 71, 71, -1)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 2001, 21, -1)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 9, 104, 104)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 1004, 18, -1)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 18, 2, -1)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 7, 1000, 1000)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 19, 32, 32)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 17, 2000, 2000)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 104, 103, -1)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 27, 18, -1)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 21, 31, 30)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 1, 1004, 1004)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 1999, 98, -1)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 21, 7, -1)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 30, 17, -1)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 1998, 1998, 1998)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 101, 102, 102)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 17, 8, -1)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 29, 12, -1)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 2001, 16, -1)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 1000000, 1000001, 1000000)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 10, 23, 22)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 27, 23, -1)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 2000, 999, -1)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 1, 21, 20)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 8, 23, 22)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 30, 23, -1)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 10, 16, 16)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 23, 8, -1)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 27, 17, -1)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 2000, 17, -1)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 7, 31, 30)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 7, 27, 26)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 999, 30, -1)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 2000, 100, -1)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 30, 2, -1)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 21, 10, -1)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 999, 2000, 2000)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 100, 2, -1)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 10, 18, 18)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 99, 2, -1)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 99, 23, -1)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 22, 2000, 2000)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 1000, 9, -1)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 10, 2001, 2000)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 30, 22, -1)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 1000, 17, -1)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 999, 17, -1)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 999, 100, -1)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 9, 2000, 2000)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 999, 2001, 2000)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 99, 1000, 1000)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 31, 21, -1)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 2001, 20, -1)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 27, 2, -1)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 23, 9, -1)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 29, 23, -1)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 1999, 29, -1)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 27, 2001, 2000)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 5, 23, 22)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 10, 100, 100)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 101, 2000, 2000)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 999, 1, -1)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 99, 7, -1)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 23, 2001, 2000)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 9, 16, 16)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 5, 2, -1)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 10, 9, -1)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 30, 16, -1)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 27, 2000, 2000)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 17, 2001, 2000)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 998, 1000, 1000)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 22, 18, -1)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 1999, 999, -1)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 10, 1999, 1998)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 29, 999, 998)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 1999, 31, -1)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 99, 16, -1)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 16, 10, -1)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 11, 30, 30)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 11, 2, -1)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 10, 31, 30)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 999, 9, -1)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 99, 1, -1)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 22, 30, 30)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 31, 7, -1)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 23, 17, -1)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 29, 101, 100)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 2002, 2002, 2002)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 999, 2002, 2002)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 2000, 18, -1)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 16, 21, 20)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 99, 17, -1)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 10, 7, -1)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 21, 16, -1)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 23, 7, -1)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 1999, 8, -1)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 999, 20, -1)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 8, 22, 22)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 26, 27, 26)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 1000, 16, -1)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 21, 27, 26)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 17, 22, 22)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 999, 21, -1)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 15, 21, 20)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 26, 7, -1)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 10, 2000, 2000)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 11, 100, 100)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 21, 23, 22)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 5, 18, 18)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 9, 1999, 1998)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 18, 7, -1)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 99, 101, 100)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 44, 1999, 1998)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 44, 43, -1)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 16, 16, 16)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 30, 10, -1)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 2000, 7, -1)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 11, 99, 98)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 99, 24, -1)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 2000, 1, -1)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 11, 31, 30)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 28, 2001, 2000)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 999, 10, -1)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 1001, 24, -1)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 29, 22, -1)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 2000, 20, -1)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 7, 999, 998)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 2001, 100, -1)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 99, 30, -1)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 18, 43, 42)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 6, 17, 16)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 24, 2001, 2000)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 102, 30, -1)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 11, 22, 22)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 999, 5, -1)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 99, 1999, 1998)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 20, 1001, 1000)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 19, 7, -1)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 20, 2000, 2000)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 7, 8, 8)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 2001, 1001, -1)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 98, 99, 98)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 7, 19, 18)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 102, 15, -1)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 11, 21, 20)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 19, 1001, 1000)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 98, 1000, 1000)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 26, 100, 100)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 999, 19, -1)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 21, 1000, 1000)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 2002, 31, -1)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 23, 99, 98)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 26, 2000, 2000)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 98, 17, -1)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 2002, 30, -1)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 23, 1002, 1002)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 2001, 9, -1)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 102, 999, 998)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 9, 11, 10)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 1999, 11, -1)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 31, 8, -1)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 29, 997, 996)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 100, 102, 102)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 23, 98, 98)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 1999, 17, -1)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 5, 102, 102)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 28, 8, -1)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 24, 17, -1)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 29, 5, -1)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 15, 15, -1)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 1001, 11, -1)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 999, 26, -1)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 9, 22, 22)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 44, 9, -1)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 2002, 997, -1)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 2000, 10, -1)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 7, 23, 22)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 18, 2001, 2000)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 5, 1999, 1998)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 2000, 5, -1)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 101, 10, -1)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 2003, 11, -1)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 31, 6, -1)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 30, 5, -1)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 2001, 7, -1)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 28, 30, 30)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 1999, 30, -1)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 24, 5, -1)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 1001, 23, -1)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 998, 1, -1)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 9, 2002, 2002)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 15, 10, -1)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 16, 9, -1)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 102, 24, -1)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 998, 29, -1)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 2002, 2000, -1)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 21, 999, 998)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 44, 6, -1)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 25, 2003, 2002)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 10, 999, 998)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 102, 100, -1)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 1001, 100, -1)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 15, 2, -1)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 19, 22, 22)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 2002, 10, -1)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 23, 15, -1)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 8, 2001, 2000)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 25, 5, -1)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 2001, 2002, 2002)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 27, 30, 30)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 26, 101, 100)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 1001, 22, -1)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 5, 21, 20)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 99, 21, -1)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 28, 29, 28)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 6, 2002, 2002)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 2000, 1000, -1)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 8, 27, 26)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 31, 1001, 1000)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 32, 5, -1)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 2004, 2003, -1)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 15, 16, 16)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 18, 16, -1)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 10, 15, 14)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 1, 30, 30)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 1, 1001, 1000)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 2001, 17, -1)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 2002, 2001, -1)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 99, 1002, 1002)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 29, 2001, 2000)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 30, 15, -1)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 6, 1001, 1000)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 20, 26, 26)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 30, 100, 100)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 1002, 22, -1)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 10, 1998, 1998)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 31, 10, -1)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 998, 101, -1)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 28, 31, 30)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 26, 102, 102)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 1, 997, 996)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 23, 22, -1)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 29, 30, 30)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 101, 21, -1)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 7, 32, 32)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 998, 23, -1)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 2003, 7, -1)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 43, 1, -1)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 1001, 20, -1)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 24, 2003, 2002)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 17, 999, 998)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 1001, 30, -1)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 1998, 999, -1)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 22, 27, 26)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 14, 15, 14)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 1998, 9, -1)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 9, 2001, 2000)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 998, 28, -1)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 24, 20, -1)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 1, 2000, 2000)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 22, 999, 998)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 96, 99, 98)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 999, 7, -1)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 99, 25, -1)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 6, 26, 26)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 1001, 101, -1)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 1, 29, 28)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 16, 1, -1)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 100, 5, -1)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 19, 1999, 1998)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 22, 1999, 1998)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 25, 24, -1)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 3, 998, 998)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 44, 99, 98)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 2000, 9, -1)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 1998, 31, -1)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 1999, 27, -1)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 31, 14, -1)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 15, 999, 998)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 27, 29, 28)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 1999, 101, -1)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 24, 104, 104)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 998, 9, -1)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 997, 23, -1)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 26, 6, -1)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 997, 101, -1)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 4, 22, 22)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 2004, 31, -1)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 31, 30, -1)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 1000, 23, -1)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 24, 16, -1)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 98, 98, 98)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 28, 16, -1)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 100, 19, -1)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 44, 7, -1)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 16, 5, -1)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 26, 999, 998)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 100, 1002, 1002)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 997, 22, -1)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 16, 2001, 2000)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 2002, 2003, 2002)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 1998, 2000, 2000)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 16, 15, -1)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 98, 1001, 1000)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 29, 2003, 2002)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 21, 100, 100)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 2000, 1999, -1)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 1000, 1999, 1998)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 1999, 102, -1)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 29, 1002, 1002)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 6, 99, 98)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 103, 102, -1)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 100, 1001, 1000)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 31, 24, -1)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 25, 26, 26)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 21, 6, -1)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 8, 26, 26)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 26, 5, -1)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 1000, 998, -1)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 44, 44, 44)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 2004, 8, -1)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 9, 7, -1)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 20, 16, -1)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 103, 27, -1)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 102, 18, -1)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 998, 2001, 2000)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 101, 104, 104)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 4, 102, 102)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 24, 2004, 2004)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 6, 4, -1)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 2001, 104, -1)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 17, 28, 28)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 100, 43, -1)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 1001, 2004, 2004)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 1998, 43, -1)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 2002, 999, -1)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 43, 30, -1)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 102, 9, -1)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 2003, 5, -1)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 1002, 102, -1)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 1999, 998, -1)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 2003, 10, -1)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 14, 2, -1)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 32, 2001, 2000)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 1000, 30, -1)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 8, 103, 102)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 999, 1999, 1998)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 43, 43, -1)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 96, 96, 96)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 16, 2002, 2002)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 7, 2002, 2002)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 23, 34, 34)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 22, 11, -1)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 5, 15, 14)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 26, 26, 26)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 8, 5, -1)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 96, 4, -1)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 15, 20, 20)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 12, 8, -1)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 2, 999, 998)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 21, 2000, 2000)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 20, 98, 98)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 1, 2004, 2004)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 997, 997, -1)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 21, 102, 102)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 18, 9, -1)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 14, 998, 998)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 28, 2003, 2002)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 23, 20, -1)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 2, 22, 22)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}
