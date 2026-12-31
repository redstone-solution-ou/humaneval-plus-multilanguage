package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := LargestDivisor(n)
	if got != expected {
		t.Fatalf("case %d: LargestDivisor(%d) = %d, expected %d", c, n, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 3, 1)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 7, 1)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 10, 5)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 100, 50)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 49, 7)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 2, 1)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 27, 9)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 101, 1)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 235, 47)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 500, 250)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 999, 333)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 1000, 500)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 36, 18)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 72, 36)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 81, 27)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 499, 1)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 234, 117)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 73, 1)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 998, 499)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 35, 7)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 22, 11)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 23, 1)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 1001, 143)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 74, 37)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 236, 118)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 82, 41)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 75, 25)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 99, 33)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 76, 38)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 77, 11)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 24, 12)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 28, 14)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 80, 40)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 238, 119)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 29, 1)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 237, 79)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 56, 28)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 57, 19)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 997, 1)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 30, 15)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 4, 2)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 102, 51)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 37, 1)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 233, 1)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 103, 1)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 78, 39)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 55, 11)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 5, 1)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 58, 29)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 21, 7)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 83, 1)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 25, 5)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 1003, 59)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 996, 498)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 11, 1)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 501, 167)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 34, 17)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 232, 116)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 995, 199)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 231, 77)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 33, 11)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 79, 1)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 502, 251)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 1004, 502)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 54, 27)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 1005, 335)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 1002, 501)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 20, 10)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 230, 115)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 98, 49)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 32, 16)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 31, 1)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 53, 1)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 65, 13)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 59, 1)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 38, 19)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 52, 26)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 19, 1)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 97, 1)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 64, 32)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 12, 6)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 51, 17)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 1006, 503)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 39, 13)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 40, 20)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 60, 30)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 61, 1)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 6, 3)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 96, 48)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 63, 21)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 26, 13)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 104, 52)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 239, 1)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 41, 1)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 88, 44)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 42, 21)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 84, 42)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 503, 1)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 43, 1)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 62, 31)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 18, 9)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 127, 1)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 1321, 1)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 500027, 45457)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 732312, 366156)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 1234567, 9721)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 732313, 23623)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 126, 63)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 500028, 250014)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 1322, 661)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 732314, 366157)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 1234568, 617284)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 1320, 660)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 500029, 1)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 95, 19)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 500030, 250015)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 732311, 1)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 1323, 441)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 1234569, 411523)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 1234566, 617283)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 500031, 166677)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 50, 25)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 732315, 244105)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 1234570, 617285)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 732310, 366155)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 128, 64)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 732309, 244103)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 1324, 662)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 500026, 250013)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 71, 1)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 732316, 366158)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 131, 1)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 125, 25)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 500025, 166675)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 70, 35)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 48, 24)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 47, 1)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 46, 23)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 994, 497)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 69, 23)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 124, 62)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 1234572, 617286)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 1325, 265)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 500024, 250012)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 132, 66)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 1234571, 94967)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 1319, 1)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 94, 47)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 993, 331)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 130, 65)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 992, 496)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 129, 43)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 1318, 659)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 732317, 38543)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 732318, 366159)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 990, 495)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 44, 22)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 989, 43)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 732308, 366154)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 732306, 366153)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 732307, 15581)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 732305, 146461)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 732304, 366152)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 1234565, 246913)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 732303, 244101)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 8, 4)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 732302, 366151)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 92, 46)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 93, 31)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
}
