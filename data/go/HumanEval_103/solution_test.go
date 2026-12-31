package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

// check tests one case. want is the expected binary string, or -1 when
// RoundedAvg must return "", false.
func check(t *testing.T, c int, n, m int, want any) {
	t.Helper()
	got, ok := RoundedAvg(n, m)
	if s, isString := want.(string); isString {
		if !ok || got != s {
			t.Fatalf("case %d: RoundedAvg(%d, %d) = %q, %t; want %q, true", c, n, m, got, ok, s)
		}
		return
	}
	if ok || got != "" {
		t.Fatalf("case %d: RoundedAvg(%d, %d) = %q, %t; want \"\", false", c, n, m, got, ok)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 1, 5, "0b11")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 7, 13, "0b1010")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 964, 977, "0b1111001010")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 996, 997, "0b1111100100")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 560, 851, "0b1011000010")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 185, 546, "0b101101110")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 362, 496, "0b110101101")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 350, 902, "0b1001110010")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 197, 233, "0b11010111")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 7, 5, -1)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 5, 1, -1)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 5, 5, "0b101")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 1, 1, "0b1")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 3, 9, "0b110")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 25, 35, "0b11110")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 10, 30, "0b10100")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 100, 200, "0b10010110")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 15, 15, "0b1111")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 10, 10, "0b1010")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 50, 100, "0b1001011")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 15, 100, "0b111010")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 200, 30, -1)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 51, 100, "0b1001100")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 51, 50, -1)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 30, 200, "0b1110011")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 3, 101, "0b110100")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 35, 35, "0b100011")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 4, 3, -1)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 50, 50, "0b110010")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 4, 9, "0b110")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 9, 50, "0b11110")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 6, 5, -1)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 3, 6, "0b100")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 9, 9, "0b1001")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 6, 6, "0b110")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 30, 201, "0b1110100")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 25, 25, "0b11001")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 15, 16, "0b10000")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 9, 6, -1)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 200, 6, -1)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 3, 16, "0b1010")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 9, 3, -1)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 1, 200, "0b1100100")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 201, 200, -1)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 16, 30, "0b10111")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 6, 7, "0b110")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 201, 25, -1)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 14, 15, "0b1110")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 2, 9, "0b110")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 10, 6, -1)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 10, 4, -1)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 7, 30, "0b10010")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 16, 5, -1)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 9, 10, "0b1010")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 2, 2, "0b10")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 101, 16, -1)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 6, 4, -1)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 16, 16, "0b10000")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 49, 49, "0b110001")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 101, 200, "0b10010110")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 29, 30, "0b11110")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 7, 3, -1)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 15, 14, -1)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 201, 31, -1)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 4, 2, -1)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 201, 201, "0b11001001")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 2, 7, "0b100")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 2, 10, "0b110")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 4, 1, -1)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 15, 25, "0b10100")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 30, 16, -1)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 8, 31, "0b10100")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 5, 3, -1)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 4, 4, "0b100")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 31, 30, -1)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 3, 1, -1)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 14, 32, "0b10111")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 7, 10, "0b1000")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 10, 5, -1)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 202, 25, -1)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 202, 15, -1)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 999999, 1000000, "0b11110100001001000000")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 10000, 12000, "0b10101011111000")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 54321, 98765, "0b10010101011111111")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 123456, 789012, "0b1101111011000101010")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 1, 100000, "0b1100001101010000")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 100, 1000, "0b1000100110")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 3000, 5000, "0b111110100000")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 99998, 100003, "0b11000011010100000")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 10000, 20000, "0b11101010011000")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 3000, 20000, "0b10110011101100")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 100, 12001, "0b1011110100010")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 3000, 1000000, "0b1111010011011111100")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 3000, 3000, "0b101110111000")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 1000, 100, -1)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 100000, 1, -1)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 100003, 100003, "0b11000011010100011")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 3000, 1000001, "0b1111010011011111100")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 5000, 100003, "0b1100110100010110")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 100003, 1, -1)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 3000, 999999, "0b1111010011011111100")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 101, 1, -1)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 123456, 20001, -1)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 1000000, 100, -1)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 1000, 10, -1)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 1000001, 20000, -1)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 20001, 100003, "0b1110101001100010")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 54322, 54321, -1)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 3000, 3001, "0b101110111000")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 2999, 3001, "0b101110111000")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 20000, 20000, "0b100111000100000")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 19999, 20000, "0b100111000100000")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 1000, 1000, "0b1111101000")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 1000000, 1000000, "0b11110100001001000000")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 999999, 3000, -1)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 3001, 3001, "0b101110111001")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 999999, 999999, "0b11110100001000111111")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 3001, 1000000, "0b1111010011011111100")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 1, 12000, "0b1011101110000")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 789012, 100002, -1)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 75, 100003, "0b1100001101110111")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 75, 12000, "0b1011110010110")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 1, 3001, "0b10111011101")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 99, 100000, "0b1100001110000010")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 999999, 1000, -1)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 10000, 98765, "0b1101010001101110")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 100, 100, "0b1100100")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 999999, 1000001, "0b11110100001001000000")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 100003, 20000, -1)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 100, 99, -1)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 1000, 1000001, "0b1111010001100010100")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 100002, 3000, -1)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 99, 1, -1)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 54321, 100, -1)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 100000, 2, -1)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 99, 20000, "0b10011101000010")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 54321, 101, -1)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 99998, 100000, "0b11000011010011111")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 100001, 1, -1)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 100002, 100003, "0b11000011010100010")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 100001, 20000, -1)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 19999, 100001, "0b1110101001100000")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 75, 75, "0b1001011")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 1000000, 999999, -1)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 5000, 5000, "0b1001110001000")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 2, 54322, "0b110101000011010")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 99, 99, "0b1100011")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 1000000, 54322, -1)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 19998, 100001, "0b1110101001100000")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 54321, 54321, "0b1101010000110001")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 10, 1, -1)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 20001, 99997, "0b1110101001011111")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 101, 99997, "0b1100001110000001")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 99997, 100, -1)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 999998, 999999, "0b11110100001000111110")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 54321, 54322, "0b1101010000110010")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 54321, 12000, -1)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 999998, 12000, -1)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 10, 9, -1)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 100001, 789012, "0b1101100100001011010")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 123456, 98765, -1)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 20000, 99, -1)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 999997, 123456, -1)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 75, 99997, "0b1100001101110100")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 100005, 789012, "0b1101100100001011100")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 99999, 99, -1)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 101, 100000, "0b1100001110000010")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 101, 1000, "0b1000100110")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 54322, 789012, "0b1100110111100100011")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 101, 100001, "0b1100001110000011")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 10, 11, "0b1010")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 999999, 12000, -1)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 3001, 99999, "0b1100100100101100")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 5000, 3000, -1)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 99997, 99997, "0b11000011010011101")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 789012, 789012, "0b11000000101000010100")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 1000000, 54321, -1)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 54321, 99, -1)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 1000000, 1000001, "0b11110100001001000000")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 3000, 75, -1)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 99999, 99998, -1)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 19997, 19998, "0b100111000011110")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 2999, 2999, "0b101110110111")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 100, 98, -1)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 99998, 100, -1)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 98765, 98765, "0b11000000111001101")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 123456, 99, -1)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 100, 99997, "0b1100001110000000")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 1000000, 75, -1)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 10000, 2999, -1)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 11999, 12000, "0b10111011100000")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 100001, 100000, -1)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 5000, 100004, "0b1100110100010110")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 3000, 12001, "0b1110101001100")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 999998, 999998, "0b11110100001000111110")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 54320, 54321, "0b1101010000110000")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 12000, 1000000, "0b1111011100010010000")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 3001, 123456, "0b1111011011111100")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 99999, 20000, -1)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 100001, 789013, "0b1101100100001011011")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 20000, 19998, -1)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 20001, 12001, -1)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 54323, 54321, -1)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 98, 12000, "0b1011110100001")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 12000, 12000, "0b10111011100000")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 999999, 100, -1)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 54320, 12000, -1)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 10000, 75, -1)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 3000, 99997, "0b1100100100101010")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 100, 19997, "0b10011101000000")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 1000000, 2999, -1)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 2, 100000, "0b1100001101010001")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 999997, 3001, -1)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 3001, 3000, -1)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 100005, 100003, -1)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 100001, 100001, "0b11000011010100001")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 100000, 100000, "0b11000011010100000")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 20001, 20001, "0b100111000100001")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 19999, 1, -1)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 2, 123456, "0b1111000100100001")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 2, 1000, "0b111110101")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 10, 999998, "0b1111010000100100100")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 99998, 99, -1)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 3001, 2999, -1)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 12001, 12000, -1)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 98, 99, "0b1100010")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 3000, 2999, -1)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 100, 999998, "0b1111010000101010001")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 101, 101, "0b1100101")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 99999, 100, -1)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 100, 54320, "0b110101001001010")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 12000, 11998, -1)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 54321, 999998, "0b10000000101100111000")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 9999, 9999, "0b10011100001111")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 99997, 999999, "0b10000110010001101110")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 98, 100002, "0b1100001110000010")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 54321, 1000000, "0b10000000101100111000")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 75, 11999, "0b1011110010101")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 98, 98, "0b1100010")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 10001, 10001, "0b10011100010001")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 12001, 12001, "0b10111011100001")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 789013, 789013, "0b11000000101000010101")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 19998, 1000001, "0b1111100100000110000")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 54320, 3001, -1)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 100, 99998, "0b1100001110000001")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 73, 92, "0b1010010")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 100001, 100004, "0b11000011010100010")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 54320, 54320, "0b1101010000110000")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 100004, 100003, -1)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 1, 5000, "0b100111000100")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 100000, 100001, "0b11000011010100000")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 54322, 99, -1)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 20001, 54322, "0b1001000100101010")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 100004, 99997, -1)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 3000, 3002, "0b101110111001")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 789013, 100004, -1)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 789013, 1000000, "0b11011010011000101010")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 1000000, 1, -1)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 98765, 4999, -1)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 3001, 1, -1)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 99, 20001, "0b10011101000010")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 2999, 3000, "0b101110111000")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 54321, 54323, "0b1101010000110010")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 99997, 54323, -1)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 54320, 3002, -1)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 99999, 20001, -1)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 20001, 11998, -1)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 999999, 92, -1)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 19998, 20000, "0b100111000011111")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 100002, 19998, -1)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 1000, 3000, "0b11111010000")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 10001, 100001, "0b1101011011011001")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 3000, 789012, "0b1100000101011100110")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 1000000, 999998, -1)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 2, 1, -1)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 100001, 10, -1)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 3002, 3001, -1)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 99998, 99998, "0b11000011010011110")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 10, 1000000, "0b1111010000100100101")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 100002, 10, -1)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 3001, 100003, "0b1100100100101110")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 3001, 20000, "0b10110011101100")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 20000, 10000, -1)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 1, 2, "0b10")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 1, 19998, "0b10011100010000")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 1, 20001, "0b10011100010001")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 1000000, 789013, -1)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 1000001, 1000001, "0b11110100001001000001")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 100, 101, "0b1100100")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 2, 99, "0b110010")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 20000, 100002, "0b1110101001100001")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 9999, 3000, -1)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 2, 92, "0b101111")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 100002, 100002, "0b11000011010100010")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 4999, 20001, "0b11000011010100")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 54322, 54322, "0b1101010000110010")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 12000, 19998, "0b11111001111111")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 1, 10, "0b110")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 9, 75, "0b101010")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 789011, 789011, "0b11000000101000010011")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 2999, 54321, "0b110111111110100")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 54322, 100, -1)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 3001, 999999, "0b1111010011011111100")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 12000, 999999, "0b1111011100010010000")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 123456, 1000000, "0b10001001001001000000")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 3002, 75, -1)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 3000, 2998, -1)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 1000001, 73, -1)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 100001, 5000, -1)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 5000, 92, -1)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 100003, 5000, -1)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 100004, 100004, "0b11000011010100100")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 20001, 123456, "0b10001100000110000")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 99999, 100000, "0b11000011010100000")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 1, 100, "0b110010")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 20001, 20000, -1)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 20000, 3001, -1)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 1000000, 100004, -1)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 12001, 11998, -1)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 20001, 98765, "0b1110011111110111")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 99, 100, "0b1100100")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 19997, 100000, "0b1110101001011110")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 2999, 54322, "0b110111111110100")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 99997, 10001, -1)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 75, 20000, "0b10011100110110")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 3000, 99999, "0b1100100100101100")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 101, 100, -1)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 100, 19998, "0b10011101000001")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 20002, 99997, "0b1110101001100000")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 2998, 3001, "0b101110111000")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 5001, 99998, "0b1100110100010100")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 99998, 19999, -1)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 10, 99997, "0b1100001101010100")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 98766, 98765, -1)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 100001, 100003, "0b11000011010100010")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 3000, 12000, "0b1110101001100")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 20000, 12000, -1)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 100001, 999999, "0b10000110010001110000")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 2, 54323, "0b110101000011010")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 1000000, 10, -1)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 5001, 102, -1)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 1000000, 3000, -1)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 54320, 5000, -1)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 19998, 99, -1)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 2998, 2998, "0b101110110110")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 98765, 75, -1)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 999997, 100004, -1)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 789011, 99997, -1)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 100000, 20001, -1)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 789014, 11998, -1)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 789014, 789014, "0b11000000101000010110")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 4999, 3000, -1)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 101, 54322, "0b110101001001100")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 98, 100003, "0b1100001110000010")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 11999, 11998, -1)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 102, 5001, "0b100111111000")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 4998, 4999, "0b1001110000110")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 100001, 1000, -1)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 10, 100, "0b110111")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 12000, 999997, "0b1111011100010001110")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 100002, 3002, -1)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 100002, 99999, -1)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 75, 9999, "0b1001110101101")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 3000, 98, -1)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 11999, 11999, "0b10111011011111")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 3000, 98765, "0b1100011011000010")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 1000001, 2998, -1)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 999997, 999998, "0b11110100001000111110")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 12001, 999999, "0b1111011100010010000")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 19997, 19996, -1)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 2, 999, "0b111110100")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 19997, 19997, "0b100111000011101")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 98, 11998, "0b1011110100000")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 99998, 98765, -1)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 1000000, 101, -1)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 100005, 20001, -1)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 74, 101, "0b1011000")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 4998, 1, -1)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 99, 19999, "0b10011101000001")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 123456, 75, -1)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 10, 789013, "0b1100000010100010000")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 3001, 3002, "0b101110111010")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 102, 102, "0b1100110")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 100000, 1000001, "0b10000110010001110000")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 100000, 20002, -1)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 1, 3000, "0b10111011100")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 98765, 19999, -1)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 19996, 20000, "0b100111000011110")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 19997, 100004, "0b1110101001100000")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 54322, 12000, -1)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 11999, 1000000, "0b1111011100010010000")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 18, 98765, "0b1100000011110000")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 5000, 100, -1)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 101, 99999, "0b1100001110000010")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 5001, 100, -1)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 19999, 1000000, "0b1111100100000110000")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 999, 4999, "0b101110110111")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 98765, 9999, -1)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 5000, 19997, "0b11000011010010")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 2999, 99, -1)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 54321, 20002, -1)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 1000001, 92, -1)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 100001, 54321, -1)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 1, 1000000, "0b1111010000100100000")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 99997, 100000, "0b11000011010011110")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 100002, 99998, -1)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 100001, 54320, -1)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 54323, 3001, -1)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 19999, 999997, "0b1111100100000101110")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 92, 1000000, "0b1111010000101001110")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 12001, 75, -1)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 789013, 3000, -1)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 102, 1000, "0b1000100111")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 123455, 99, -1)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 2999, 2998, -1)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 100001, 3001, -1)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 999, 10, -1)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 101, 11998, "0b1011110100010")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 100002, 74, -1)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 2998, 100002, "0b1100100100101100")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 999997, 999997, "0b11110100001000111101")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 54322, 3000, -1)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 98, 10001, "0b1001110111010")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 789013, 789012, -1)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 102, 19998, "0b10011101000010")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 98765, 99997, "0b11000010000110101")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 5000, 100001, "0b1100110100010100")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 4999, 5000, "0b1001110001000")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 1, 1000001, "0b1111010000100100001")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 789012, 12001, -1)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 5001, 19999, "0b11000011010100")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 99997, 99998, "0b11000011010011110")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 1000001, 1000000, -1)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 98, 10, -1)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 999998, 999997, -1)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 999, 7, -1)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 100005, 100, -1)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 19999, 19999, "0b100111000011111")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 999, 999, "0b1111100111")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 789013, 789014, "0b11000000101000010110")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 123456, 123456, "0b11110001001000000")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 10, 99998, "0b1100001101010100")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 103, 100002, "0b1100001110000100")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 1000000, 9999, -1)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 12002, 12001, -1)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 17, 98765, "0b1100000011101111")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 73, 999999, "0b1111010000101000100")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 19997, 75, -1)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 75, 999999, "0b1111010000101000101")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 100001, 54323, -1)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 10, 20002, "0b10011100010110")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 99997, 99999, "0b11000011010011110")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 789012, 54323, -1)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 999998, 1000, -1)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 11998, 11998, "0b10111011011110")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 100004, 75, -1)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 789012, 20001, -1)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 99999, 99999, "0b11000011010011111")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 102, 101, -1)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 5002, 5001, -1)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 3001, 100002, "0b1100100100101110")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 11, 10000, "0b1001110001110")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 1002, 1001, -1)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 99996, 99998, "0b11000011010011101")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 789013, 98766, -1)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 100006, 12001, -1)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 54319, 3001, -1)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 54320, 999999, "0b10000000101100111000")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 102, 999, "0b1000100110")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 100000, 999, -1)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 3000, 54322, "0b110111111110101")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 998, 998, "0b1111100110")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 100005, 100006, "0b11000011010100110")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 98766, 98766, "0b11000000111001110")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 74, 11998, "0b1011110010100")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 999998, 12001, -1)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 11, 9, -1)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 54320, 99997, "0b10010110101100110")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 999999, 999998, -1)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 123455, 100, -1)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 98765, 98766, "0b11000000111001110")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 101, 10, -1)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 10, 98765, "0b1100000011101100")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 102, 54320, "0b110101001001011")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 123455, 3000, -1)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 54320, 999, -1)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 20002, 998, -1)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 5002, 12000, "0b10000100110101")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 789012, 98766, -1)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 999, 3000, "0b11111010000")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 100000, 99999, -1)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 1000000, 73, -1)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 10001, 998, -1)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 20001, 19998, -1)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 5001, 10000, "0b1110101001100")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 1, 73, "0b100101")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 1003, 1000, -1)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 100006, 100003, -1)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 7, 2999, "0b10111011111")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 12001, 20001, "0b11111010000001")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 3002, 123456, "0b1111011011111101")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 19996, 19996, "0b100111000011100")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 19997, 1000001, "0b1111100100000101111")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 98, 10000, "0b1001110111001")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 100003, 54320, -1)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 2, 100003, "0b1100001101010010")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 103, 10, -1)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 789012, 98, -1)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 2998, 20001, "0b10110011101100")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 99, 2999, "0b11000001101")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 98765, 3001, -1)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 1001, 10, -1)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 998, 997, -1)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 93, 5001, "0b100111110011")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 20001, 4999, -1)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 54322, 2998, -1)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 66, 66, "0b1000010")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 99998, 99999, "0b11000011010011110")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 1000, 20000, "0b10100100000100")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 3000, 100000, "0b1100100100101100")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 99998, 99997, -1)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 100000, 54321, -1)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 1000001, 100002, -1)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 54323, 54320, -1)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 100, 92, -1)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 9999, 5001, -1)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 5000, 998, -1)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 123455, 12001, -1)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 54323, 54323, "0b1101010000110011")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 11, 100, "0b111000")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 999, 1000, "0b1111101000")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 999, 1001, "0b1111101000")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 99998, 54320, -1)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 54320, 3000, -1)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 123455, 123456, "0b11110001001000000")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 5000, 2, -1)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 1, 99998, "0b1100001101010000")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 123456, 123455, -1)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 10000, 10000, "0b10011100010000")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 100, 789012, "0b1100000010100111100")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 98766, 1, -1)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 10002, 10000, -1)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 98765, 10000, -1)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 99998, 9999, -1)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 789012, 10000, -1)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 123455, 123457, "0b11110001001000000")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 10000, 20001, "0b11101010011000")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 100, 1, -1)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 789012, 789011, -1)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 10001, 20000, "0b11101010011000")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 789011, 100000, -1)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 10003, 10003, "0b10011100010011")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 1, 98765, "0b1100000011100111")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 123455, 100003, -1)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 123455, 123455, "0b11110001000111111")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 123456, 789011, "0b1101111011000101010")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 789011, 1000000, "0b11011010011000101010")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 123456, 1000, -1)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 20000, 9999, -1)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 99999, 54321, -1)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 98765, 98764, -1)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 99999, 789012, "0b1101100100001011010")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 12000, 789012, "0b1100001110001111010")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 98764, 98765, "0b11000000111001100")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 123454, 123455, "0b11110001000111110")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 123456, 54321, -1)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 98765, 100003, "0b11000010000111000")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 123457, 98766, -1)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 98764, 10000, -1)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 98762, 98763, "0b11000000111001010")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 1000, 100003, "0b1100010101000110")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 100, 98766, "0b1100000100011001")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 10002, 789011, "0b1100001100010010010")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 98763, 123455, "0b11011001000000101")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 123458, 98767, -1)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 98764, 123456, "0b11011001000000110")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 10002, 20000, "0b11101010011001")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 123458, 1, -1)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 98763, 98763, "0b11000000111001011")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 98764, 98764, "0b11000000111001100")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 3000, 99, -1)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 10001, 2, -1)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 100000, 789011, "0b1101100100001011010")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 11999, 789011, "0b1100001110001111001")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 1000, 123456, "0b1111001100010100")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 99999, 98765, -1)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 123457, 123457, "0b11110001001000001")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 789011, 999999, "0b11011010011000101001")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 98766, 5000, -1)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 98764, 9999, -1)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 99999, 789011, "0b1101100100001011001")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 1000, 98767, "0b1100001011011100")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 98764, 20000, -1)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 4999, 1, -1)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 2, 123455, "0b1111000100100000")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 123456, 99998, -1)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 20000, 54320, "0b1001000100101000")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 10001, 9999, -1)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 789011, 12000, -1)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 100, 20002, "0b10011101000011")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 12001, 789012, "0b1100001110001111010")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 1001, 1001, "0b1111101001")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 20001, 19999, -1)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 20001, 100000, "0b1110101001100000")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 21, 6, -1)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 98767, 98767, "0b11000000111001111")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 99999, 789013, "0b1101100100001011010")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 10002, 10002, "0b10011100010010")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 12001, 100003, "0b1101101011000010")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 5001, 5001, "0b1001110001001")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 10001, 10000, -1)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 20002, 100000, "0b1110101001100001")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 99999, 1000, -1)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 98765, 10002, -1)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 123456, 999999, "0b10001001001001000000")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 4999, 20002, "0b11000011010100")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 1001, 100, -1)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 1001, 1002, "0b1111101010")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 12000, 789011, "0b1100001110001111010")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 5001, 5000, -1)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 101, 54321, "0b110101001001011")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 98764, 10002, -1)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 98765, 1000, -1)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 10002, 54321, "0b111110110100010")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 10000, 54321, "0b111110110100000")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 123456, 20000, -1)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 20001, 98764, "0b1110011111110110")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 789013, 54320, -1)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 19999, 5001, -1)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 12000, 68, -1)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 98766, 5, -1)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 1002, 1003, "0b1111101010")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 99999, 123457, "0b11011010001110000")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 10003, 123456, "0b10000010010101010")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 10002, 98766, "0b1101010001110000")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 98764, 1001, -1)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 5001, 99, -1)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 98763, 98762, -1)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 9999, 10000, "0b10011100010000")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 1000, 10002, "0b1010101111101")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 123454, 98765, -1)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 10000, 100003, "0b1101011011011010")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 98764, 100, -1)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 12000, 1001, -1)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 1002, 98763, "0b1100001011011010")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 10001, 10002, "0b10011100010010")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 12001, 68, -1)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 789013, 54319, -1)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 123458, 99, -1)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 4998, 19999, "0b11000011010010")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 5, 54321, "0b110101000011011")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 98765, 789012, "0b1101100010111110000")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 98763, 99998, "0b11000010000110100")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 98764, 99998, "0b11000010000110101")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 99998, 1002, -1)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 1001, 123456, "0b1111001100010100")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 999999, 54321, -1)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 789013, 789011, -1)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 6, 2, -1)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 123455, 54321, -1)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 54320, 1000, -1)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 10003, 54321, "0b111110110100010")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 20000, 3000, -1)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 98762, 3000, -1)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 54319, 3000, -1)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 10000, 123455, "0b10000010010101000")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 1002, 1002, "0b1111101010")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 999, 9999, "0b1010101111011")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 98767, 98763, -1)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 5, 98763, "0b1100000011101000")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 99, 98, -1)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 5002, 98764, "0b1100101010101011")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 10000, 10002, "0b10011100010001")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 98764, 10001, -1)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 20002, 20002, "0b100111000100010")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 10003, 5001, -1)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 123454, 98764, -1)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 10003, 10002, -1)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 98766, 99, -1)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 10002, 1000, -1)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 10000, 54320, "0b111110110100000")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 1002, 1, -1)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 98762, 98762, "0b11000000111001010")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 10002, 5000, -1)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 123454, 123454, "0b11110001000111110")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 98766, 54320, -1)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 5000, 99, -1)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 54320, 98765, "0b10010101011111110")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 10003, 5002, -1)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 98766, 10000, -1)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 19999, 100003, "0b1110101001100001")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 789010, 789010, "0b11000000101000010010")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 98765, 5000, -1)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 20002, 10002, -1)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 1, 1002, "0b111110110")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 101, 20002, "0b10011101000100")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 1, 98763, "0b1100000011100110")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 100, 19999, "0b10011101000010")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 789013, 54318, -1)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 98763, 99, -1)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 98762, 10001, -1)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 5002, 99, -1)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 54321, 5000, -1)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 68, 98762, "0b1100000100000111")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 100, 789010, "0b1100000010100111011")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 98762, 123455, "0b11011001000000100")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 100, 98765, "0b1100000100011000")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 1003, 1003, "0b1111101011")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 54318, 54318, "0b1101010000101110")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 5001, 100000, "0b1100110100010100")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 123458, 123458, "0b11110001001000010")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 789014, 100000, -1)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 5003, 5002, -1)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 789012, 9999, -1)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 68, 98769, "0b1100000100001010")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 68, 67, -1)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 9999, 789012, "0b1100001100010010010")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 5001, 12000, "0b10000100110100")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 10001, 54321, "0b111110110100001")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 20001, 3000, -1)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 123457, 123456, -1)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 999, 99999, "0b1100010101000011")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 10000, 11999, "0b10101011111000")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 67, 67, "0b1000011")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 1, 6, "0b100")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 98762, 9999, -1)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 1, 5001, "0b100111000101")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 12000, 54320, "0b1000000110001000")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 10001, 789011, "0b1100001100010010010")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 2, 5, "0b100")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 54322, 98764, "0b10010101011111111")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 5001, 99999, "0b1100110100010100")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 5001, 123456, "0b1111101011100100")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 1000000, 67, -1)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 5002, 100000, "0b1100110100010101")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 1002, 11999, "0b1100101100100")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 12000, 98767, "0b1101100001011000")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 123455, 123454, -1)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 21, 99, "0b111100")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 98761, 100003, "0b11000010000110110")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 1000, 67, -1)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 99998, 101, -1)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 54322, 2, -1)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 1000, 999, -1)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 2, 5003, "0b100111000110")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 20001, 10002, -1)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 123457, 5, -1)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 5, 1003, "0b111111000")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 21, 7, -1)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 100003, 54321, -1)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 9999, 98762, "0b1101010001101100")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 789012, 1, -1)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 54321, 1000001, "0b10000000101100111001")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 98769, 98769, "0b11000000111010001")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 98, 1, -1)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 99999, 5, -1)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 1000001, 1000002, "0b11110100001001000010")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 5003, 100000, "0b1100110100010110")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 54318, 10002, -1)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 100, 789009, "0b1100000010100111010")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 123455, 5000, -1)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 10001, 10004, "0b10011100010010")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 20001, 98769, "0b1110011111111001")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 123456, 101, -1)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 10004, 99998, "0b1101011011011001")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 9999, 98763, "0b1101010001101101")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 20002, 1, -1)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 9999, 54320, "0b111110110100000")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 9999, 10003, "0b10011100010001")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 12002, 68, -1)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 123454, 100003, -1)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 10003, 100001, "0b1101011011011010")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 100, 1001, "0b1000100110")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 54318, 54321, "0b1101010000110000")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 100, 20000, "0b10011101000010")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 20002, 20001, -1)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 123454, 11999, -1)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 123456, 3000, -1)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 100003, 3000, -1)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 1003, 1004, "0b1111101100")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 100004, 99998, -1)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 1000, 1002, "0b1111101001")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 1, 20002, "0b10011100010010")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 1000, 99996, "0b1100010101000010")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 100003, 100002, -1)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 68, 101, "0b1010100")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 1002, 2, -1)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 9998, 10003, "0b10011100010000")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 789009, 98767, -1)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 9998, 6, -1)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 68, 789009, "0b1100000010100101010")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 10001, 11999, "0b10101011111000")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 12000, 12001, "0b10111011100000")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 1000002, 1000002, "0b11110100001001000010")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 1000001, 789013, -1)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 123458, 123456, -1)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 54321, 20001, -1)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 54322, 99998, "0b10010110101101000")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 998, 20002, "0b10100100000100")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 789011, 54319, -1)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 2, 4, "0b11")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 22, 20002, "0b10011100011100")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 98762, 123457, "0b11011001000000110")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 123454, 12000, -1)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 98769, 10001, -1)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 999999, 4999, -1)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 54321, 20000, -1)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 123456, 123457, "0b11110001001000000")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 100004, 20001, -1)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 99996, 99999, "0b11000011010011110")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 20000, 10001, -1)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 100001, 10004, -1)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 789013, 20000, -1)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 54323, 98764, "0b10010101100000000")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 123455, 123458, "0b11110001001000000")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 123457, 54321, -1)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 10001, 123456, "0b10000010010101000")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 98765, 12000, -1)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 54323, 5, -1)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 123458, 123455, -1)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 100002, 9999, -1)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 99996, 100001, "0b11000011010011110")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 98, 999999, "0b1111010000101010000")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 789011, 101, -1)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 100000, 100004, "0b11000011010100010")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 10001, 98, -1)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 54319, 54319, "0b1101010000101111")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 54321, 99999, "0b10010110101101000")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 100003, 10002, -1)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 10003, 67, -1)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 998, 11999, "0b1100101100010")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 102, 9998, "0b1001110111010")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 1, 54320, "0b110101000011000")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 98766, 98761, -1)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 100005, 1004, -1)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 54321, 123455, "0b10101101100111000")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 98763, 10001, -1)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 10004, 10004, "0b10011100010100")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 98766, 10004, -1)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 123457, 101, -1)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 789013, 20001, -1)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 1003, 54320, "0b110110000001110")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 1003, 3001, "0b11111010010")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 4999, 789010, "0b1100000111011001100")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 1, 100003, "0b1100001101010010")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 98767, 98766, -1)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 9998, 999, -1)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 789010, 1000, -1)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 100003, 2999, -1)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 2, 54320, "0b110101000011001")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 3000, 20001, "0b10110011101100")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 10001, 99999, "0b1101011011011000")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 10002, 66, -1)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 101, 20000, "0b10011101000010")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 98765, 1003, -1)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 98766, 789013, "0b1101100010111110010")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 4999, 4999, "0b1001110000111")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 123457, 100001, -1)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 54319, 101, -1)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 54323, 98763, "0b10010101011111111")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 21, 5, -1)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 123454, 54321, -1)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 54322, 99997, "0b10010110101101000")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 789011, 1001, -1)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 99999, 20002, -1)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 5003, 5001, -1)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 789015, 123455, -1)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 10003, 2, -1)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 5002, 5002, "0b1001110001010")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 789012, 11999, -1)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 99996, 22, -1)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 98763, 98764, "0b11000000111001100")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 54319, 789009, "0b1100110111100100000")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 1002, 1000, -1)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 7, 999, "0b111110111")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 101, 123456, "0b1111000101010010")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 11999, 1002, -1)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 12000, 9998, -1)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 100, 4, -1)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 20002, 98762, "0b1110011111110110")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 1004, 98764, "0b1100001011011100")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 1000002, 10003, -1)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 54317, 54316, -1)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 100004, 4998, -1)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 21, 98765, "0b1100000011110001")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 9997, 10003, "0b10011100010000")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 1000, 98761, "0b1100001011011000")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 5000, 5001, "0b1001110001000")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 67, 1000000, "0b1111010000101000010")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 24, 98764, "0b1100000011110010")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 99996, 1000000, "0b10000110010001101110")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 54322, 123457, "0b10101101100111010")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 999999, 789012, -1)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 3000, 100003, "0b1100100100101110")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 9999, 9998, -1)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 98763, 5001, -1)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 54319, 100001, "0b10010110101101000")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 789013, 5001, -1)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 1, 99996, "0b1100001101001110")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 54320, 4998, -1)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 99999, 102, -1)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 5002, 1000, -1)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 7, 7, "0b111")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 102, 12000, "0b1011110100011")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 98, 1000000, "0b1111010000101010001")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 99998, 10003, -1)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 99998, 54319, -1)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 100004, 1004, -1)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 100001, 12000, -1)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 1, 98766, "0b1100000011101000")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 20002, 5, -1)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 123455, 100004, -1)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 98770, 10001, -1)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 99, 1000, "0b1000100110")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 123457, 20002, -1)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 999, 20002, "0b10100100000100")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 19999, 20001, "0b100111000100000")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 99998, 123457, "0b11011010001110000")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 98, 98764, "0b1100000100010111")
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 98765, 4998, -1)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 123457, 98770, -1)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 1000, 54318, "0b110110000001011")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 22, 101, "0b111110")
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 123458, 10003, -1)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 54320, 1000000, "0b10000000101100111000")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 100003, 100004, "0b11000011010100100")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 10003, 54315, "0b111110110011111")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 100, 54319, "0b110101001001010")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 67, 999999, "0b1111010000101000001")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 67, 999998, "0b1111010000101000000")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 98765, 10004, -1)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 99999, 5001, -1)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 12002, 12002, "0b10111011100010")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 99995, 1003, -1)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 54320, 20001, -1)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 10004, 5001, -1)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 98, 123457, "0b1111000101010010")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 7, 6, -1)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 54317, 2, -1)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 123456, 9997, -1)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 9998, 789010, "0b1100001100010010000")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 99999, 1000001, "0b10000110010001110000")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 99998, 20001, -1)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 789009, 123458, -1)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 97, 97, "0b1100001")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 1000002, 98766, -1)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 4997, 19999, "0b11000011010010")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 11998, 12000, "0b10111011011111")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 1000, 123457, "0b1111001100010100")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 19999, 789012, "0b1100010110000011010")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}
