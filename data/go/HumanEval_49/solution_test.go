package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n, p int, expected int) {
	t.Helper()
	if got := Modp(n, p); got != expected {
		t.Fatalf("case %d: Modp(%d, %d) = %d, expected %d", c, n, p, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 3, 5, 3)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1101, 101, 2)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 0, 101, 1)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 3, 11, 8)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 100, 101, 1)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 30, 5, 4)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 31, 5, 3)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 5, 17, 15)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 10, 23, 12)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 20, 37, 33)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 50, 79, 73)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 100, 89, 2)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 200, 113, 16)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 7, 3, 2)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 12, 7, 1)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 50, 23, 18)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 101, 103, 52)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 20, 20, 16)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 37, 37, 2)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 200, 112, 32)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 19, 19, 2)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 3, 3, 2)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 200, 200, 176)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 79, 79, 2)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 17, 20, 12)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 100, 20, 16)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 100, 3, 1)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 6, 6, 4)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 23, 200, 8)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 78, 79, 1)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 6, 78, 64)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 5, 5, 2)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 6, 19, 7)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 5, 6, 2)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 7, 78, 50)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 113, 112, 32)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 3, 20, 8)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 6, 20, 4)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 7, 101, 27)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 101, 101, 2)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 7, 6, 2)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 5, 200, 32)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 17, 21, 11)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 21, 5, 2)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 10, 10, 4)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 20, 21, 4)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 20, 17, 16)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 17, 100, 72)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 19, 2, 0)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 99, 20, 8)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 17, 17, 2)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 7, 7, 2)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 79, 3, 2)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 6, 10, 4)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 99, 98, 36)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 78, 100, 44)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 79, 112, 16)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 112, 101, 56)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 112, 20, 16)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 19, 6, 2)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 8, 78, 22)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 79, 200, 88)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 112, 113, 1)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 10, 88, 56)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 112, 112, 16)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 12, 101, 56)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 8, 200, 56)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 80, 50, 26)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 113, 113, 2)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 20, 19, 4)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 50, 20, 4)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 12, 4, 0)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 202, 200, 104)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 19, 200, 88)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 98, 4, 0)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 19, 50, 38)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 113, 100, 92)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 8, 100, 56)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 200, 8, 0)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 17, 78, 32)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 37, 80, 32)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 88, 21, 16)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 202, 202, 4)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 10, 17, 4)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 19, 5, 3)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 19, 4, 0)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 36, 200, 136)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 101, 200, 152)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 112, 114, 16)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 88, 97, 36)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 17, 5, 2)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 200, 37, 33)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 100, 18, 16)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 88, 20, 16)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 20, 103, 36)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 6, 21, 1)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 7, 20, 8)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 19, 18, 2)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 21, 103, 72)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 80, 37, 34)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 21, 102, 32)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 36, 7, 1)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 100, 100, 76)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 20, 99, 67)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 36, 101, 78)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 80, 5, 1)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 36, 78, 40)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 234, 101, 70)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 50, 17, 4)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 4321, 1009, 861)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 100000, 7, 2)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 9876, 54321, 31228)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 1000000, 999983, 262144)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 999999, 100019, 54811)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 172870, 530123, 32374)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 1048576, 523, 308)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 523, 1048576, 0)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 233, 101, 35)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 172870, 9876, 2008)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 9875, 54321, 15614)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 172871, 523, 283)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 1009, 17, 2)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 172871, 172871, 2)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 999983, 999983, 2)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 233, 233, 2)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 101, 54321, 29066)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 999984, 999984, 903088)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 1000002, 1000000, 437504)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 50, 9875, 7499)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 172870, 101, 6)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 232, 101, 68)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 523, 523, 2)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 172871, 172870, 123188)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 7, 999999, 128)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 4321, 4321, 3499)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 54321, 17, 2)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 172872, 172871, 4)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 54321, 54321, 33053)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 233, 530123, 447752)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 4321, 999999, 2)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 235, 234, 128)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 1000002, 1000001, 421982)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 233, 234, 32)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 172870, 172871, 1)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 17, 1009, 911)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 1000003, 1000003, 2)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 1000003, 17, 8)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 999999, 172871, 94084)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 172870, 172870, 61594)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 999984, 172871, 110263)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 523, 100000, 28608)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 100019, 172872, 145184)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 9877, 54321, 8135)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 16, 16, 0)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 7, 233, 128)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 18, 235, 119)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 1000002, 1000002, 64)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 101, 530123, 163011)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 999984, 101, 31)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 172871, 235, 8)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 101, 50, 2)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 1000002, 18, 10)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 999984, 999983, 4)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 172869, 172869, 21761)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 524, 523, 4)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 233, 172871, 12294)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 1000000, 172871, 15297)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 999984, 235, 61)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 999999, 999999, 399680)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 101, 1000000, 410752)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 232, 232, 24)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 172871, 172869, 87044)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 9877, 9877, 4622)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 1000000, 524, 84)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 1000001, 7, 4)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 1048576, 524, 172)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 51, 50, 48)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 530123, 530123, 146627)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 9877, 9875, 7897)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 522, 524, 4)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 7, 9877, 128)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 9876, 9876, 4096)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 999984, 999999, 822277)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 530123, 9877, 6332)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 999984, 999985, 469736)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 1000003, 523, 432)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 172869, 172871, 86436)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 999984, 999998, 635826)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 4321, 233, 1)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 9877, 9876, 8192)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 999999, 18, 8)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 1000000, 1000000, 109376)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 172871, 530123, 64748)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 9874, 9875, 7159)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 523, 99999, 95825)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 1000003, 54321, 25463)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 9, 1000001, 512)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 172872, 1009, 1)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 54323, 523, 260)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 235, 1009, 278)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 522, 999983, 842301)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 233, 9877, 2314)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 1000000, 999999, 799360)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 9875, 530123, 444663)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 9877, 54322, 51398)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 231, 231, 134)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 18, 9875, 5394)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 172869, 18, 8)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 1000000, 172870, 143246)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 522, 100000, 14304)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 524, 1009, 225)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 530124, 530123, 293254)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 234, 16, 0)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 102, 1000000, 821504)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 51, 1009, 205)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 18, 172869, 89275)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 51, 51, 8)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 9875, 172871, 67654)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 1000003, 1000002, 128)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 523, 524, 8)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 17, 172872, 131072)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 523, 1048577, 8)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 522, 17, 4)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 99999, 99999, 86777)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 530122, 231, 37)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 234, 999984, 686224)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 8, 9877, 256)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 999983, 999984, 951536)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 9, 101, 7)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 7, 999984, 128)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 232, 530122, 170680)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 523, 172869, 119651)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 999999, 19, 18)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 9875, 99999, 31784)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 54320, 54321, 43687)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 233, 999985, 286997)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 522, 9876, 2680)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 4322, 172869, 148402)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 16, 9875, 6286)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 17, 9877, 2671)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 522, 9877, 1534)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 232, 999984, 421552)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 172870, 9875, 9674)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 9875, 9875, 4443)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 54322, 7, 2)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 172870, 172869, 43522)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 4320, 1009, 935)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 1000001, 524, 168)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 530122, 19, 16)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 54322, 4321, 2150)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 19, 17, 8)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 54323, 530124, 470600)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 233, 9878, 5002)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 54323, 232, 8)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 172869, 4322, 1960)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 4320, 999984, 337744)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 9878, 9875, 5919)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 52, 51, 16)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 1000001, 1000000, 218752)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 1048577, 1000001, 600001)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 54322, 1000000, 106304)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 530122, 530123, 338375)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 8, 530122, 256)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 7, 1000001, 128)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 100019, 172871, 144745)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 9876, 523, 444)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 1048576, 1009, 993)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 4322, 530123, 229673)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 6, 100000, 64)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 172871, 18, 14)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 232, 522, 430)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 1000000, 18, 16)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 9877, 9878, 9302)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 524, 51, 16)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 1009, 233, 142)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 172872, 1010, 226)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 6, 530123, 64)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 1009, 234, 2)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 523, 172870, 828)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 18, 524, 144)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 530123, 1009, 692)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 100019, 100019, 2)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 9875, 524, 348)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 1048576, 4322, 44)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 9874, 999983, 711984)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 530124, 9875, 3091)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 54320, 101, 95)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 172870, 1048577, 1047553)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 1048577, 54322, 52340)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 1000001, 999984, 444272)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 19, 9, 2)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 233, 100, 92)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 1000001, 1000001, 210991)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 9878, 9877, 9244)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 234, 235, 204)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 1048576, 100019, 32370)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 19, 1000001, 524288)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 9874, 9874, 4)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 19, 10, 8)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 54320, 1010, 196)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 1000000, 9877, 443)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 234, 1000001, 295394)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 1000000, 999984, 722128)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 232, 172872, 105352)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 1000000, 4320, 3616)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 19, 524, 288)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 172871, 1009, 505)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 1000002, 1000003, 1)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 235, 100000, 94368)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 4320, 4320, 1216)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 8, 232, 24)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 523, 999985, 857523)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 100019, 530122, 323788)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 19, 235, 3)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 1009, 1009, 2)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 101, 1009, 328)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 54321, 100, 52)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 236, 236, 16)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 1000001, 530123, 350858)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 172871, 6, 2)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 4322, 1010, 784)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 172872, 172872, 151264)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 9876, 18, 10)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 235, 236, 8)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 50, 523, 10)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 9876, 999983, 847970)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 172873, 172872, 129656)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 234, 233, 4)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 19, 100, 88)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 18, 18, 10)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 172870, 172868, 52564)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 172873, 1009, 2)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 1048577, 4322, 88)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 19, 9875, 913)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 522, 522, 100)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 999983, 530123, 72289)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 530123, 524, 504)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 999998, 999999, 199840)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 523, 17, 8)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 18, 1000001, 262144)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 172868, 235, 1)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 1000002, 530122, 284714)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 172869, 232, 40)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 4320, 233, 117)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 7, 999983, 128)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 172869, 9875, 4837)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 18, 523, 121)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 101, 999999, 598721)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 8, 54321, 256)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 9875, 1048577, 1015809)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 172869, 172870, 117232)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 9877, 233, 126)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 10, 999983, 1024)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 525, 9877, 2395)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 9878, 9874, 64)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 99999, 9877, 995)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 4321, 999985, 870032)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 52, 172872, 57472)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 17, 172873, 131072)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 999984, 530122, 60602)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 1009, 4320, 2432)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 999985, 999983, 8)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 530122, 100019, 63375)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 999998, 18, 4)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 172872, 530122, 399484)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 522, 9875, 7804)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 1000000, 54322, 45474)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 172871, 172872, 75632)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 1009, 235, 147)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 99999, 523, 3)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 99999, 1048576, 0)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 19, 4322, 1326)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 1000000, 525, 226)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 4319, 4320, 608)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 525, 17, 15)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 530124, 999997, 579114)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 522, 54322, 19786)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 54323, 9877, 3714)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 522, 530124, 295660)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 9875, 530124, 484964)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 523, 18, 2)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 172868, 172868, 142792)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 54323, 231, 74)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 100000, 100000, 9376)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 999984, 7, 1)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 172873, 19, 2)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 9876, 9877, 2311)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 172871, 999983, 589981)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 18, 19, 1)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 233, 236, 120)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 4320, 50, 26)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 234, 9878, 126)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 999985, 172871, 47655)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 1048576, 1048576, 0)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 102, 54322, 23040)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 999997, 100019, 88717)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 4318, 4320, 2464)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 238, 236, 64)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 101, 52, 32)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 4322, 1009, 713)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 999997, 18, 2)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 999985, 8, 0)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 1048577, 49, 32)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 19, 102, 8)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 4323, 999985, 480173)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 1011, 1010, 28)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 999984, 18, 10)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 1048576, 1048575, 65536)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 231, 530122, 85340)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 172868, 172869, 97315)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 4323, 4320, 1088)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 8, 999999, 256)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 999998, 999998, 394018)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 9877, 4320, 3872)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 54322, 54322, 17956)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 525, 525, 407)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 525, 524, 32)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 100019, 232, 8)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 102, 9876, 7708)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 233, 102, 2)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 9877, 999998, 598552)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 4321, 1000001, 193504)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 9877, 999983, 695957)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 522, 100001, 39934)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 525, 54323, 14199)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 16, 20, 16)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 10, 236, 80)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 4318, 19, 5)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 7, 232, 128)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 999984, 232, 168)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 9875, 9877, 6094)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 100000, 236, 20)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 100018, 100019, 1)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 1000002, 54322, 18930)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 172869, 172868, 112716)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 100018, 172873, 151950)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 999985, 52, 28)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 99, 54321, 34427)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 9878, 17, 13)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 20, 18, 4)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 233, 172872, 37832)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 1048577, 1048577, 131072)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 236, 102, 16)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 16, 6, 4)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 1000002, 999984, 888544)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 1000002, 100000, 37504)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 999983, 172870, 136558)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 9878, 9878, 8726)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 232, 17, 1)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 1011, 1009, 8)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 234, 530124, 6028)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 238, 99, 25)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 530122, 530122, 193438)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 100000, 172871, 3224)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 999997, 16, 0)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 999985, 172872, 137720)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 100018, 100018, 6970)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 530124, 530124, 440812)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 9, 4322, 512)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 999997, 17, 15)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 231, 523, 370)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 16, 999997, 65536)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 9875, 52, 20)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 1011, 9878, 2686)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 172870, 100000, 15424)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 102, 4321, 709)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 100019, 530123, 206135)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 999983, 9875, 783)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 530123, 521, 476)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 18, 20, 4)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 1008, 1009, 1)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 1000002, 525, 379)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 530123, 530124, 485468)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 172870, 9878, 4170)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 100000, 6, 4)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 524, 524, 16)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 52, 1000001, 775373)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 172873, 236, 220)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 10, 234, 88)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 236, 172874, 17000)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 10, 1000001, 1024)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 9875, 9876, 2048)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 1009, 18, 2)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 19, 1048577, 524288)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 999984, 1009, 404)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 9875, 9874, 8)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 18, 231, 190)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 172873, 1048576, 0)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 999983, 172871, 141567)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 4322, 1048576, 0)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 99999, 9878, 5176)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 233, 232, 48)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 4322, 172870, 164844)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 19, 1000002, 524288)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 54319, 54320, 51088)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 7, 8, 0)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 999985, 999986, 554894)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 100000, 9, 7)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 50, 50, 24)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 530121, 530122, 361780)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 1010, 100018, 93142)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 238, 238, 30)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 999984, 100001, 94583)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 172871, 1010, 618)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 100000, 524, 324)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 1008, 18, 10)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 524, 18, 4)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 9, 530122, 512)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 16, 82, 18)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 1009, 16, 0)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 52, 522, 484)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 100001, 172871, 6448)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 54323, 530123, 217500)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 172873, 172873, 131072)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 100018, 233, 204)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 530122, 7, 2)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 4321, 4319, 1129)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 52, 17, 16)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 1000001, 999998, 152150)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 100001, 100001, 2048)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 231, 1000003, 244291)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 100, 1011, 832)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 100000, 999985, 942811)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 524, 999999, 321304)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 54321, 172871, 70372)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 18, 999984, 262144)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 9, 9, 8)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 54322, 172873, 125549)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 172869, 100001, 37802)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 235, 9878, 252)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 237, 236, 32)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 999986, 9875, 6264)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 77, 1010, 162)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 172871, 999999, 227273)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 232, 4322, 2808)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 17, 4320, 1472)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 18, 1009, 813)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 172873, 172874, 51014)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 172871, 524, 224)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 100001, 1048576, 0)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 100, 16, 0)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 19, 999986, 524288)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 525, 523, 8)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 54318, 172873, 126697)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 1000003, 530122, 39306)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 1009, 9, 2)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 77, 172871, 120876)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 1008, 234, 118)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 9, 521, 512)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 9874, 530124, 507544)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 52, 1000002, 189256)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 9875, 54319, 19299)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 234, 54320, 7904)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 54323, 522, 356)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 100, 999984, 493216)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 9877, 530124, 349484)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 100, 999997, 646266)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 231, 8, 0)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 524, 17, 16)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 54320, 54322, 31650)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 4320, 523, 81)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 1000000, 999986, 21154)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 51, 1011, 512)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 4322, 100019, 30896)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 18, 9874, 5420)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 522, 521, 4)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 1000002, 4323, 598)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 54323, 54322, 35912)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 52, 52, 16)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 172870, 1000004, 8576)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 16, 1009, 960)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 82, 82, 4)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 999998, 524, 152)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 9874, 54321, 7807)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 231, 54322, 35580)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 4318, 54321, 38119)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 100018, 999986, 82976)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 4322, 232, 96)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 1000002, 172872, 114472)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 4322, 4322, 4)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 999986, 1048576, 0)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 54318, 231, 190)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 234, 524, 220)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 54318, 4319, 491)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 8, 8, 0)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 530122, 9877, 3166)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 521, 233, 117)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 172869, 54321, 11051)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 1000004, 1000001, 687927)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 999983, 530122, 295362)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 54322, 54319, 16)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 8, 172869, 256)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 530121, 530121, 287684)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 51, 54319, 8727)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 1011, 1048576, 0)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 4319, 9875, 8163)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 172870, 4323, 1684)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 17, 530124, 131072)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 1048576, 1048577, 65536)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 1048578, 1048577, 262144)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 172872, 18, 10)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 172873, 999997, 847027)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 100001, 4322, 1676)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 100018, 1008, 16)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 0, 1, 0)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 1, 1, 0)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 0, 2, 1)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 1, 2, 0)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 2, 2, 0)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 99, 2, 0)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 100, 2, 0)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 2, 1, 0)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 0, 100, 1)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 50, 1000000, 842624)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 99999, 100000, 54688)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 234, 523, 345)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 999999, 1048576, 0)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 530123, 234, 176)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 99997, 100000, 88672)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 99997, 9877, 2718)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 99997, 9878, 1294)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 99997, 99997, 82968)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 999999, 999983, 131072)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 1048577, 172870, 70352)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 99999, 100019, 17558)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 234, 100, 84)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 101, 523, 200)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 99998, 99997, 65939)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 7, 100, 28)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 17, 234, 32)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 54321, 172870, 147012)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 999983, 99997, 73621)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 17, 999984, 131072)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 9876, 54322, 52860)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 530124, 234, 118)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 50, 100019, 97608)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 99997, 523, 393)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 17, 99997, 31075)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 99999, 100020, 84728)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 999982, 999982, 11412)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 100, 7, 2)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 100000, 9876, 1696)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 54322, 100, 4)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 16, 999984, 65536)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 1000000, 1000001, 605496)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 99, 7, 1)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 999998, 100019, 77415)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 530124, 235, 6)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 234, 234, 64)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 9878, 1048576, 0)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 530124, 9878, 7276)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 7, 234, 128)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 98, 99, 58)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 530123, 54321, 22604)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 100, 99, 34)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 1000000, 234, 16)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 16, 523, 161)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 4321, 99997, 60213)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 1048576, 530123, 3903)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 999985, 999984, 806192)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 172870, 999998, 425228)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 101, 530122, 166814)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 999982, 524, 208)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 999983, 524, 416)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 99, 101, 51)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 999998, 9878, 2896)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 530123, 235, 3)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 1048576, 999982, 374496)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 530123, 99997, 61421)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 8, 7, 4)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 54322, 530125, 496429)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 999982, 4321, 2768)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 76, 100000, 19136)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 7, 523, 128)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 99999, 16, 0)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 54322, 234, 88)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 999982, 999983, 1)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 101, 100, 52)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 530122, 524, 252)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 1048575, 46, 24)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 99999, 15, 8)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 999998, 76, 28)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 99, 100, 88)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 9876, 1010, 586)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 99998, 100000, 77344)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 101, 99998, 56946)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 999981, 4321, 1384)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 1000000, 233, 71)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 9877, 1048576, 0)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 100020, 9878, 3576)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 17, 1000000, 131072)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 523, 522, 200)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 100, 9876, 4396)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 54322, 99997, 68367)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 999981, 1048577, 1048575)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 54322, 54321, 11785)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 100000, 233, 23)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 4321, 999983, 879703)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 1048575, 99, 98)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 98, 101, 76)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 530123, 99996, 2048)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 98, 98, 18)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 999981, 4320, 512)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 523, 99997, 44823)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 1048579, 1048577, 524288)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 99996, 99997, 41484)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 522, 523, 1)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 15, 54321, 32768)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 98, 1048577, 262144)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 17, 999999, 131072)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 522, 1000000, 114304)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 54321, 1000000, 553152)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 999999, 100020, 80408)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 99, 999981, 27431)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 233, 54322, 33676)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 530124, 99997, 22845)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 9876, 522, 226)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 999998, 530122, 514784)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 100019, 4321, 2473)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 99996, 9877, 1359)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 999985, 999985, 939472)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 100020, 54322, 42900)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 16, 9878, 6268)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 1048576, 234, 16)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 235, 999998, 34814)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 530123, 100, 8)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 234, 999999, 898507)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 9876, 1048577, 983041)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 235, 46, 16)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 15, 9878, 3134)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 15, 523, 342)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 999999, 100018, 56028)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 523, 99, 74)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 100020, 99, 1)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 97, 172870, 156742)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 235, 999999, 797015)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 101, 234, 32)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 8, 99, 58)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 1048575, 1048575, 32768)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 530122, 99996, 1024)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 999999, 4321, 3173)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 100, 999981, 54862)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 76, 76, 16)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 99997, 98, 72)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 1048576, 9876, 3376)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 521, 1000000, 57152)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 999999, 234, 8)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 530124, 530125, 334716)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 54321, 4320, 3392)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 1048574, 172870, 8794)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 1048578, 1048576, 0)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 530124, 1048575, 16)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 1048576, 7, 2)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 1048576, 9877, 1990)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 9879, 9878, 7574)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 99998, 530122, 371226)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 9876, 524, 172)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 524, 172870, 1656)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 4320, 99997, 80105)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 233, 1000000, 598592)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 16, 1048576, 65536)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 54322, 1048576, 0)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 98, 97, 4)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 9878, 530123, 376566)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 523, 54321, 53753)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 7, 172870, 128)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 99998, 1048576, 0)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 4320, 99999, 1)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 1011, 99997, 46121)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 46, 235, 189)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 999983, 99999, 90167)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 999998, 172870, 165464)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 1000000, 999982, 641166)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 100020, 50, 26)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 100020, 1048576, 0)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 101, 99997, 42062)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 530125, 999982, 571348)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 1048575, 100001, 88395)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 4321, 1011, 158)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 9878, 521, 391)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 1011, 1011, 8)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 54322, 99998, 73806)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 1010, 1010, 14)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 1048576, 522, 16)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 530122, 99995, 88874)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 1000000, 100020, 60796)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 97, 98, 58)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 172871, 9878, 8340)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 101, 9878, 7086)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 9876, 1048575, 65536)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 9876, 530125, 357261)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 54321, 100001, 19637)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 999999, 530122, 499446)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 234, 999998, 517406)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 99997, 530125, 63172)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 235, 99997, 71157)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 234, 530125, 308309)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 15, 101, 44)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 530122, 522, 196)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 1000001, 172872, 143672)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 54322, 999984, 85936)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 530125, 54321, 36095)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 530122, 100, 4)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 88, 88, 80)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 99999, 999983, 302459)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 1048577, 9878, 8730)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 530124, 99999, 81073)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 16, 1048577, 65536)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 172870, 100019, 28531)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 1048576, 99995, 65536)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 1000001, 234, 32)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 17, 999985, 131072)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 99999, 4321, 2454)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 233, 99996, 20000)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 1048577, 9877, 3980)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 100021, 100021, 6470)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 97, 9878, 7234)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 100021, 54322, 31478)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 100021, 99996, 30968)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 7, 54321, 128)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 530122, 9878, 6758)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 521, 17, 2)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 100019, 1048578, 8)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 1048574, 1048574, 4)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 235, 1000000, 394368)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 521, 521, 2)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 1010, 8, 0)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 530122, 172871, 41529)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 1000000, 15, 1)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 1048581, 1048580, 512)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 235, 8, 0)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 97, 76, 52)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 99998, 172872, 66784)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 4319, 99999, 50000)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 9878, 54321, 16270)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 46, 1048575, 64)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 98, 999981, 513706)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 98, 100018, 43990)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 99996, 100000, 94336)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 235, 521, 10)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 100020, 100020, 64276)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 17, 1048578, 131072)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 99998, 99998, 4)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 530124, 100000, 13216)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 523, 1048575, 8)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 522, 999985, 928754)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 14, 15, 4)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 999986, 999983, 16)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 99997, 97, 44)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 233, 523, 434)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 999985, 1048574, 32768)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 99995, 99998, 25000)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 100000, 100001, 1024)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 1048578, 1048578, 64)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 99999, 1048578, 1048574)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 1048574, 100020, 42064)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 99997, 1048576, 0)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 1048576, 100001, 76789)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 4321, 99999, 2)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 99996, 99996, 40)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 17, 99998, 31074)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 234, 530123, 365381)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 530122, 1048576, 0)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 1048577, 1048576, 0)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 97, 99996, 8972)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 522, 54321, 54037)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 9879, 1048580, 32768)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 4320, 100000, 76576)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 999983, 100000, 81408)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 9876, 77, 64)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 101, 99, 68)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 98, 4321, 3015)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 98, 9876, 3568)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 1048574, 999998, 32008)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 235, 99999, 23420)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 16, 9879, 6262)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 99998, 234, 4)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 100018, 100000, 62144)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 17, 99999, 31073)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 15, 50, 18)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 99999, 99998, 8)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 530122, 530121, 45247)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 172872, 4321, 2640)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 100019, 100020, 82148)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 235, 235, 173)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 49, 50, 12)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 100000, 14, 2)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 99996, 16, 0)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 999984, 100019, 19558)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 233, 524, 372)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 76, 523, 144)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 100021, 530122, 234908)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 99, 99997, 60514)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 100020, 100021, 3235)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 1048580, 99995, 48626)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 523, 999983, 684619)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 54321, 233, 16)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 1010, 101, 14)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 234, 232, 96)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 100018, 232, 120)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 100, 98, 72)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 100, 99998, 78472)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 100020, 9879, 9868)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 100020, 1048577, 1048576)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 76, 9878, 438)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 77, 9876, 380)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 76, 99999, 93580)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 50, 49, 11)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 99996, 999999, 49960)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 100020, 1048578, 16)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 1048576, 999983, 496454)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 99999, 102, 26)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 4321, 530123, 379898)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 1048577, 1048578, 32)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 46, 530122, 17144)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 1048574, 100019, 58102)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 530125, 99, 65)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 999999, 1000000, 554688)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 1010, 999986, 572628)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 235, 530123, 200639)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 999981, 54322, 26008)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 9879, 9880, 3128)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 88, 89, 1)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 1000000, 54321, 9973)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 999981, 999981, 512)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 4319, 999982, 3976)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 76, 530125, 397136)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 1048575, 1048576, 0)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 47, 47, 2)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 101, 102, 32)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 1048579, 100, 88)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 530122, 101, 77)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 100002, 100001, 4096)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 9876, 4319, 1527)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 1011, 521, 196)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 54321, 54322, 8978)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 7, 100017, 128)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 4320, 9876, 1252)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 99999, 9876, 848)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 97, 97, 2)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 99999, 1048579, 481790)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 9880, 100000, 14176)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 999985, 522, 452)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 54320, 54320, 47856)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 234, 97, 47)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 76, 234, 16)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 89, 89, 2)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 7, 97, 31)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 99996, 172870, 31876)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 9879, 999999, 760040)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, 1048575, 999985, 926108)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 999984, 99999, 80335)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 15, 1000001, 32768)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 530122, 100021, 90415)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, 17, 523, 322)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, 9876, 999981, 444943)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 530122, 523, 376)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 999985, 98, 30)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 98, 530124, 384556)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 999986, 999982, 182592)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 46, 46, 4)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 1048580, 1048580, 256)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, 16, 524, 36)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 101, 7, 4)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, 530125, 47, 12)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 999999, 999984, 861056)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, 100, 100018, 75942)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, 1048574, 88, 16)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 54320, 1048578, 262144)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 1012, 1011, 16)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 9878, 7, 4)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 14, 54321, 16384)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 172871, 100019, 57062)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 96, 172870, 164806)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, 4318, 1048576, 0)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 89, 100000, 62112)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, 530122, 999983, 528756)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, 1048575, 99997, 61739)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, 235, 530125, 86493)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, 8, 236, 20)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, 999981, 172870, 163792)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, 89, 54322, 18676)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, 530125, 530124, 351500)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, 47, 89, 8)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, 100002, 999998, 346584)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, 1048581, 46, 18)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, 76, 530123, 203476)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, 1048576, 521, 228)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, 7, 9880, 128)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
}
