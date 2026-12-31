package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	result := LargestPrimeFactor(n)
	if result != expected {
		t.Fatalf("case %d: LargestPrimeFactor(%d) = %d, expected %d", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 15, 5)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 27, 3)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 63, 7)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 330, 11)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 13195, 29)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 100, 5)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 256, 2)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 500, 5)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 873, 97)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 9999, 101)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 121, 11)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 1764, 7)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 4096, 2)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 243, 3)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 1024, 2)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 4097, 241)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 1765, 353)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 120, 5)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 501, 167)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 4095, 13)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 10000, 5)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 255, 17)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 1025, 41)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 4094, 89)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 242, 11)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 1763, 43)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 254, 127)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 9998, 4999)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 872, 109)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 9997, 769)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 502, 251)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 119, 17)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 9996, 17)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 874, 23)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 253, 23)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 252, 7)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 1762, 881)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 122, 61)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 4098, 683)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 871, 67)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 1023, 31)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 9995, 1999)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 870, 29)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 99, 11)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 98, 7)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 118, 59)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 1761, 587)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 117, 13)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 123, 41)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 10001, 137)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 87, 29)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 92, 23)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 869, 79)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 1766, 883)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 93, 31)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 875, 7)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 244, 61)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 9994, 263)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 1767, 31)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 1760, 11)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 124, 31)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 245, 7)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 116, 29)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 9, 3)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 88, 11)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 10, 5)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 86, 43)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 246, 41)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 85, 17)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 115, 23)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 247, 19)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 1022, 73)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 91, 13)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 248, 31)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 125, 5)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 94, 47)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 10002, 1667)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 249, 83)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 1768, 17)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 876, 73)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 38, 19)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 868, 31)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 1020, 17)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 8, 2)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 1026, 19)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 90, 5)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 866, 433)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 39, 13)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 867, 17)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 9993, 3331)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 1027, 79)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 9992, 1249)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 1029, 7)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 1028, 257)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 40, 5)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 18, 3)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 60, 5)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 49, 7)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 95, 19)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 48, 3)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 114, 19)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 96, 3)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 72, 3)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 1030, 103)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 9991, 103)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 13433, 101)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 456745, 547)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 568623, 17231)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 32767, 151)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 4, 2)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 6, 3)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 12, 3)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 21, 7)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 13432, 73)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 13434, 2239)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 22, 11)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 32766, 127)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 13435, 2687)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 20, 5)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 456744, 19031)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 568622, 284311)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 81, 3)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 456743, 919)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 456742, 1597)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 13431, 37)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 32765, 6553)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 80, 5)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 456741, 2671)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 456746, 113)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 32764, 8191)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 32763, 163)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 568621, 6389)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 82, 41)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 568624, 5077)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 32768, 2)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 13430, 79)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 456740, 557)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 13429, 1033)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 456739, 401)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 32762, 16381)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 32769, 331)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 456747, 152249)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 14, 7)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 32761, 181)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 32770, 113)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 568620, 13)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 24, 3)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 52, 13)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 568625, 4549)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 51, 17)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 456738, 76123)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 30, 5)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 50, 5)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 32760, 13)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 13428, 373)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 13427, 463)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 1000000, 5)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 16, 2)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 25, 5)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 13436, 3359)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 456749, 5503)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 13437, 1493)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 26, 13)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 456748, 1283)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 568626, 94771)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 13438, 6719)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 13439, 151)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 456750, 29)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 456751, 691)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 456752, 28547)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 28, 7)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 32759, 47)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 84, 7)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 456753, 13841)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 65, 13)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 64, 2)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
}
