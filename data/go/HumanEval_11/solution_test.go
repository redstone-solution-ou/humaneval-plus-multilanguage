package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, a, b string, expected string) {
	t.Helper()
	result := StringXor(a, b)
	if result != expected {
		t.Fatalf("case %d: StringXor(%q, %q) = %q, expected %q", c, a, b, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "111000", "101010", "010010")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "1", "1", "0")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "0101", "0000", "0101")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "000", "000", "000")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "1111", "1111", "0000")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "10101", "01010", "11111")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "01010101", "11001100", "10011001")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "101010", "010101", "111111")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "010", "001", "011")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "01100", "10011", "11111")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "00000001", "11111110", "11111111")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "111", "000", "111")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "1", "0", "1")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "01100000", "01100000", "00000000")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "01010101", "01010101", "00000000")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "01010", "01010", "00000")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "0101100000100000", "0110000010101010", "0011100010001010")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "01100", "01100", "00000")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "001", "111", "110")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "11111110", "00000001", "11111111")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "101010", "101010", "000000")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "00", "00", "00")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "11", "00", "11")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "101001100", "110011000", "011010100")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "01100000", "00000001", "01100001")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "010101", "010101", "000000")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "001", "010", "011")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "10100110100110", "10100110100110", "00000000000000")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "110101011111110", "110101011111110", "000000000000000")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "101010101111", "101010101111", "000000000000")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "110011000001110", "110011000001110", "000000000000000")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "10011", "10011", "00000")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "0101100000100000", "0101100000100000", "0000000000000000")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "1111110011000", "1111110011000", "0000000000000")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "11010101001111110", "11010101001111110", "00000000000000000")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "110011000", "110011000", "000000000")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "11001100", "11001100", "00000000")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "111111", "111111", "000000")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "11111110", "11111110", "00000000")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "001", "001", "000")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "0", "0", "0")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "111", "111", "000")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "11111110101011111110110", "11111110101011111110110", "00000000000000000000000")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "1010101101111", "1010101101111", "0000000000000")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "1100110000", "1100110000", "0000000000")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "0101011111110011000", "0101011111110011000", "0000000000000000000")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "11010100100110101010100", "11010100100110101010100", "00000000000000000000000")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "11111111100110001", "11111111100110001", "00000000000000000")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "0010", "0000", "0010")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "110101001001101010101000", "110101001001101010101000", "000000000000000000000000")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "010", "010", "000")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "1011010100100110101010100010", "1011010100100110101010100010", "0000000000000000000000000000")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "0011000", "0011000", "0000000")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "10101", "10101", "00000")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "110101", "100101", "010000")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "01100", "10101", "11001")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "1101001001", "1101001001", "0000000000")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "00000001", "00000001", "00000000")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "011000000", "011000000", "000000000")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "0001", "0001", "0000")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "01100", "10010", "11110")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "001", "000", "001")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "01111110000", "01111110000", "00000000000")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "00000011", "00000001", "00000010")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "10100110100110101010", "10100110100110101010", "00000000000000000000")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "11111100110000", "11111100110000", "00000000000000")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "1010101", "1010101", "0000000")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "0100000001100", "0100000001100", "0000000000000")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "00010", "00000", "00010")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "11001100", "01010101", "10011001")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "1010101001111", "1010101001111", "0000000000000")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "11001", "01100", "10101")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "0001100", "0001100", "0000000")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "0000", "0000", "0000")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "110101001001110101011010100100110101010100101000", "110101001001110101011010100100110101010100101000", "000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "11001", "00010", "11011")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "000010", "000010", "000000")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "101001100", "011000000", "110001100")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "0000", "1111", "1111")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "10100110100110", "11011110000010", "01111000100100")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "00000", "00000", "00000")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "011010", "101101", "110111")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "010101", "001010", "011111")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "00010", "11001", "11011")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "011000", "011100", "000100")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "0011111100110000010", "0011111100110000010", "0000000000000000000")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "011100", "011100", "000000")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "0110000011010100100110101010100", "0110000011010100100110101010100", "0000000000000000000000000000000")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "01", "01", "00")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "", "", "")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "111111101010100001100111", "111111101010100001100111", "000000000000000000000000")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "00010", "00010", "00000")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "010100101", "010100101", "000000000")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "101001111001100000110", "101001111001100000110", "000000000000000000000")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "011", "011", "000")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "110101001001110101011010100100111010100101010100101000", "110101001001110101011010100100111010100101010100101000", "000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "11", "11", "00")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "10001", "10001", "00000")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "10101001011", "10101001011", "00000000000")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "11010101111111011101100000101010101", "11010101111111011101100000101010101", "00000000000000000000000000000000000")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "101010", "011011", "110001")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "110100110100110101010", "101001110100110101010", "011101000000000000000")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "10101010", "01010101", "11111111")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "10001000", "11111111", "01110111")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "000000", "000111", "000111")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "0110011", "0101010", "0011001")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "11011011", "10101010", "01110001")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "1000011", "0000000", "1000011")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "101010101010", "010101010101", "111111111111")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "10101010101010101010101010", "01010101010101010101010101", "11111111111111111111111111")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "111000111111000111111000", "000111000000111000000111", "111111111111111111111111")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "010101010101", "010101010101", "000000000000")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "0000000", "0000000", "0000000")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "01010101010101010101010101", "01010101010101010101010101", "00000000000000000000000000")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "0101010", "0110011", "0011001")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "101010101010", "101010101010", "000000000000")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "110110011", "110110011", "000000000")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "0000000", "1000011", "1000011")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "1000011", "1000011", "0000000")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "111000111111000111111000", "111000111111000111111000", "000000000000000000000000")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "0101010", "0101010", "0000000")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "0101010", "1111111", "1010101")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "11011011", "11011011", "00000000")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "01110001111110001111110001010101010101010101010101", "01110001111110001111110001010101010101010101010101", "00000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "101000011100", "101000011100", "000000000000")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "11111111", "11111111", "00000000")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "000000111000000111", "000000111000000111", "000000000000000000")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "1111111", "1111111", "0000000")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "101010101010", "101000011100", "000010110110")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "0101010", "0000000", "0101010")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "111101100111", "111101100111", "000000000000")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "10101010", "10101010", "00000000")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "100011000", "100011000", "000000000")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "0110011", "0110011", "0000000")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "10000011", "10000011", "00000000")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "111111100011111100011111100001100111", "111111100011111100011111100001100111", "000000000000000000000000000000000000")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "00000000", "10001000", "10001000")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "111101100111", "010101010101", "101000110010")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "10001000", "10001000", "00000000")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "000111", "000111", "000000")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "1010000011100", "1010000011100", "0000000000000")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "000111000000111000000111", "000111000000111000000111", "000000000000000000000000")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "1111111", "0101010", "1010101")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "1100010001", "1100010001", "0000000000")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "010101010101", "111101100111", "101000110010")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "1101011", "1111111", "0010100")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "01010101", "10101010", "11111111")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "00000000", "00000000", "00000000")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "11111110001111110001111101010101100001100111", "11111110001111110001111101010101100001100111", "00000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "1000011", "0101010", "1101001")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "1101011", "0101010", "1000001")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "10100000111000000000", "10100000111000000000", "00000000000000000000")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "0110011", "0000000", "0110011")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "11000011", "11000011", "00000000")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "010101010101", "101010101010", "111111111111")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "0101010100101", "0101010100101", "0000000000000")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "101110111111100011111100011111100001100111001111110001111110001000011100", "101110111111100011111100011111100001100111001111110001111110001000011100", "000000000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "1010000011", "1010000011", "0000000000")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "1111111", "1101011", "0010100")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "0101011010101", "0101011010101", "0000000000000")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "0101010", "1000011", "1101001")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "11011011", "10001000", "01010011")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "000000", "000000", "000000")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "00000000", "11111111", "11111111")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "0111000111111000111111000101010101010101010101111111111", "0111000111111000111111000101010101010101010101111111111", "0000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "1100001111111111", "1100001111111111", "0000000000000000")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "1101011", "1101011", "0000000")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "010010001", "010010101", "000000100")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "11011011", "11111111", "00100100")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "11100001111111111011", "11100001111111111011", "00000000000000000000")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "0011010101010", "0011010101010", "0000000000000")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "010101010101010101010101010101010", "010101010101010101010101010101010", "000000000000000000000000000000000")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "1100000000", "1100000000", "0000000000")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "1110001111110001111110000", "1110001111110001111110000", "0000000000000000000000000")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "111101100111010101010101", "111101100111010101010101", "000000000000000000000000")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "0110011", "1101011", "1011000")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "01010101", "11011011", "10001110")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "11111111", "00000000", "11111111")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "10000011", "10001000", "00001011")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "11010101010", "11010101010", "00000000000")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "101010110", "101010110", "000000000")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "11010001110000001110000001111", "11010001110000001110000001111", "00000000000000000000000000000")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "10000011", "10000001", "00000010")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "10101010", "11000011", "01101001")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "01010101", "00000000", "01010101")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "0101010101010101010110101010101010", "0101010101001010101010101010101010", "0000000000011111111100000000000000")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "11011011", "01011010", "10000001")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "01010101", "10000001", "11010100")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "10000001", "11000011", "01000010")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "11100011111100011111100001110", "11100011111100011111100001110", "00000000000000000000000000000")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "10000001", "10000001", "00000000")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "111111110001111110001111110000110011111101100111", "111111110001111110001111110000110011111101100111", "000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "01010101000101", "01010101000101", "00000000000000")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "1010101010010", "1001000011100", "0011101001110")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "010010101", "000000000", "010010101")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "110010000110011", "110010000110011", "000000000000000")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "1001000011100", "1001000011100", "0000000000000")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "000000000", "010010101", "010010101")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "10101010", "10000011", "00101001")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "1010101010010", "0011010101010", "1001111111000")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "1000101", "0101010", "1101111")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "110000111111111110100000011100", "110000111111111110100000011100", "000000000000000000000000000000")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "0011010101010", "1010101010010", "1001111111000")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "0101010101010101010100101", "0101010101010101010100101", "0000000000000000000000000")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "010010101", "010010101", "000000000")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "11010", "11010", "00000")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "101011010", "101011010", "000000000")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "11000011", "10000001", "01000010")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "000000000", "000000000", "000000000")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "01011", "01011", "00000")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "010111", "011011", "001100")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "11000001111101100111010101010101", "11000001111101100111010101010101", "00000000000000000000000000000000")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "10000011", "11011011", "01011000")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "0101010101001010101010101010101010", "0101010101010101010110101010101010", "0000000000011111111100000000000000")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "0101011010101", "1010101010010", "1111110000111")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "0101010101010101010110101010101010", "0101010101010101010110101010101010", "0000000000000000000000000000000000")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "011111111100011111100011111100001100111011", "011111111100011111100011111100001100111011", "000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "11000100001", "11000100001", "00000000000")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "11010001", "10000001", "01010000")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "0101010100101", "1010101010010", "1111111110111")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "0100010101", "0100010101", "0000000000")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "0101010100101", "1000100100110", "1101110000011")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "101010110", "101011010", "000001100")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "101100000000101010", "101100000000101010", "000000000000000000")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "01010010101010", "01010010101010", "00000000000000")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "11110110011011111111100011111100011111100001100111011", "11110110011011111111100011111100011111100001100111011", "00000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "0101010100101", "1010000011100", "1111010111001")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "11111110001111000", "11111110001111000", "00000000000000000")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "01010101", "10000011", "11010110")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "1101001000111111", "1101001000111111", "0000000000000000")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "101000011101010110100", "101000011101010110100", "000000000000000000000")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "01101001000111111110011", "01101001000111111110011", "00000000000000000000000")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "10001000", "11011011", "01010011")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "010111", "010111", "000000")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "1000011", "1101011", "0101000")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "01110001111110001111110001010101010101010101010101", "10011111111100011111100011111100001100111011101010", "11101110000010010000010010101001011001101110111111")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "0101010100101", "0000000110110", "0101010010011")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "0101010100101", "0011010101010", "0110000001111")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "11010101010", "11010100101", "00000001111")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "0000000110110", "0000000110110", "0000000000000")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "010010001", "010010001", "000000000")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "100010111110110011011111111100011111100011111100001100111011", "100010111110110011011111111100011111100011111100001100111011", "000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "101011010", "101010110", "000001100")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "10101010", "11011011", "01110001")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "01011010", "01011010", "00000000")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "1110001101111000111111000", "1110100111111000111111000", "0000101010000000000000000")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "01010101010101010101000101", "01010101010101010101000101", "00000000000000000000000000")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "000000011010101010110", "000000011010101010110", "000000000000000000000")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "11010001", "11111111", "00101110")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "11010100101", "11010100101", "00000000000")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "111111110001111110001111101010110110000110011111101100111", "111111110001111110001111101010110110000110011111101100111", "000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "1110100111111000111111000", "1110100111111000111111000", "0000000000000000000000000")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "01010000001110000001110010101101", "01010000001110000001110010101101", "00000000000000000000000000000000")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "1010101010010", "0000000110110", "1010101100100")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "101000001110000000", "101000001110000000", "000000000000000000")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "11001111111100011111100011111010101101100001100111111011001110100001", "11001111111100011111100011111010101101100001100111111011001110100001", "00000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "0101000000111000000100000111110010101101", "0101000000111000000111010000001010101101", "0000000000000000000011010111111000000000")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "010101010100110101011010101010101010", "010101010100110101011010101010101010", "000000000000000000000000000000000000")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "1110001111110001111110000", "0101010101010101010100101", "1011011010100100101010101")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "10011111110001111110001111110000110011111", "10011111110001111110001111110000110011111", "00000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "00011", "00011", "00000")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "0100101010101", "0100101010101", "0000000000000")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "0000000000", "0000000000", "0000000000")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "0100101010100110101011010101010101010", "0100101010100110101011010101010101010", "0000000000000000000000000000000000000")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111", "10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001111")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "11111111", "10101010", "01010101")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "001010101", "001010101", "000000000")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "0101010", "0000111", "0101101")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "10101010", "11111111", "01010101")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "0011", "0011", "0000")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "0000111", "0000111", "0000000")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "10101010101010101010101010", "10101010101010101010101010", "00000000000000000000000000")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "000000000000000", "000000000000000", "000000000000000")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "001010101", "100101010", "101111111")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "11011011", "01010101", "10001110")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "0010101000011100000000111001110000001111", "0010101000011100000000111001110000001111", "0000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "101001010101010101010101010", "101001010101010101010101010", "000000000000000000000000000")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "1011100011111100011111100000011", "1011100011111100011111100000011", "0000000000000000000000000000000")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "10001000", "10101010", "00100010")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "1000011", "0110011", "1110000")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "00101010000111000000000111001110000001111", "00101010000111000000001110011100000011111", "00000000000000000000001001010010000010000")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "10101010010101011010101010", "10101010101010101010101010", "00000000111111110000000000")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "0101010101101001010101010101", "0101010101101001010101010101", "0000000000000000000000000000")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "00101010000111000000001110011100000011111", "00101010000111000000001110011100000011111", "00000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "11111000111111000111111000111111", "11100011111100011111100011111111", "00011011000011011000011011000000")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "100000000101010", "100000000101010", "000000000000000")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "010101100010000", "010101100010000", "000000000000000")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "110111011", "111011011", "001100000")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "100010000", "110111011", "010101011")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "111111100000001", "111111100000001", "000000000000000")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "100101010", "100101010", "000000000")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "0010101001010101001010101101010101000111000000001110011100000011111", "0010101001010101001010101101010101000111000000001110011100000011111", "0000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "100101000111000000111000000111010", "100101000111000000111000000111010", "000000000000000000000000000000000")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "1010101000011101010", "1010101000011101010", "0000000000000000000")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "100000000101010", "111111100000001", "011111100101011")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "11111111", "10001000", "01110111")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "00110011", "00110011", "00000000")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "001101001010101010101", "001101001010101010101", "000000000000000000000")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "01010101011011001010101010101", "01010101011011001010101010101", "00000000000000000000000000000")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "001101000000000000000001010101010101", "001101000000000000000001010101010101", "000000000000000000000000000000000000")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "0100101010101101100101010101010110101", "0100101010101101100101010101010110101", "0000000000000000000000000000000000000")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "10101010", "10001000", "00100010")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "1111100011111100011111100011111", "1111100011111100011111100011111", "0000000000000000000000000000000")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "110111011", "001010101", "111101110")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "00101010000111000000000111001110000001111", "00101010000111000000000111001110000001111", "00000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "11011101", "10001000", "01010101")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "110111011", "110111011", "000000000")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "111110001111110001111111000111111", "111110001111110001111111000111111", "000000000000000000000000000000000")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "0000001010100001110000000011100111000000111100", "0000001010100001110000000011100111000000111100", "0000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "110101010", "110101010", "000000000")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "0110001110000001110000001110011", "0110001110000001110000001110011", "0000000000000000000000000000000")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "001010101010101010101010101", "001010101010101010101010101", "000000000000000000000000000")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "000000000000111000000111000000111000000", "000000000000111000000111000000111000000", "000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "10101010", "00110011", "10011001")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "0010110101", "0010110101", "0000000000")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "1001011010", "1001011010", "0000000000")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "011001101010100001110101101", "011001101010100001110101101", "000000000000000000000000000")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "1000011", "0000111", "1000100")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "1100111011", "1100111011", "0000000000")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "01100111", "01100111", "00000000")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "000000000000000", "111111100000001", "111111100000001")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "101001010101010101010101010101001010101010101010101010", "101001010101010101010101010101001010101010101010101010", "000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "000000000000010101000011100000000111001110000001111000000", "000000000000010101000011100000000111001110000001111000000", "000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "0000000000001110000001110000001110000000", "0000000000001110000001110000001110000000", "0000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "0001110000001110000001010101000011101010111", "0001110000001110000001010101000011101010111", "0000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "010101010101010101010100101", "010101010110101010101010101", "000000000011111111111110000")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "10101010010101011010101010", "10101010010101011010101010", "00000000000000000000000000")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "100000000101010101010101101010101010101010", "100000000101010101010101101010101010101010", "000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "111111100000001", "000000000000000", "111111100000001")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "01101010101101001010101010101", "01101010101101001010101010101", "00000000000000000000000000000")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "10111111100000001", "10111111100000001", "00000000000000000")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "1101111111000000010101010", "1101111111000000010101010", "0000000000000000000000000")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "001010101", "110111011", "111101110")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "00001101", "00001101", "00000000")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "00001101", "11111111", "11110010")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "101010010", "010101001", "111111011")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "11011011000000000000000", "11011011000000000000000", "00000000000000000000000")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "1001101010", "1001010010", "0000111000")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "110110110000000000000000", "110110110000000000000000", "000000000000000000000000")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "00101010010101011011111110000000101010101001010101101010101000111000000001110011100000011111", "00101010010101011011111110000000101010101001010101101010101000111000000001110011100000011111", "00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "00110011", "10101010", "10011001")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "010101010101010101010100101", "010101010101010101010100101", "000000000000000000000000000")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "01100111", "11011011", "10111100")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "10101010", "01100111", "11001101")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "00011000000001010101010101011010101010101010101", "00011000000001010101010101011010101010101010101", "00000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "00001101", "10101010", "10100111")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "000000000000110011010000000000000000010101010101010", "000000000000110011010000000000000000010101010101010", "000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "1000000010", "1001101010", "0001101000")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "10110011", "10110011", "00000000")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "100110101010101010101010101010101010", "100110101010101010101010101010101010", "000000000000000000000000000000000000")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "101010010", "101010010", "000000000")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "10011010101010101010101010101010101001", "10011010101010101010101010101010101001", "00000000000000000000000000000000000000")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "10010101011010101010", "10010101011010101010", "00000000000000000000")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "0011000000000000011100000001110001000111000000011", "0011000000000000011100000001110001000111000000011", "0000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "10000011", "10010011", "00010000")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "00000000000011100000001101110000001110000000", "00000000000011100000001101110000001110000000", "00000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "100010000", "100010000", "000000000")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "000111", "000000", "000111")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "11011101", "11011101", "00000000")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "100000000000001100110100001000000000000010101010101010110011", "100000000000001100110100001000000000000010101010101010110011", "000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "10010011", "10010011", "00000000")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "0000000000000", "0000000000000", "0000000000000")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "100110010100100011", "100110010100100011", "000000000000000000")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "10100101010101010101010101010101", "10100101010101010101010101010101", "00000000000000000000000000000000")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "001010100000000000001", "001010100000000000001", "000000000000000000000")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "1101101000100001", "1101101000100001", "0000000000000000")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "0001110000001110000000111", "0001110000001110000000111", "0000000000000000000000000")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "10111000111111000110000001010100001110000000011100111000000111100111100000011", "10111000111111000110000001010100001110000000011100111000000111100111100000011", "00000000000000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "10101111000111111000111111000111111110101010", "01000000001010101010101011010101010101010101", "11101111001101010010010100010010101011111111")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "1010", "1010", "0000")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "010101001", "100001101", "110100100")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "100000011", "100000011", "000000000")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "00011100000011100000010101010001011101010111", "00011100000011100000010101010001011101010111", "00000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "10101111000111111000111111000111111110101010", "10101111000111111000111111000111111110101010", "00000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "0001010100001110000000011100111000000111110110011", "0001010100001110000000011100111000000111110110011", "0000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "100001101", "110101010", "010100111")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "111011101", "111011101", "000000000")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "11011100000111100111011", "11011100000111100111011", "00000000000000000000000")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "10010011", "11011011", "01001000")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "001101101010010001010101010101", "001101101010010001010101010101", "000000000000000000000000000000")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "10101010", "10000000", "00101010")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "010101100010000", "101010110000000", "111111010010000")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "0101010010101010101010100101", "0101010010101010101010100101", "0000000000000000000000000000")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "11011011", "10110011", "01101000")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "100010000", "101010010", "001000010")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "11011100000111100111110111011011", "10001000011011100000111100111011", "01010100011100000111001011100000")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "101010010", "110111011", "011101001")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "00010101000011100000000111001110000001111101100110011", "00010101000011100000000111001110000001111101100110011", "00000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "00000000000000", "00000000000000", "00000000000000")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "0110011", "1000011", "1110000")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "010101010110101010101010101", "010101010110101010101010101", "000000000000000000000000000")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "1010111011100000111100111011001111111110101010", "1010111011100000111100111011001111111110101010", "0000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "1111100011111100011111110001111111", "1111100011111100011111110001111111", "0000000000000000000000000000000000")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "11111000111111000111111000111111", "11111000111111000111111000111111", "00000000000000000000000000000000")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "100001101", "100001101", "000000000")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "00101010010101010010101011010010101000111000000001110011100000011111", "00101010010101010010101011010101010001110000000011100111000000011111", "00000000000000000000000000000111111001001000000010010100100000000000")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "1001101010", "1001101010", "0000000000")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "0000000000000010101000011100000000111001110000001111000000", "0000000000000101010000111000000000111001110000001111000000", "0000000000000111111000100100000000000000000000000000000000")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "00101010000111000000001110011100000011101010110001000011", "00101010000111000000001110011100000011101010110001000011", "00000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "0110011010101000011101011010001110000001110000001010101000011101010111", "0110011010101000011101011010001110000001110000001010101000011101010111", "0000000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "0010110101", "1001101010", "1011011111")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "101010110000000", "101010110000000", "000000000000000")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "00000110111111100000001010101000", "00000110111111100000001010101000", "00000000000000000000000000000000")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "10001000011011100000111100111011", "10001000011011100000111100111011", "00000000000000000000000000000000")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "10110011", "10101010", "00011001")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "1000010000", "1000010000", "0000000000")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "00011100000011100000011111101101010", "00011100000011100000011111101101010", "00000000000000000000000000000000000")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
}
