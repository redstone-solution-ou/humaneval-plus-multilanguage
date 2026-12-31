package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected bool) {
	t.Helper()
	got := IsPrime(n)
	if got != expected {
		t.Fatalf("case %d: IsPrime(%d) = %t, expected %t", c, n, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 6, false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 101, true)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 11, true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 13441, true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 61, true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 4, false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 1, false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 5, true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 17, true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 85, false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 77, false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 255379, false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, -5, false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 0, false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 2, true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 31, true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 40, false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 103, true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 199, true)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 1009, true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 8999, true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 1234567, false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 9000, false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 32, false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 9001, true)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, -1, false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 39, false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 1234566, false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, -4, false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 9002, false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, -6, false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 102, false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 200, false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 56, false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 38, false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 37, true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 1010, false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 1234568, false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 1008, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 33, false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 35, false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 64, false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 63, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 1234564, false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 34, false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 1011, false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 1234569, false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 197, true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, -3, false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 8998, false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 57, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 28, false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, -2, false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 3, true)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 1234563, false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 36, false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 9003, false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 30, false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 1234570, false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, -29, false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 9004, false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, -7, false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 16, false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 1012, false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 55, false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, -30, false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, -17, false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 7937, true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 34981, true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 42043, true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, -10, false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 10000000029, false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 123456789, false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, -9, false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, -18, false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 10000000028, false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 42042, false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 12, false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 123456790, false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, -16, false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 10000000030, false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, -15, false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 7939, false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 7938, false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 7936, false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 13, true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 7935, false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 23, true)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 42044, false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, -11, false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, -14, false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 7934, false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 7933, true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 10000000027, false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 14, false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 34980, false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 24, false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 15, false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 42041, false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, -8, false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 7940, false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 70, false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, -13, false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, -40, false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 18, false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, -12, false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, -47, false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, -49, false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 34979, false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 42040, false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 34978, false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, -41, false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, -42, false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 22, false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 25, false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 10, false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 67, true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, -39, false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 26, false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 62, false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, -48, false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 66, false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, -20, false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 7941, false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, -50, false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, -37, false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, -21, false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, -28, false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, -101, false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, -255379, false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, -2147483648, false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 9999991, true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 7567216125, false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 34982, false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 34977, false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 123456788, false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 123456791, true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, -91, false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 93, false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 10000000031, false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, -90, false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 92, false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 34983, false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, -92, false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, -89, false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, -78, false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 82, false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, -76, false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 45, false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 10000000032, false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 42045, false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 44, false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 46, false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, -100, false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 19, true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 72, false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 91, false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, -38, false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, -75, false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
}
