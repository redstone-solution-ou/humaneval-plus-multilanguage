package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, a, b int, expected int) {
	t.Helper()
	result := Multiply(a, b)
	if result != expected {
		t.Fatalf("case %d: Multiply(%d, %d) = %d, expected %d", c, a, b, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 148, 412, 16)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 19, 28, 72)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 2020, 1851, 0)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 14, -15, 20)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 76, 67, 42)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 17, 27, 49)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 0, 1, 0)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 0, 0, 0)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, -6, -9, 54)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, -87, 5, 35)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 39, 25, 45)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 1, 100, 0)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, -15, -12, 10)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, -5, 9, 45)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, -12, -16, 12)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 0, 8, 0)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 8, 0, 0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 123, 321, 3)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, -6, -5, 30)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, -9, 0, 0)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 8, 8, 64)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, -87, -87, 49)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 123, -12, 6)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 5, 25, 25)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 1, 0, 0)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 1, -16, 6)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 125, 124, 20)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, -6, -4, 24)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 123, 5, 15)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 8, -9, 72)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 124, 100, 0)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, -7, -9, 63)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, -7, -6, 42)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 8, -16, 48)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 8, -10, 0)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 0, -7, 0)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, -15, -6, 30)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, -86, -87, 42)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, -15, -7, 35)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 0, -9, 0)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 1, 1, 1)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 9, 25, 45)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 5, -5, 25)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, -12, -12, 4)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, -8, -9, 72)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, -5, 8, 40)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 125, 125, 25)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, -16, 5, 30)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, -11, -12, 2)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, -4, -4, 16)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, -12, -13, 6)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, -86, -86, 36)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 124, 99, 36)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, -4, -5, 20)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 5, 8, 40)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 123, 123, 9)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, -9, -9, 81)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 5, 100, 0)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, -5, -4, 20)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, -16, -16, 36)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 100, 99, 0)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, -15, -15, 25)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, -87, -86, 42)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 8, -4, 32)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 25, -9, 45)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, -15, 8, 40)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, -9, -10, 0)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 8, -8, 64)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 0, -6, 0)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 124, 124, 16)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, -8, -10, 0)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 1, 6, 6)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, -9, -5, 45)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, -6, -8, 48)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 9, 9, 81)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, -12, 0, 0)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 9, 5, 45)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, -5, -5, 25)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 100, 100, 0)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, -86, -12, 12)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 123, -8, 24)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 125, -6, 30)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 124, 98, 32)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 5, -86, 30)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, -13, -4, 12)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, -86, 5, 30)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 123, -3, 9)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, -15, -11, 5)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 5, 5, 25)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 25, 8, 40)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, -87, 321, 7)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, -86, 100, 0)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 9, -16, 54)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 5, 123, 15)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 9, -12, 18)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, -9, 99, 81)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 124, -7, 28)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 124, 8, 32)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 5, -15, 25)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, -17, -16, 42)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, -5, -3, 15)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, -17, -87, 49)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, -17, 1, 7)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 124, -8, 32)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, -8, -86, 48)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, -10, -10, 0)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, -17, 3, 21)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 1234567890, 9876543210, 0)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, -9876543210, 1234567890, 0)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 1092387465, 2938475610, 0)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 246813579, -975312468, 72)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, -99, -99, 81)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, -12345, 6789, 45)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 987654, -123457, 28)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, -987654, -123457, 28)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 1234567890, 1234567890, 0)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 1092387465, 2938475609, 45)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 6789, 6789, 81)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 1234567890, 9876543211, 0)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 2938475610, 6789, 0)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, -987654, -987654, 16)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 1092387465, 987654, 20)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, -16, -17, 42)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 6787, 6788, 56)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 987655, -123457, 35)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 2938475609, 3, 27)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, -16, -99, 54)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, -987655, -987654, 20)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 3, 2938475610, 0)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, -17, 2, 14)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, -9876543210, -987654, 0)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 2, -123457, 14)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 987654, 987654, 16)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, -99, -17, 63)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 2938475611, 6789, 9)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, -99, 987654, 36)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, -987655, -99, 45)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, -17, -17, 49)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, -975312468, 1234567892, 16)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 2938475610, -975312468, 0)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 2, -99, 18)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 6790, 6789, 0)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 2938475610, 2938475609, 0)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, -123457, -17, 49)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 3, 3, 9)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 3, -12345, 15)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 6786, -10, 0)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, -16, 6786, 36)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 3, 2938475609, 27)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 1234567891, 9876543210, 0)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 2938475610, -16, 0)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 2938475609, -10, 0)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, -12345, -12346, 30)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 987654, -12347, 28)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 6790, 6790, 0)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 2938475610, -12346, 0)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 246813579, 2938475610, 0)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 2938475610, 2938475610, 0)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, -10, 6789, 0)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 6787, 6787, 49)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 9876543210, -99, 0)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, -12345, 246813579, 45)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, -975312468, 6790, 0)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 1234567891, 9876543211, 1)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 6788, 6788, 64)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, -10, 6787, 0)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, -99, 3, 27)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 987653, 987653, 9)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 2938475610, 9876543210, 0)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 1234567892, -123457, 14)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 1234567890, 1234567891, 0)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 987653, -12345, 15)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 6788, 6787, 56)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 987654, -10, 0)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, -123457, -123457, 49)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, -123457, 2, 14)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 1092387466, 987654, 24)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, -12345, -12345, 25)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 6787, 1092387466, 42)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, -99, 6790, 0)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 2938475609, 9876543209, 81)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, -975312468, 9876543209, 72)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, -975312467, 246813579, 63)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, -975312468, 6789, 72)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, -9876543210, -9876543210, 0)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, -975312468, 6788, 64)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 9876543210, 9876543210, 0)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 246813579, -17, 63)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 1092387465, 1234567892, 10)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, -123458, -123457, 56)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 2, 3, 6)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, -123457, 1, 7)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 6787, -12346, 42)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 6788, 9876543210, 0)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, -975312468, -975312468, 64)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, -99, 1092387466, 54)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 9876543211, 2938475610, 0)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 2938475610, -10, 0)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, -99, 1234567890, 0)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 6788, 987655, 40)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 1234567891, -975312468, 8)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 9876543209, -17, 63)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 6788, 3, 24)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, -12347, -123457, 49)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, -987655, -123457, 35)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 987653, 9876543209, 27)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 987655, 6789, 45)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 6790, 2938475610, 0)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, -987655, 987655, 25)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 2938475610, 9876543211, 0)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 6788, 9876543209, 72)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 9876543209, 6787, 63)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, -975312468, 246813579, 72)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 1092387466, 1092387466, 36)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 3, 4, 12)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 2938475611, -11, 1)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 9876543211, 9876543210, 0)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 2938475609, 9876543210, 0)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 987654, 6789, 36)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 2938475611, 2938475611, 1)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 6788, -16, 48)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, -12346, -12346, 36)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 987653, 6789, 27)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 987654, -123458, 32)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 1234567889, -987654, 36)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, -11, -9876543210, 0)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, -99, 9876543211, 9)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 1234567891, -12347, 7)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 1234567892, -975312469, 18)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 9876543209, 9876543209, 81)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, -12346, 6789, 54)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 987653, 6790, 0)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, -987654, -17, 28)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 1234567891, 1234567891, 1)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, -987656, -123457, 42)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, -987655, 6785, 25)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, -975312467, -9876543211, 7)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 1234567889, 1234567889, 81)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, -987657, 246813579, 63)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, -975312469, 3, 27)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 1234567891, -16, 6)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 1092387465, -987654, 20)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, -987657, 1234567890, 0)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 6787, 2938475610, 0)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, -17, 6787, 49)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, -12345, 6788, 40)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 1234567891, -123458, 8)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 2938475609, 9876543211, 9)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 987654, 6788, 32)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 2938475609, 4, 36)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 6785, 6785, 25)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 9876543211, -17, 7)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, -123457, 1234567893, 21)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, -9876543211, 6789, 9)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 4, 3, 12)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, -11, 1092387466, 6)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, -12347, 6790, 0)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 9876543209, 1092387466, 54)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 6788, -123457, 56)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 1234567892, -975312470, 0)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, -123458, -123458, 64)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 1234567890, -987655, 0)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 1092387465, 4, 20)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 6785, 6788, 40)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 987653, -123457, 21)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, -12346, 9876543209, 54)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 1234567892, 9876543210, 0)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, -99, -987655, 45)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 6786, 9876543211, 6)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, -18, -17, 56)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, -975312470, -975312470, 0)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 1234567891, -99, 9)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, -123458, -123459, 72)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 6786, 6786, 36)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 1234567891, 1234567890, 0)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, -12347, -12346, 42)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, -12345, 9876543211, 5)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 1092387466, -16, 36)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, -9, -987654, 36)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, -987653, -987653, 9)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 2938475609, 6789, 81)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 246813579, 246813579, 81)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, -987655, 1234567892, 10)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 6788, 246813579, 72)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 2938475611, 6787, 7)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 6790, -12345, 0)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, -975312467, -9876543212, 14)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 2938475610, 2938475611, 0)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, -123459, -123459, 81)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, -975312469, -975312470, 0)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, -9876543211, -9876543211, 1)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 987655, -99, 45)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 9876543211, 9876543211, 1)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, -18, -19, 72)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 9876543210, 9876543209, 0)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 1234567892, 1234567892, 4)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, -18, -987654, 32)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 6786, 1092387466, 36)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, -987656, -987656, 36)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 1234567892, 1234567891, 2)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 6789, -975312468, 72)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, -9, -987655, 45)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 2938475611, 1234567890, 0)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, -987657, 2938475609, 63)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 1234567892, 2, 4)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, -123459, 2938475610, 0)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, -18, 2938475610, 0)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 6789, 6788, 72)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 1234567891, -12346, 6)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 1092387466, 5, 30)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 5, -975312469, 45)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, -12344, -12344, 16)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 6789, -12347, 63)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, -16, 6789, 54)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 9876543212, 9876543211, 2)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 1234567892, 1092387466, 12)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, -12344, -12345, 20)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 6785, 6787, 35)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, -9876543209, -9876543210, 0)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, -9876543211, -975312470, 0)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 9876543211, 9876543208, 8)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, -9876543210, -18, 0)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 1234567890, 1092387465, 0)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 2938475610, 6788, 0)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, -11, -987656, 6)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 6786, 6785, 30)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, -18, -18, 64)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 1092387466, -17, 42)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 6787, 2, 14)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 1234567893, -123458, 24)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 2938475612, -17, 14)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, -123459, -99, 81)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 246813579, -16, 54)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 2938475610, -9, 0)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, -12345, -123458, 40)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, -11, -11, 1)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 2938475611, 2938475609, 9)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 1, 6790, 0)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 1092387466, 6788, 48)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 6789, 9876543209, 81)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 6786, 6787, 42)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 3, -12344, 12)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 3, 6789, 27)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 5, 1234567890, 0)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, -9876543212, -9876543212, 4)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 9876543211, 3, 3)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 2938475609, -123457, 63)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 9876543212, 9876543210, 0)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, -12347, -17, 49)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, -9876543211, -9876543210, 0)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 1234567893, 6786, 18)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 6790, 987654, 0)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, -123457, -12344, 28)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 6790, -975312470, 0)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 246813579, 9876543209, 81)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, -975312468, 9876543210, 0)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 1234567891, -12345, 5)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, -52, 1234567889, 18)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 1092387465, 1234567891, 5)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, -12347, 1234567893, 21)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 2, 2, 4)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, -12346, 1092387465, 30)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 6791, 6790, 0)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 9876543209, -12346, 54)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 1234567890, -12346, 0)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, -16, -12346, 36)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, -987654, -99, 36)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 2938475612, 3, 6)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, -12344, 6787, 28)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, -123458, 6789, 72)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, -99, -12345, 45)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 9876543210, 2938475610, 0)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, -16, 9876543210, 0)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, -10, 3, 0)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, -987655, -10, 0)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, -12346, -9, 54)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 9876543210, -18, 0)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, -12346, -8, 48)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 2938475611, -10, 0)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, -12344, -123457, 28)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 9876543209, -99, 81)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, -99, 1234567891, 9)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 1234567889, -12344, 36)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 0, 246813579, 0)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, -975312470, 2938475611, 0)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 6789, 2, 18)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, -9, 6787, 63)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 6786, 75, 30)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 0, 987654, 0)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 6785, -975312468, 40)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, -99, -11, 9)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, -10, -12344, 0)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 2938475611, -18, 8)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, -9876543209, -9876543211, 9)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 2938475612, 9876543212, 4)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 987655, 987654, 20)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 6791, -975312468, 8)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 9876543213, 9876543211, 3)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 9876543213, -12347, 21)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 246813579, -975312470, 0)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, -9, 3, 27)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, -9, 246813579, 81)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, -987656, 2938475611, 6)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 9876543208, -17, 56)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 2, -10, 0)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 6787, -10, 0)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, -12346, 987654, 24)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 4, 5, 20)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 9876543208, 9876543208, 64)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 9876543211, -16, 6)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 6788, 6790, 0)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, -9, -9876543210, 0)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, -11, 9876543209, 9)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, -16, -18, 48)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 6789, -123457, 63)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, -975312467, -9, 63)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 9876543209, 1234567891, 9)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, -9876543211, 2, 2)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 1234567889, 1234567891, 9)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 9876543207, 9876543207, 49)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 2938475611, -12, 2)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, -987656, 3, 18)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, -975312469, 6788, 72)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 9876543207, 6788, 56)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, -12347, -11, 7)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 2938475608, 6790, 0)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 6787, 2938475612, 14)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 2938475612, 2938475611, 2)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 1234567893, 1092387466, 18)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, -10, 1, 0)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 987653, 2938475610, 0)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 2938475612, 1, 2)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 987653, -987655, 15)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 4, -12345, 20)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 987655, -100, 0)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 987653, -12347, 21)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 6788, 9876543213, 24)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 6788, -18, 64)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, -975312469, -9876543212, 18)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, -123458, 6786, 48)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, -987656, 1, 6)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 6788, 6789, 72)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 6785, 6786, 30)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, -987653, -9876543212, 6)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, -9876543211, -12345, 5)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, -19, 6790, 0)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, -975312470, -99, 0)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, -9876543209, -9876543209, 81)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 987655, -9876543212, 10)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 6787, -18, 56)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, -12347, -12347, 49)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, -16, 6788, 48)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, -987653, -99, 27)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, -16, 246813579, 54)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 6790, 9876543210, 0)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 6786, 6788, 48)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, -975312470, -975312469, 0)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 987655, -10, 0)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 1234567889, -12346, 54)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 9876543213, 1234567891, 3)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 1092387466, 4, 24)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 1092387464, 1092387464, 16)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 9876543210, -123457, 0)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, -12344, -10, 0)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 987653, -16, 18)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, -975312469, -975312468, 72)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, -975312469, 1092387464, 36)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 2938475611, 2938475613, 3)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 9876543208, 3, 24)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 3, 1234567890, 0)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, -8, -8, 64)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, -987655, 1234567891, 5)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, -10, -987656, 0)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 1234567891, -17, 7)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, -9, -8, 72)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 9876543212, -11, 2)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, -9876543211, 1234567890, 0)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 9876543209, 2938475611, 9)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 2938475613, 9876543209, 27)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 6788, -987656, 48)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 1234567889, 6787, 63)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, -987654, -123458, 32)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, -12348, -12347, 56)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, -987655, -987655, 25)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 987655, 4, 20)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, -12347, 9876543211, 7)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 9876543210, 3, 0)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 6785, -8, 40)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, -15, -987657, 35)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, -12348, -16, 48)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 987653, -8, 24)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, -12345, 1234567891, 5)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 246813578, -987657, 56)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 6788, 2938475610, 0)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 987655, 5, 25)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, -19, 2938475610, 0)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, -17, -12, 14)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 1234567889, 2938475610, 0)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 2938475612, 1092387466, 12)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 9876543208, 9876543207, 56)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 2938475612, 2938475612, 4)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, -12, 6789, 18)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, -975312469, 2, 18)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 6790, -9, 0)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, -123458, 2938475609, 72)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, -18, 3, 24)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 5, -9876543209, 45)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, -100, -9, 0)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, -987654, -975312468, 32)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, -975312469, 4, 36)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 1234567893, -12347, 21)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 1234567893, 6789, 27)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 2, 1, 2)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, -987656, -11, 6)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, -9876543211, 9876543210, 0)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 9876543213, 6788, 24)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, -99, 6785, 45)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, -16, -123457, 42)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 1234567890, -11, 0)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 1092387464, -100, 0)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 246813578, -10, 0)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, -10, -11, 0)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 9876543208, -975312469, 72)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 6788, 1234567891, 8)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, -17, 4, 28)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 1234567891, -975312469, 9)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 6789, -975312470, 0)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, -12348, 6788, 64)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 1092387465, -975312470, 0)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, -9876543212, -9876543211, 2)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 4, 9876543210, 0)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 3, 2, 6)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 4, 4, 16)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 0, 3, 0)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 6785, -987654, 20)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 1092387465, -17, 35)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, -987657, -987657, 49)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, -12344, -9876543212, 8)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 6789, -9876543211, 9)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 1092387465, 1092387465, 25)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, -9876543209, 2938475611, 9)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, -987656, -19, 54)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, -987656, -12345, 30)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 6784, -987654, 16)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 3, 6788, 24)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 9876543209, 4, 36)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, -987653, 2938475613, 9)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 6786, -975312468, 48)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 1234567890, 1234567892, 0)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, -9, 9876543212, 18)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 6789, 3, 27)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, -52, -99, 18)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 1092387466, 1092387465, 30)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 987655, 987655, 25)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 4, 6791, 4)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, -19, -19, 81)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 987655, 6, 30)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, -15, 3, 15)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, -12347, 2, 14)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, -123459, 5, 45)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 2938475611, 987654, 4)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, -975312469, -987653, 27)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, -975312471, 6787, 7)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, -12344, -12346, 24)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, -9876543209, 2938475610, 0)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 2938475611, 1092387466, 6)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, -12, -11, 2)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 9876543210, -987657, 0)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, -9876543211, -10, 0)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, -15, 2938475613, 15)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 1, -99, 9)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 1234567892, 4, 8)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, -17, -99, 63)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, -987653, -51, 3)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 1234567891, -11, 1)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, -975312467, -8, 56)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, -975312467, -12345, 35)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 5, -16, 30)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 6784, -987653, 12)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 9876543214, 6788, 32)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, -7, -8, 56)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, -12, 246813579, 18)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 2938475612, 6785, 10)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 5, 0, 0)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 0, 5, 0)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 5, 7, 35)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 56789, 126, 54)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 0, 15, 0)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 25, 0, 0)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, -1, 0, 0)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 0, -1, 0)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, -1, -1, 1)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, -12345, 2938475610, 0)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, -975312468, 1234567890, 0)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 1234567890, 1092387466, 0)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 246813579, 987654, 36)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, -975312468, 1234567889, 72)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, -9876543210, 1234567891, 0)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 6788, -99, 72)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 3, 1092387465, 15)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 2938475610, -12345, 0)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 987654, 2938475610, 0)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 246813579, -975312469, 81)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 246813579, 2938475611, 9)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 246813579, -123457, 63)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, -12345, 2938475611, 5)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 1234567890, -10, 0)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 2, 1234567891, 2)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, -975312468, 1092387466, 48)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 6788, 1234567890, 0)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 246813580, 246813579, 0)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 3, -10, 0)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, -975312469, 6789, 81)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 246813579, -10, 0)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, -11, -10, 0)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, -11, -9, 9)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, -975312469, -975312469, 81)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 2, 1092387465, 10)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 1092387465, 2, 10)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 6788, 1234567892, 16)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 6788, 1234567893, 24)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, -12345, -98, 40)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, -975312469, 1234567893, 27)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, -17, -9, 63)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, -11, -8, 8)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 246813580, -975312470, 0)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 1092387466, 1092387464, 24)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 6788, -975312471, 8)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, -12, -8, 16)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 1092387466, 2, 12)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 1092387466, -11, 6)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 1092387465, 1092387466, 30)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, -100, 1092387466, 0)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 246813579, 4, 36)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 6789, 2938475611, 9)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, -12344, -17, 28)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 2, 1092387464, 8)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 1092387466, -123457, 42)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, -975312468, 2938475611, 8)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 1234567889, 1234567890, 0)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, -8, 246813579, 72)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, -10, -12345, 0)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, -12, -975312468, 16)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, -10, -123457, 0)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, -98, 246813580, 0)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, -12345, 1092387466, 30)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, -10, -8, 0)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, -12, 246813580, 0)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 1234567889, 1092387464, 36)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, -12, 1092387465, 10)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 246813580, 1234567888, 0)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, -975312471, 9876543210, 0)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 2938475611, 6788, 8)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, -123457, 1234567888, 56)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, -975312470, -123457, 0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, -11, 9876543210, 0)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, -10, -975312470, 0)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, -975312469, 246813579, 81)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 6787, 1234567891, 7)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 1234567889, -10, 0)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 1234567890, 246813580, 0)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, -8, 4, 32)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, -975312471, 246813579, 9)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, -100, 1234567890, 0)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, -12346, 1092387466, 36)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 987654, 1234567893, 12)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, -8, 246813580, 0)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, -975312468, -975312469, 72)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 1234567889, 246813580, 0)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 1234567892, 1234567893, 6)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, -9876543209, 1234567891, 9)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 1234567891, -12344, 4)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, -10, 2, 0)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 1, 2, 2)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, -12345, -12344, 20)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 1234567892, -9, 18)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 1234567890, 1092387464, 0)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, -7, 4, 28)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, -98, -975312470, 0)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, -123457, 1234567891, 7)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, -975312471, 246813578, 8)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 246813579, 1234567891, 9)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, -17, -7, 49)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, -98, -7, 56)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 1234567888, 1234567888, 64)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 246813580, -123457, 0)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 2938475611, 3, 3)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, -17, 2938475611, 7)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 1, 1092387466, 6)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 987654, 2938475611, 4)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, -975312471, 1234567890, 0)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 1092387465, 1092387467, 35)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, -12345, 2938475609, 45)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, -975312469, -12346, 54)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 6789, -98, 72)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, -8, 1, 8)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 6788, -17, 56)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 1234567893, 2938475610, 0)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, -12, 1234567890, 0)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, -12, -975312469, 18)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, -9876543210, -123458, 0)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 1234567888, 1234567890, 0)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 1234567894, -8, 32)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 2938475609, 2938475609, 81)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 4, -10, 0)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 6789, 1234567889, 81)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, -6, 4, 24)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, -123458, -10, 0)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, -9876543210, 1234567888, 0)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, -975312469, -7, 63)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, -99, -123457, 63)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 6790, 6788, 0)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, -975312471, 1234567892, 2)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 246813578, 3, 24)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 246813579, -975312472, 18)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, -7, -12345, 35)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, -9, -975312471, 9)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 246813579, 6789, 81)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, -16, 3, 18)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, -975312470, 6787, 0)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, -123456, 1234567888, 48)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, -101, 1234567890, 0)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, -12, 1234567888, 16)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, -975312470, -975312471, 0)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 1234567892, -975312471, 2)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, -123457, 2938475609, 63)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 987654, -12346, 24)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 6789, -12344, 36)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 1234567894, 1234567894, 16)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 4, 2, 8)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 246813582, 246813582, 4)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 1092387467, 1092387466, 42)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, -98, -98, 64)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 1092387464, 6791, 4)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, -123456, 31, 6)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, -9876543209, -123458, 72)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, -97, -975312470, 0)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, -123456, -11, 6)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 6787, -97, 49)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, -10, -9, 0)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, -100, 1092387464, 0)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, -11, -12346, 6)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 1092387467, 2938475609, 63)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, -9876543211, -100, 0)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, -12, -123458, 16)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 1234567889, -8, 72)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, -12, -12346, 12)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 1092387464, -9876543211, 4)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, -123458, -975312470, 0)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, -9, -9876543209, 81)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 1234567893, 1234567891, 3)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 1234567891, -987654, 4)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, -975312469, -123458, 72)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 6787, -975312468, 56)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, -975312471, -975312471, 1)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 246813578, 1092387466, 48)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 6791, 6791, 1)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, -975312470, 246813582, 0)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 6788, 1234567889, 72)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 1234567894, 1234567895, 20)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, -123456, -123457, 42)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, -123457, -123458, 56)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, -123456, -12344, 24)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 246813580, 246813580, 0)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 1, -123457, 7)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, -8, -123457, 56)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 1092387466, 246813580, 0)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, -9876543211, 31, 1)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, -13, -13, 9)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, -7, -123457, 49)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, -7, 1092387466, 42)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 1234567895, 1234567890, 0)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, -987654, 2, 8)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 2938475610, 1234567891, 0)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, -12344, -975312469, 36)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 1234567889, -975312468, 72)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, -123456, -12346, 36)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 246813581, 246813580, 0)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 1092387465, 1092387463, 15)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, -9876543210, -123457, 0)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 246813578, -975312470, 0)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, -101, -101, 1)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 1234567892, 6791, 2)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, -12, -100, 0)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, -987654, -975312470, 0)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, -12344, 1234567893, 12)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 246813578, 246813579, 72)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, -975312471, -975312470, 0)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 9876543210, -12344, 0)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, -11, 6789, 9)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 246813579, 1234567888, 72)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, -975312472, -13, 6)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, -7, 1092387465, 35)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 1234567891, 1234567892, 2)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, -8, -12346, 48)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, -98, -12345, 40)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 2938475609, -12344, 36)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, -8, 1234567888, 64)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 1234567895, -975312470, 0)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, -975312468, -11, 8)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 4, 1092387462, 8)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, -99, -9, 81)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 1234567888, -10, 0)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 6791, 1234567895, 5)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, -9, -11, 9)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, -975312472, -9, 18)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, -975312469, -97, 63)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 1234567894, 1234567893, 12)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, -9876543211, 1234567892, 2)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, -97, -123457, 49)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, -97, 1092387465, 35)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, -6, -98, 48)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 1092387463, 1234567891, 3)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 246813578, -975312471, 8)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 9876543210, -12346, 0)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 246813579, -8, 72)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 246813583, 246813582, 6)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 6789, -12345, 45)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 4, -123457, 28)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 246813579, 987653, 27)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 246813578, -8, 64)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 1092387468, 1092387468, 64)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, -17, 1234567890, 0)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 6790, 1234567889, 0)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 6788, 2938475611, 8)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 3, -99, 27)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 246813579, -12, 18)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, -975312470, -123456, 0)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, -975312472, -12345, 10)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 1234567894, -975312470, 0)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 31, 246813578, 8)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, -7, -12344, 28)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 246813578, 246813578, 64)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 1, 1234567892, 2)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 6790, 6791, 0)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 6789, 246813582, 18)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, -7, -7, 49)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 987653, 1234567891, 3)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, -8, -12345, 40)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 31, 987654, 4)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, -975312468, -12346, 48)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 31, 2, 2)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 1234567895, 246813580, 0)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 1234567895, 1234567895, 25)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, -9876543210, -9876543211, 0)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, -975312471, 6790, 0)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 1092387465, -975312472, 10)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, -9, 1092387464, 36)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, -987655, 2, 10)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, -98, -123457, 56)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 6789, 6791, 9)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, -12344, 246813582, 8)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, -12346, 1092387464, 24)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, -101, -100, 0)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 987654, -8, 32)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 1092387467, 246813579, 63)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 1092387463, 1092387463, 9)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 1092387464, -975312471, 4)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 6792, 6791, 2)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, -98, -99, 72)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 2938475610, -12344, 0)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 6792, 2, 4)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 1234567890, 2938475610, 0)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 1, 1234567889, 9)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 1234567889, -975312469, 81)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 246813579, 5, 45)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 987654, 2938475612, 8)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 6791, 6789, 9)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 1234567893, -123457, 21)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, -12, 1092387467, 14)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 1092387463, 246813580, 0)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 246813580, -975312468, 0)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, -12, -99, 18)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, -10, 6790, 0)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 6788, 246813582, 16)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 6792, 1234567892, 4)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, -17, 1234567888, 56)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, -6, -12344, 24)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 32, 31, 2)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, -12345, 1092387464, 20)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 1092387464, 246813583, 12)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 32, 1234567895, 10)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 1092387468, 3, 24)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, -10, 5, 0)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 9876543210, -12345, 0)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, -7, 1092387463, 21)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 31, 1234567890, 0)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, -123456, 6791, 6)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 1234567891, 246813581, 1)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 9876543209, 9876543210, 0)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 1234567892, 1234567896, 12)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, -12344, 2938475609, 36)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, -101, -975312468, 8)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 6792, 246813581, 2)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 1234567888, -975312470, 0)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, -9876543211, 246813579, 9)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, -123457, -12345, 35)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, -101, -98, 8)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 1234567893, 6791, 3)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 1234567891, -9876543209, 9)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, -123456, 9876543210, 0)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, -123458, 1092387467, 56)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, -9, 1234567888, 72)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, -12346, 1234567895, 30)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, -123456, -123456, 36)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 3, 246813580, 0)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, -99, -98, 72)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, -975312472, -975312472, 4)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, -12, -9876543209, 18)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, -12346, -975312469, 54)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 5, -123457, 35)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 1092387463, 1234567889, 27)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, -975312468, -123458, 64)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 1234567888, -16, 48)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, -9876543210, 4, 0)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 2938475611, 1234567889, 9)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 3, 1092387464, 12)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, -975312469, 1234567895, 45)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 1234567891, 1092387465, 5)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, -12344, 6790, 0)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, -99, -12346, 54)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 9876543209, -7, 63)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, -10, 246813579, 0)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, -9, 6789, 81)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 2938475610, -123458, 0)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, -12344, -11, 4)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 1234567888, -11, 8)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 1, -13, 3)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 1234567893, 1234567892, 6)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, -11, -975312472, 2)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 1234567896, 987654, 24)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 987653, -101, 3)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, -11, -123457, 7)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 2938475611, -100, 0)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, -123458, -12, 16)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 2938475609, -975312469, 81)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, -123455, 1234567888, 40)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 9876543209, -12345, 45)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, -123456, 1234567893, 18)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, -9, 6, 54)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, -12, 246813578, 16)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 6787, 246813579, 63)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, -11, -12345, 5)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 6792, 2938475609, 18)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, -12, 1234567891, 2)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, -16, -123455, 30)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 1092387468, -97, 56)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, -14, -14, 16)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 9876543210, 246813582, 0)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 2938475609, 1092387464, 36)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, -97, 4, 28)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, -97, 6788, 56)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 246813582, -99, 18)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 2938475609, 2938475610, 0)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, -987654, 246813580, 0)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, -101, 6791, 1)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 1092387465, 1234567895, 25)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 1092387465, 1234567890, 0)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 1234567892, 6792, 4)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, -975312467, 1234567889, 63)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 1092387463, -9, 27)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 6792, 6792, 4)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, -9876543209, -8, 72)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 246813578, 246813580, 0)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, -975312471, 246813583, 3)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 4, 1092387467, 28)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, 6789, -9, 81)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, -12, 1092387466, 12)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 5, 1234567891, 5)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, -9, 1092387468, 72)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 246813578, 32, 16)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, -123457, -123456, 42)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 3, -16, 18)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 1092387463, 1092387464, 12)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, 9876543209, 1234567893, 27)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 246813581, -11, 1)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
}
