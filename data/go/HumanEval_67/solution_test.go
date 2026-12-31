package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, n int, expected int) {
	t.Helper()
	result := FruitDistribution(s, n)
	if result != expected {
		t.Fatalf("case %d: FruitDistribution(%q, %d) = %d, expected %d", c, s, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "5 apples and 6 oranges", 19, 8)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "5 apples and 6 oranges", 21, 10)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "0 apples and 1 oranges", 3, 2)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "1 apples and 0 oranges", 3, 2)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "2 apples and 3 oranges", 100, 95)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "2 apples and 3 oranges", 5, 0)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "1 apples and 100 oranges", 120, 19)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "10 apples and 20 oranges", 50, 20)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "3 apples and 4 oranges", 9, 2)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "7 apples and 8 oranges", 30, 15)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "2 apples and 0 oranges", 5, 3)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "0 apples and 0 oranges", 10, 10)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "0 apples and 1 oranges", 1, 0)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "10 apples and 0 oranges", 15, 5)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "3 apples and 5 oranges", 12, 4)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "5 apples and 5 oranges", 12, 2)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "8 apples and 2 oranges", 15, 5)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "2 apples and 0 oranges", 12, 10)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "2 apples and 0 oranges", 30, 28)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "0 apples and 0 oranges", 9, 9)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "0 apples and 1 oranges", 50, 49)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "0 apples and 1 oranges", 15, 14)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "0 apples and 1 oranges", 14, 13)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "0 apples and 0 oranges", 30, 30)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "0 apples and 1 oranges", 10, 9)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "0 apples and 1 oranges", 12, 11)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "10 apples and 20 oranges", 30, 0)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "2 apples and 0 oranges", 13, 11)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "3 apples and 4 oranges", 30, 23)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "8 apples and 2 oranges", 10, 0)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "0 apples and 1 oranges", 2, 1)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "10 apples and 20 oranges", 51, 21)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "3 apples and 5 oranges", 10, 2)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "5 apples and 5 oranges", 15, 5)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "0 apples and 1 oranges", 9, 8)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "0 apples and 1 oranges", 8, 7)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "0 apples and 1 oranges", 13, 12)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "0 apples and 0 oranges", 1, 1)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "7 apples and 8 oranges", 15, 0)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "3 apples and 5 oranges", 51, 43)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "3 apples and 4 oranges", 8, 1)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "3 apples and 5 oranges", 13, 5)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "0 apples and 1 oranges", 51, 50)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "2 apples and 0 oranges", 11, 9)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "10 apples and 0 oranges", 30, 20)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "2 apples and 0 oranges", 14, 12)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "0 apples and 0 oranges", 29, 29)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "10 apples and 20 oranges", 52, 22)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "0 apples and 1 oranges", 4, 3)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "2 apples and 0 oranges", 50, 48)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "2 apples and 0 oranges", 51, 49)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "0 apples and 1 oranges", 11, 10)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "5 apples and 5 oranges", 11, 1)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "2 apples and 0 oranges", 52, 50)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "3 apples and 4 oranges", 12, 5)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "3 apples and 4 oranges", 10, 3)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "10 apples and 0 oranges", 29, 19)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "2 apples and 0 oranges", 3, 1)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "2 apples and 0 oranges", 6, 4)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "3 apples and 5 oranges", 9, 1)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "2 apples and 0 oranges", 29, 27)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "2 apples and 0 oranges", 8, 6)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "0 apples and 0 oranges", 12, 12)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "2 apples and 0 oranges", 10, 8)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "3 apples and 5 oranges", 14, 6)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "2 apples and 0 oranges", 9, 7)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "5 apples and 5 oranges", 13, 3)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "0 apples and 0 oranges", 15, 15)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "3 apples and 4 oranges", 13, 6)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "0 apples and 0 oranges", 14, 14)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "0 apples and 0 oranges", 0, 0)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "3 apples and 4 oranges", 50, 43)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "2 apples and 0 oranges", 15, 13)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "10 apples and 5 oranges", 20, 5)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "3 apples and 7 oranges", 15, 5)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "15 apples and 8 oranges", 30, 7)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "24 apples and 18 oranges", 50, 8)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "50 apples and 50 oranges", 100, 0)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "100 apples and 100 oranges", 200, 0)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "1 apples and 99 oranges", 105, 5)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "99 apples and 1 oranges", 105, 5)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "20 apples and 0 oranges", 25, 5)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "1 apples and 99 oranges", 100, 0)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "99 apples and 1 oranges", 104, 4)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "20 apples and 0 oranges", 199, 179)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "50 apples and 50 oranges", 199, 99)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "1 apples and 99 oranges", 199, 99)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "50 apples and 50 oranges", 200, 100)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "20 apples and 0 oranges", 198, 178)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "24 apples and 18 oranges", 105, 63)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "24 apples and 18 oranges", 100, 58)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "99 apples and 1 oranges", 106, 6)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "3 apples and 7 oranges", 20, 10)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "3 apples and 7 oranges", 25, 15)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "1 apples and 99 oranges", 104, 4)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "97 apples and 1 oranges", 198, 100)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "97 apples and 1 oranges", 105, 7)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "20 apples and 0 oranges", 26, 6)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "3 apples and 7 oranges", 198, 188)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "50 apples and 50 oranges", 105, 5)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "20 apples and 0 oranges", 197, 177)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "50 apples and 50 oranges", 106, 6)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "50 apples and 50 oranges", 104, 4)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "15 apples and 8 oranges", 198, 175)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "0 apples and 0 oranges", 11, 11)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "24 apples and 18 oranges", 106, 64)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "1 apples and 99 oranges", 103, 3)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "99 apples and 1 oranges", 103, 3)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "1 apples and 99 oranges", 197, 97)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "99 apples and 1 oranges", 198, 98)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "97 apples and 1 oranges", 200, 102)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "50 apples and 50 oranges", 103, 3)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "0 apples and 0 oranges", 199, 199)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "15 apples and 8 oranges", 26, 3)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "24 apples and 18 oranges", 49, 7)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "15 apples and 8 oranges", 106, 83)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "20 apples and 0 oranges", 99, 79)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "99 apples and 1 oranges", 197, 97)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "3 apples and 7 oranges", 21, 11)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "3 apples and 7 oranges", 103, 93)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "3 apples and 7 oranges", 101, 91)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "24 apples and 18 oranges", 51, 9)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "100 apples and 100 oranges", 201, 1)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "20 apples and 0 oranges", 50, 30)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "99 apples and 1 oranges", 199, 99)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "20 apples and 0 oranges", 200, 180)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "0 apples and 0 oranges", 106, 106)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "97 apples and 1 oranges", 199, 101)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "3 apples and 7 oranges", 16, 6)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "20 apples and 0 oranges", 27, 7)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "50 apples and 50 oranges", 101, 1)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "97 apples and 1 oranges", 100, 2)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "1 apples and 99 oranges", 106, 6)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "0 apples and 0 oranges", 197, 197)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "20 apples and 0 oranges", 107, 87)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "10 apples and 5 oranges", 21, 6)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "1 apples and 99 oranges", 196, 96)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "24 apples and 18 oranges", 104, 62)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "99 apples and 1 oranges", 102, 2)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "20 apples and 0 oranges", 30, 10)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "1 apples and 99 oranges", 101, 1)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "97 apples and 1 oranges", 107, 9)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "50 apples and 50 oranges", 102, 2)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "24 apples and 18 oranges", 99, 57)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "15 apples and 8 oranges", 197, 174)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "97 apples and 1 oranges", 201, 103)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "15 apples and 8 oranges", 105, 82)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "15 apples and 8 oranges", 100, 77)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "15 apples and 8 oranges", 28, 5)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "0 apples and 0 oranges", 198, 198)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "0 apples and 0 oranges", 50, 50)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "24 apples and 118 oranges", 198, 56)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "97 apples and 1 oranges", 103, 5)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "10 apples and 5 oranges", 51, 36)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "20 apples and 0 oranges", 104, 84)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "24 apples and 118 oranges", 199, 57)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "20 apples and 0 oranges", 31, 11)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "15 apples and 8 oranges", 107, 84)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "10 apples and 5 oranges", 30, 15)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "3 apples and 7 oranges", 106, 96)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "20 apples and 0 oranges", 106, 86)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "24 apples and 18 oranges", 48, 6)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "20 apples and 0 oranges", 48, 28)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "1 apples and 99 oranges", 107, 7)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "20 apples and 0 oranges", 101, 81)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "0 apples and 0 oranges", 200, 200)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "15 apples and 8 oranges", 49, 26)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "1 apples and 99 oranges", 198, 98)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "50 apples and 50 oranges", 197, 97)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "10 apples and 5 oranges", 199, 184)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "3 apples and 7 oranges", 197, 187)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "20 apples and 0 oranges", 196, 176)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "3 apples and 7 oranges", 12, 2)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "3 apples and 7 oranges", 26, 16)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "0 apples and 0 oranges", 25, 25)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "3 apples and 7 oranges", 10, 0)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "15 apples and 8 oranges", 199, 176)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "99 apples and 1 oranges", 101, 1)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "10 apples and 5 oranges", 15, 0)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "15 apples and 8 oranges", 196, 173)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "3 apples and 7 oranges", 22, 12)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "97 apples and 1 oranges", 104, 6)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "24 apples and 118 oranges", 196, 54)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "1 apples and 99 oranges", 102, 2)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "97 apples and 1 oranges", 196, 98)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "24 apples and 18 oranges", 98, 56)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "20 apples and 0 oranges", 105, 85)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "20 apples and 0 oranges", 102, 82)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "99 apples and 1 oranges", 200, 100)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "24 apples and 11 oranges", 49, 14)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "97 apples and 1 oranges", 197, 99)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "24 apples and 118 oranges", 197, 55)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "20 apples and 0 oranges", 28, 8)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "0 apples and 0 oranges", 49, 49)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "0 apples and 0 oranges", 99, 99)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "20 apples and 0 oranges", 201, 181)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "3 apples and 7 oranges", 105, 95)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "10 apples and 5 oranges", 28, 13)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "3 apples and 7 oranges", 27, 17)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "3 apples and 7 oranges", 28, 18)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "15 apples and 8 oranges", 104, 81)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "24 apples and 18 oranges", 199, 157)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "15 apples and 8 oranges", 48, 25)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "0 apples and 0 oranges", 20, 20)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "24 apples and 18 oranges", 196, 154)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "24 apples and 18 oranges", 195, 153)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "24 apples and 18 oranges", 103, 61)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "15 apples and 8 oranges", 99, 76)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "3 apples and 7 oranges", 104, 94)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "10 apples and 5 oranges", 27, 12)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "24 apples and 18 oranges", 97, 55)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "99 apples and 1 oranges", 196, 96)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "10 apples and 5 oranges", 101, 86)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "15 apples and 8 oranges", 103, 80)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "24 apples and 11 oranges", 107, 72)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "15 apples and 8 oranges", 108, 85)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "50 apples and 50 oranges", 201, 101)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "10 apples and 5 oranges", 29, 14)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "0 apples and 0 oranges", 105, 105)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "0 apples and 0 oranges", 104, 104)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "10 apples and 5 oranges", 105, 90)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "3 apples and 7 oranges", 17, 7)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "3 apples and 7 oranges", 14, 4)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "10 apples and 5 oranges", 104, 89)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "3 apples and 7 oranges", 29, 19)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "1 apples and 9 oranges", 105, 95)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "15 apples and 8 oranges", 31, 8)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "1 apples and 9 oranges", 31, 21)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "0 apples and 0 oranges", 100, 100)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "3 apples and 7 oranges", 99, 89)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "15 apples and 8 oranges", 32, 9)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "1 apples and 9 oranges", 104, 94)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "1 apples and 9 oranges", 28, 18)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "1 apples and 9 oranges", 49, 39)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "10 apples and 5 oranges", 106, 91)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "3 apples and 7 oranges", 31, 21)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "0 apples and 0 oranges", 31, 31)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "1 apples and 9 oranges", 29, 19)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "0 apples and 0 oranges", 28, 28)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "10 apples and 5 oranges", 19, 4)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "1 apples and 9 oranges", 50, 40)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "99 apples and 1 oranges", 201, 101)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "10 apples and 5 oranges", 22, 7)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "3 apples and 7 oranges", 18, 8)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "1 apples and 9 oranges", 27, 17)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "20 apples and 0 oranges", 100, 80)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "0 apples and 0 oranges", 17, 17)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "0 apples and 0 oranges", 101, 101)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "1 apples and 9 oranges", 14, 4)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "1 apples and 9 oranges", 11, 1)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "0 apples and 0 oranges", 22, 22)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "1 apples and 9 oranges", 101, 91)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "91 apples and 9 oranges", 105, 5)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "10 apples and 5 oranges", 25, 10)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "0 apples and 0 oranges", 16, 16)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "1 apples and 9 oranges", 103, 93)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "3 apples and 7 oranges", 19, 9)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "03 apples and 7 oranges", 19, 9)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "1 apples and 9 oranges", 20, 10)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "10 apples and 5 oranges", 31, 16)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "10 apples and 5 oranges", 16, 1)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "3 apples and 7 oranges", 30, 20)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "0 apples and 0 oranges", 18, 18)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "1 apples and 9 oranges", 26, 16)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "0 apples and 0 oranges", 103, 103)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "1 apples and 9 oranges", 21, 11)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "0 apples and 018 oranges", 103, 85)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "50 apples and 50 oranges", 202, 102)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "10 apples and 5 oranges", 48, 33)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "1 apples and 9 oranges", 10, 0)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "1 apples and 9 oranges", 22, 12)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "10 apples and 5 oranges", 50, 35)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "0 apples and 018 oranges", 105, 87)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "0 apples and 0 oranges", 107, 107)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "0 apples and 018 oranges", 201, 183)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "1 apples and 9 oranges", 19, 9)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "15 apples and 8 oranges", 27, 4)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "1 apples and 9 oranges", 25, 15)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "10 apples and 5 oranges", 18, 3)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "03 apples and 7 oranges", 21, 11)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "10 apples and 5 oranges", 202, 187)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "0 apples and 0 oranges", 13, 13)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "1 apples and 9 oranges", 15, 5)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "0 apples and 0 oranges", 21, 21)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "20 apples and 0 oranges", 29, 9)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "0 apples and 018 oranges", 200, 182)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "0 apples and 018 oranges", 49, 31)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "1 apples and 9 oranges", 201, 191)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "0 apples and 0 oranges", 102, 102)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "0 apples and 018 oranges", 99, 81)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "91 apples and 9 oranges", 103, 3)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "0 apples and 018 oranges", 100, 82)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "99 apples and 1 oranges", 107, 7)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "03 apples and 7 oranges", 20, 10)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "1 apples and 9 oranges", 32, 22)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "0 apples and 018 oranges", 106, 88)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "1 apples and 9 oranges", 13, 3)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "3 apples and 7 oranges", 107, 97)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "15 apples and 8 oranges", 29, 6)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "0 apples and 0 oranges", 48, 48)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "10 apples and 5 oranges", 99, 84)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "03 apples and 7 oranges", 100, 90)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "99 apples and 1 oranges", 108, 8)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "10 apples and 5 oranges", 26, 11)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "91 apples and 9 oranges", 106, 6)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "3 apples and 7 oranges", 202, 192)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "03 apples and 7 oranges", 51, 41)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "0 apples and 018 oranges", 104, 86)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "03 apples and 7 oranges", 18, 8)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "50 apples and 50 oranges", 107, 7)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "10 apples and 5 oranges", 200, 185)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "1 apples and 9 oranges", 12, 2)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "0 apples and 0 oranges", 19, 19)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "1 apples and 9 oranges", 200, 190)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "1 apples and 9 oranges", 18, 8)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "03 apples and 7 oranges", 99, 89)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "1 apples and 9 oranges", 100, 90)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "1 apples and 9 oranges", 48, 38)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "10 apples and 5 oranges", 100, 85)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "91 apples and 9 oranges", 100, 0)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "03 apples and 7 oranges", 98, 88)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "3 apples and 78 oranges", 202, 121)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "03 apples and 7 oranges", 28, 18)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "03 apples and 7 oranges", 52, 42)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "10 apples and 5 oranges", 49, 34)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "03 apples and 7 oranges", 97, 87)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "3 apples and 7 oranges", 51, 41)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "99 apples and 1 oranges", 202, 102)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "0 apples and 0 oranges", 52, 52)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "3 apples and 78 oranges", 99, 18)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "10 apples and 5 oranges", 103, 88)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "15 apples and 8 oranges", 202, 179)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "0 apples and 018 oranges", 20, 2)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "1 apples and 9 oranges", 17, 7)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "020 apples and 018 oranges", 49, 11)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "1 apples and 9 oranges", 99, 89)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "10 apples and 5 oranges", 52, 37)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "03 apples and 7 oranges", 103, 93)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "10 apples and 5 oranges", 17, 2)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "3 apples and 7 oranges", 108, 98)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "3 apples and 7 oranges", 49, 39)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "1 apples and 9 oranges", 16, 6)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "03 apples and 7 oranges", 201, 191)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "1 apples and 9 oranges", 199, 189)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "1 apples and 9 oranges", 30, 20)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "1 apples and 9 oranges", 202, 192)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "100 apples and 100 oranges", 202, 2)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
}
