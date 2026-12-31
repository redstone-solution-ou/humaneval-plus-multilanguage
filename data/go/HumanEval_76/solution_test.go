package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func parseBig(t *testing.T, c int, s string) *big.Int {
	t.Helper()
	v, ok := new(big.Int).SetString(s, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, s)
	}
	return v
}

func check(t *testing.T, c int, x, n string, expected bool) {
	t.Helper()
	got := IsSimplePower(parseBig(t, c, x), parseBig(t, c, n))
	if got != expected {
		t.Fatalf("case %d: IsSimplePower(%s, %s) = %t, expected %t", c, x, n, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "16", "2", true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "143214", "16", false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "4", "2", true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "9", "3", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "16", "4", true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "24", "2", false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "128", "4", false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "12", "6", false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "1", "1", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "1", "12", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "25", "5", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "81", "3", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "64", "4", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "36", "6", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "10", "2", false)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "20", "5", false)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "15", "3", false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "35", "5", false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "49", "7", true)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "125", "5", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "5", "5", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "23", "5", false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "25", "23", false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "23", "2", false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "21", "2", false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "6", "5", false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "6", "7", false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "81", "6", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "64", "6", false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "2", "2", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "2", "5", false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "23", "23", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "25", "6", false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "82", "3", false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "82", "7", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "81", "81", true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "10", "3", false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "36", "5", false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "15", "23", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "7", "15", false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "82", "2", false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "10", "81", false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "49", "8", false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "81", "7", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "21", "35", false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "20", "23", false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "81", "25", false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "35", "35", true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "81", "5", false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "83", "4", false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "64", "21", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "23", "81", false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "64", "64", true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "49", "82", false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "8", "6", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "4", "5", false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "125", "2", false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "82", "1", false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "8", "64", false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "11", "23", false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "49", "4", false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "11", "7", false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "125", "6", false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "24", "25", false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "64", "5", false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "5", "4", false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "20", "19", false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "15", "15", true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "82", "5", false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "4", "4", true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "11", "11", true)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "25", "25", true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "24", "10", false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "3", "10", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "23", "15", false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "82", "82", true)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "11", "10", false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "80", "81", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "3", "2", false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "36", "36", true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "8", "5", false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "5", "6", false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "35", "49", false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "6", "6", true)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "19", "5", false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "8", "49", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "49", "49", true)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "37", "6", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "3", "4", false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "65", "64", false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "6", "81", false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "37", "15", false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "65", "5", false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "10", "11", false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "82", "65", false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "82", "23", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "24", "23", false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "66", "65", false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "10", "10", true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "7", "11", false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "7", "25", false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "4", "24", false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "49", "3", false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "84", "84", true)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "2187", "3", true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "8192", "4", false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "16777216", "4", true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "1099511627776", "2", true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "4722366482869645213696", "6", false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "27", "3", true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "243", "3", true)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "245", "5", false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "65536", "2", true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "245", "27", false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "2188", "3", false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "4722366482869645213696", "4722366482869645213696", true)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "245", "245", true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "2188", "2189", false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "4", "3", false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "2189", "2189", true)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "4", "65536", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "243", "2", false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "65537", "65536", false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "2189", "2188", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "2", "6", false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "2187", "2189", false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "245", "244", false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "81", "2188", false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "16777216", "16777217", false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "5", "27", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "243", "6", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "82", "245", false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "3", "3", true)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "4", "16777217", false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "245", "16777217", false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "2188", "2188", true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "81", "16777217", false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "243", "4", false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "245", "2188", false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "242", "16777216", false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "3", "65537", false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "2188", "16777216", false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "246", "5", false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "242", "1099511627776", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "240", "240", true)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "1099511627776", "2187", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "2188", "2", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "3", "65536", false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "243", "16777217", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "16777217", "81", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "242", "242", true)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "6", "4722366482869645213696", false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "16777217", "16777216", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "243", "243", true)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "26", "27", false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "4722366482869645213696", "1099511627776", false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "4722366482869645213695", "4722366482869645213696", false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "245", "16777216", false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "2", "81", false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "4722366482869645213695", "4", false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "4", "2187", false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "65536", "65536", true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "4", "16777216", false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "82", "246", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "16777217", "16777217", true)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "3", "5", false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "65537", "5", false)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "27", "246", false)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "2188", "16777217", false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "82", "4722366482869645213696", false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "4722366482869645213696", "1099511627777", false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "4722366482869645213695", "4722366482869645213695", true)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "2187", "244", false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "65537", "245", false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "16777216", "16777216", true)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "4722366482869645213695", "4722366482869645213697", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "65536", "65537", false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "4722366482869645213696", "4722366482869645213695", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "243", "242", false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "2187", "1099511627776", false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "2189", "3", false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "1099511627775", "1099511627775", true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "246", "246", true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "65537", "3", false)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "240", "16777216", false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "1099511627776", "242", false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "16777215", "16777216", false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "4722366482869645213696", "65537", false)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "246", "245", false)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "81", "246", false)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "8192", "27", false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "16777215", "245", false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "16777216", "240", false)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "246", "65536", false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "2187", "245", false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "244", "1099511627776", false)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "5", "1", false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "65537", "6", false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "65537", "65537", true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "4", "1099511627775", false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "2", "16777217", false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "2188", "2187", false)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "1099511627776", "1", false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "2", "4722366482869645213695", false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "240", "2188", false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "27", "16777217", false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "82", "4722366482869645213697", false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "1099511627776", "1099511627777", false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "4722366482869645213695", "2188", false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "1099511627775", "1099511627776", false)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "2187", "2188", false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "1099511627775", "244", false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "244", "244", true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "246", "243", false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "2187", "2187", true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "1099511627775", "5", false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "4", "246", false)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "16777215", "4", false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "2186", "2187", false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "1099511627777", "2187", false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "16777216", "27", false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "2186", "2186", true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "65537", "1099511627776", false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "2187", "16777216", false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "246", "16777217", false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "65538", "65536", false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "1099511627777", "3", false)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "80", "2188", false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "27", "245", false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "83", "82", false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "3", "4722366482869645213695", false)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "247", "246", false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "1099511627777", "4722366482869645213696", false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "83", "81", false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "4722366482869645213697", "4722366482869645213695", false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "5", "245", false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "247", "247", true)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "246", "247", false)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "81", "4722366482869645213696", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "1", "4", true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "243", "65536", false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "244", "27", false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "246", "2189", false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "2187", "16777215", false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "246", "16777215", false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "27", "27", true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "4", "4722366482869645213696", false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "245", "2189", false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "5", "3", false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "16777216", "2188", false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "1099511627778", "243", false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "2188", "1099511627777", false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "27", "2188", false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "2188", "6", false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "16777216", "28", false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "2187", "6", false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "4722366482869645213696", "27", false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "2", "82", false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "245", "246", false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "2", "1099511627778", false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "16777215", "27", false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "4722366482869645213695", "2", false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "1099511627778", "241", false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "244", "65537", false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "80", "243", false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "1099511627777", "16777216", false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "241", "240", false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "246", "2", false)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "8192", "1099511627778", false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "4722366482869645213696", "244", false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "246", "244", false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "65536", "4722366482869645213697", false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "2186", "3", false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "82", "4722366482869645213695", false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "246", "4722366482869645213695", false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "16777216", "6", false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "27", "28", false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "66", "95", false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "26", "246", false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "2187", "2186", false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "4722366482869645213698", "4722366482869645213695", false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "246", "1099511627776", false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "4", "2188", false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "66", "66", true)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "4", "82", false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "81", "243", false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "4722366482869645213697", "4722366482869645213697", true)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "81", "16777216", false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "1", "27", true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "95", "4", false)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "3", "242", false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "241", "82", false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "65538", "65537", false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "65536", "26", false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "81", "65538", false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "1", "245", true)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "1099511627778", "1099511627777", false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "2", "3", false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "242", "82", false)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "240", "65537", false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "1099511627778", "1099511627778", true)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "2186", "1099511627775", false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "244", "6", false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "83", "1", false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "8192", "8192", true)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "2187", "242", false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "65537", "27", false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "2186", "5", false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "247", "4722366482869645213697", false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "28", "2190", false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "0", "1", false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "1099511627775", "1", false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "4", "80", false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "245", "1099511627775", false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "1", "2", true)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "65538", "65538", true)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "4722366482869645213695", "81", false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "4722366482869645213693", "4722366482869645213693", true)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "241", "65538", false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "2187", "1099511627774", false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "65537", "81", false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "4722366482869645213696", "2187", false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "1099511627776", "2190", false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "16777215", "2188", false)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "242", "1", false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "1099511627777", "1099511627777", true)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "4722366482869645213696", "3", false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "96", "4", false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "242", "2190", false)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "2186", "82", false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "242", "241", false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "1099511627777", "1099511627776", false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "16777215", "26", false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "65536", "5", false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "1099511627776", "4722366482869645213693", false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "2190", "241", false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "3", "16777217", false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "1099511627775", "1099511627774", false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "1099511627778", "4722366482869645213695", false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "245", "247", false)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "16777217", "2188", false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "245", "4", false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "66", "16777214", false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "65537", "2185", false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "1", "3", true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "2188", "1099511627776", false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "65538", "244", false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "94", "95", false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "81", "82", false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "65537", "2188", false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "1099511627775", "2", false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "29", "243", false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "65537", "28", false)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "8193", "8192", false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "4722366482869645213698", "2189", false)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "244", "245", false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "6", "2", false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "1099511627778", "1099511627779", false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "27", "1099511627776", false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "2186", "4722366482869645213696", false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "247", "8192", false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "-1", "0", false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "1099511627776", "244", false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "1099511627777", "26", false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "6", "4", false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "2189", "241", false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "1099511627778", "2188", false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "1099511627774", "1", false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "28", "16777216", false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "3", "16777216", false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "4722366482869645213698", "246", false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "65537", "65538", false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "4722366482869645213698", "4722366482869645213698", true)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "1099511627776", "3", false)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "4722366482869645213696", "66", false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "6", "16777215", false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "83", "95", false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "8193", "2", false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "244", "2188", false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "16777218", "81", false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "5", "26", false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "81", "66", false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "-1", "-2", false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "1", "244", true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "247", "4722366482869645213698", false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "2187", "65536", false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "1099511627774", "-2", false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "-2", "0", false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "82", "27", false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "29", "81", false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "4722366482869645213693", "96", false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "82", "81", false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "2", "1099511627776", false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "1", "246", true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "81", "2187", false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "83", "1099511627775", false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "4722366482869645213695", "16777217", false)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "80", "1099511627774", false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "242", "243", false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "82", "6", false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "246", "81", false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "243", "1099511627775", false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "16777217", "2185", false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "1099511627774", "80", false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "6", "-2", false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "1", "8192", true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "1099511627777", "4722366482869645213695", false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "4722366482869645213695", "1099511627776", false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "4722366482869645213695", "4722366482869645213694", false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "27", "26", false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "83", "80", false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "4", "27", false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "29", "82", false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "1099511627778", "4722366482869645213693", false)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "247", "28", false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "16777214", "16777215", false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "1099511627774", "242", false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "242", "3", false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "247", "1099511627776", false)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "2188", "241", false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "246", "3", false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "80", "80", true)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "16777215", "2", false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "66", "4722366482869645213696", false)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "242", "96", false)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "4722366482869645213694", "4722366482869645213694", true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "81", "16777215", false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "4722366482869645213694", "244", false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "96", "242", false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "1", "65537", true)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "2189", "82", false)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "246", "1099511627778", false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "-2", "-2", true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "16777215", "16777215", true)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "4722366482869645213696", "16777216", true)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "2187", "1099511627775", false)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "8193", "4", false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "-1", "1099511627775", false)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "4", "65537", false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "16777217", "2187", false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "2190", "4722366482869645213695", false)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "240", "16777217", false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "26", "-2", false)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "82", "4722366482869645213698", false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "26", "26", true)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "4", "6", false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "240", "241", false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "1099511627778", "82", false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "4", "65535", false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "16777217", "1099511627778", false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "8191", "82", false)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "16777217", "243", false)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "96", "65537", false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "1099511627776", "1099511627776", true)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "95", "96", false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "27", "4722366482869645213695", false)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "244", "8191", false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "1099511627774", "244", false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "65536", "247", false)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "243", "2189", false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "1099511627774", "16777215", false)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "95", "2", false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "80", "3", false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "244", "4722366482869645213696", false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "4722366482869645213695", "82", false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "4722366482869645213695", "8193", false)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "2190", "16777217", false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "247", "245", false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "80", "4722366482869645213694", false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "16777214", "27", false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "-2", "5", false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "1099511627779", "65536", false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "2187", "95", false)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "241", "1099511627776", false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "-1", "67", false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "95", "95", true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "2190", "65536", false)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "6", "242", false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "95", "4722366482869645213694", false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "247", "2", false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "241", "65536", false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "241", "239", false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "1", "1099511627778", true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "247", "4722366482869645213696", false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "244", "95", false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "8192", "246", false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "241", "66", false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "16777216", "65537", false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "244", "16777214", false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "97", "242", false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "29", "29", true)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "3", "241", false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "8192", "16777216", false)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "96", "3", false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "248", "2185", false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "241", "241", true)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "16777215", "65536", false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "80", "245", false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "245", "95", false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "2187", "1099511627779", false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "2187", "2", false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "2189", "1099511627779", false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "67", "67", true)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "4722366482869645213694", "4722366482869645213693", false)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "1", "4722366482869645213695", true)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "3", "246", false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "16777215", "16777214", false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "82", "2188", false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "80", "5", false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "80", "1099511627775", false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "2186", "245", false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "4", "2190", false)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "4722366482869645213697", "95", false)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "2189", "2", false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "67", "1099511627779", false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "240", "6", false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "4722366482869645213699", "4722366482869645213695", false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "4722366482869645213697", "65537", false)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "244", "4", false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "81", "2", false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "65537", "83", false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "4722366482869645213696", "8192", false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "2190", "4722366482869645213696", false)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "1099511627777", "1099511627778", false)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "81", "4722366482869645213695", false)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "8192", "8193", false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "246", "2188", false)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "2189", "2190", false)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "80", "16777216", false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "242", "1099511627778", false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "93", "93", true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "95", "246", false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "7", "7", true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "2190", "2190", true)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "1099511627774", "4722366482869645213699", false)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "241", "242", false)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "240", "244", false)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "248", "82", false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "244", "1099511627775", false)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "65537", "82", false)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "1099511627775", "242", false)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "16777215", "240", false)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "3", "244", false)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "16777214", "16777216", false)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "2", "27", false)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "28", "28", true)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "4722366482869645213696", "80", false)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "242", "1099511627775", false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "247", "1099511627779", false)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "65536", "65538", false)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "241", "16777216", false)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "16777216", "66", false)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "81", "28", false)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "2186", "16777215", false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "2190", "245", false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "1099511627776", "2191", false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "0", "2", false)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "-8", "2", false)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "16", "-2", true)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "-1", "1", false)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "0", "0", true)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "-1", "2", false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "10", "-3", false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "3", "1000000", false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "101", "101", true)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "2", "8192", false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "4722366482869645213695", "6", false)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "2", "65537", false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "8193", "3", false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "3", "81", false)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "4722366482869645213695", "16777216", false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "8", "8", true)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "16777216", "4722366482869645213695", false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "5", "8193", false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "2186", "4", false)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "8", "245", false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "5", "246", false)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "65536", "4722366482869645213696", false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "4", "2186", false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "243", "65537", false)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "28", "245", false)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "16777216", "3", false)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "243", "28", false)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "8192", "245", false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "5", "81", false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "4722366482869645213695", "2186", false)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "246", "2187", false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "81", "4", false)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "6", "8193", false)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "28", "8192", false)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "65537", "8", false)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "8191", "245", false)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "244", "3", false)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "65536", "1", false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "247", "2187", false)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "65537", "2", false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "3", "243", false)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "8191", "8", false)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "2", "1", false)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "2187", "4", false)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "246", "4", false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "8190", "8191", false)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "246", "8", false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "1099511627776", "4722366482869645213696", false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "65535", "65535", true)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "4722366482869645213695", "2185", false)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "245", "81", false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "1", "2187", true)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "5", "2186", false)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "1", "1099511627776", true)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "246", "8192", false)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "25", "26", false)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "244", "5", false)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "4722366482869645213694", "4722366482869645213695", false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "4722366482869645213695", "2187", false)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "25", "246", false)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "1099511627777", "2", false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "65536", "6", false)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "2186", "8191", false)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "28", "65536", false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "4722366482869645213696", "8", true)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "4722366482869645213695", "5", false)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "6", "3", false)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "5", "65535", false)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "3", "27", false)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "245", "2", false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "243", "27", false)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "28", "65537", false)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "8192", "2187", false)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "1", "8193", true)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "2", "1099511627777", false)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "8194", "3", false)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "5", "8", false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "1099511627776", "8192", false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "1099511627776", "8193", false)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "2187", "1099511627777", false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "4722366482869645213696", "7", false)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "65537", "2187", false)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "26", "3", false)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "28", "5", false)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "3", "4722366482869645213694", false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "5", "8194", false)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "7", "6", false)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "1099511627776", "81", false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "25", "3", false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "8192", "247", false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "4722366482869645213694", "3", false)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "7", "8", false)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "4722366482869645213695", "8194", false)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "2", "8193", false)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "246", "8191", false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "1099511627776", "2186", false)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "243", "8192", false)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "0", "3", false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "4722366482869645213694", "4722366482869645213696", false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "4722366482869645213694", "16777216", false)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "7", "5", false)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "65536", "65535", false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "4722366482869645213694", "2186", false)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "7", "4", false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "5", "8195", false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "6", "8", false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "4722366482869645213694", "2187", false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "29", "5", false)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "3", "28", false)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "5", "8192", false)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "2186", "1", false)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "65537", "4722366482869645213696", false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "9", "8", false)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "16777216", "1", false)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "2187", "8195", false)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "8190", "4722366482869645213695", false)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "2187", "26", false)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "1", "0", true)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "247", "3", false)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "5", "4722366482869645213694", false)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "16777216", "4722366482869645213696", false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "247", "5", false)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "9", "4722366482869645213694", false)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "246", "82", false)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "4722366482869645213695", "8195", false)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "5", "7", false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "246", "2186", false)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "25", "2186", false)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "243", "245", false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "1099511627779", "2186", false)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "8190", "27", false)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "2187", "-99", false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "8", "65535", false)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "10", "9", false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "65536", "27", false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "4722366482869645213694", "9", false)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "9", "4", false)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "29", "3", false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "2185", "2185", true)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "9", "65536", false)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "28", "8191", false)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "65536", "3", false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "4722366482869645213695", "26", false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "25", "1", false)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "244", "29", false)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "0", "82", false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "4722366482869645213696", "5", false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "4722366482869645213693", "82", false)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "4", "4722366482869645213695", false)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "4722366482869645213695", "65535", false)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "2187", "7", false)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "2", "8194", false)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "4722366482869645213695", "9", false)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "245", "65537", false)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "8195", "4722366482869645213696", false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "29", "2185", false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "8", "4722366482869645213695", false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "247", "6", false)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "-99", "-99", true)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "2", "7", false)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "245", "1099511627779", false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "7", "2", false)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "5", "4722366482869645213696", false)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "8190", "7", false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "9", "1099511627777", false)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "8194", "4722366482869645213696", false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "8195", "2187", false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "8", "7", false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "65537", "247", false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "6", "247", false)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "2186", "8192", false)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "4722366482869645213696", "65536", false)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "4722366482869645213694", "246", false)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "242", "245", false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "65538", "4722366482869645213696", false)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "4722366482869645213695", "8", false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "-99", "4722366482869645213695", false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "28", "246", false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "6", "8194", false)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "242", "1099511627779", false)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "1099511627779", "2185", false)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "243", "246", false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "2", "8191", false)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "-75", "-73", false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "6", "1099511627778", false)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "-100", "4722366482869645213695", false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "6", "29", false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "8189", "8190", false)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "242", "65537", false)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "2", "25", false)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "65535", "4", false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "8194", "8194", true)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "3", "25", false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "6", "8195", false)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "8193", "2187", false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "8195", "65535", false)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "1099511627777", "8192", false)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "1099511627779", "1", false)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "-74", "-75", false)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "3", "247", false)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "2186", "1099511627779", false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "6", "16777216", false)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "4722366482869645213693", "4722366482869645213694", false)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "2186", "6", false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "1099511627777", "65537", false)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "8189", "8189", true)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "7", "4722366482869645213693", false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "8191", "2188", false)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "-100", "-99", false)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "246", "4722366482869645213694", false)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "245", "8", false)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "2187", "81", false)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "10", "-73", false)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "8191", "247", false)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "1099511627779", "1099511627779", true)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "8194", "8193", false)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "4722366482869645213695", "3", false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "8193", "8193", true)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "8190", "65535", false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "2186", "8195", false)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "82", "25", false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "26", "29", false)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "65537", "8195", false)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "8193", "8194", false)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "4722366482869645213695", "8189", false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "2", "1099511627779", false)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "4722366482869645213696", "9", false)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "3", "-74", false)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "65535", "27", false)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "8191", "65535", false)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "8", "4722366482869645213693", false)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "245", "65538", false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "8190", "8190", true)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "245", "26", false)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "65536", "4722366482869645213693", false)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "50", "50", true)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "2", "-73", false)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "6", "8192", false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "65536", "10", false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "16777216", "1099511627778", false)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "244", "8192", false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "8191", "4722366482869645213693", false)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "8192", "3", false)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "4722366482869645213695", "65537", false)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "8195", "8195", true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "4722366482869645213694", "5", false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "65537", "65535", false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "4722366482869645213696", "8195", false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "4722366482869645213696", "2189", false)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "9", "8195", false)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "2185", "4722366482869645213695", false)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "4722366482869645213694", "2185", false)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "7", "244", false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "1099511627780", "-99", false)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "8191", "8191", true)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "65535", "65537", false)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "-100", "4722366482869645213694", false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "65539", "65538", false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "1", "5", true)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "16777217", "3", false)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "27", "65536", false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "9", "2", false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "9", "9", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "8193", "6", false)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "1099511627775", "2186", false)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "25", "1099511627778", false)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "3", "1", false)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "240", "65536", false)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "1099511627780", "-100", false)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "2", "65536", false)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "4722366482869645213696", "246", false)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "2", "65539", false)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "1099511627777", "65534", false)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "29", "28", false)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "2187", "4722366482869645213695", false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "-56", "81", false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "-74", "8192", false)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "8", "242", false)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "65536", "4722366482869645213694", false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "8", "50", false)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "65539", "4722366482869645213695", false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "1099511627777", "247", false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "1099511627776", "16777217", false)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "28", "3", false)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "245", "28", false)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "65535", "65536", false)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "65535", "8191", false)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "4722366482869645213696", "65535", false)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "8192", "6", false)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "2", "247", false)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "246", "1", false)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "-72", "-73", false)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "2187", "65535", false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "8194", "8190", false)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "65534", "6", false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "2186", "8", false)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "8193", "2188", false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "50", "242", false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "8195", "11", false)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "245", "-72", false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "8193", "-16", false)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "246", "1099511627779", false)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "8190", "4", false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "246", "9", false)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "4722366482869645213695", "8191", false)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "16777216", "8191", false)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "244", "65538", false)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "8193", "1099511627775", false)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "1099511627778", "1", false)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "241", "-99", false)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "5", "2187", false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "6", "246", false)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "1099511627779", "1099511627780", false)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "65537", "8192", false)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "2185", "2187", false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "4", "8191", false)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "-101", "4722366482869645213695", false)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "-71", "-73", false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "29", "30", false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "8191", "-100", false)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "-72", "6", false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "1099511627777", "2186", false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "8190", "3", false)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "8194", "16777217", false)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "-99", "65535", false)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "2", "4722366482869645213696", false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "7", "65536", false)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "8190", "2187", false)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "26", "4", false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "65534", "246", false)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "1099511627780", "245", false)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "51", "242", false)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "65536", "29", false)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "4", "1", false)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "2188", "-99", false)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "-71", "2187", false)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "8", "28", false)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "2187", "-72", false)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "11", "2185", false)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "4722366482869645213695", "1099511627780", false)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "4722366482869645213697", "82", false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "1099511627775", "4722366482869645213695", false)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "-56", "245", false)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "1099511627780", "-16", false)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "243", "-70", false)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "1099511627775", "65536", false)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "1099511627778", "5", false)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "47", "82", false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
}
