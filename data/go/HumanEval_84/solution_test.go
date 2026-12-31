package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected string) {
	t.Helper()
	result := Solve(n)
	if result != expected {
		t.Fatalf("case %d: Solve(%d) = %q, expected %q", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 1000, "1")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 150, "110")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 147, "1100")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 333, "1001")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 963, "10010")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 1, "1")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 10, "1")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 101, "10")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 1111, "100")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 5000, "101")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 9999, "100100")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 819, "10010")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 15, "110")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 75, "1100")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 820, "1010")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 818, "10001")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 16, "111")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 1112, "101")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 17, "1000")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 9998, "100011")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 9997, "100010")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 821, "1011")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 2, "10")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 1110, "11")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 1113, "110")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 74, "1011")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 11, "10")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 14, "101")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 10000, "1")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 100, "1")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 73, "1010")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 27, "1001")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 35, "1000")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 817, "10000")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 1114, "111")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 9996, "100001")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 1115, "1000")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 12, "11")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 18, "1001")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 816, "1111")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 13, "100")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 36, "1001")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 28, "1010")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 1109, "1011")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 96, "1111")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 97, "10000")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 5001, "110")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 76, "1101")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 1116, "1001")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 9, "1001")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 815, "1110")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 822, "1100")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 26, "1000")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 814, "1101")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 72, "1001")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 4999, "11111")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 95, "1110")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 8, "1000")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 102, "11")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 25, "111")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 3, "11")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 9995, "100000")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 1107, "1001")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 33, "110")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 19, "1010")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 4, "100")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 1117, "1010")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 20, "10")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 1118, "1011")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 5, "101")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 24, "110")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 94, "1101")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 23, "101")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 34, "111")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 77, "1110")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 812, "1011")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 4998, "11110")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 6, "110")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 84, "1100")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 4997, "11101")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 813, "1100")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 29, "1011")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 103, "100")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 98, "10001")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 78, "1111")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 37, "1010")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 83, "1011")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 93, "1100")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 21, "11")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 1108, "1010")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 1119, "1100")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 31, "100")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 1120, "100")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 9994, "11111")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 85, "1101")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 79, "10000")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 7, "111")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 30, "11")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 71, "1000")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 9993, "11110")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 32, "101")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 52, "111")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 90, "1001")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 91, "1010")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 8888, "100000")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 7777, "11100")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 6666, "11000")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 5555, "10100")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 4444, "10000")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 3333, "1100")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 2222, "1000")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 1010, "10")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 7776, "11011")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 8889, "100001")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 3332, "1011")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 6667, "11001")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 6668, "11010")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 2223, "1001")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 2224, "1010")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 22, "100")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 7779, "11110")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 3331, "1010")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 7778, "11101")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 5554, "10011")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 6665, "10111")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 6669, "11011")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 2221, "111")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 8887, "11111")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 5553, "10010")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 4443, "1111")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 7780, "10110")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 57, "1100")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 5556, "10101")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 6664, "10110")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 56, "1011")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 5557, "10110")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 5552, "10001")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 3334, "1101")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 6670, "10011")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 4445, "10001")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 2219, "1110")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 2225, "1011")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 60, "110")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 5551, "10000")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 8886, "11110")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 1009, "1010")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 2220, "110")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 1011, "11")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 3330, "1001")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 55, "1010")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 2218, "1101")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 5550, "1111")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 58, "1101")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 1012, "100")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 3329, "10001")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 59, "1110")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 7775, "11010")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 6671, "10100")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 6672, "10101")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 2227, "1101")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 8885, "11101")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 70, "111")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 1007, "1000")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 54, "1001")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 1008, "1001")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 2228, "1110")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 2226, "1100")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 5547, "10101")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 4442, "1110")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 2230, "111")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 2231, "1000")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 1013, "101")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 5548, "10110")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 7782, "11000")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 44, "1000")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 7783, "11001")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 3328, "10000")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 2232, "1001")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 2233, "1010")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 6673, "10110")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 53, "1000")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 5549, "10111")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 2234, "1011")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 69, "1111")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 6663, "10101")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 7774, "11001")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 7773, "11000")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 7772, "10111")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 3335, "1110")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 7771, "10110")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 8884, "11100")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 1014, "110")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 3336, "1111")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 3337, "10000")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 4441, "1101")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 8883, "11011")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 5558, "10111")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 3327, "1111")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 65, "1011")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 66, "1100")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 63, "1001")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 7770, "10101")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 5559, "11000")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 5560, "10000")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 7769, "11101")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 5561, "10001")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 8890, "11001")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 3338, "10001")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 8882, "11010")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 8891, "11010")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 7768, "11100")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 62, "1000")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 5562, "10010")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 8881, "11001")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 64, "1010")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 7767, "11011")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
}
