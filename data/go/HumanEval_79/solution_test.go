package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func check(t *testing.T, c int, decimal string, expected string) {
	t.Helper()
	n, ok := new(big.Int).SetString(decimal, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer in the test: %q", c, decimal)
	}
	result := DecimalToBinary(n)
	if result != expected {
		t.Fatalf("case %d: DecimalToBinary(%s) = %q, expected %q", c, decimal, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "0", "db0db")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "32", "db100000db")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "103", "db1100111db")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "15", "db1111db")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "100001", "db11000011010100001db")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "255", "db11111111db")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "999999999", "db111011100110101100100111111111db")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "1000000000000", "db1110100011010100101001010001000000000000db")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "7", "db111db")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "1023", "db1111111111db")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "1", "db1db")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "2", "db10db")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "3", "db11db")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "4", "db100db")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "1000000000", "db111011100110101100101000000000db")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "6", "db110db")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "1000000001", "db111011100110101100101000000001db")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "1000000000002", "db1110100011010100101001010001000000000010db")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "5", "db101db")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "100002", "db11000011010100010db")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "100000", "db11000011010100000db")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "1022", "db1111111110db")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "8", "db1000db")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "1000000002", "db111011100110101100101000000010db")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "1024", "db10000000000db")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "100003", "db11000011010100011db")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "1000000000001", "db1110100011010100101001010001000000000001db")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "999999998", "db111011100110101100100111111110db")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "999999999999", "db1110100011010100101001010000111111111111db")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "256", "db100000000db")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "257", "db100000001db")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "1021", "db1111111101db")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "259", "db100000011db")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "1000000000003", "db1110100011010100101001010001000000000011db")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "1000000004", "db111011100110101100101000000100db")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "1000000000004", "db1110100011010100101001010001000000000100db")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "1000000000005", "db1110100011010100101001010001000000000101db")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "1000000005", "db111011100110101100101000000101db")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "9", "db1001db")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "1000000000006", "db1110100011010100101001010001000000000110db")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "260", "db100000100db")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "1000000000007", "db1110100011010100101001010001000000000111db")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "100004", "db11000011010100100db")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "999999999998", "db1110100011010100101001010000111111111110db")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "999999999997", "db1110100011010100101001010000111111111101db")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "258", "db100000010db")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "1000000000008", "db1110100011010100101001010001000000001000db")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "1000000006", "db111011100110101100101000000110db")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "45", "db101101db")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "100005", "db11000011010100101db")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "99999", "db11000011010011111db")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "1025", "db10000000001db")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "999999997", "db111011100110101100100111111101db")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "999999996", "db111011100110101100100111111100db")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "1000000003", "db111011100110101100101000000011db")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "44", "db101100db")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "43", "db101011db")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "1000000007", "db111011100110101100101000000111db")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "42", "db101010db")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "999999995", "db111011100110101100100111111011db")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "46", "db101110db")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "47", "db101111db")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "254", "db11111110db")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "10", "db1010db")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "999999994", "db111011100110101100100111111010db")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "28", "db11100db")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "1000000000009", "db1110100011010100101001010001000000001001db")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "100007", "db11000011010100111db")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "41", "db101001db")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "1020", "db1111111100db")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "27", "db11011db")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "1026", "db10000000010db")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "23", "db10111db")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "999999999996", "db1110100011010100101001010000111111111100db")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "253", "db11111101db")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "100006", "db11000011010100110db")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "38", "db100110db")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "100008", "db11000011010101000db")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "39", "db100111db")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "100009", "db11000011010101001db")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "1027", "db10000000011db")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "261", "db100000101db")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "26", "db11010db")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "1019", "db1111111011db")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "1000000008", "db111011100110101100101000001000db")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "11", "db1011db")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "251", "db11111011db")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "1018", "db1111111010db")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "48", "db110000db")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "22", "db10110db")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "99998", "db11000011010011110db")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "21", "db10101db")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "40", "db101000db")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "37", "db100101db")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "20", "db10100db")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "100011", "db11000011010101011db")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "262", "db100000110db")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "25", "db11001db")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "1028", "db10000000100db")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "24", "db11000db")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "999999993", "db111011100110101100100111111001db")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "274877906943", "db11111111111111111111111111111111111111db")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "9223372036854775807", "db111111111111111111111111111111111111111111111111111111111111111db")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "10000000000000000000000000000001", "db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000001db")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "8892743", "db100001111011000101000111db")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "1000", "db1111101000db")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "274877906942", "db11111111111111111111111111111111111110db")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "10000000000000000000000000000002", "db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000010db")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "8892742", "db100001111011000101000110db")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "8892740", "db100001111011000101000100db")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "8892744", "db100001111011000101001000db")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "10000000000000000000000000000003", "db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000011db")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "8892745", "db100001111011000101001001db")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "8892741", "db100001111011000101000101db")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "999", "db1111100111db")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "8892739", "db100001111011000101000011db")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "274877906941", "db11111111111111111111111111111111111101db")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "274877906940", "db11111111111111111111111111111111111100db")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "998", "db1111100110db")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "9223372036854775806", "db111111111111111111111111111111111111111111111111111111111111110db")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "10000000000000000000000000000000", "db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000000db")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "274877906939", "db11111111111111111111111111111111111011db")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "1001", "db1111101001db")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "1002", "db1111101010db")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "9223372036854775808", "db1000000000000000000000000000000000000000000000000000000000000000db")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "274877906938", "db11111111111111111111111111111111111010db")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "8892737", "db100001111011000101000001db")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "8892746", "db100001111011000101001010db")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "8892747", "db100001111011000101001011db")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "274877906944", "db100000000000000000000000000000000000000db")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "1003", "db1111101011db")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "9223372036854775805", "db111111111111111111111111111111111111111111111111111111111111101db")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "252", "db11111100db")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "8892748", "db100001111011000101001100db")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "997", "db1111100101db")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "274877906937", "db11111111111111111111111111111111111001db")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "8892736", "db100001111011000101000000db")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "274877906945", "db100000000000000000000000000000000000001db")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "9223372036854775809", "db1000000000000000000000000000000000000000000000000000000000000001db")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "274877906936", "db11111111111111111111111111111111111000db")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "274877906946", "db100000000000000000000000000000000000010db")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "8892735", "db100001111011000100111111db")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "8892738", "db100001111011000101000010db")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "1004", "db1111101100db")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "10000000000000000000000000000004", "db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000100db")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "996", "db1111100100db")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "10000000000000000000000000000005", "db1111110001101111011111000100000001000101100000010010001010010110010011010000000000000000000000000000101db")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "8892750", "db100001111011000101001110db")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "8892749", "db100001111011000101001101db")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "1006", "db1111101110db")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "8892751", "db100001111011000101001111db")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "99", "db1100011db")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "98", "db1100010db")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "9999999999999999999999999999999", "db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111111db")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "92", "db1011100db")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "1005", "db1111101101db")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "9999999999999999999999999999998", "db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111110db")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "8892752", "db100001111011000101010000db")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "1007", "db1111101111db")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "9223372036854775804", "db111111111111111111111111111111111111111111111111111111111111100db")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "995", "db1111100011db")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "16", "db10000db")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "263", "db100000111db")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "53", "db110101db")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "30", "db11110db")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "274877906947", "db100000000000000000000000000000000000011db")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "29", "db11101db")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "9223372036854775810", "db1000000000000000000000000000000000000000000000000000000000000010db")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "67", "db1000011db")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "66", "db1000010db")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "9223372036854775811", "db1000000000000000000000000000000000000000000000000000000000000011db")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "9999999999999999999999999999997", "db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111101db")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "63", "db111111db")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "9999999999999999999999999999996", "db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111100db")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "81", "db1010001db")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "82", "db1010010db")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "80", "db1010000db")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "68", "db1000100db")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "9223372036854775812", "db1000000000000000000000000000000000000000000000000000000000000100db")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "31", "db11111db")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "83", "db1010011db")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "79", "db1001111db")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "62", "db111110db")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "61", "db111101db")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "84", "db1010100db")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "65", "db1000001db")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "60", "db111100db")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "9223372036854775813", "db1000000000000000000000000000000000000000000000000000000000000101db")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "250", "db11111010db")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "249", "db11111001db")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "9999999999999999999999999999995", "db1111110001101111011111000100000001000101100000010010001010010110010011001111111111111111111111111111011db")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "85", "db1010101db")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "89", "db1011001db")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "9223372036854775814", "db1000000000000000000000000000000000000000000000000000000000000110db")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "49", "db110001db")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "78", "db1001110db")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "50", "db110010db")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "88", "db1011000db")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "33", "db100001db")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "90", "db1011010db")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}
