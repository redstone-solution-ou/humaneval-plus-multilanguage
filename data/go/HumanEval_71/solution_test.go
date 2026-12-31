package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, sideA, sideB, sideC, expected float64) {
	t.Helper()
	result := TriangleArea(sideA, sideB, sideC)
	if !(math.Abs(result-expected) <= 1e-06+1e-7*math.Abs(expected)) {
		t.Fatalf("case %d: TriangleArea(%v, %v, %v) = %v, expected %v", c, sideA, sideB, sideC, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 3.0, 4.0, 5.0, 6.0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1.0, 2.0, 10.0, -1.0)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 4.0, 8.0, 5.0, 8.18)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 2.0, 2.0, 2.0, 1.73)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 1.0, 2.0, 3.0, -1.0)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 10.0, 5.0, 7.0, 16.25)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 2.0, 6.0, 3.0, -1.0)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 1.0, 1.0, 1.0, 0.43)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 2.0, 2.0, 10.0, -1.0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 8.0, 9.0, 15.0, 29.93)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 10.0, 12.0, 15.0, 59.81)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 7.0, 7.0, 10.0, 24.49)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 3.6, 4.8, 6.1, 8.63)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 8.0, 15.0, 17.0, 60.0)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 6.0, 8.0, 10.0, 24.0)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 5.0, 5.0, 8.0, 12.0)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 9.0, 12.0, 15.0, 54.0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 7.0, 24.0, 25.0, 84.0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 2.0, 3.0, 4.0, 2.9)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 24.0, 23.0, 25.0, 248.55)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 7.0, 7.0, 7.0, 21.22)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 3.0, 5.0, 4.0, 6.0)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 24.0, 24.0, 25.0, 256.1)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 9.0, 11.0, 15.0, 49.16)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 6.0, 8.0, 4.0, 11.62)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 3.0, 23.0, 25.0, 26.78)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 2.0, 5.0, 4.0, 3.8)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 8.0, 9.0, 17.0, -1.0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 3.0, 2.0, 3.0, 2.83)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 2.0, 9.0, 2.0, -1.0)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 5.0, 8.0, 8.0, 19.0)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 8.0, 15.0, 2.0, -1.0)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 10.0, 12.0, 3.0, 12.18)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 6.0, 17.0, 4.0, -1.0)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 7.0, 7.0, 11.0, 23.82)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 10.0, 8.0, 7.0, 27.81)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 9.0, 17.0, 17.0, 73.77)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 3.0, 3.0, 4.0, 4.47)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 24.0, 7.0, 5.0, -1.0)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 7.0, 23.0, 17.0, 35.5)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 6.0, 5.0, 10.0, 11.4)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 3.0, 22.0, 25.0, -1.0)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 22.0, 25.0, 25.0, 246.95)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 23.0, 17.0, 17.0, 143.98)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 6.0, 23.0, 10.0, -1.0)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 22.0, 25.0, 22.0, 226.3)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 8.0, 14.0, 2.0, -1.0)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 6.0, 24.0, 23.0, 68.95)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 4.8, 7.091641840978975, 6.1, 14.43)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 7.0, 11.0, 17.0, 24.44)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 12.0, 18.0, 8.0, 38.25)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 3.0, 4.0, 4.0, 5.56)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 12.0, 18.0, 3.0, -1.0)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 2.0, 17.0, 10.0, -1.0)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 24.0, 7.0, 6.0, -1.0)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 4.0, 10.0, 4.0, -1.0)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 6.0, 8.0, 6.0, 17.89)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 15.0, 7.0, 17.0, 52.37)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 2.0, 3.0, 3.0, 2.83)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 10.0, 7.0, 7.0, 24.49)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 8.0, 15.0, 4.0, -1.0)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 24.0, 25.0, 24.0, 256.1)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 2.0, 4.0, 7.0, -1.0)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 25.0, 25.0, 25.0, 270.63)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 7.0, 11.0, 16.0, 31.94)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 6.0, 5.0, 6.0, 13.64)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 5.0, 9.0, 6.0, 14.14)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 2.0, 2.0, 3.0, 1.98)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 4.0, 3.0, 23.0, -1.0)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 9.0, 8.0, 7.0, 26.83)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 16.0, 25.0, 22.0, 173.64)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 2.0, 1.0, 2.0, 0.97)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 3.0, 3.0, 3.0, 3.9)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 6.0, 23.0, 6.0, -1.0)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 1.0, 17.0, 4.0, -1.0)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 12.0, 13.0, 18.0, 77.95)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 18.0, 17.0, 17.0, 129.8)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 8.0, 9.0, 1.0, -1.0)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 8.0, 18.0, 1.0, -1.0)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 13.0, 9.0, 12.0, 52.15)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 7.0, 15.0, 15.0, 51.05)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 10.0, 8.0, 8.0, 31.22)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 9.0, 15.0, 15.0, 64.39)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 12.0, 8.0, 15.0, 47.81)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 10.0, 5.0, 5.0, -1.0)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 11.0, 18.0, 8.0, 26.99)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 12.0, 18.0, 17.0, 98.29)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 7.0, 15.0, 8.0, -1.0)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 4.8, 4.8, 4.8, 9.98)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 7.0, 17.0, 17.0, 58.23)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 9.0, 2.0, 3.0, -1.0)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 1.0, 1.0, 1.0, 0.43)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 8.0, 17.0, 8.0, -1.0)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 6.0, 17.0, 22.0, 31.95)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 9.0, 1.0, 7.0, -1.0)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 9.0, 8.0, 10.0, 34.2)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 6.0, 5.0, 5.0, 12.0)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 4.0, 15.0, 2.0, -1.0)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 25.0, 11.0, 15.0, 44.06)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 15.0, 1.0, 15.0, 7.5)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 5.0, 5.0, 10.0, -1.0)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 16.0, 1.0, 15.0, -1.0)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 6.0, 13.0, 6.0, -1.0)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 5.0, 5.0, 5.0, 10.83)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 3.6, 4.8, 3.961122069986524, 6.99)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 3.961122069986524, 4.8, 4.8, 8.66)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 16.0, 14.0, 18.0, 107.33)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 1.0, 4.0, 11.0, -1.0)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 15.0, 2.0, 15.0, 14.97)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 1.0, 1.0, 3.0, -1.0)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 3.0, 4.0, 7.0, -1.0)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 2.0, 2.0, 5.0, -1.0)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 1.5, 2.5, 3.5, 1.62)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 10000.0, 10000.0, 10000.0, 43301270.19)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 3.0, 3.0, 6.0, -1.0)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 10.0, 10.0, 20.0, -1.0)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 1.5, 2.4, 3.7, 1.11)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 2.0, 2.0, 4.0, -1.0)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 3.0, 4.0, 12.0, -1.0)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 1.5, 2.4, 2.4, 1.71)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 1.0, 20.0, 20.0, 10.0)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 1.5, 2.4, 1.5, 1.08)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 6.0, 10.0, 20.0, -1.0)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 1.0, 1.0, 4.0, -1.0)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 1.5, 2.243582514020111, 1.5, 1.12)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 1.5, 3.7, 2.4, 1.11)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 2.243582514020111, 3.5, 2.243582514020111, 2.46)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 3.0, 4.0, 3.0, 4.47)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 1.5, 2.5, 2.4, 1.75)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 12.0, 10.0, 20.0, 45.6)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 1.3641985205078329, 1.5, 1.3641985205078329, 0.85)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 10.0, 6.0, 20.0, -1.0)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 1.642992027072514, 2.4, 2.4, 1.85)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 3.0, 5.0, 6.0, 7.48)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 1.642992027072514, 2.5, 3.5, 1.88)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 12.0, 1.0, 3.0, -1.0)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 1.0, 2.0, 6.0, -1.0)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 1.5, 1.5, 1.5, 0.97)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 6.0, 10.0, 10.0, 28.62)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 12.0, 1.0, 1.0, -1.0)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 2.4, 1.4196153211881317, 2.4, 1.63)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 2.5, 4.195352879634535, 2.5, 2.85)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 10000.0, 11.0, 12.0, -1.0)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 5.0, 4.0, 6.0, 9.92)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 1.0, 10.0, 20.0, -1.0)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 4.0, 3.0, 10.0, -1.0)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 10.0, 6.0, 19.0, -1.0)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 4.0, 20.0, 4.0, -1.0)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 3.0, 5.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 6.0, 10.0, 6.0, 16.58)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 1.5, 4.0558686746888934, 2.4, -1.0)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 12.0, 10.0, 7.0, 34.98)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 5.0, 12.0, 5.0, -1.0)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 4.0, 4.0, 20.0, -1.0)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 1.5, 3.7, 1.6354243288923729, -1.0)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 4.0, 1.0, 4.0, 1.98)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 12.0, 3.0, 1.0, -1.0)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 1.0, 5.0, 1.0, -1.0)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 20.0, 19.0, 6.0, 57.0)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 1.5, 2.1563641569599024, 4.0558686746888934, -1.0)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 2.0, 4.0, 2.0, -1.0)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 3.0, 10000.0, 7.0, -1.0)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 4.0, 12.0, 4.0, -1.0)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 7.0, 3.0, 6.0, 8.94)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 1.5, 1.642992027072514, 1.5, 1.03)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 2.1563641569599024, 1.4196153211881317, 2.4, 1.51)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 12.0, 10.0, 1.0, -1.0)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 11.0, 6.0, 19.0, -1.0)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 9.0, 6.0, 20.0, -1.0)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 12.0, 12.0, 3.0, 17.86)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 6.0, 4.0, 6.0, 11.31)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 1.642992027072514, 3.4498437377515523, 3.5, 2.77)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 6.0, 20.0, 20.0, 59.32)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 19.0, 12.0, 10.0, 52.39)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 5.0, 4.0, 4.0, 7.81)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 4.0, 10.0, 6.0, -1.0)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 6.0, 10.0, 21.0, -1.0)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 1.0, 21.0, 1.0, -1.0)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 1.5, 1.6608803064021642, 3.7, -1.0)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 1.5, 4.0558686746888934, 2.1678576332328428, -1.0)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 5.0, 11.0, 12.0, 27.5)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 10000.0, 11.0, 20.0, -1.0)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 12.0, 3.0, 3.0, -1.0)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 2.262075142531277, 2.1678576332328428, 1.3641985205078329, 1.43)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 4.0, 7.0, 4.0, 6.78)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 3.0, 12.0, 6.0, -1.0)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 6.0, 3.0, 3.0, -1.0)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 1.5, 3.7, 2.148304047537571, -1.0)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 4.0558686746888934, 2.4, 4.0558686746888934, 4.65)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 1.4196153211881317, 2.4, 2.4, 1.63)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 1.6354243288923729, 2.1563641569599024, 2.560595193053081, 1.75)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 1.5, 1.642992027072514, 2.1678576332328428, 1.23)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 10000.0, 10.0, 20.0, -1.0)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 6.0, 11.0, 12.0, 32.84)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 1.0, 2.0, 4.0, -1.0)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 2.33812767354038, 0.7033385138748636, 2.4, 0.82)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 1.5, 1.1510404896538393, 2.243582514020111, 0.78)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 12.0, 1.0, 2.0, -1.0)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 1.5, 2.5, 1.5, 1.04)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 0.8437220480478858, 4.157230829281458, 2.4, -1.0)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 11.0, 3.0, 11.0, 16.35)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 21.0, 19.0, 6.0, 55.93)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 1.5, 2.4430443203125956, 2.0977671953307357, 1.56)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 1.4196153211881317, 1.4196153211881317, 1.4196153211881317, 0.87)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 6.0, 4.0, 9.0, 9.56)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 20.0, 4.0, 8.0, -1.0)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 21.0, 5.0, 10.0, -1.0)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 13.0, 11.0, 12.0, 61.48)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 18.0, 6.0, 21.0, 50.06)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 5.0, 10000.0, 10000.0, 25000.0)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 2.0, 3.0, 11.0, -1.0)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 2.0, 4.0, 4.0, 3.87)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 0.9326237111951746, 2.4, 2.4, 1.1)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 6.0, 13.0, 3.0, -1.0)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 2.262075142531277, 2.1678576332328428, 0.6542952965279305, 0.71)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 5.0, 12.0, 12.0, 29.34)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 2.084281061132473, 2.5, 0.9326237111951746, 0.94)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 17.0, 6.0, 21.0, 41.95)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 2.0, 3.0, 18.0, -1.0)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 2.0, 1.0, 4.0, -1.0)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 2.5, 3.4498437377515523, 3.7, 4.17)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 1.3641985205078329, 2.243582514020111, 1.5, 1.0)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 4.157230829281458, 4.0558686746888934, 2.4, 4.71)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 1.0, 5.0, 20.0, -1.0)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 20.0, 20.0, 6.0, 59.32)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 2.4430443203125956, 2.4, 1.9698229422274585, 2.18)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 10.0, 20.0, 18.0, 89.8)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 3.0, 6.0, 6.0, 8.71)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 10.0, 13.0, 17.0, 64.81)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 12.0, 13.0, 6.0, 35.89)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 0.622155751870696, 2.084281061132473, 2.5, 0.53)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 10.0, 1.0, 9.0, -1.0)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 10.0, 6.0, 10.0, 28.62)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 21.0, 10.0, 10.0, -1.0)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 11.0, 3.0, 4.0, -1.0)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 9.0, 13.0, 19.0, 51.5)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 1.200314718419552, 1.1926090998134464, 2.7631966786277014, -1.0)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 10000.0, 20.0, 6.0, -1.0)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 2.243582514020111, 1.5, 1.5, 1.12)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 3.0, 10000.0, 6.0, -1.0)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 10.0, 3.0, 2.0, -1.0)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 2.5, 4.442719755691903, 3.7, 4.62)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 6.0, 11.0, 21.0, -1.0)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 12.0, 3.0, 8.0, -1.0)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 6.0, 13.0, 2.0, -1.0)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 2.5, 4.195352879634535, 2.243582514020111, 2.32)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 1.3641985205078329, 2.243582514020111, 1.267558555857357, 0.77)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 2.262075142531277, 2.1678576332328428, 2.262075142531277, 2.15)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 6.0, 10000.0, 6.0, -1.0)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 18.0, 20.0, 21.0, 165.51)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 12.0, 4.0, 6.0, -1.0)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 13.0, 20.0, 20.0, 122.94)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 11.0, 4.0, 4.0, -1.0)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 12.0, 3.0, 17.0, -1.0)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 9999.0, 10000.0, 7.0, 34639.28)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 3.9329677858307948, 2.128791392500959, 1.267558555857357, -1.0)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 4.0558686746888934, 0.7033385138748636, 0.7033385138748636, -1.0)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 2.4, 2.4, 2.4, 2.49)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 3.0, 7.0, 7.0, 10.26)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 21.0, 3.0, 10.0, -1.0)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 12.0, 6.0, 6.0, -1.0)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 19.0, 1.0, 4.0, -1.0)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 10000.0, 10000.0, 10001.0, 43304156.7)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 7.0, 6.0, 5.0, 14.7)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 1.8341166265297297, 1.5, 1.5, 1.09)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 4.0558686746888934, 1.8223871525574837, 4.0558686746888934, 3.6)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 2.3974882322548865, 2.4, 1.9698229422274585, 2.15)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 2.128791392500959, 1.6354243288923729, 2.1563641569599024, 1.62)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 1.3641985205078329, 2.243582514020111, 2.3432505278674434, 1.49)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 9999.0, 6.0, 9999.0, 29997.0)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 5.0, 20.0, 4.0, -1.0)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 12.0, 3.0, 2.0, -1.0)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 19.0, 6.0, 19.0, 56.28)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 2.4, 2.1647966283290505, 2.038421077762675, 2.07)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 1.6608803064021642, 0.6542952965279305, 1.6608803064021642, 0.53)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 6.0, 4.0, 12.0, -1.0)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 3.4498437377515523, 3.7, 3.7, 5.65)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 2.084281061132473, 2.1678576332328428, 0.6542952965279305, 0.68)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 8.0, 10000.0, 6.0, -1.0)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 1.0, 4.0, 4.0, 1.98)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 4.0, 12.0, 12.0, 23.66)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 1.0, 3.0, 4.0, -1.0)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 1.0, 5.0, 2.0, -1.0)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 4.157230829281458, 2.4, 2.4, 2.49)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 9.0, 9.0, 9.0, 35.07)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 3.0, 6.0, 3.0, -1.0)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 6.0, 19.0, 20.0, 57.0)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 1.0, 6.0, 2.0, -1.0)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 11.0, 9.0, 11.0, 45.17)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 4.0, 6.0, 2.0, -1.0)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 9.0, 12.0, 9.0, 40.25)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 2.1647966283290505, 2.4, 2.4, 2.32)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 8.0, 9999.0, 10000.0, 39684.28)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 10.0, 5.0, 9.0, 22.45)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 1.3641985205078329, 0.8706143907765709, 2.243582514020111, -1.0)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 2.0, 5.0, 2.0, -1.0)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 2.0, 3.0, 17.0, -1.0)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 2.128791392500959, 2.243582514020111, 1.5, 1.54)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 6.0, 2.0, 7.0, 5.56)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 1.0, 6.0, 10.0, -1.0)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 8.0, 9.0, 9.0, 32.25)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 1.8271158639570797, 2.262075142531277, 0.6542952965279305, 0.49)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 3.0, 2.0, 11.0, -1.0)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 7.0, 13.0, 2.0, -1.0)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 10.0, 20.0, 3.0, -1.0)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 3.4498437377515523, 2.8483563393502944, 2.33812767354038, 3.3)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 3.0, 19.0, 4.0, -1.0)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 2.0, 10001.0, 2.0, -1.0)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 1.5, 1.9329103191414176, 2.4430443203125956, 1.45)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 1.8271158639570797, 2.262075142531277, 0.686661599347447, 0.54)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 1.3985411647382533, 4.0558686746888934, 2.1678576332328428, -1.0)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 1.5, 2.5, 0.8706143907765709, -1.0)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 3.0, 8.0, 3.0, -1.0)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 8.0, 3.0, 2.0, -1.0)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 9.0, 5.0, 13.0, 16.07)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 21.0, 6.0, 10.0, -1.0)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 2.1678576332328428, 2.1678576332328428, 2.1678576332328428, 2.03)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 0.9426819238709225, 2.33812767354038, 2.33812767354038, 1.08)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 4.0, 10001.0, 13.0, -1.0)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 3.0, 6.0, 4.0, 5.33)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 4.07628098856003, 4.0558686746888934, 4.07628098856003, 7.17)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 2.4, 2.2818215819260073, 2.494614380837856, 2.47)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 10000.0, 17.0, 17.0, -1.0)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 4.0, 18.0, 19.0, 35.62)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 12.0, 6.0, 4.0, -1.0)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 17.0, 3.0, 17.0, 25.4)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 1.5, 1.9329103191414176, 1.9329103191414176, 1.34)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 1.642992027072514, 3.131397785578148, 3.1721622755476457, 2.5)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 10.0, 6.0, 12.0, 29.93)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 13.0, 21.0, 13.0, 80.48)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 21.0, 13.0, 13.0, 80.48)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 11.0, 9.0, 10.0, 42.43)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 18.0, 6.0, 10.0, -1.0)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 21.0, 20.0, 10.0, 98.91)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 20.0, 10.0, 4.0, -1.0)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 10001.0, 12.0, 10001.0, 60005.99)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 12.0, 6.0, 7.0, 14.95)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 1.200314718419552, 0.9463641485630762, 2.7631966786277014, -1.0)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 5.0, 6.0, 6.0, 13.64)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 9999.0, 6.0, 6.0, -1.0)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 11.0, 13.0, 9.0, 48.81)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 1.5, 2.038421077762675, 1.6354243288923729, 1.21)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 10000.0, 1.0, 21.0, -1.0)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 0.8437220480478858, 4.157230829281458, 1.6629322548740264, -1.0)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 12.0, 3.0, 12.0, 17.86)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 2.2430034847370095, 1.200314718419552, 1.5, 0.84)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 20.0, 11.0, 12.0, 56.72)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 11.0, 13.0, 8.0, 43.82)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 3.0, 6.0, 7.0, 8.94)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 1.7425763109349286, 2.036174656564886, 2.036174656564886, 1.6)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 1.0, 21.0, 21.0, 10.5)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 21.0, 4.0, 13.0, -1.0)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 3.0, 19.0, 19.0, 28.41)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 1.0, 3.0, 1.0, -1.0)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 1.6161161492974772, 2.4430443203125956, 1.6161161492974772, 1.29)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 9.0, 4.0, 4.0, -1.0)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 8.0, 2.0, 2.0, -1.0)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 2.5, 0.8706143907765709, 2.5, 1.07)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 17.0, 12.0, 12.0, 72.0)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 4.0, 3.0, 4.0, 5.56)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 4.0558686746888934, 0.7033385138748636, 2.262075142531277, -1.0)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 1.5, 2.4430443203125956, 1.82003153357376, 1.36)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 2.1678576332328428, 1.2865323183268573, 2.1678576332328428, 1.33)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 2.4, 2.2692536905847067, 2.4, 2.4)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 2.1647966283290505, 3.1362954706820205, 0.7547267194279496, -1.0)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 1.0, 5.0, 4.0, -1.0)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 0.6542952965279305, 0.6542952965279305, 0.6542952965279305, 0.19)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 12.0, 11.0, 7.0, 37.95)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 10000.0, 5.0, 10000.0, 25000.0)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 2.1647966283290505, 3.1362954706820205, 3.1362954706820205, 3.19)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 19.0, 13.0, 10.0, 60.79)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 2.5, 4.195352879634535, 4.195352879634535, 5.01)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 9.0, 11.0, 5.0, 22.19)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 4.0, 3.0, 8.0, -1.0)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 3.131397785578148, 2.036174656564886, 2.036174656564886, 2.04)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 1.8942368652837256, 1.5, 3.7, -1.0)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 5.0, 20.0, 20.0, 49.61)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 10001.0, 2.0, 12.0, -1.0)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 9999.0, 6.0, 3.0, -1.0)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 2.374627814375018, 2.1678576332328428, 1.2865323183268573, 1.38)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 1.642992027072514, 3.4498437377515523, 1.1926090998134464, -1.0)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 10001.0, 3.0, 4.0, -1.0)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 19.0, 19.0, 19.0, 156.32)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 1.0, 3.0, 9999.0, -1.0)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 1.6161161492974772, 2.4, 1.6161161492974772, 1.3)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 10.0, 4.0, 10.0, 19.6)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 9999.0, 10000.0, 9999.0, 43295496.59)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 3.0403331185139235, 2.5, 0.9326237111951746, 1.04)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 10.0, 10.0, 4.0, 19.6)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 10001.0, 6.0, 10000.0, 29581.88)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 3.0, 9.0, 3.0, -1.0)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 1.0, 1.0, 12.0, -1.0)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 1.200314718419552, 2.4, 1.4196153211881317, 0.63)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 10000.0, 1.0, 10000.0, 5000.0)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 8.0, 13.0, 3.0, -1.0)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 1.0, 6.0, 11.0, -1.0)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 1.5, 2.2818215819260073, 2.4430443203125956, 1.67)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 2.1678576332328428, 2.1678576332328428, 4.0558686746888934, 1.55)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 1.0, 20.0, 11.0, -1.0)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 3.3846415256380586, 2.7631966786277014, 0.7033385138748636, 0.5)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 12.0, 3.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 9.0, 3.0, 3.0, -1.0)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 2.1563641569599024, 1.7425763109349286, 1.8467976059297913, 1.55)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 10000.0, 10.0, 17.0, -1.0)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 1.6951729635583077, 1.5, 1.3641985205078329, 0.98)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 10000.0, 1.0, 11.0, -1.0)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 1.9419930401569185, 1.5, 1.3641985205078329, 1.02)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 11.0, 10000.0, 11.0, -1.0)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 20.0, 4.0, 20.0, 39.8)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 9999.0, 10.0, 9999.0, 49994.99)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 4.0, 4.0, 13.0, -1.0)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 10000.0, 9999.0, 10000.0, 43298383.2)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 5.0, 7.0, 6.0, 14.7)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 1.4196153211881317, 0.9326237111951746, 3.2842576395462033, -1.0)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 5.0, 20.0, 6.0, -1.0)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 3.0, 5.0, 18.0, -1.0)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 0.8437220480478858, 5.3599327367069565, 2.1678576332328428, -1.0)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 2.3974882322548865, 2.4, 2.3974882322548865, 2.49)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 8.0, 3.0, 6.0, 7.64)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 20.0, 2.0, 3.0, -1.0)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 1.3985411647382533, 2.1678576332328428, 2.1678576332328428, 1.43)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 1.3641985205078329, 2.2818215819260073, 2.4430443203125956, 1.53)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 3.7, 4.9453223141324845, 1.6354243288923729, 2.25)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 2.547296836044605, 2.262075142531277, 1.5, 1.68)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 1.3641985205078329, 1.8942368652837256, 2.4430443203125956, 1.29)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 10.0, 5.0, 17.0, -1.0)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 4.0, 17.0, 13.0, -1.0)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 4.0558686746888934, 0.7186421266908659, 0.7033385138748636, -1.0)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 2.1678576332328428, 1.6354243288923729, 4.0558686746888934, -1.0)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 10000.0, 17.0, 10000.0, 84999.97)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 3.0403331185139235, 0.9426819238709225, 2.547296836044605, 1.11)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 1.8617258937082115, 1.5, 1.5, 1.09)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 12.0, 7.0, 6.0, 14.95)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 4.0, 20.0, 20.0, 39.8)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 1.0, 21.0, 11.0, -1.0)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 5.0, 10000.0, 5.0, -1.0)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 4.0, 6.0, 4.0, 7.94)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 18.0, 2.0, 3.0, -1.0)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 1.0, 2.0, 1.0, -1.0)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 2.1678576332328428, 1.2865323183268573, 2.4292543231973256, 1.39)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 2.4, 2.1647966283290505, 1.9329103191414176, 1.98)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 2.4, 4.195352879634535, 4.07628098856003, 4.74)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 2.0, 10000.0, 6.0, -1.0)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 4.0, 3.0, 5.0, 6.0)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 5.0, 2.0, 12.0, -1.0)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 2.4292543231973256, 0.6587933722848219, 2.1678576332328428, 0.69)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 1.5, 4.8599085277703695, 4.8599085277703695, 3.6)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 3.0, 6.0, 1.0, -1.0)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 10001.0, 2.0, 10001.0, 10001.0)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 1.0, 5.0, 19.0, -1.0)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 6.0, 1.0, 2.0, -1.0)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 2.33812767354038, 0.8437220480478858, 1.267558555857357, -1.0)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 2.084281061132473, 0.6542952965279305, 0.6542952965279305, -1.0)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 7.0, 7.0, 12.0, 21.63)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 2.243154383102723, 2.5, 2.243154383102723, 2.33)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 2.0, 2.0, 12.0, -1.0)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 4.8599085277703695, 2.5, 2.4, 0.76)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 2.262075142531277, 2.1678576332328428, 2.1678576332328428, 2.09)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 10.0, 6.0, 2.0, -1.0)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 10000.0, 2.0, 12.0, -1.0)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 2.5736600105589718, 3.4498437377515523, 3.4498437377515523, 4.12)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 4.195352879634535, 4.761807742424063, 4.195352879634535, 8.22)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 7.0, 7.0, 6.0, 18.97)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 5.121265754105029, 1.5, 1.5, -1.0)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 21.0, 3.0, 9.0, -1.0)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 3.9329677858307948, 2.128791392500959, 2.128791392500959, 1.6)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 3.678124396317478, 4.9453223141324845, 1.6354243288923729, 2.19)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 4.9453223141324845, 1.6354243288923729, 3.678124396317478, 2.19)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 16.0, 17.0, 17.0, 120.0)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 1.6354243288923729, 2.8483563393502944, 2.1563641569599024, 1.75)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 2.4292543231973256, 1.3641985205078329, 1.5, 0.92)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 12.0, 10.0, 10.0, 48.0)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 10001.0, 8.0, 7.0, -1.0)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 11.0, 11.0, 4.0, 21.63)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 2.1678576332328428, 3.9329677858307948, 3.9329677858307948, 4.1)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 1.9329103191414176, 3.7, 3.7, 3.45)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 12.0, 12.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 1.5, 1.6354243288923729, 1.6354243288923729, 1.09)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 1.3641985205078329, 2.457557909382755, 2.4430443203125956, 1.61)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 6.0, 7.0, 6.0, 17.06)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 3.678124396317478, 1.5, 3.7, 2.71)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 5.000194727632692, 2.4, 2.2818215819260073, -1.0)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 1.5, 1.3641985205078329, 1.3641985205078329, 0.85)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 14.0, 19.0, 10.0, 68.09)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 6.0, 12.0, 6.0, -1.0)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 3.7, 2.1563641569599024, 4.9453223141324845, 3.68)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 2.0, 20.0, 20.0, 19.97)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 7.0, 18.0, 18.0, 61.8)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 14.0, 11.0, 7.0, 37.95)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 5.000194727632692, 2.4, 1.4022164083137756, -1.0)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 17.0, 13.0, 20.0, 109.54)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 6.0, 6.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 1.200314718419552, 1.1926090998134464, 2.0977671953307357, 0.6)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 2.4, 2.3065522317615503, 2.038421077762675, 2.16)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 5.0, 6.0, 5.0, 12.0)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 10.0, 6.0, 17.0, -1.0)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 21.0, 17.0, 12.0, 101.98)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 2.243154383102723, 2.243154383102723, 2.5, 2.33)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 3.794360538667089, 2.4, 2.2818215819260073, 2.6)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 1.267558555857357, 1.672462725576983, 1.672462725576983, 0.98)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 12.0, 4.0, 20.0, -1.0)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 19.0, 4.0, 20.0, 37.56)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 1.5, 3.7, 1.5, -1.0)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 5.0, 11.0, 11.0, 26.78)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 12.0, 10.0, 12.0, 54.54)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 2.457557909382755, 0.6542952965279305, 1.2865323183268573, -1.0)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 2.0, 10000.0, 10000.0, 10000.0)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 17.0, 17.0, 3.0, 25.4)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 11.0, 20.0, 3.0, -1.0)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 5.0, 8.0, 3.0, -1.0)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 4.0, 3.0, 3.0, 4.47)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 0.6542952965279305, 2.1678576332328428, 4.0558686746888934, -1.0)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 1.9698229422274585, 1.6608803064021642, 1.6608803064021642, 1.32)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 10.0, 1.0, 12.0, -1.0)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 14.0, 11.0, 13.0, 67.53)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 12.0, 12.0, 6.0, 34.86)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 1.3641985205078329, 2.5736600105589718, 2.036174656564886, 1.38)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 1.0, 21.0, 12.0, -1.0)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 10001.0, 1.0, 16.0, -1.0)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 11.0, 12.0, 12.0, 58.66)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 2.3065522317615503, 2.5, 1.4196153211881317, 1.61)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 16.0, 11.0, 11.0, 60.4)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 1.5, 4.0558686746888934, 2.084281061132473, -1.0)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 1.5806722055724702, 1.3641985205078329, 1.3641985205078329, 0.88)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 3.0, 10001.0, 4.0, -1.0)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 4.0, 9.0, 4.0, -1.0)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 2.383272874482817, 2.547296836044605, 2.1678576332328428, 2.39)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 10.0, 2.0, 17.0, -1.0)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 1.31630964374628, 0.7033385138748636, 2.4, -1.0)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 10.0, 3.0, 10.0, 14.83)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 2.084281061132473, 2.5, 0.999057665066928, 1.02)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 16.0, 11.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 0.8437220480478858, 2.1678576332328428, 0.8437220480478858, -1.0)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 2.128791392500959, 4.761807742424063, 4.195352879634535, 4.46)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 21.0, 21.0, 11.0, 111.47)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 2.5736600105589718, 2.084281061132473, 2.5, 2.41)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 8.0, 9.0, 10.0, 34.2)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 2.33812767354038, 0.5084534820362593, 2.4, 0.59)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 8.0, 13.0, 13.0, 49.48)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 4.0, 2.0, 2.0, -1.0)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 7.0, 5.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 4.442719755691903, 2.444385575870246, 5.182676183528757, 5.42)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 2.5, 1.8942368652837256, 2.4430443203125956, 2.16)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 1.6161161492974772, 2.2818215819260073, 1.6161161492974772, 1.31)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 5.0, 11.0, 2.0, -1.0)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 1.5, 1.6629322548740264, 3.5, -1.0)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 6.0, 19.0, 6.0, -1.0)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 21.0, 19.0, 19.0, 166.27)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 1.0, 12.0, 1.0, -1.0)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 10.0, 5.0, 18.0, -1.0)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 0.7547267194279496, 5.000194727632692, 3.678124396317478, -1.0)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 4.195352879634535, 4.761807742424063, 4.379505351125754, 8.48)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 2.1678576332328428, 0.5084534820362593, 4.0558686746888934, -1.0)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 4.0, 12.0, 13.0, 23.89)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 9.0, 13.0, 8.0, 35.5)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 1.1172100175191195, 1.5, 1.5, 0.78)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 8.0, 12.0, 6.0, 21.33)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 20.0, 20.0, 4.0, 39.8)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 5.0, 6.0, 7.0, 14.7)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 1.5, 1.8763617511124884, 1.5, 1.1)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 12.0, 11.0, 8.0, 42.79)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 8.0, 8.0, 3.0, 11.79)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 2.560595193053081, 1.4196153211881317, 1.4196153211881317, 0.79)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 3.0, 14.0, 4.0, -1.0)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 13.0, 2.0, 2.0, -1.0)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 10.0, 10.0, 10.0, 43.3)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 3.2842576395462033, 2.128791392500959, 4.082623609596164, 3.48)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 1.5, 1.9419930401569185, 1.82003153357376, 1.29)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 2.6628618810103504, 2.2692536905847067, 2.4, 2.55)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 1.3641985205078329, 2.384080250520507, 1.3641985205078329, 0.79)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 4.0, 15.0, 14.0, 27.81)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 1.5, 1.9329103191414176, 2.3360169223640765, 1.44)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 2.33812767354038, 2.4, 2.4, 2.45)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 4.0, 19.0, 2.0, -1.0)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 9.0, 1.0, 4.0, -1.0)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 0.6287252629258216, 0.7547267194279496, 3.678124396317478, -1.0)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 5.0, 10001.0, 10000.0, 24496.12)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 19.0, 6.0, 8.0, -1.0)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 2.383272874482817, 2.5130512703414154, 2.547296836044605, 2.66)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 7.0, 5.0, 7.0, 16.35)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 5.0, 8.0, 2.0, -1.0)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 3.0, 15.0, 4.0, -1.0)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 1.5, 1.201981374203674, 1.5, 0.83)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 10.0, 5.0, 10.0, 24.21)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 4.0558686746888934, 2.4, 4.579710571475333, 4.86)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 2.0, 4.0, 5.0, 3.8)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 19.0, 19.0, 18.0, 150.6)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 1.0, 10001.0, 2.0, -1.0)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 5.0, 20.0, 1.0, -1.0)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 1.4022164083137756, 2.6076642711640567, 1.1805686207244295, -1.0)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 7.0, 22.0, 21.0, 73.48)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 1.3641985205078329, 1.267558555857357, 1.3641985205078329, 0.77)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 8.0, 10.0, 6.0, 24.0)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 10001.0, 1.0, 4.0, -1.0)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 20.0, 3.0, 21.0, 28.91)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 1.4196153211881317, 2.4, 1.8617258937082115, 1.32)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 3.4498437377515523, 3.5, 3.5, 5.25)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 3.2842576395462033, 3.2842576395462033, 3.2842576395462033, 4.67)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 10.0, 20.0, 19.0, 93.77)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 1.3985411647382533, 1.3985411647382533, 1.3985411647382533, 0.85)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 3.0, 15.0, 11.0, -1.0)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 17.0, 10.0, 22.0, 81.61)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 7.0, 2.0, 19.0, -1.0)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 10000.0, 3.0, 17.0, -1.0)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 4.0, 3.0, 9999.0, -1.0)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 3.0, 18.0, 4.0, -1.0)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 5.121265754105029, 1.5, 1.8000031892339765, -1.0)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 1.200314718419552, 1.200314718419552, 1.5, 0.7)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 1.0, 1.0, 2.0, -1.0)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 10.0, 20.0, 30.0, -1.0)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 2.0, 3.0, 6.0, -1.0)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 0.5, 0.5, 0.5, 0.11)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 0.1, 0.2, 0.3, 0.0)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 1000.0, 1000.0, 1.0, 500.0)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 10000000000.0, 10000000000.0, 10000000000.0, 4.330127018922193e+19)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 10000000000.0, 10000000000.0, 20000000000.0, -1.0)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 3.0, 19.0, 20.0, 27.5)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 10000.0, 1.0, 1.0, -1.0)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 2.5775891893369485, 2.4, 3.7, 3.08)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 19.0, 20.0, 19.0, 161.55)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 1.5, 1.5, 3.7, -1.0)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 10.0, 10.0, 3.0, 14.83)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 1.5, 0.8664110443033755, 3.7, -1.0)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 2.5775891893369485, 2.5775891893369485, 2.5775891893369485, 2.88)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 3.0, 2.0, 1.0, -1.0)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 2.0, 3.0, 5.0, -1.0)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 4.0, 12.0, 3.0, -1.0)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 3.0, 3.0, 2.0, 2.83)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 7.0, 3.0, 5.0, 6.5)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 11.0, 6.0, 11.0, 31.75)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 10000.0, 19.0, 10000.0, 94999.96)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 20.0, 19.0, 20.0, 167.2)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 11.0, 9.0, 9.0, 39.18)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 9.0, 3.0, 5.0, -1.0)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 1.5, 0.503082583107345, 3.7, -1.0)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 2.0, 5.0, 12.0, -1.0)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 11.0, 19.0, 11.0, 52.68)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 11.0, 12.0, 4.0, 21.93)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 1.5, 3.3689705322719385, 3.8779389440890846, 2.5)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 3.7, 0.503082583107345, 1.5, -1.0)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 19.0, 21.0, 19.0, 166.27)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 3.0, 3.0, 9.0, -1.0)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 2.5775891893369485, 0.503082583107345, 3.4328160926834466, -1.0)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 2.0, 3.0, 1.0, -1.0)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 1.5, 2.5775891893369485, 2.5775891893369485, 1.85)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 1.5, 0.8664110443033755, 2.5, -1.0)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 11.0, 18.0, 11.0, 56.92)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 3.0, 1.0, 2.0, -1.0)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 18.0, 19.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 2.5775891893369485, 3.7, 2.5775891893369485, 3.32)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 1.5, 1.9960886727799532, 1.9443319502273428, 1.37)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 20.0, 2.0, 4.0, -1.0)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 3.4328160926834466, 1.5, 1.5, -1.0)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 1.5, 0.8664110443033755, 1.9938336153289764, 0.6)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 2.0, 1.0, 1.0, -1.0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 3.0, 3.0, 12.0, -1.0)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 4.0, 9.0, 3.0, -1.0)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 3.3689705322719385, 0.503082583107345, 3.5, 0.83)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 4.0, 3.0, 12.0, -1.0)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 11.0, 20.0, 11.0, 45.83)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 3.0, 21.0, 20.0, 28.91)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 3.5058221358099715, 1.9960886727799532, 2.5775891893369485, 2.54)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 6.0, 5.0, 2.0, 4.68)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 3.4328160926834466, 3.6335822420870274, 4.207085238320968, 5.96)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 4.207085238320968, 0.503082583107345, 3.4328160926834466, -1.0)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 1.0, 2.0, 5.0, -1.0)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 9.0, 9.0, 3.0, 13.31)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 1.9960886727799532, 0.8664110443033755, 3.7, -1.0)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 2.5775891893369485, 3.5, 2.5775891893369485, 3.31)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 1.9960886727799532, 4.207085238320968, 3.4328160926834466, 3.39)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 1.0, 9.0, 3.0, -1.0)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 19.0, 10000.0, 19.0, -1.0)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 9.0, 3.0, 9.0, 13.31)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 1.5, 3.5, 4.360176141608689, 2.37)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 10.0, 3.0, 3.0, -1.0)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 19.0, 9.0, 4.0, -1.0)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 3.246902781268715, 4.207085238320968, 3.4328160926834466, 5.45)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 1.7553134534575479, 2.5, 1.7553134534575479, 1.54)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 4.207085238320968, 2.5775891893369485, 1.9960886727799532, 1.87)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 1.9960886727799532, 1.5, 1.9443319502273428, 1.37)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 3.0, 21.0, 9.0, -1.0)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 0.503082583107345, 0.8664110443033755, 1.9938336153289764, -1.0)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 1.0, 6.0, 1.0, -1.0)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 6.0, 11.0, 6.0, 13.19)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 3.5058221358099715, 0.5309244958084296, 2.5, -1.0)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 10.0, 9.0, 6.0, 26.66)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 2.0, 10.0, 5.0, -1.0)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 7.0, 1.0, 1.0, -1.0)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 2.0, 5.0, 11.0, -1.0)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 3.7, 3.6335822420870274, 4.207085238320968, 6.32)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 3.0, 2.0, 2.0, 1.98)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 1.5, 1.9960886727799532, 4.917579198095192, -1.0)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 18.0, 1.0, 2.0, -1.0)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 3.3689705322719385, 3.246902781268715, 3.246902781268715, 4.68)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 10.0, 5.0, 2.0, -1.0)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 3.0, 21.0, 19.0, 22.3)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 6.0, 9.0, 20.0, -1.0)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 8.0, 5.0, 3.0, -1.0)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 1.5, 1.5, 3.4328160926834466, -1.0)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 6.0, 4.0, 19.0, -1.0)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 4.0, 4.0, 12.0, -1.0)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 2.0, 4.0, 3.0, 2.9)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 0.5373016430540158, 0.789022824347914, 1.5, -1.0)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 10001.0, 9.0, 3.0, -1.0)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 1.0, 1.0, 10.0, -1.0)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 1.0689146796445856, 1.9960886727799532, 4.917579198095192, -1.0)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 10.0, 11.0, 20.0, 31.98)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 10.0, 7.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 1.9960886727799532, 1.5, 3.7, -1.0)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 11.0, 7.0, 11.0, 36.5)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 0.789022824347914, 4.163437455766259, 4.163437455766259, 1.64)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 4.0, 7.0, 11.0, -1.0)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 2.1577955006176532, 2.5775891893369485, 0.5309244958084296, 0.38)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 4.207085238320968, 0.789022824347914, 1.9960886727799532, -1.0)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 10.0, 3.0, 6.0, -1.0)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 1.0, 6.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 1.0, 4.0, 3.0, -1.0)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 3.3689705322719385, 1.060745627088426, 3.5058221358099715, 1.79)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 1.5, 2.32075270734248, 1.5, 1.1)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 9.0, 9.0, 10.0, 37.42)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 6.0, 1.0, 1.0, -1.0)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 1.7804616625202718, 3.6335822420870274, 4.207085238320968, 3.22)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 20.0, 3.0, 19.0, 27.5)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 1.0689146796445856, 2.3063784440650927, 4.917579198095192, -1.0)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 0.5373016430540158, 1.9960886727799532, 4.917579198095192, -1.0)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 1.060745627088426, 0.503082583107345, 3.4328160926834466, -1.0)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 9.0, 4.0, 9.0, 17.55)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 3.367869620967685, 2.5775891893369485, 3.5, 4.1)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 1.2532845399179122, 2.32075270734248, 1.5, 0.85)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 2.5775891893369485, 0.5309244958084296, 3.4328160926834466, -1.0)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 2.5775891893369485, 0.503082583107345, 3.784199020712859, -1.0)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 4.207085238320968, 0.503082583107345, 4.207085238320968, 1.06)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 10.0, 10.0, 8.0, 36.66)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 19.0, 2.0, 4.0, -1.0)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 2.5775891893369485, 3.5, 3.5, 4.19)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 1.5, 2.4, 3.459071983029828, 1.5)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 3.4328160926834466, 2.32075270734248, 1.9960886727799532, 2.24)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 3.4328160926834466, 2.5, 1.7553134534575479, 2.11)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 7.0, 5.0, 6.0, 14.7)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 3.0, 10.0, 9.0, 13.27)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 2.201886913968485, 3.5, 3.4328160926834466, 3.62)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 11.0, 2.0, 11.0, 10.95)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 1.060745627088426, 4.360176141608689, 3.6335822420870274, 1.53)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 9.0, 20.0, 20.0, 87.69)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 7.0, 5.0, 12.0, -1.0)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 10.0, 9.0, 9.0, 37.42)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 20.0, 7.0, 4.0, -1.0)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 9.0, 5.0, 9.0, 21.61)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 9.0, 3.0, 6.0, -1.0)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 6.0, 20.0, 6.0, -1.0)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 20.0, 19.0, 19.0, 161.55)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 5.0, 5.0, 6.0, 12.0)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 8.0, 3.0, 9.0, 11.83)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 3.0, 10.0, 3.0, -1.0)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 2.0, 6.0, 5.0, 4.68)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 3.0, 3.0, 21.0, -1.0)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 0.789022824347914, 2.628975182302735, 4.163437455766259, -1.0)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 6.0, 11.0, 11.0, 31.75)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 2.1746667368809547, 0.8664110443033755, 3.7, -1.0)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 1.0, 19.0, 20.0, -1.0)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 3.0, 12.0, 4.0, -1.0)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 2.0, 2.0, 19.0, -1.0)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 4.0, 9999.0, 2.0, -1.0)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 9.0, 5.0, 5.0, 9.81)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 1.0, 11.0, 1.0, -1.0)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 10000.0, 4.0, 4.0, -1.0)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 4.163437455766259, 6.208338272407481, 1.9960886727799532, -1.0)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 2.5775891893369485, 3.5740269495384656, 3.5, 4.24)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 1.5, 2.367970294271218, 3.7, 1.01)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 3.4328160926834466, 4.207085238320968, 4.207085238320968, 6.59)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 9.0, 5.0, 3.0, -1.0)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 4.207085238320968, 4.64480014813984, 4.207085238320968, 8.15)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 1.0, 7.0, 2.0, -1.0)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 4.917579198095192, 1.5, 0.3411767253815125, -1.0)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 2.0, 11.0, 11.0, 10.95)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 2.0, 1.0, 19.0, -1.0)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 7.0, 8.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 10.0, 20.0, 10.0, -1.0)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 9.0, 10000.0, 10.0, -1.0)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 4.0, 9999.0, 4.0, -1.0)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 1.9960886727799532, 1.5, 1.6321291998415466, 1.2)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 3.5740269495384656, 3.367869620967685, 3.5, 5.24)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 3.246902781268715, 3.246902781268715, 4.207085238320968, 5.2)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 9.0, 4.0, 12.0, 13.64)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 2.5775891893369485, 2.4, 2.8915419464931533, 2.92)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 18.0, 10001.0, 5.0, -1.0)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 1.5, 1.957944137251767, 1.5, 1.11)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 4.0, 4.0, 4.0, 6.93)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 12.0, 18.0, 11.0, 64.33)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 3.0, 3.0, 11.0, -1.0)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 2.7339212786584164, 4.917579198095192, 3.5, 4.65)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 20.0, 18.0, 20.0, 160.75)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 1.0, 9.0, 4.0, -1.0)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 11.0, 19.0, 10.0, 42.43)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 11.0, 9.0, 20.0, -1.0)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 6.0, 3.0, 6.0, 8.71)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 4.0, 4.0, 21.0, -1.0)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 2.32075270734248, 1.8696675963417573, 1.8696675963417573, 1.7)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 9999.0, 7.0, 5.0, -1.0)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 1.0, 9.0, 1.0, -1.0)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 9999.0, 3.0, 12.0, -1.0)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 2.1746667368809547, 2.628975182302735, 1.5, 1.63)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 20.0, 7.0, 7.0, -1.0)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 10001.0, 2.0, 11.0, -1.0)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 20.0, 3.0, 1.0, -1.0)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 3.5058221358099715, 2.625974596400467, 1.2452726682226072, 1.32)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 12.0, 12.0, 4.0, 23.66)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 2.32075270734248, 1.8696675963417573, 2.32075270734248, 1.99)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 11.0, 3.0, 3.0, -1.0)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 10001.0, 4.0, 3.0, -1.0)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 7.0, 5.0, 2.0, -1.0)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 8.0, 6.0, 3.0, 7.64)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 2.0, 19.0, 1.0, -1.0)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 10001.0, 2.0, 10.0, -1.0)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 3.246902781268715, 4.207085238320968, 3.246902781268715, 5.2)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 9998.0, 9999.0, 3.0, 14140.01)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 2.2381102658017995, 3.4328160926834466, 4.207085238320968, 3.83)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 4.0, 2.0, 5.0, 3.8)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 9.0, 21.0, 6.0, -1.0)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 9.0, 7.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 9.0, 2.0, 9.0, 8.94)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 10.0, 4.0, 20.0, -1.0)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 2.7809171317859325, 2.8915419464931533, 2.8915419464931533, 3.53)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 11.0, 9998.0, 11.0, -1.0)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 11.0, 11.0, 11.0, 52.39)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 4.0, 9999.0, 5.0, -1.0)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 20.0, 11.0, 11.0, 45.83)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 3.0, 10001.0, 21.0, -1.0)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 3.4328160926834466, 2.1577955006176532, 3.030511801987072, 3.23)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 2.7809171317859325, 0.3411767253815125, 2.8915419464931533, 0.46)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 9.0, 8.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 5.0, 11.0, 6.0, -1.0)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 21.0, 8.0, 21.0, 82.46)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 1.7804616625202718, 3.6335822420870274, 1.7804616625202718, -1.0)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 2.9484977977737055, 3.367869620967685, 3.5, 4.57)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 3.0, 1.0, 1.0, -1.0)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 18.0, 3.0, 20.0, 21.18)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 3.0, 10001.0, 10001.0, 15001.5)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 10.0, 19.0, 9998.0, -1.0)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 2.3815043434381975, 1.970201770310558, 2.628975182302735, 2.25)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 18.0, 12.0, 1.0, -1.0)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 20.0, 9998.0, 21.0, -1.0)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 8.0, 1.0, 9.0, -1.0)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 2.7809171317859325, 2.001423133273598, 2.8915419464931533, 2.65)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 8.0, 9.0, 9998.0, -1.0)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 9.0, 10.0, 3.0, 13.27)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 11.0, 10.0, 9.0, 42.43)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 1.0, 1.0, 9.0, -1.0)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 3.0, 19.0, 11.0, -1.0)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 11.0, 1.0, 11.0, 5.49)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 10000.0, 11.0, 11.0, -1.0)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 3.0, 3.0, 8.0, -1.0)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 0.37177963614389875, 2.5775891893369485, 3.358804199499412, -1.0)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 9.0, 2.0, 20.0, -1.0)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 2.4, 1.7804616625202718, 2.4, 1.98)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 0.789022824347914, 1.482460007714667, 1.9960886727799532, 0.51)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 3.0, 21.0, 12.0, -1.0)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 7.0, 4.0, 9.0, 13.42)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 3.3689705322719385, 3.5, 3.5, 5.17)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 3.7, 3.5316349895705246, 4.207085238320968, 6.18)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 2.9484977977737055, 3.0318420283066305, 3.5661060159465414, 4.28)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 10.0, 5.0, 6.0, 11.4)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 5.0, 6.0, 19.0, -1.0)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 9999.0, 9998.0, 7.0, 34635.82)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 2.325585792582476, 3.0318420283066305, 3.4328160926834466, 3.45)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 2.5775891893369485, 0.40279626268882396, 3.4328160926834466, -1.0)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 11.0, 12.0, 5.0, 27.5)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 2.32075270734248, 0.503082583107345, 3.784199020712859, -1.0)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 3.7160244561805635, 2.5775891893369485, 2.5775891893369485, 3.32)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 4.0, 19.0, 4.0, -1.0)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 11.0, 5.0, 12.0, 27.5)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 3.246902781268715, 3.246902781268715, 2.4579482734138156, 3.69)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 2.32075270734248, 1.1315109995443282, 1.1315109995443282, -1.0)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 7.0, 1.0, 7.0, 3.49)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 3.5058221358099715, 2.625974596400467, 3.7, 4.39)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 11.0, 9.0, 3.0, 11.05)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 11.0, 11.0, 3.0, 16.35)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 3.5740269495384656, 0.503082583107345, 3.5740269495384656, 0.9)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 3.3689705322719385, 0.503082583107345, 3.8341243975029715, 0.34)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 9.0, 4.0, 8.0, 16.0)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 9.0, 8.0, 19.0, -1.0)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 4.0, 2.0, 4.0, 3.87)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 0.3411767253815125, 2.5775891893369485, 3.5, -1.0)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 7.0, 11.0, 11.0, 36.5)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 0.503082583107345, 0.3411767253815125, 3.784199020712859, -1.0)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 3.4328160926834466, 3.316856186690004, 4.207085238320968, 5.55)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 9.0, 10.0, 8.0, 34.2)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 2.5775891893369485, 4.917579198095192, 3.5, 4.31)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 7.0, 10.0, 11.0, 34.29)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 11.0, 12.0, 11.0, 55.32)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 9.0, 9998.0, 10000.0, 43870.43)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 10001.0, 3.0, 20.0, -1.0)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 5.0, 6.0, 4.0, 9.92)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 4.0, 10.0, 3.0, -1.0)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 1.8696675963417573, 1.482460007714667, 0.789022824347914, 0.56)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 2.678861990883893, 3.5058221358099715, 2.678861990883893, 3.55)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 3.5740269495384656, 2.8915419464931533, 3.5, 4.67)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 7.0, 8.0, 1.0, -1.0)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 6.0, 7.0, 7.0, 18.97)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 6.0, 7.0, 5.0, 14.7)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 5.0, 3.0, 4.0, 6.0)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 2.1577955006176532, 0.5309244958084296, 2.1577955006176532, 0.57)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 2.0, 19.0, 19.0, 18.97)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 11.0, 11.0, 8.0, 40.99)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 7.0, 6.0, 7.0, 18.97)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 11.0, 10.0, 10.0, 45.93)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 2.5775891893369485, 0.5309244958084296, 0.5309244958084296, -1.0)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 9998.0, 6.0, 20.0, -1.0)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 4.917579198095192, 3.5058221358099715, 2.678861990883893, 4.55)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 21.0, 6.0, 7.0, -1.0)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 1.2807265265156114, 1.9960886727799532, 1.957944137251767, 1.2)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 3.5118964806288524, 0.5309244958084296, 0.5309244958084296, -1.0)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 1.1315109995443282, 0.5067302806822526, 3.7, -1.0)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 18.0, 5.0, 4.0, -1.0)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 3.6736564663845668, 3.4328160926834466, 2.5, 4.14)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 1.5, 4.917579198095192, 4.917579198095192, 3.65)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 2.4579482734138156, 2.5775891893369485, 0.5309244958084296, 0.65)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 10.0, 11.0, 11.0, 48.99)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 1.0, 4.0, 1.0, -1.0)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 10000.0, 10000.0, 9999.0, 43298383.2)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 19.0, 21.0, 10000.0, -1.0)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 20.0, 6.0, 20.0, 59.32)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 10.0, 10.0, 5.0, 24.21)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 2.367970294271218, 3.6335822420870274, 4.207085238320968, 4.29)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 9.0, 9998.0, 9.0, -1.0)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 21.0, 10.0, 21.0, 101.98)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 7.0, 11.0, 7.0, 23.82)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 18.0, 20.0, 20.0, 160.75)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 1.5, 3.5259793391344623, 4.958203166262308, 0.93)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 10.0, 10.0, 11.0, 45.93)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 1.060745627088426, 0.503082583107345, 2.685971027356751, -1.0)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 10001.0, 5.0, 5.0, -1.0)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 3.4328160926834466, 3.023833703810185, 1.7553134534575479, 2.65)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 19.0, 11.0, 11.0, 52.68)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 2.678861990883893, 1.482460007714667, 2.678861990883893, 1.91)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 2.0, 9.0, 5.0, -1.0)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 8.0, 4.0, 9.0, 16.0)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 9.0, 8.0, 21.0, -1.0)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 10.0, 3.0, 5.0, -1.0)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 5.0, 7.0, 5.0, 12.5)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 2.8915419464931533, 3.8444967857751786, 2.7809171317859325, 4.01)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 11.0, 9.0, 8.0, 35.5)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 9999.0, 18.0, 2.0, -1.0)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 10.0, 6.0, 6.0, 16.58)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 2.0, 10002.0, 10001.0, 8661.55)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 1.8173129323162371, 2.5775891893369485, 3.4328160926834466, 2.3)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 9999.0, 6.0, 12.0, -1.0)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 1.5, 4.360176141608689, 2.5775891893369485, -1.0)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 3.5058221358099715, 3.4328160926834466, 0.503082583107345, 0.86)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 21.0, 19.0, 20.0, 172.34)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, 2.2381102658017995, 2.620487660007657, 6.208338272407481, -1.0)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 2.592531646989002, 3.0318420283066305, 3.4328160926834466, 3.79)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 11.0, 11.0, 6.0, 31.75)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 21.0, 19.0, 10001.0, -1.0)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, 0.52105239573242, 3.7, 3.7, 0.96)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, 1.8495977887811454, 2.4, 2.7495530227213765, 2.18)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 4.0, 8.0, 4.0, -1.0)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 2.0, 3.0, 7.0, -1.0)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 9999.0, 2.0, 5.0, -1.0)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 2.3815043434381975, 3.7, 2.367970294271218, 2.75)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 3.7, 3.6335822420870274, 3.7, 5.86)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 10000.0, 9998.0, 7.0, 33537.66)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, 8.0, 3.0, 3.0, -1.0)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 3.784199020712859, 4.958203166262308, 3.784199020712859, 7.09)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, 1.8696675963417573, 1.2807265265156114, 1.8696675963417573, 1.12)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 1.0, 9.0, 20.0, -1.0)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, 20.0, 20.0, 20.0, 173.21)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, 0.8317897724869179, 3.3689705322719385, 3.8779389440890846, 1.18)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 0.5309244958084296, 3.529512511196066, 1.9960886727799532, -1.0)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 3.4328160926834466, 4.705954992842067, 1.5, 1.59)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 3.0, 2.0, 8.0, -1.0)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 11.0, 19.0, 19.0, 100.03)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 6.0, 19.0, 19.0, 56.28)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 20.0, 21.0, 10.0, 98.91)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, 1.2807265265156114, 3.5058221358099715, 3.5058221358099715, 2.21)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 3.1220118375734565, 4.64480014813984, 4.64480014813984, 6.83)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, 1.475401013148001, 2.3136608539481305, 4.360176141608689, -1.0)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, 21.0, 3.0, 1.0, -1.0)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, 7.0, 3.0, 7.0, 10.26)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, 8.0, 2.0, 9999.0, -1.0)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, 1.9960886727799532, 2.5775891893369485, 2.5775891893369485, 2.37)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, 3.0, 6.0, 5.0, 7.48)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, 4.0, 9.0, 8.0, 16.0)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, 10001.0, 19.0, 10001.0, 95009.46)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, 0.789022824347914, 2.7819271644061514, 1.9960886727799532, 0.08)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, 20.0, 2.0, 20.0, 19.97)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, 7.0, 1.0, 10002.0, -1.0)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, 9998.0, 21.0, 21.0, -1.0)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, 4.899278040010196, 4.958203166262308, 3.784199020712859, 8.61)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, 2.5775891893369485, 1.2734979643607847, 2.377135444015496, 1.51)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, 0.3411767253815125, 4.163437455766259, 6.208338272407481, -1.0)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, 2.1746667368809547, 0.8664110443033755, 0.8664110443033755, -1.0)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, 4.0, 1.0, 5.0, -1.0)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, 3.5058221358099715, 2.625974596400467, 1.4996802745331441, 1.81)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, 3.6335822420870274, 1.4996802745331441, 4.207085238320968, 2.67)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, 19.0, 9999.0, 13.0, -1.0)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, 2.678861990883893, 2.678861990883893, 1.482460007714667, 1.91)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, 6.0, 18.0, 11.0, -1.0)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, 10000.0, 3.0, 7.0, -1.0)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, 4.0, 3.0, 10002.0, -1.0)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, 11.0, 10.0, 8.0, 38.53)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, 4.207085238320968, 0.503082583107345, 2.678861990883893, -1.0)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, 4.782093300355605, 4.018999343642049, 2.8915419464931533, 5.8)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, 4.0, 11.0, 8.0, 12.29)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, 10001.0, 10002.0, 5.0, 24498.57)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, 3.0, 11.0, 11.0, 16.35)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
