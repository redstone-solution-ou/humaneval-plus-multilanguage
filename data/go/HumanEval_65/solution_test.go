package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, x, shift int, expected string) {
	t.Helper()
	result := CircularShift(x, shift)
	if result != expected {
		t.Fatalf("case %d: CircularShift(%d, %d) = %q, expected %q", c, x, shift, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 100, 2, "001")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 12, 2, "12")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 97, 8, "79")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 12, 1, "21")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 11, 101, "11")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 16, 3, "61")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 1234, 6, "4321")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 341209, 4, "120934")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 789456123, 10, "321654987")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 500, 4, "005")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 345, 1, "534")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 86314, 3, "31486")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 22, 4, "22")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 987654321, 9, "987654321")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 777, 10, "777")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 23, 789456124, "32")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 341209, 3, "209341")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 341209, 341209, "902143")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 789456123, 23, "321654987")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 789456122, 789456123, "221654987")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 500, 3, "500")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 23, 16, "32")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 789456123, 777, "321654987")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 15, 2, "15")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 789456122, 789456122, "221654987")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 23, 22, "32")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 789456124, 789456124, "421654987")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 2, 3, "2")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 10, 6, "01")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 2, 345, "2")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 789456123, 789456123, "321654987")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 15, 6, "51")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 23, 10, "32")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 22, 777, "22")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 789456124, 3, "124789456")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 3, 3, "3")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 789456123, 11, "321654987")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 501, 3, "501")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 15, 23, "51")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 9, 777, "9")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 1, 777, "1")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 1235, 23, "5321")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 15, 9, "51")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 341209, 5, "412093")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 5, 789456123, "5")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 499, 3, "499")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 1, 776, "1")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 12, 4, "21")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 341209, 789456124, "902143")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 776, 23, "677")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 10, 1, "01")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 2, 777, "2")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 3, 2, "3")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 14, 14, "41")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 341210, 5, "412103")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 22, 8, "22")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 341208, 4, "120834")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 777, 777, "777")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 12, 12, "21")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 4, 3, "4")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 987654321, 3, "321987654")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 15, 15, "51")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 500, 500, "005")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 987654321, 987654321, "123456789")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 501, 4, "105")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 12, 10, "21")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 5, 776, "5")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 2, 22, "2")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 341208, 345, "802143")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 15, 1, "51")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 3, 341209, "3")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 789456124, 341209, "421654987")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 22, 23, "22")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 14, 10, "41")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 5, 341209, "5")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 1234, 10, "4321")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 22, 5, "22")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 6, 776, "6")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 8, 8, "8")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 11, 10, "11")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 1234, 1235, "4321")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 341208, 10, "802143")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 789456124, 23, "421654987")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 3, 9, "3")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 5, 23, "5")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 5, 4, "5")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 789456122, 3, "122789456")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 14, 15, "41")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 9, 8, "9")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 777, 12, "777")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 501, 777, "105")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 499, 499, "994")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 3, 6, "3")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 2147483647, 11, "7463847412")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 55672, 10, "27655")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 9999999999, 15, "9999999999")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 123456789, 100, "987654321")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 98, 123456789987654321, 99, "123456789987654321")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 1234567890, 1000, "0987654321")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
	check(t, 100, 0, 1000, "0")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 101, 1234567890987654321, 158, "1234567890987654321")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 103, 9999999998, 55671, "8999999999")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 105, 9999999998, 9999999998, "8999999999")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 107, 1234567891, 1234567890, "1987654321")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 110, 123456789, 123456789, "987654321")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 1000, 1000, "0001")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 100, 55671, "001")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 114, 158, 25, "851")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 116, 9999999999, 123456789, "9999999999")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 123456789, 123456790, "987654321")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 119, 1000, 123456788, "0001")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 1234567891, 1000, "1987654321")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 2147483647, 9999999998, "7463847412")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 123, 10000000000, 9999999999, "00000000001")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 125, 2147483646, 11, "6463847412")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 123456789987654321, 1000, "123456789987654321")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 55672, 1000, "27655")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 10000000000, 10000000000, "00000000001")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 99, 1000, "99")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 99, 99, "99")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 10000000000, 1000, "00000000001")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 123456789, 99, "987654321")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 9999999999, 10000000000, "9999999999")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 137, 1234567890987654321, 98, "1234567890987654321")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 1000, 98, "0001")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 140, 1234567891, 1234567891, "1987654321")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 2147483647, 1001, "7463847412")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 55672, 26, "27655")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 1234567890, 123456789, "0987654321")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 2147483647, 1234567890987654322, "7463847412")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 10000000001, 9999999999, "10000000001")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 123456788, 123456789, "887654321")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 148, 123456789987654322, 123456789987654322, "223456789987654321")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 9999999998, 1001, "8999999999")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
	check(t, 150, 9999999997, 9999999998, "7999999999")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 152, 27, 11, "72")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 999, 1000, "999")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 25, 25, "52")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 55672, 25, "27655")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 1234567890987654322, 1234567890987654322, "2234567890987654321")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 9999999999, 9999999998, "9999999999")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 199, 200, "991")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 157, 25, "751")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 9999999999, 9999999999, "9999999999")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 2147483648, 11, "8463847412")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 159, 158, "951")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 100, 100, "001")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 165, 11, 12, "11")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 55674, 24, "47655")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 1234567890987654321, 100, "1234567890987654321")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 168, 26, 26, "62")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 2147483648, 1234567890, "8463847412")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 123456789987654321, 123456789987654321, "123456789987654321")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 123456789, 1000, "987654321")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 10000000000, 11, "10000000000")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 158, 158, "851")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 98, 99, "89")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 176, 98, 25, "89")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 1234567890987654321, 1234567890987654321, "1234567890987654321")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 179, 1000, 28, "0001")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 55675, 24, "57655")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 28, 55671, "82")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 199, 1234567890987654322, "991")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 26, 11, "62")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 27, 2147483646, "72")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 55672, 1234567890, "27655")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 24, 25, "42")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 55671, 10, "17655")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 189, 998, 123456789, "899")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 25, 26, "52")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 9999999997, 9999999997, "7999999999")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 159, 1234567890987654321, "951")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 123456790, 123456790, "097654321")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 15, 99, "51")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 159, 123456790, "951")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 197, 1234567890987654323, 1234567890987654322, "3234567890987654321")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 0, 1234567890987654321, "0")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 158, 1000, "851")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
	check(t, 200, 27, 27, "72")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 9999999999, 123456789987654321, "9999999999")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 204, 10000000001, 10000000002, "10000000001")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 10000000000, 98, "00000000001")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 1002, 123456789987654321, "2001")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 2147483646, 1001, "6463847412")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 55675, 2147483646, "57655")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 13, 11, "31")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 28, 27, "82")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 1234567890987654321, 9999999999, "1234567890987654321")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 28, 1000, "82")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 159, 159, "951")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 98, 55672, "89")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 216, 10000000000, 123456790, "00000000001")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 123456789, 1234567890987654322, "987654321")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 123456789987654322, 98, "223456789987654321")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 2147483646, 100, "6463847412")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 99, 98, "99")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 1234567890, 27, "0987654321")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 1234567890987654323, 25, "3234567890987654321")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 200, 200, "002")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 225, 98, 98, "89")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 226, 123456789987654321, 9999999998, "123456789987654321")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 228, 27, 159, "72")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 123456789, 9999999999, "987654321")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 999, 2147483646, "999")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 2147483647, 200, "7463847412")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 233, 1001, 1234567890, "1001")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 2147483646, 10000000002, "6463847412")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 1234567890987654323, 1234567890987654323, "3234567890987654321")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 11, 11, "11")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 238, 55674, 9999999998, "47655")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 1234567890987654321, 99, "1234567890987654321")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 11, 1000, "11")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 123456789, 10000000002, "987654321")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 12, 1234567890987654322, "21")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 98, 1001, "89")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 2147483647, 1234567891, "7463847412")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 1234567891, 0, "1234567891")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 123456789, 1234567890, "987654321")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 123456789987654322, 55671, "223456789987654321")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 1002, 123456789987654320, "2001")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 123456789987654320, 123456789987654320, "023456789987654321")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
	check(t, 250, 2147483648, 1234567891, "8463847412")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 2147483647, 2147483647, "7463847412")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 123456789987654319, 1002, "913456789987654321")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 10000000000, 24, "00000000001")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 27, 9999999997, "72")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 9999999996, 123456789987654319, "6999999999")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 257, 9999999999, 123456790, "9999999999")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 123456789987654321, 1234567890987654323, "123456789987654321")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 260, 156, 157, "651")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 1234567891, 98, "1987654321")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 156, 99, "651")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 123456789987654320, 123456789987654321, "023456789987654321")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 10, 11, "01")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 2147483647, 2147483648, "7463847412")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 123456787, 11, "787654321")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 1001, 27, "1001")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 25, 199, "52")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 25, 158, "52")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 9999999998, 9999999999, "8999999999")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 123456789, 200, "987654321")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 1234567892, 1234567892, "2987654321")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 99, 100, "99")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 27, 12, "72")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 55674, 15, "47655")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 199, 9999999999, "991")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 1001, 1000, "1001")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 998, 13, "899")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 2147483648, 2147483648, "8463847412")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 2147483646, 26, "6463847412")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 281, 28, 1234567891, "82")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 283, 1234567890987654324, 1234567890987654323, "4234567890987654321")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 123456789987654323, 98, "323456789987654321")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 55672, 123456787, "27655")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 55672, 0, "55672")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 1234567890987654324, 26, "4234567890987654321")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 13, 1000, "31")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 26, 99, "62")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 55671, 200, "17655")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 1234567891, 26, "1987654321")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 293, 2147483647, 1234567892, "7463847412")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 295, 123456789987654320, 123456788, "023456789987654321")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 55672, 55672, "27655")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 55674, 10000000000, "47655")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 157, 199, "751")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 300, 159, 2147483647, "951")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 123456787, 123456787, "787654321")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 2147483648, 12, "8463847412")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 200, 11, "002")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 1234567890987654321, 123456789, "1234567890987654321")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 998, 11, "899")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 307, 157, 123456789987654323, "751")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 2147483647, 99, "7463847412")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 310, 10000000000, 0, "10000000000")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 1234567891, 25, "1987654321")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 314, 123456790, 123456789, "097654321")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 24, 100, "42")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 1234567891, 123456789987654319, "1987654321")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 201, 199, "102")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 26, 25, "62")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 998, 123456787, "899")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 1234567890, 99, "0987654321")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 100, 11, "001")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 10000000001, 1000, "10000000001")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 1234567890987654322, 200, "2234567890987654321")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 325, 1002, 1002, "2001")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 327, 123456789987654319, 123456789, "913456789987654321")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 329, 55671, 99, "17655")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 9999999998, 55674, "8999999999")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 1002, 9999999999, "2001")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 1001, 200, "1001")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 1234567890987654322, 98, "2234567890987654321")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 335, 123456789, 999, "987654321")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 1234567891, 123456789987654321, "1987654321")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 1234567890, 123456789987654321, "0987654321")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 55671, 55671, "17655")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 1234567890987654324, 55672, "4234567890987654321")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 55671, 123456789987654319, "17655")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 55672, 1234567890987654324, "27655")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 343, 201, 11, "102")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 344, 13, 123456789, "31")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 123456789, 2147483647, "987654321")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 100, 9999999998, "001")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 10000000000, 15, "00000000001")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 98, 1234567890987654322, "89")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 55673, 25, "37655")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
	check(t, 350, 100, 55673, "001")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 123456790, 2147483647, "097654321")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 97, 97, "79")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 355, 27, 123456789987654323, "72")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 10000000003, 2147483646, "30000000001")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 358, 200, 201, "002")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 97, 2147483646, "79")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 199, 1000, "991")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 9999999996, 9999999996, "6999999999")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 25, 200, "52")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 12, 1234567890987654321, "21")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 123456789987654319, 99, "913456789987654321")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 366, 9999999999, 98, "9999999999")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 10000000003, 10000000003, "30000000001")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 10000000000, 10000000001, "00000000001")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 97, 123456789987654323, "79")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 371, 123456787, 28, "787654321")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 123456789, 98, "987654321")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 9999999997, 2147483646, "7999999999")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 1234567890, 2147483647, "0987654321")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 55672, 55671, "27655")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 1234567890, 1234567890, "0987654321")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 158, 1234567890, "851")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 380, 9999999997, 98, "7999999999")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 123456789987654320, 11, "899876543201234567")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 9999999997, 156, "7999999999")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 384, 123456787, 1001, "787654321")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 123456789, 2147483646, "987654321")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 1234567890987654324, 0, "1234567890987654324")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 123456787, 98, "787654321")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 389, 100, 99, "001")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 157, 1234567892, "751")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 1234567892, 1234567890, "2987654321")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 55672, 9999999998, "27655")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 55672, 9999999999, "27655")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 0, 55672, "0")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 159, 0, "159")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 397, 2147483648, 998, "8463847412")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 9999999997, 1234567890987654324, "7999999999")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 2147483648, 997, "8463847412")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
	check(t, 400, 202, 11, "202")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 199, 2147483646, "991")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 15, 9999999997, "51")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 202, 55676, "202")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 404, 997, 200, "799")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 9999999997, 1234567890, "7999999999")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 27, 16, "72")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 1001, 1001, "1001")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 123456789987654319, 123456789987654319, "913456789987654321")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 1234567891, 12, "1987654321")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 99, 1234567890, "99")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 412, 10000000001, 10000000003, "10000000001")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 1, 1234567892, "1")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 998, 55674, "899")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 25, 99, "52")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 417, 1234567890987654321, 123456788, "1234567890987654321")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 201, 55676, "102")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 123456788, 2147483646, "887654321")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 1000, 1001, "0001")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 1234567890987654325, 1234567890987654325, "5234567890987654321")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 9999999999, 55675, "9999999999")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 9999999998, 27, "8999999999")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 14, 9999999996, "41")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 10000000000, 2147483647, "00000000001")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 998, 123456786, "899")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 10000000000, 9999999998, "00000000001")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 9999999996, 2147483646, "6999999999")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 12, 13, "21")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 431, 123456789, 1234567889, "987654321")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 433, 1000, 157, "0001")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 1234567890987654321, 1234567890, "1234567890987654321")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 100, 2147483647, "001")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 998, 998, "899")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 27, 1234567891, "72")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 158, 10000000002, "851")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 1234567890987654322, 1234567890987654323, "2234567890987654321")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 24, 99, "42")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 201, 201, "102")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 10000000001, 11, "10000000001")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 1234567892, 0, "1234567892")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 123456789987654319, 1234567890987654323, "913456789987654321")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 1001, 0, "1001")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 1234567892, 27, "2987654321")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 1234567891, 1234567892, "1987654321")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 97, 10, "79")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 123456787, 158, "787654321")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
	check(t, 450, 123456788, 13, "887654321")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 55673, 123456789, "37655")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 999, 9999999997, "999")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 11, 123456789, "11")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 123456788, 123456788, "887654321")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 159, 160, "951")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 9999999998, 1234567890, "8999999999")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 1234567891, 13, "1987654321")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 458, 999, 100, "999")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 123456786, 10000000000, "687654321")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 1001, 14, "1001")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 200, 1234567892, "002")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 463, 1000, 999, "0001")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 158, 123456787, "851")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 26, 27, "62")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 55675, 55675, "57655")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 55674, 1234567890, "47655")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 202, 1234567890987654323, "202")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 1234567890987654322, 1234567890987654321, "2234567890987654321")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 12, 123456789, "21")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 474, 9999999999, 55671, "9999999999")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 10000000003, 101, "30000000001")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 123456789, 159, "987654321")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 12, 11, "21")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 1002, 1001, "2001")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 160, 158, "061")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 159, 123456791, "951")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 100, 101, "001")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 55671, 9, "17655")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 123456788, 1001, "887654321")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 1000, 27, "0001")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 55676, 24, "67655")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 201, 27, "102")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 199, 24, "991")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 1234567890987654321, 26, "1234567890987654321")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 25, 9999999996, "52")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 999, 1234567890987654323, "999")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 1234567890987654324, 1234567890987654324, "4234567890987654321")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 159, 1234567890, "951")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 24, 123456787, "42")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 157, 157, "751")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 157, 55671, "751")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 497, 100, 1000, "001")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 9, 1234567890987654325, "9")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 199, 123456788, "991")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
	check(t, 501, 9999999997, 123456788, "7999999999")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 200, 9999999999, "002")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 504, 11, 100, "11")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 506, 10000000001, 10000000000, "10000000001")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 508, 10000000003, 10000000002, "30000000001")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 1000, 200, "0001")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 1234567890987654322, 9, "9876543221234567890")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 1234567890987654321, 9, "9876543211234567890")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 123456789987654323, 9999999997, "323456789987654321")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 1234567890987654323, 0, "1234567890987654323")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 55671, 8, "17655")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 26, 10000000000, "62")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 517, 8, 1234567890987654323, "8")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 518, 1234567891, 9, "2345678911")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 1234567889, 1234567890, "9887654321")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 99, 158, "99")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 522, 8, 1001, "8")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 10000000000, 123456788, "00000000001")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 2147483646, 2147483646, "6463847412")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 1234567889, 1234567888, "9887654321")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 1234567891, 2147483647, "1987654321")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 1234567890987654321, 1234567890987654322, "1234567890987654321")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 529, 1234567892, 158, "2987654321")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 26, 0, "26")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 123456789987654322, 0, "123456789987654322")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 534, 100, 0, "100")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 1234567891, 156, "1987654321")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 537, 2147483648, 98, "8463847412")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 55675, 55674, "57655")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 1234567891, 1003, "1987654321")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 1234567890987654323, 997, "3234567890987654321")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 1003, 1003, "3001")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 158, 2147483648, "851")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 55673, 9999999998, "37655")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 1234567890987654321, 0, "1234567890987654321")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 13, 12, "31")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 547, 123456789, 123456789987654320, "987654321")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 549, 123456789987654322, 1003, "223456789987654321")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
	check(t, 550, 16, 2147483646, "61")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 9999999998, 10000000001, "8999999999")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 9999999995, 9999999996, "5999999999")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 1234567890987654324, 1234567890987654325, "4234567890987654321")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 15, 55674, "51")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 1000, 156, "0001")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 15, 2147483646, "51")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 123456789987654323, 9, "987654323123456789")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 559, 9999999996, 2147483648, "6999999999")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 55674, 9999999999, "47655")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 199, 998, "991")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 563, 123456790, 11, "097654321")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 11, 10000000001, "11")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 999, 159, "999")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 15, 13, "51")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 1234567891, 99, "1987654321")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 1234567890987654322, 123456789987654320, "2234567890987654321")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 570, 9999999996, 0, "9999999996")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 9999999999, 99, "9999999999")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 1234567889, 10000000002, "9887654321")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 200, 55675, "002")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 25, 998, "52")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 98, 10, "89")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 1234567890987654320, 1234567890987654322, "0234567890987654321")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 578, 10000000003, 160, "30000000001")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 579, 123456791, 27, "197654321")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 123456789987654321, 123456789, "123456789987654321")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 123456789, 1234567892, "987654321")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 584, 8, 1234567890987654325, "8")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 123456791, 123456790, "197654321")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 158, 2147483647, "851")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 100, 102, "001")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 10000000003, 102, "30000000001")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 123456789987654319, 2147483646, "913456789987654321")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 202, 2147483648, "202")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 1002, 27, "2001")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 2147483648, 999, "8463847412")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 15, 200, "51")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 0, 5, "0")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 12, 0, "12")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 12, 3, "21")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 1, 0, "1")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 123456789, 10, "987654321")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 11, 201, "11")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
	check(t, 600, 9, 9, "9")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 123456790, 99, "097654321")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 0, 9999999999, "0")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 10, 9, "01")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 10, 100, "01")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 606, 158, 9999999999, "851")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 11, 9999999999, "11")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 200, 123456789987654321, "002")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 15, 26, "51")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 11, 0, "11")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 123456789, 101, "987654321")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 9, 10, "9")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 25, 9, "52")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 615, 123456788, 100, "887654321")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 158, 9999999998, "851")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 10, 101, "01")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 15, 1000, "51")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 8, 10, "8")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 55671, 0, "55671")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 17, 17, "71")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 28, 158, "82")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 0, 0, "0")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 625, 10, 12, "01")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 8, 11, "8")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 16, 18, "61")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 28, 999, "82")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 10, 10, "01")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 201, 15, "102")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 15, 25, "51")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 634, 123456790, 8, "234567901")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 7, 11, "7")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 636, 7, 123456790, "7")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 200, 12, "002")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 123456788, 123456787, "887654321")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 17, 16, "71")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 641, 123456786, 123456787, "687654321")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 55672, 1, "25567")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 11, 2147483647, "11")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 55671, 16, "17655")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 199, 999, "991")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 6, 2147483647, "6")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 158, 123456790, "851")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 123456789987654322, 123456789987654321, "223456789987654321")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 199, 12, "991")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
	check(t, 650, 1234567890987654321, 10000000000, "1234567890987654321")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 7, 158, "7")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 1000, 26, "0001")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 55673, 55672, "37655")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 16, 55671, "61")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 2147483647, 6, "4836472147")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 8, 123456790, "8")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 10, 8, "01")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 201, 200, "102")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 29, 999, "92")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 123456790, 123456791, "097654321")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 29, 7, "92")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 123456789, 8, "234567891")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 664, 55672, 11, "27655")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 28, 28, "82")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 28, 99, "82")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 18, 55672, "81")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 671, 123456791, 55671, "197654321")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 29, 123456790, "92")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 7, 28, "7")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 1234567891, 11, "1987654321")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 10, 2147483647, "01")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 123456791, 123456789987654323, "197654321")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 29, 55671, "92")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 123456789987654323, 123456789987654323, "323456789987654321")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 0, 8, "0")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 100, 15, "001")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 12, 999, "21")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 684, 999, 123456788, "999")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 686, 200, 199, "002")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 123456790, 17, "097654321")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 123456787, 123456786, "787654321")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 158, 123456789, "851")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 25, 9999999999, "52")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 1234567891, 28, "1987654321")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 694, 16, 16, "61")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 11, 158, "11")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 696, 123456790, 999, "097654321")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 7, 7, "7")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 123456789, 26, "987654321")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 6, 28, "6")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
	check(t, 700, 999, 28, "999")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 9999999999, 103, "9999999999")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 12, 19, "21")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 28, 998, "82")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 12, 123456789987654323, "21")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 998, 123456790, "899")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 200, 999, "002")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 1000, 17, "0001")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 709, 123456790, 26, "097654321")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 15, 2147483647, "51")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 9, 101, "9")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 713, 123456788, 158, "887654321")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 16, 15, "61")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 10, 18, "01")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 998, 55671, "899")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 55674, 17, "47655")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 98, 8, "89")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 123456790, 123456788, "097654321")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 123456791, 12, "197654321")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 101, 100, "101")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 17, 55671, "71")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 724, 999, 999, "999")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 16, 17, "61")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 29, 9999999998, "92")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 101, 101, "101")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 123456791, 123456791, "197654321")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 999, 1234567889, "999")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 18, 123456791, "81")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 10, 55672, "01")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 55671, 55672, "17655")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 1234567889, 158, "9887654321")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 11, 10000000000, "11")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 1234567891, 8, "3456789112")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 25, 123456790, "52")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 738, 1234567890987654321, 123456791, "1234567890987654321")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 19, 19, "91")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 11, 19, "11")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 123456788, 9999999999, "887654321")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 99, 103, "99")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 9999999998, 123456788, "8999999999")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 18, 27, "81")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 746, 16, 55673, "61")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 748, 25, 1234567890, "52")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 17, 1, "71")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, 1234567890, 98, "0987654321")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 11, 20, "11")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 752, 123456789987654323, 26, "323456789987654321")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 20, 998, "02")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 5, 5, "5")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 758, 12, 100, "21")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 123456789987654321, 123456787, "123456789987654321")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 761, 25, 8, "52")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 10, 1234567890987654321, "01")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 1000, 199, "0001")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 1234567890, 8, "3456789012")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 100, 123456789, "001")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 29, 100, "92")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 28, 100, "82")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 6, 7, "6")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 999, 998, "999")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 123456791, 123456789987654321, "197654321")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 772, 1234567890, 100, "0987654321")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 999, 199, "999")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 10, 123456787, "01")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 123456789987654323, 123456789987654321, "323456789987654321")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 198, 199, "891")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 778, 15, 0, "15")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 123456789, 55671, "987654321")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 1234567890987654320, 1234567890987654321, "0234567890987654321")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 1234567889, 123456789, "9887654321")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 123456790, 55674, "097654321")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 16, 55674, "61")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 99, 55671, "99")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 1234567891, 100, "1987654321")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 123456789987654323, 123456789987654320, "323456789987654321")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 788, 123456789987654323, 123456789987654322, "323456789987654321")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 790, 29, 11, "92")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 10, 20, "01")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 20, 20, "02")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 1234567890987654322, 1234567890987654320, "2234567890987654321")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 103, 28, "301")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 25, 123456788, "52")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 19, 10, "91")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 798, 26, 100, "62")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 6, 2147483646, "6")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 801, 29, 158, "92")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 9, 1234567890987654321, "9")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 804, 123456788, 1234567890987654322, "887654321")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 2147483647, 201, "7463847412")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 11, 26, "11")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 123456788, 123456789987654321, "887654321")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 102, 198, "201")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 123456786, 15, "687654321")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 7, 8, "7")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 20, 27, "02")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 100, 1234567890, "001")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 814, 18, 17, "81")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 10000000000, 100, "00000000001")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 17, 29, "71")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 8, 123456789987654321, "8")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 123456787, 123456790, "787654321")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 1234567888, 1234567888, "8887654321")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 4, 5, "4")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 123456789987654323, 123456790, "323456789987654321")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 823, 29, 29, "92")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 10000000000, 123456787, "00000000001")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 826, 17, 198, "71")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 999, 123456790, "999")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 16, 10, "61")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 46, 45, "64")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 831, 29, 201, "92")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 833, 123456790, 15, "097654321")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 123456791, 101, "197654321")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 1234567890987654322, 29, "2234567890987654321")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 998, 2147483647, "899")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 10000000001, 10000000001, "10000000001")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 123456790, 28, "097654321")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 46, 1234567890987654322, "64")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 123456790, 45, "097654321")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 1234567892, 11, "2987654321")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 843, 18, 4, "81")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 15, 100, "51")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 1234567890987654321, 2147483647, "1234567890987654321")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 123456786, 123456786, "687654321")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 1234567888, 45, "8887654321")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 849, 1000, 9, "0001")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 850, 1234567891, 5, "6789112345")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 45, 1000, "54")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 853, 2147483647, 15, "7463847412")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 5, 99, "5")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 159, 123456789, "951")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 1, 123456789987654323, "1")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 12, 7, "21")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 860, 99, 102, "99")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 862, 24, 9999999998, "42")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 20, 99, "02")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 101, 2147483647, "101")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 19, 11, "91")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 1234567890, 11, "0987654321")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 1234567890, 999, "0987654321")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 12, 123456787, "21")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 1234567888, 999, "8887654321")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 30, 25, "03")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 1, 123456786, "1")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 17, 4, "71")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 11, 27, "11")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 874, 103, 103, "301")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 24, 123456789987654321, "42")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 11, 25, "11")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 878, 46, 2147483647, "64")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 103, 104, "301")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 123456791, 102, "197654321")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 25, 123456789987654323, "52")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 884, 46, 10000000000, "64")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 6, 6, "6")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 123456790, 0, "123456790")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 55671, 11, "17655")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 8, 10000000001, "8")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 890, 7, 25, "7")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 892, 123456789987654323, 1234567888, "323456789987654321")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 4, 4, "4")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 14, 13, "41")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 896, 158, 157, "851")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 200, 100, "002")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 13, 14, "31")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 100, 1234567890987654320, "001")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
	check(t, 900, 1234567890987654322, 26, "2234567890987654321")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 104, 28, "401")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 10, 99, "01")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 101, 102, "101")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 4, 123456789987654321, "4")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 906, 13, 2147483647, "31")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 98, 158, "89")
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 909, 9999999998, 123456787, "8999999999")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 912, 17, 123456790, "71")
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 20, 55675, "02")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 915, 11, 123456789987654321, "11")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 200, 28, "002")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 1234567890987654321, 103, "1234567890987654321")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 919, 55674, 11, "47655")
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 55673, 6, "37655")
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 1234567888, 13, "8887654321")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 923, 46, 46, "64")
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 123456789, 12, "987654321")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 1234567889, 10000000000, "9887654321")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 123456787, 123456788, "787654321")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 7, 55674, "7")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 198, 0, "198")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 1234567888, 40, "8887654321")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 931, 123456789987654322, 28, "223456789987654321")
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 98, 1234567890987654320, "89")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 934, 1, 17, "1")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 123456789987654323, 8, "876543231234567899")
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 26, 1000, "62")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 55672, 17, "27655")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 939, 12, 15, "21")
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 940, 104, 1000, "401")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 1234567890987654321, 11, "9098765432112345678")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 55673, 55674, "37655")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 55675, 26, "57655")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 12, 201, "21")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 946, 103, 102, "301")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 98, 103, "89")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 8, 28, "8")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 55674, 2147483646, "47655")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
	check(t, 950, 0, 1, "0")
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 123456790, 123456787, "097654321")
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 123456790, 123456792, "097654321")
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 55672, 55673, "27655")
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 955, 123456791, 7, "345679112")
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 158, 14, "851")
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 10, 123456789, "01")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 27, 26, "72")
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 24, 24, "42")
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 55674, 55674, "47655")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 962, 998, 123456791, "899")
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 17, 199, "71")
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 965, 1, 7, "1")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 967, 20, 201, "02")
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 0, 12, "0")
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 101, 15, "101")
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 12, 55672, "21")
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 12, 8, "21")
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 123456792, 17, "297654321")
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 974, 198, 15, "891")
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 123456789987654321, 123456789987654323, "123456789987654321")
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, 101, 8, "101")
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, 55676, 1234567890987654323, "67655")
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, 104, 999, "401")
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, 1001, 2147483647, "1001")
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 981, 20, 21, "02")
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, 198, 10000000001, "891")
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, 55671, 98, "17655")
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, 199, 199, "991")
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, 18, 55671, "81")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, 123456792, 123456791, "297654321")
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
}
