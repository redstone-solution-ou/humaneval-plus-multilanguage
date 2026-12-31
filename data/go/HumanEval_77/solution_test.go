package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

// check calls IsCube with the integer written in decimal in a.
func check(t *testing.T, c int, a string, expected bool) {
	t.Helper()
	n, ok := new(big.Int).SetString(a, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, a)
	}
	result := IsCube(n)
	if result != expected {
		t.Fatalf("case %d: IsCube(%s) = %v, expected %v", c, a, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "1", true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "2", false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "-1", true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "64", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "180", false)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "1000", true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "0", true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "1729", false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "1728", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "-8", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "27", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "125", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "729", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "512", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "-27", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "-64", true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "1000000", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "-1000000", true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "120", false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "57", false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "-63", false)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "510", false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "728", false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "999999", false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "-999999", false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "55", false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "123", false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "56", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "26", false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "-1000001", false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "730", false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "-7", false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "119", false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "-28", false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "126", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "-6", false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "-62", false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "58", false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "-5", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "727", false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "-26", false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "-39", false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "-1000002", false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "-46", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "999998", false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "726", false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "731", false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "54", false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "725", false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "-29", false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "59", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "-47", false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "31", false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "25", false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "509", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "124", false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "-40", false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "511", false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "99", false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "45", false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "-45", false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "-999997", false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "121", false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "-48", false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "4", false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "732", false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "-726", false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "1111", false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "1331", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "-13824", true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "1000000000", true)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "-1000000000", true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "987654321", false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "-987654321", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "-13825", false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "-987654320", false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "-987654319", false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "-13823", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "-727", false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "-729", true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "-1000000001", false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "1332", false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "3", false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "-25", false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "987654322", false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "-725", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "5", false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "1112", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "6", false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "-1000000002", false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "7", false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "-68", false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "999999999", false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "-728", false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "-24", false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "-724", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "-13822", false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "-987654322", false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "1110", false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "8", true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "-69", false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "-70", false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "-723", false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "-730", false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "999999998", false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "-23", false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "10", false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "-13821", false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "1113", false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "122", false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "-987654318", false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "1330", false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "-1000000003", false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "-1000000004", false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "-71", false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "9", false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "81", false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "-22", false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "999999997", false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "-21", false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "-987654317", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "-75", false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "999999996", false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "-73", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "-13826", false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "-2", false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "-13820", false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "82", false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "987654320", false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "1109", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "28", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "-41", false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "46", false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "-1000", true)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "99999999999999999999999999", false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "-99999999999999999999999999", false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "-1729", false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "-2147483648", false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "2147483647", false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "9223372036854775807", false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "-9223372036854775808", true)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "1000000001", false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "127", false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "1108", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "1333", false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "130", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "128", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "129", false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "1107", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "1334", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "32", false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "1336", false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "1000000002", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "-18", false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "1000000003", false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "30", false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "-19", false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "117", false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "69", false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "118", false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "1000000004", false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "-999999998", false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "-94", false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "29", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
}
