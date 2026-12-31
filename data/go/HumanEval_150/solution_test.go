package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n, x, y, expected int) {
	t.Helper()
	if got := XOrY(n, x, y); got != expected {
		t.Fatalf("case %d: XOrY(%d, %d, %d) = %d, expected %d", c, n, x, y, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 7, 34, 12, 34)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 15, 8, 5, 5)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 3, 33, 5212, 33)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 1259, 3, 52, 3)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 7919, -1, 12, -1)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 3609, 1245, 583, 583)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 91, 56, 129, 129)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 6, 34, 1234, 1234)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 1, 2, 0, 0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 2, 2, 0, 2)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, -2, 0, 1, 1)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 0, 500, 1000, 1000)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 11, 1, 0, 1)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 25, -25, 25, 25)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 37, 123, 456, 123)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 113, 100, 200, 100)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 17, 5, 9, 5)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 31, -5, 22, -5)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 49, 0, 3, 3)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 61, 20, 40, 20)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 100, 99, 200, 200)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 62, 40, 20, 20)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 199, 99, 200, 99)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 5, 100, 5, 100)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 500, 500, 500, 500)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 62, 40, 62, 62)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 25, -26, 25, 25)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 123, 499, 500, 500)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 17, 9, 17, 9)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 6, 123, 100, 100)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 37, 122, 455, 122)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 37, 123, 25, 123)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 49, 3, 3, 3)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 11, 100, 201, 100)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 6, 100, 100, 100)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 99, 99, 200, 200)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 41, 20, 20, 20)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 36, 456, 37, 37)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 500, 501, 500, 500)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 100, 456, 99, 99)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 500, 500, 501, 501)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 62, 49, 100, 100)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 31, 1, 31, 1)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 1000, 62, 501, 501)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, -4, -3, -26, -26)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 100, 200, 200, 200)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 41, 122, 455, 122)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 100, 19, 200, 200)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 99, 41, 1, 1)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 49, -26, -26, -26)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 99, 99, 99, 99)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 50, 49, 3, 3)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 17, 18, 9, 18)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 6, 1, 100, 100)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 99, 40, 99, 99)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 41, 0, 3, 0)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 31, 500, 22, 500)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 5, 101, 5, 101)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 41, 3, -26, 3)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 498, 501, 500, 500)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 49, -4, 3, 3)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 41, 499, -26, 499)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, -4, -26, -26, -26)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 99, -25, 99, 99)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 26, 25, 26, 26)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 40, 61, 62, 62)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 99, 3, 9, 9)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 41, 199, 24, 199)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 32, 500, 22, 22)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, -3, -26, -3, -3)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 31, 32, 22, 32)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 500, 500, 22, 22)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 98, 199, 200, 200)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 113, 200, 200, 200)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 5, 5, 5, 5)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 1, 0, 3, 3)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 501, 456, 37, 37)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 19, 113, 100, 113)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, -28, -27, -4, -4)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 38, 122, 455, 455)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 40, 0, 98, 98)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 37, 123, 6, 123)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 19, 200, 200, 200)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 199, 99, -5, 99)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 499, 5, 20, 5)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 99, 9, 100, 100)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 500, 500, 122, 122)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 50, 36, 3, 3)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 113, 100, 113, 100)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 456, 100, 100, 100)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 0, 456, 37, 37)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, -3, -3, 9, 9)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 48, 0, 499, 499)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 25, 1000, -26, -26)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 100, 31, 1000, 1000)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 100, 456, 100, 100)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 25, 27, 25, 25)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, -27, 9, 17, 17)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 24, 200, 200, 200)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 32, 31, 31, 31)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 62, 40, 41, 41)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 1000, 40, 501, 501)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 50, 27, -26, -26)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, -3, 1, 1, 1)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 40, 62, 62, 62)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 100, 457, 100, 100)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 31, 24, 22, 24)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 21, -25, 200, 200)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 500, 22, 500, 500)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 41, -26, -26, -26)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, -5, 34, 1234, 1234)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 0, 2, 0, 0)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 101, 56, 129, 56)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 399, 2, 0, 0)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 7919, 33, 5212, 33)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 61, -100, 50, -100)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 73, 0, 15, 0)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 101, 17, 0, 17)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, -10, 4, 5, 5)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 0, 6, 10, 10)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, -5, -10, 1234, 1234)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 1234, 56, 129, 129)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 10, -5, -5, -5)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, -10, 4, 10, 10)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 4, 10, 10, 10)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, -9, 4, 5, 5)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, -11, 56, 10, 10)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 34, -10, 34, 34)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 73, 56, 129, 56)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, -9, -10, 4, 4)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 4, 2, 10, 10)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 0, 5, 10, 10)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, -9, 5, 5, 5)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 10, -4, -5, -5)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 1234, 129, 128, 128)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 129, 9, 10, 10)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, -11, 56, 56, 56)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 9, 129, -5, -5)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 129, 10, -10, -10)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, -9, -10, -10, -10)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 10, -6, -5, -5)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, -5, 56, -5, -5)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, -9, 6, 0, 0)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, -8, -9, 6, 6)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 101, 129, -5, 129)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 34, -10, 50, 50)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 49, -100, 50, 50)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 34, -10, 51, 51)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 1233, 56, 130, 130)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 10, 10, 10, 10)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 34, -5, -5, -5)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, -5, -5, 10, 10)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 129, 1234, 1234, 1234)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 1234, 1234, 5, 5)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, -11, 4, 5, 5)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 1234, 129, 1234, 1234)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, -7, 17, 0, 0)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 6, 128, 10, 10)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 34, -7, 34, 34)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, -4, -4, -5, -5)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 7919, 33, 7919, 33)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 0, -11, 10, 10)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, -7, 0, 0, 0)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, -5, 129, -5, -5)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 56, 56, 129, 129)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 10, 129, -5, -5)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, -10, -11, -11, -11)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 34, 2, 50, 50)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, -10, 34, 35, 35)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 5, 5212, 1234, 5212)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 1234, 129, 129, 129)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 0, 4, 5, 5)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 17, 129, 56, 129)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, -9, 61, 0, 0)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, -8, 5, 0, 0)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 4, -7, 34, 34)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, -7, 0, -6, -6)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 61, 0, 0, 0)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 129, 56, 129, 129)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, -10, 56, 10, 10)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 49, 49, 17, 17)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 6, 6, 6, 6)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 129, 1235, 1234, 1234)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 9, 33, 33, 33)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, -5, 34, -5, -5)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, -5, -10, -5, -5)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 17, -5, -5, -5)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, -10, 35, 35, 35)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 2, 9, 50, 9)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 399, 0, 0, 0)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 35, 49, 49, 49)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 5, -6, -5, -6)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, -7, 8, 9, 9)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 399, 2, 2, 2)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 1234, 131, 1234, 1234)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, -5, -5, -5, -5)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, -100, -7, 0, 0)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 1234, 129, 15, 15)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 131, 128, 128, 128)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, -4, 34, 49, 49)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, -6, -5, -5, -5)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 129, 56, -6, -6)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 10, 1234, 8, 8)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, -10, 5, 5, 5)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 4, 5, 5, 5)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 17, 5, 5, 5)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, -10, 0, 5, 5)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 399, 399, 0, 0)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 129, 5, 5, 5)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 1234, 4, 0, 0)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 400, 399, 2, 2)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 61, 0, 1, 0)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 128, -10, 1234, 1234)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, -10, 131, 34, 34)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, -11, 131, 34, 34)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 129, 0, -6, -6)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 15, -5, -5, -5)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 10, -10, 1234, 1234)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 49, 48, 5211, 5211)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 55, 56, 56, 56)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, -9, -10, 130, 130)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 16, 17, 3, 3)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 34, 51, -10, -10)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, -4, 10, -10, -10)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, -8, 8, 9, 9)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, -11, 9, -11, -11)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, -10, 33, 33, 33)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, -9, 62, 0, 0)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, -10, -11, -10, -10)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 1233, 399, 74, 74)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, -9, 8, 9, 9)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, -4, 10, -5, -5)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 131, 131, 33, 131)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, -8, -9, 17, 17)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 55, 56, 55, 55)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 6, 17, 2, 2)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, -9, 399, 62, 62)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 131, -7, 1235, -7)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 131, 33, 33, 33)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 10, 33, 1234, 1234)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, -8, -9, 128, 128)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, -11, 129, -11, -11)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 9, 0, 9, 9)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 50, 56, 56, 56)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 128, -10, 7919, 7919)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, -9, -9, 6, 6)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, -11, -10, 5, 5)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 49, 50, 50, 50)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 132, 33, 33, 33)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 0, 61, 0, 0)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 129, 128, 127, 127)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, -7, 8, 8, 8)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 131, 51, 51, 51)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, -4, 128, 9, 9)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 55, 9, 9, 9)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 2, 5211, 50, 5211)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 15, 6, 5, 5)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 18, 129, 57, 57)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 2, 2, 50, 2)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, -9, 6, 5, 5)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 17, 5, 4, 5)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 16, 33, 18, 18)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 4, 35, 5, 5)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 73, -10, -10, -10)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 34, 35, 5, 5)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 17, 2, 17, 2)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 7919, 130, 6, 130)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 10, 5, 128, 128)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 399, 129, 128, 128)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 1234, 1234, 1234, 1234)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 54, 57, 57, 57)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 33, 4, 5212, 5212)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 4, -10, 1234, 1234)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 61, 57, 1, 57)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 1, 5211, 50, 50)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 129, 9, 11, 11)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, -9, 62, 62, 62)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 17, 129, 131, 129)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, -10, 8, 10, 10)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 127, -9, 33, -9)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 62, 0, 0, 0)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 4, 5212, 56, 56)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 56, -11, 10, 10)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 74, -11, -11, -11)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, -6, 17, -7, -7)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 5, 10, 10, 10)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, -100, 0, 0, 0)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 3, 0, 15, 0)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, -8, -10, 9, 9)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 17, 1235, 1235, 1235)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, -10, 15, -10, -10)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 61, -100, -100, -100)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 7919, 56, 6, 56)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 74, 9, 11, 11)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 33, -5, -5, -5)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 49, 3, 5211, 5211)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, -9, 62, 399, 399)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 17, 17, -7, 17)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, -6, 131, -7, -7)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 62, 0, 1, 1)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 100, 50, 101, 101)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 5, -10, -9, -10)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 35, 35, 35, 35)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 5, 6, 5, 6)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 5, 49, 49, 49)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, -4, 49, -4, -4)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, -9, -9, 62, 62)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 100, 10, -10, -10)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 57, 55, 56, 56)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 5, 128, 6, 128)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 10, -9, 2, 2)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 57, 17, 17, 17)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, -10, 4, 1233, 1233)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, -4, 128, -4, -4)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 1234, 128, 1234, 1234)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 62, 56, 62, 62)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 7920, 33, 7919, 7919)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 399, -8, 74, 74)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 61, 0, 3, 0)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 0, -7, 0, 0)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, -1, 6, 10, 10)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 72, 0, 34, 34)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, -10, 9, 10, 10)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, -10, 72, 10, 10)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, -4, -6, -6, -6)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 130, 10, 1235, 1235)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 10, 129, -8, -8)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 48, 10, -5, -5)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 56, 0, 0, 0)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 1234, 1234, 129, 129)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 72, 17, 0, 0)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 1234, 36, -9, -9)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 10, -5, 10, 10)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, -11, -11, -11, -11)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, -8, -9, 16, 16)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 5, 5212, 5, 5212)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, -8, 17, -8, -8)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 128, -10, 1233, 1233)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 34, -10, 52, 52)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 72, -9, 0, 0)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 48, 4, 1234, 1234)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, -8, -11, 9, 9)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, -10, 50, 10, 10)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, -6, 129, -5, -5)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 17, 1235, 6, 1235)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, -10, 1234, -10, -10)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, -9, 15, -9, -9)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 4, 34, -7, -7)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 5, 4, 4, 4)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 1, 2, 2, 2)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 3, 4, 0, 4)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 16, 2, 17, 17)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 1235, -5, 1234, 1234)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 34, 131, 50, 50)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 17, 399, -5, 399)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 7918, -5, -5, -5)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 17, 399, 17, 399)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 14, 128, 18, 18)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 10, -9, 1234, 1234)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 2, 48, 15, 48)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 33, 5211, 100, 100)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 5, 5, 6, 5)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 33, 11, 11, 11)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 5212, 0, 5211, 5211)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, -8, 128, 0, 0)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 14, 100, 1, 1)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 101, 1, -1, 1)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 48, 47, 5211, 5211)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 1235, 16, 35, 35)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 5, 128, -1, 128)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 14, 128, 14, 14)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 7, 399, 6, 399)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 7920, 34, -5, -5)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 74, 9, 7920, 7920)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 17, 6, 130, 6)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 1, 0, 0, 0)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 57, -5, -5, -5)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 128, 1234, 128, 128)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 5, 7920, 127, 7920)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, -5, 129, 62, 62)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 15, 57, -5, -5)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 61, 52, 1, 52)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 61, 51, 1, 51)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 1235, 1235, 1235, 1235)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 127, 7, 128, 7)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 0, 6, 128, 128)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, -7, -9, 17, 17)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, -5, 0, 0, 0)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 48, 49, -100, -100)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, -6, -7, -6, -6)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, -5, 17, -5, -5)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 1234, 1233, 129, 129)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 7, 10, 10, 10)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, -10, 8, 130, 130)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 128, 50, 128, 128)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 0, 72, 5, 5)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 34, -4, -5, -5)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 51, 131, 50, 50)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 14, 399, 128, 128)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 1234, 1234, 6, 6)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 7919, 0, 14, 0)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, -101, -7, 101, 101)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 127, -9, 34, -9)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, -9, 7, 5, 5)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 74, 9, 74, 74)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 0, 5211, 5211, 5211)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, -5, 56, -4, -4)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 9, 34, 9, 9)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 1233, 57, 130, 130)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 100, 2, 17, 17)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, -11, 4, 4, 4)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 7919, 9, 9, 9)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 1234, 7918, 1234, 1234)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 2, 2, 2, 2)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, -10, 8, -10, -10)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 72, 0, 0, 0)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 129, 8, 129, 129)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 101, 5, 56, 5)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, -9, 4, 1234, 1234)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 9, 9, 9, 9)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, -8, -9, -8, -8)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 16, 3, 16, 16)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 17, 0, 0, 0)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, -11, 48, 5211, 5211)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 0, 8, 8, 8)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 17, 5, 17, 5)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 129, -1, -9, -9)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, -100, -9, 6, 6)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 1233, 2, 49, 49)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 9, 10, 10, 10)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 17, 6, 129, 6)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 15, -4, -5, -5)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, -101, 6, 5, 5)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 1233, -4, 5, 5)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 7919, -1, 14, -1)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 50, 3, 14, 14)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, -9, 0, 128, 128)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 15, 15, 1234, 1234)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 62, 0, 62, 62)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 0, 0, 0, 0)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, -5, 3, 3, 3)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 0, 62, 62, 62)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 5212, 0, 17, 17)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, -5, 0, -1, -1)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 61, 62, 62, 62)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 129, 0, 0, 0)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 1, 2, 1, 1)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 8, 10, -10, -10)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 34, 5212, 61, 61)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 1, 1, 2, 2)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 61, 60, 63, 60)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 17, 73, 129, 73)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, -9, 1234, -9, -9)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, -10, 128, 131, 131)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 34, 35, 35, 35)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 1233, -100, -5, -5)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 34, 35, -5, -5)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 1234, 100, 1, 1)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 10, 9, 9, 9)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 5212, 17, 0, 0)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, -7, 1, 1, 1)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 8, 10, 10, 10)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 127, 7, 127, 7)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, -101, 74, 5, 5)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 32, 33, 32, 32)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 18, -7, 0, 0)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 1234, -7, 34, 34)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 62, -7, -6, -6)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, -7, 15, 1, 1)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 16, 7, 17, 17)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 73, 72, 72, 72)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, -6, 0, 4, 4)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 61, 0, 61, 0)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 10, 52, -5, -5)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 61, 60, 61, 60)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, -10, 9, -11, -11)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, -9, -9, -9, -9)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 9, 9, 7919, 7919)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, -10, -11, 51, 51)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 9, 8, 8, 8)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 73, -6, -5, -6)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 1235, 1233, 5, 5)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 10, 1234, 1234, 1234)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 7919, 7919, 7920, 7919)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, -9, 128, 7920, 7920)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 61, 1234, -5, 1234)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 4, 52, 35, 35)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 51, -5, 1234, 1234)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 4, -10, -11, -11)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, -7, 15, 0, 0)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, -5, 0, -5, -5)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 131, 34, 131, 34)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 51, 49, 49, 49)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 54, 39, 7919, 7919)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 60, 52, 1, 1)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 34, 35, 34, 34)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 11, -8, -9, -8)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 15, -4, 5, 5)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, -9, 5, 6, 6)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 33, 18, 33, 33)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, -7, 17, 7919, 7919)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 2, 0, 0, 0)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 127, 100, 100, 100)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, -100, 1, 2, 2)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 56, 7919, 6, 6)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 4, 62, 61, 61)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 74, 5, 73, 73)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, -7, 2, 2, 2)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 74, 9, 73, 73)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 399, -10, 0, 0)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 100, 3, 5211, 5211)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, -4, -6, -11, -11)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 6, 56, 6, 6)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, -7, 400, 8, 8)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 73, 5212, 73, 5212)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 35, 399, 2, 2)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 10, 9, 7920, 7920)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, -5, -11, -5, -5)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 59, 52, 1, 52)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, -7, 52, 35, 35)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 6, 18, 3, 3)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 72, 36, 72, 72)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 129, 127, 129, 129)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 39, -7, 52, 52)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 47, 34, 9, 34)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 2, 0, 9, 0)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 5, 7, 6, 7)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 1233, 2, 1233, 1233)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 131, 130, 10, 130)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 35, 6, 5, 5)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, -3, 34, 49, 49)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, -7, 8, -7, -7)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, -6, -7, 34, 34)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 18, 132, 50, 50)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 5, -1, 5, -1)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 1234, 16, 129, 129)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 5212, 17, 51, 51)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 129, -9, 7919, 7919)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, -4, -11, -11, -11)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 39, 9, 10, 10)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 63, -5, 63, 63)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, -7, 1234, 1234, 1234)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 18, 399, -5, -5)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 7919, 7919, 33, 7919)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 35, -6, 129, 129)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 34, -5, 34, 34)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 63, 35, 399, 399)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 8, 9, 8, 8)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, -4, 11, -6, -6)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, -4, -10, 1234, 1234)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 129, 7918, -6, -6)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 4, 49, 48, 48)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, -4, -4, -4, -4)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 129, 129, -9, -9)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 128, 399, 128, 128)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 48, 63, 8, 8)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 35, 128, 49, 49)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 100, 74, 5211, 5211)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, -5, 10, -5, -5)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 34, 131, 1234, 1234)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 1234, -9, -9, -9)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, -6, -6, -6, -6)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 4, 34, 3, 3)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 5212, 36, -9, -9)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 128, 34, 4, 4)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 73, 73, -10, 73)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 7, 10, 8, 10)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 1233, 14, 1233, 1233)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 132, 131, 34, 34)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 0, 1, 0, 0)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 51, 73, 61, 61)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 399, -9, 17, 17)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 8, 129, 8, 8)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 129, -6, -6, -6)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 132, 128, 128, 128)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 9, 10, -10, -10)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 132, 1, -2, -2)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, -9, 14, 5, 5)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 17, -7, 49, -7)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 9, 74, 9, 9)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 131, 57, 1233, 57)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 52, -1, 5211, 5211)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 7919, 55, 6, 55)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 61, 62, 1, 62)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 55, 56, 6, 6)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 33, -5, 130, 130)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 61, 61, 61, 61)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 9, -100, 11, 11)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, -10, 10, 10, 10)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 49, 4, 1233, 1233)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 11, -9, 2, -9)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 61, -2, 1, -2)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 100, 4, 34, 34)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 131, 131, 131, 131)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 3, 7919, 3, 7919)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 101, 1234, 1234, 1234)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, -11, 10, 10, 10)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 10, 34, 2, 2)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 0, 5, 4, 4)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, -6, 5, 5, 5)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 34, 52, -10, -10)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, -5, 34, 34, 34)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 9, 8, 1235, 1235)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 1232, 100, 1232, 1232)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 4, 49, 49, 49)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 61, -4, 9, -4)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, -11, 400, 5, 5)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 16, 16, 5, 5)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 131, 1232, 1233, 1232)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, -8, 16, -8, -8)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 132, -9, 33, 33)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 130, 131, 132, 132)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 9, 49, 49, 49)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, -10, -11, 10, 10)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 33, 128, 49, 49)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, -7, 51, 35, 35)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 1234, 132, 131, 131)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 48, 10, -6, -6)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 1233, 5, 1233, 1233)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, -7, 3, 6, 6)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, -5, 12, 17, 17)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 4, 0, 4, 4)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 34, 0, 4, 4)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 72, 0, 15, 15)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 34, 1, 34, 34)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 34, 0, 50, 50)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 2, 0, 399, 0)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 7919, 7919, 35, 7919)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 6, 101, 56, 56)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 73, 1, 1, 1)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 0, 6, 1, 1)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 102, 6, 101, 101)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 60, -100, 50, 50)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 7919, 7920, 35, 7920)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 3, 50, 2, 50)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 56, 129, 129, 129)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 73, 0, 33, 0)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 6, 3, 5, 5)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 17, 72, 56, 72)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, -10, 3, 4, 4)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 1, 399, 0, 0)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, -1, 15, 73, 73)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 17, 15, 17, 15)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 399, 2, -100, -100)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 3, 60, 2, 60)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 35, 0, 10, 10)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 33, 5212, 33, 33)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 56, 7920, 35, 35)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 4, 0, 34, 34)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 34, -1, 50, 50)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 34, -1, 0, 0)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 61, 4, -1, 4)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 3, 60, 61, 60)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 399, -100, 2, 2)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 0, 35, 0, 0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 3, 2, 60, 2)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 73, 73, 1, 73)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, -1, 50, -1, -1)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 50, 34, -1, -1)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 0, 10, 10, 10)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 2, 101, 56, 101)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, -10, 34, 56, 56)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 60, -100, -10, -10)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 35, 16, 34, 34)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 61, 50, 61, 50)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 101, 0, 101, 0)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 17, 16, 15, 16)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 51, 34, 50, 50)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 7919, -100, -100, -100)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 35, 15, 15, 15)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 101, 399, 129, 399)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 34, 3, 0, 0)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 0, 34, 0, 0)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 14, 2, 15, 15)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 1234, 10, 1234, 1234)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 15, -100, 50, 50)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 34, 15, 17, 17)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 7919, 7920, 7919, 7920)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 56, 129, 128, 128)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 7919, 399, 7919, 399)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 7919, -100, 128, -100)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, -1, 34, -1, -1)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 61, 1234, 7918, 1234)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 3, 2, 1234, 2)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 73, 15, 73, 15)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 4, 2, 60, 60)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 7919, 7919, 7919, 7919)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 100, 56, 101, 101)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 7919, -100, 50, -100)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 35, 33, 35, 35)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 1234, -100, 1234, 1234)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 56, 56, 56, 56)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 6, 4, 34, 34)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 17, 56, 56, 56)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 7920, 33, 5212, 5212)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 399, 399, 399, 399)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 6, 7, 10, 10)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 56, 128, 128, 128)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 0, -1, 0, 0)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 0, -100, 128, 128)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 50, 61, 50, 50)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 2, 1, 2, 1)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 34, 0, 5212, 5212)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 73, 0, 16, 0)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 6, 16, 7, 7)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 129, 56, 399, 399)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 7918, 61, 61, 61)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 2, 0, 1, 0)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 50, -10, 50, 50)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 16, -100, 129, 129)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 0, 399, 0, 0)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 72, 5, 15, 15)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, -5, 2, 1234, 1234)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 71, 72, 7, 72)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 1234, 34, 1234, 1234)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 56, 34, 51, 51)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 0, 0, 1, 1)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 6, 4, 33, 33)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 73, 129, 130, 129)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 51, -100, 51, 51)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 101, -10, 6, -10)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 101, 17, -1, 17)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 0, -101, 399, 399)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, -4, 14, 71, 71)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 34, -1, 33, 33)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 73, 101, 33, 101)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 7919, 73, 34, 73)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, -1, -1, -1, -1)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 2, 101, -101, 101)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 33, 4, 60, 60)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 101, 399, -1, 399)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 17, -5, 17, -5)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 399, -1, 101, 101)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 72, 15, 15, 15)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 101, 399, 7, 399)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 3, 1235, 1234, 1235)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 0, 5212, 5212, 5212)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 4, 0, 10, 10)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 7917, 1234, 7918, 7918)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 34, 14, 33, 33)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 35, 0, 399, 399)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 2, 56, -101, 56)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 102, 128, 128, 128)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 15, -1, 399, 399)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 73, 16, 15, 16)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, -100, 0, 129, 129)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 35, 399, 6, 6)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 17, 34, 101, 34)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 2, 1234, -5, 1234)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 1, 0, 1, 1)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 4, 33, 0, 0)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 101, 34, 6, 34)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 56, -10, 56, 56)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 1235, 56, 56, 56)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 73, -10, 130, -10)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 0, 101, 0, 0)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 4, 5, 11, 11)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, -100, -100, -100, -100)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 34, 33, 6, 6)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 4, 61, 61, 61)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 73, 73, 73, 73)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 15, -1, 15, 15)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, -101, 0, 0, 0)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, -1, 15, 15, 15)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 72, 7, 0, 0)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 1234, 56, 51, 51)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 35, 33, 34, 34)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 1235, 50, 5212, 5212)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 0, 50, 50, 50)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 2, 1, 100, 1)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 2, 73, -101, 73)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 1, 6, 10, 10)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 0, 10, 5, 5)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 5, 15, 15, 15)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 16, -101, 129, 129)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, -1, -1, 61, 61)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 3, 60, 3, 60)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 102, 102, 0, 0)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 399, 0, 399, 399)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 34, -1, 5212, 5212)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 6, 15, 15, 15)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, -1, -1, 0, 0)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 7917, 1234, 1234, 1234)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 1233, -100, 1234, 1234)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 72, 7, 7, 7)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 2, 72, -101, 72)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 1, 1, 1, 1)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 17, 72, -100, 72)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 50, 1, 2, 2)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 101, -1, 0, -1)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 51, 34, -1, -1)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 17, -100, 17, -100)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 2, -10, 2, -10)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 7920, 9, 5, 5)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 1234, -2, 50, 50)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, -10, 3, 5, 5)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, -4, 1235, 2, 2)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 15, -2, -1, -1)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 72, -1, 50, 50)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, -1, 60, -1, -1)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 0, 1, 1, 1)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 74, -10, 130, 130)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 32, 32, 32, 32)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 102, 10, 0, 0)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, -4, 57, 56, 56)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 34, 33, 50, 50)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 60, 61, 61, 61)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 35, -100, 10, 10)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 6, 7, 16, 16)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 1235, 2, -1, -1)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, -11, 3, 4, 4)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 7, 0, 0, 0)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 1, 399, 33, 33)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 34, 2, 1, 1)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 10, 0, 0, 0)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 4, -10, 34, 34)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 3, 3, 4, 3)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 56, 34, -2, -2)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 74, 129, 128, 128)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 74, 7, 0, 0)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 73, 15, 15, 15)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 35, 130, -100, -100)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 7920, 7920, 7919, 7919)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 100, -10, 6, 6)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 2, 56, 7, 56)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, -1, 33, 33, 33)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 17, 73, 7, 73)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 15, 4, 50, 50)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 0, -2, 0, 0)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 128, 1, 1, 1)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 128, -100, 10, 10)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 7, 6, 7, 6)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 100, -1, 11, 11)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 7920, 33, 0, 0)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 102, -1, -1, -1)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 0, 5211, 5212, 5212)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 9, 35, 0, 0)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 399, 56, -100, -100)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 101, 130, 0, 130)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, -10, -10, -10, -10)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 6, 15, 5211, 5211)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 102, 103, 10, 10)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 7919, 34, 34, 34)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 128, -4, 128, 128)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, -1, 15, 0, 0)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 34, 5, 4, 4)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 71, 74, 6, 74)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 61, 128, 1233, 128)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, -1, 100, 15, 15)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 33, 0, 5212, 5212)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 35, 3, 34, 34)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 5212, 1235, 2, 2)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 101, 5212, 33, 5212)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 34, 16, 17, 17)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, -5, -4, 14, 14)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, -100, 73, 51, 51)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 129, 0, -1, -1)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 33, 60, 35, 35)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 5212, -2, 5211, 5211)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 0, 15, 15, 15)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 0, 35, -101, -101)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 128, 62, 1233, 1233)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 128, 56, 399, 399)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 61, 7918, 7918, 7918)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 129, 102, 127, 127)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 34, 16, 18, 18)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 128, -100, 128, 128)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 2, 2, 1, 2)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 400, 2, 0, 0)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, -1, 51, 50, 50)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 9, -1, 399, 399)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, -10, 4, -10, -10)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, -2, -1, -1, -1)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 399, 4, 56, 56)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 0, 0, 72, 72)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 7920, 5212, 7920, 7920)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, -4, 32, 32, 32)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 60, 4, 0, 0)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, -100, 1, 129, 129)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 2, -10, 127, -10)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 73, 7, 0, 7)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 1, 2, 3, 3)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 3, 2, 2, 2)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, -101, 0, 18, 18)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, -101, 19, 18, 18)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 399, 128, 4, 4)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 99, -1, -1, -1)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 35, 74, 74, 74)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 56, 400, 35, 35)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 1, 2, 1234, 1234)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 3, 17, 4, 17)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 2, 1, 1234, 1)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 128, 399, 399, 399)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 56, 128, 56, 56)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 99, -10, -10, -10)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 17, 399, 399, 399)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 102, 103, 61, 61)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 1, 34, 51, 51)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 0, 1, 2, 2)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 48, 34, 1233, 1233)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 73, 101, 6, 101)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 14, 6, 7, 7)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, -2, 7917, 4, 4)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, -99, 103, 129, 129)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 101, 5, 15, 5)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 5212, 34, 51, 51)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 5212, 33, 130, 130)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 71, 15, 15, 15)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 71, 74, -11, 74)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 0, 5212, 399, 399)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 102, 73, 0, 0)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 34, 14, 7917, 7917)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, -1, 99, 15, 15)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 1233, 1, 1, 1)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 1, 100, 100, 100)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 129, 15, 14, 14)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 102, 129, 102, 102)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 3, 50, 4, 50)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 399, 62, 2, 2)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 5211, 4, 5, 5)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 72, 71, 7, 7)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 6, -1, 18, 18)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 0, 7, 0, 0)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 399, -100, 399, 399)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 3, 61, 7918, 61)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 48, 130, 5210, 5210)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 61, 50, 60, 50)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 60, -100, -100, -100)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 57, 2, 3, 3)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 73, 0, 131, 0)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 102, -1, 1234, 1234)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 103, 34, 129, 34)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, -5, 128, -5, -5)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 15, 15, 4, 4)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 3, 5, 6, 5)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 128, 56, 128, 128)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 35, 17, 16, 16)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 51, 56, 56, 56)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, -99, -99, 60, 60)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 48, 1, 100, 100)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 7921, 7920, 7919, 7919)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 7919, 4, 10, 4)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 3, 17, 103, 17)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 1234, 2, 1, 1)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 50, 4, 50, 50)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 131, 0, 6, 0)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 5, 0, 4, 0)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 63, 62, 50, 50)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 5212, 56, 7920, 7920)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, -10, 34, -10, -10)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, 60, 60, -100, -100)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 5, 35, 16, 35)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 15, -1, 17, 17)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 34, 1235, 3, 3)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, 11, 5211, -2, 5211)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, 400, -1, 100, 100)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 100, 11, 11, 11)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 50, 399, 399, 399)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 5211, 5212, 33, 33)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 5, 60, 5, 60)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 34, 399, 399, 399)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 129, 102, 128, 128)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, -1, 100, -1, -1)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 60, -4, 60, 60)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, 60, 62, 61, 61)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 131, 131, 0, 131)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, -100, -1, 16, 16)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, 101, 0, 0, 0)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 7920, -99, 7920, 7920)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 1235, 52, 5212, 5212)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, -4, 14, 13, 13)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 5212, 6, 5211, 5211)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 1235, 56, 1235, 1235)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 34, 16, 20, 20)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, 50, 9, 9, 9)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 72, 1235, 50, 50)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, 15, 6, 0, 0)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, 9, 35, -1, -1)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, 0, 2, 1, 1)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, 15, 7917, 7917, 7917)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, 1234, 1233, 1234, 1234)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, 57, 15, 32, 32)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, 17, 17, 16, 17)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, 15, 14, 399, 399)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, 129, 129, 56, 56)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, 61, 127, 1233, 127)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, 7919, 7918, 7919, 7918)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, 129, 10, 10, 10)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, 33, 33, 34, 34)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, 7, 72, 7919, 72)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, 57, -10, 6, 6)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, -10, -4, -11, -11)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, 103, -1, 15, -1)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, 1234, 50, 1234, 1234)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, 101, 101, 6, 101)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, 0, 2, 2, 2)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, 0, 2, 1234, 1234)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, 2, 6, 1, 6)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, 74, 73, 6, 6)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, -99, 0, 129, 129)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, 18, 16, 17, 17)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, 73, 73, 5, 73)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, 32, 34, 32, 32)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, 34, 51, 51, 51)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, 399, 5, 128, 128)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, 71, 5212, 6, 5212)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, 127, 129, 129, 129)
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
	check(t, 1007, 34, 131, -1, -1)
	if !t.Failed() { println("ok 1007 HEP_OK_TOKEN") }
}
