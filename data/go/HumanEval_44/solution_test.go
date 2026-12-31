package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, x, base int, expected string) {
	t.Helper()
	result := ChangeBase(x, base)
	if result != expected {
		t.Fatalf("case %d: ChangeBase(%d, %d) = %q, expected %q", c, x, base, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 8, 3, "22")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 9, 3, "100")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 234, 2, "11101010")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 16, 2, "10000")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 8, 2, "1000")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 7, 2, "111")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 2, 3, "2")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 3, 4, "3")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 4, 5, "4")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 5, 6, "5")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 6, 7, "6")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 7, 8, "7")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 10, 5, "20")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 15, 4, "33")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 25, 6, "41")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 33, 7, "45")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 45, 8, "55")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 50, 9, "55")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 13, 5, "23")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 17, 3, "122")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 42, 8, "52")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 15, 2, "1111")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 8, 4, "20")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 17, 8, "21")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 9, 5, "14")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 7, 6, "11")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 5, 8, "5")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 45, 7, "63")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 4, 9, "4")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 3, 3, "10")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 8, 8, "10")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 2, 8, "2")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 15, 7, "21")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 50, 5, "200")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 8, 7, "11")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 25, 5, "100")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 17, 9, "18")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 5, 9, "5")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 2, 6, "2")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 9, 9, "10")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 4, 4, "10")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 7, 7, "10")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 5, 4, "11")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 3, 7, "3")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 13, 7, "16")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 15, 3, "120")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 2, 2, "10")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 17, 7, "23")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 7, 5, "12")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 10, 8, "12")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 3, 6, "3")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 16, 8, "20")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 18, 2, "10010")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 15, 5, "30")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 6, 6, "10")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 46, 8, "56")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 7, 9, "7")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 50, 2, "110010")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 41, 8, "51")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 16, 4, "100")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 46, 5, "141")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 17, 2, "10001")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 3, 2, "11")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 3, 9, "3")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 13, 8, "15")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 9, 6, "13")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 42, 7, "60")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 10, 4, "22")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 45, 6, "113")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 15, 8, "17")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 43, 7, "61")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 5, 5, "10")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 3, 5, "3")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 4, 3, "11")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 13, 9, "14")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 9, 8, "11")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 33, 9, "36")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 6, 3, "20")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 10, 7, "13")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 8, 9, "8")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 18, 7, "24")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 19, 7, "25")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 43, 5, "133")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 46, 7, "64")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 8, 5, "13")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 16, 7, "22")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 34, 3, "1021")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 16, 6, "24")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 6, 4, "12")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 4, 6, "4")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 5, 7, "5")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 15, 6, "23")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 14, 5, "24")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 14, 6, "22")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 10, 9, "11")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 46, 6, "114")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 5, 2, "101")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 18, 9, "20")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 18, 8, "22")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 7, 4, "13")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 35, 9, "38")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 4, 8, "4")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 6, 5, "11")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 50, 7, "101")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 50, 8, "62")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 13, 4, "31")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 256, 5, "2011")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 2019, 3, "2202210")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 34567, 9, "52367")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 27, 3, "1000")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 987654321, 8, "7267464261")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 9999999, 9, "20731370")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 123456789, 3, "22121022020212200")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 2669, 7, "10532")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 48298461, 8, "270174735")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 245678, 7, "2042156")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 9999999, 8, "46113177")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 2019, 4, "133203")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 987654321, 9, "2484401020")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 245678, 8, "737656")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 123456789, 8, "726746425")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 2019, 9, "2683")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 6, 9, "6")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 2018, 9, "2682")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 123456789, 4, "13112330310111")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 2, 4, "2")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 34567, 4, "20130013")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 9, 4, "21")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 256, 9, "314")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 48298461, 4, "2320033213131")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 245678, 3, "110111000012")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 48298462, 9, "110784027")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 2669, 4, "221231")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 1, 3, "1")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 2, 9, "2")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 48298462, 4, "2320033213132")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 2020, 3, "2202211")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 27, 2, "11011")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 2669, 8, "5155")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 4, 2, "100")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 2, 5, "2")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 245678, 9, "414005")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 9, 7, "12")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 48298461, 2, "10111000001111100111011101")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 9999999, 6, "554200143")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 9999999, 5, "10024444444")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 245678, 4, "323332232")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 26, 2, "11010")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 2020, 4, "133210")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 987654321, 3, "2112211110001000200")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 2018, 8, "3742")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 34568, 9, "52368")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 10, 2, "1010")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 10, 3, "101")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 27, 8, "33")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 256, 4, "10000")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 257, 4, "10001")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 34568, 2, "1000011100001000")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 9, 2, "1001")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 34569, 2, "1000011100001001")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 1, 2, "1")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 245678, 5, "30330203")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 2670, 7, "10533")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 2, 7, "2")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 27, 9, "30")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 5, 3, "12")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 34567, 2, "1000011100000111")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 34568, 4, "20130020")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 2669, 2, "101001101101")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 26, 4, "122")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 123456789, 2, "111010110111100110100010101")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 2019, 8, "3743")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 34569, 9, "52370")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 34567, 3, "1202102021")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 0, 3, "0")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 257, 8, "401")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 2669, 3, "10122212")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 26, 7, "35")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 2019, 5, "31034")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 28, 3, "1001")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 123456790, 8, "726746426")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 34567, 8, "103407")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 257, 7, "515")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 48298461, 6, "4443111553")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 256, 8, "400")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 2669, 6, "20205")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 26, 6, "42")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 34568, 3, "1202102022")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 27, 5, "102")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 26, 5, "101")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 9999999, 4, "212021121333")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 48298460, 2, "10111000001111100111011100")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 2019, 6, "13203")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 48298460, 9, "110784025")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 48298463, 6, "4443111555")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 48298460, 7, "1124346560")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 123456790, 9, "277266781")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 48298463, 9, "110784028")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 27, 6, "43")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 34569, 4, "20130021")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 27, 4, "123")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 34570, 9, "52371")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 256, 3, "100111")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 245679, 4, "323332233")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 245679, 8, "737657")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 257, 9, "315")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 26, 3, "222")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 9999999, 2, "100110001001011001111111")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 1, 6, "1")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 48298463, 8, "270174737")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 2669, 5, "41134")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 123456791, 9, "277266782")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 257, 6, "1105")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 0, 8, "0")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 123456790, 7, "3026236222")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 257, 3, "100112")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 245679, 9, "414006")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 34570, 7, "202534")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 1, 5, "1")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 123456790, 4, "13112330310112")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 48298462, 2, "10111000001111100111011110")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 9999999, 7, "150666342")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 34569, 3, "1202102100")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 123456791, 4, "13112330310113")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 255, 5, "2010")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 123456788, 4, "13112330310110")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 123456792, 4, "13112330310120")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 255, 6, "1103")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 10000000, 8, "46113200")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 255, 9, "313")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 8, 6, "12")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 123456791, 3, "22121022020212202")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 255, 2, "11111111")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 1, 8, "1")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 34568, 8, "103410")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 10000000, 5, "10030000000")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 255, 3, "100110")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 48298461, 3, "10100212211000220")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 48298461, 9, "110784026")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 123456790, 3, "22121022020212201")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 34569, 7, "202533")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 34570, 3, "1202102101")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 123456789, 6, "20130035113")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 123456788, 3, "22121022020212122")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 257, 5, "2012")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 987654321, 5, "4010314414241")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 2020, 9, "2684")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 2018, 6, "13202")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 1, 7, "1")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 48298461, 5, "44331022321")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 6, 8, "6")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 48298462, 8, "270174736")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 34571, 7, "202535")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 0, 7, "0")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 34571, 2, "1000011100001011")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 28, 7, "40")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 34571, 4, "20130023")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 257, 2, "100000001")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 34569, 5, "2101234")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 11, 9, "12")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 48298461, 7, "1124346561")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 48298462, 6, "4443111554")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 245680, 4, "323332300")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 11, 6, "15")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 34568, 5, "2101233")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 10000000, 6, "554200144")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 48298462, 3, "10100212211000221")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 2018, 3, "2202202")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 34569, 8, "103411")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 245679, 5, "30330204")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 245680, 3, "110111000021")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 10000000, 4, "212021122000")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 10000000, 7, "150666343")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 9999999, 3, "200211001102100")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 34571, 6, "424015")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 28, 9, "31")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 1, 4, "1")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 11, 7, "14")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 2670, 4, "221232")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 0, 5, "0")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 123456791, 8, "726746427")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 123456788, 2, "111010110111100110100010100")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 9999998, 5, "10024444443")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 34571, 8, "103413")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 245679, 3, "110111000020")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 123456792, 7, "3026236224")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 34568, 7, "202532")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 123456792, 5, "223101104132")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 34568, 6, "424012")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 123456788, 5, "223101104123")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 2020, 2, "11111100100")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 2670, 6, "20210")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 48298460, 8, "270174734")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 245678, 6, "5133222")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 9999998, 3, "200211001102022")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 34570, 5, "2101240")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 48298460, 5, "44331022320")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 10000000, 2, "100110001001011010000000")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 123456792, 3, "22121022020212210")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 2020, 8, "3744")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 34571, 3, "1202102102")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 245680, 8, "737660")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 123456791, 7, "3026236223")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 6, 2, "110")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 123456788, 8, "726746424")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 255, 8, "377")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 123456792, 2, "111010110111100110100011000")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 258, 5, "2013")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 258, 9, "316")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 48298463, 3, "10100212211000222")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 2671, 2, "101001101111")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 245677, 4, "323332231")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 10000001, 2, "100110001001011010000001")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 10000001, 8, "46113201")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 48298463, 4, "2320033213133")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 34570, 8, "103412")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 34571, 9, "52372")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 48298462, 7, "1124346562")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 48298460, 4, "2320033213130")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 0, 9, "0")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 9999998, 2, "100110001001011001111110")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 11, 3, "102")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 9999998, 6, "554200142")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 2671, 4, "221233")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 2018, 2, "11111100010")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 245676, 5, "30330201")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 123456791, 2, "111010110111100110100010111")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 9999998, 7, "150666341")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 28, 2, "11100")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 28, 5, "103")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 10000001, 6, "554200145")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 34570, 2, "1000011100001010")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 245676, 2, "111011111110101100")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 11, 5, "21")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 2672, 5, "41142")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 48298460, 6, "4443111552")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 34570, 4, "20130022")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 256, 6, "1104")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 123456790, 5, "223101104130")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 48298464, 4, "2320033213200")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 2669, 9, "3585")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 123456790, 2, "111010110111100110100010110")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 0, 2, "0")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 123456790, 6, "20130035114")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 245677, 5, "30330202")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 2020, 7, "5614")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 255, 4, "3333")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 2019, 2, "11111100011")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 28, 4, "130")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 10000001, 7, "150666344")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 48298464, 6, "4443112000")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 30, 2, "11110")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 25, 2, "11001")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 123456788, 6, "20130035112")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 258, 2, "100000010")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 26, 8, "32")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 245679, 6, "5133223")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 2018, 4, "133202")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 0, 4, "0")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 34567, 7, "202531")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 2018, 5, "31033")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 27, 7, "36")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 10000000, 9, "20731371")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 987654320, 8, "7267464260")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 245679, 7, "2042160")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 3, 8, "3")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 245677, 9, "414004")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 34567, 6, "424011")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 987654320, 6, "242000505412")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 245677, 7, "2042155")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 245677, 6, "5133221")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 987654321, 6, "242000505413")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 28, 8, "34")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 987654320, 9, "2484401018")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 245677, 8, "737655")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 987654320, 7, "33321631442")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 987654320, 5, "4010314414240")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 4, 7, "4")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 245677, 3, "110111000011")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 256, 2, "100000000")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 245678, 2, "111011111110101110")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 26, 9, "28")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 245679, 2, "111011111110101111")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 2670, 5, "41140")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 2670, 8, "5156")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 987654322, 6, "242000505414")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 987654322, 2, "111010110111100110100010110010")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 2017, 3, "2202201")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 2020, 5, "31040")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 10000001, 4, "212021122001")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 0, 6, "0")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 987654321, 2, "111010110111100110100010110001")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 123456789, 9, "277266780")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 10000002, 6, "554200150")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 987654323, 2, "111010110111100110100010110011")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 10000002, 7, "150666345")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 123456788, 9, "277266778")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 28, 6, "44")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 2017, 7, "5611")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 25, 7, "34")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 2670, 9, "3586")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 987654322, 8, "7267464262")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 10000001, 9, "20731372")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 987654323, 4, "322313212202303")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 25, 3, "221")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 29, 2, "11101")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 10, 6, "14")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 987654323, 7, "33321631445")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 987654321, 4, "322313212202301")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 29, 3, "1002")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 2020, 6, "13204")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 987654320, 2, "111010110111100110100010110000")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 245676, 3, "110111000010")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 9999998, 9, "20731368")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 245676, 4, "323332230")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 245676, 9, "414003")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 2016, 7, "5610")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 987654319, 6, "242000505411")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 987654319, 8, "7267464257")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 10000002, 5, "10030000002")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 2671, 6, "20211")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 7, 3, "21")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 987654319, 4, "322313212202233")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 2017, 2, "11111100001")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 987654319, 5, "4010314414234")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 2670, 3, "10122220")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 2018, 7, "5612")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 25, 4, "121")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 987654319, 7, "33321631441")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 10000001, 3, "200211001102102")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 256, 7, "514")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 2016, 5, "31031")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 245677, 2, "111011111110101101")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 34567, 5, "2101232")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 2017, 6, "13201")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 29, 4, "131")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 10000001, 5, "10030000001")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 29, 9, "32")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 48298462, 5, "44331022322")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 987654320, 3, "2112211110001000122")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 9999998, 8, "46113176")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 48298463, 7, "1124346563")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 987654323, 3, "2112211110001000202")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 2671, 8, "5157")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 48298459, 2, "10111000001111100111011011")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 10000002, 2, "100110001001011010000010")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 987654322, 4, "322313212202302")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 987654323, 6, "242000505415")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 25, 9, "27")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 2016, 4, "133200")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 245680, 7, "2042161")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 123456789, 7, "3026236221")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 2668, 8, "5154")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 123456789, 5, "223101104124")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 987654322, 3, "2112211110001000201")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 245675, 4, "323332223")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 2017, 8, "3741")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 987654321, 7, "33321631443")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 48298463, 5, "44331022323")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 48298459, 4, "2320033213123")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 987654322, 7, "33321631444")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 48298459, 3, "10100212211000211")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 12, 9, "13")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 2021, 2, "11111100101")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 987654323, 8, "7267464263")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 12, 8, "14")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 987654319, 9, "2484401017")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
}
