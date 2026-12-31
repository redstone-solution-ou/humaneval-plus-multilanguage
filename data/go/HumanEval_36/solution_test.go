package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected int) {
	t.Helper()
	got := FizzBuzz(n)
	if got != expected {
		t.Fatalf("case %d: FizzBuzz(%d) = %d, expected %d", c, n, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 50, 0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 78, 2)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 79, 3)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 100, 3)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 200, 6)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 4000, 192)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 10000, 639)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 100000, 8026)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 1, 0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 10, 0)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 20, 0)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 30, 0)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 70, 0)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 71, 0)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 72, 0)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 73, 0)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 74, 0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 75, 0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 31, 0)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 69, 0)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 9, 0)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 77, 0)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 76, 0)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 8, 0)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 2, 0)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 21, 0)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 68, 0)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 22, 0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 29, 0)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 23, 0)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 32, 0)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 3, 0)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 11, 0)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 33, 0)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 19, 0)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 86, 3)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 7, 0)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 12, 0)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 4, 0)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 28, 0)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 6, 0)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 60, 0)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 85, 3)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 5, 0)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 80, 3)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 61, 0)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 59, 0)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 62, 0)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 63, 0)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 84, 3)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 18, 0)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 27, 0)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 81, 3)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 64, 0)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 26, 0)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 83, 3)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 82, 3)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 13, 0)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 66, 0)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 24, 0)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 34, 0)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 43, 0)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 42, 0)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 14, 0)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 65, 0)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 67, 0)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 94, 3)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 25, 0)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 51, 0)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 17, 0)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 52, 0)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 41, 0)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 40, 0)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 16, 0)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 58, 0)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 15, 0)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 555555, 43688)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 303, 10)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 12345, 747)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 2000, 95)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 9999, 639)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 123456, 9487)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 304, 10)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 9998, 639)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 12344, 747)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 302, 10)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 12346, 747)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 12347, 747)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 12348, 747)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 12343, 747)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 123455, 9487)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 123454, 9487)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 555554, 43688)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 123453, 9487)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 10001, 639)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 301, 10)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 123457, 9487)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 12341, 747)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 1999, 95)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 12342, 747)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 123452, 9487)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 555556, 43688)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 9997, 638)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 92, 3)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 90, 3)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 91, 3)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 123451, 9487)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 93, 3)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 12350, 747)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 555552, 43688)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 12351, 747)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 555551, 43688)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 123458, 9487)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 9996, 638)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 12352, 747)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 555550, 43688)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 555557, 43688)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 12340, 747)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 10002, 639)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 555553, 43688)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 555558, 43688)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 44, 0)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 12349, 747)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 555549, 43688)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 45, 0)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 123459, 9487)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 12339, 747)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 305, 10)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 49, 0)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 300, 10)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 555559, 43688)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 555560, 43688)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 123460, 9487)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 95, 3)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 1000, 47)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 2001, 95)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 2002, 95)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 2004, 95)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 1998, 95)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 2003, 95)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 53, 0)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 54, 0)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 2005, 95)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 555561, 43688)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 1997, 95)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 55, 0)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 48, 0)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 555562, 43688)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 1996, 95)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 47, 0)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 306, 10)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 307, 10)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
}
