package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, sideA, sideB, sideC float64, expected bool) {
	t.Helper()
	got := RightAngleTriangle(sideA, sideB, sideC)
	if got != expected {
		t.Fatalf("case %d: RightAngleTriangle(%v, %v, %v) = %v, expected %v", c, sideA, sideB, sideC, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 3.0, 4.0, 5.0, true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1.0, 2.0, 3.0, false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 10.0, 6.0, 8.0, true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 2.0, 2.0, 2.0, false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 7.0, 24.0, 25.0, true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 10.0, 5.0, 7.0, false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 5.0, 12.0, 13.0, true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 15.0, 8.0, 17.0, true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 48.0, 55.0, 73.0, true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 1.0, 1.0, 1.0, false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 2.0, 2.0, 10.0, false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 9.0, 12.0, 15.0, true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 20.0, 21.0, 29.0, true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 7.0, 9.0, 12.0, false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 8.0, 15.0, 17.0, true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 6.0, 8.0, 10.0, true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 4.0, 7.0, 8.0, false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 12.0, 16.0, 20.0, true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 3.0, 5.0, 6.0, false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 3.0, 4.0, 6.0, false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 5.0, 13.0, 12.0, true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 15.0, 17.0, 6.0, false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 12.0, 21.0, 20.0, false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 5.0, 4.0, 8.0, false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 12.0, 21.0, 21.0, false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 16.0, 7.0, 20.0, false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 16.0, 8.0, 20.0, false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 3.0, 5.0, 3.0, false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 16.0, 5.0, 20.0, false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 12.0, 10.0, 20.0, false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 6.0, 8.0, 13.0, false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 12.0, 11.0, 20.0, false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 16.0, 6.0, 6.0, false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 15.0, 6.0, 21.0, false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 5.0, 12.0, 20.0, false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 3.0, 8.0, 7.0, false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 20.0, 7.0, 20.0, false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 20.0, 21.0, 21.0, false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 21.0, 21.0, 21.0, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 10.0, 19.0, 19.0, false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 5.0, 16.0, 20.0, false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 20.0, 21.0, 30.0, false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 6.0, 6.0, 21.0, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 12.0, 7.0, 20.0, false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 30.0, 8.0, 8.0, false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 20.0, 21.0, 23.0, false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 13.0, 16.0, 20.0, false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 5.0, 5.0, 17.0, false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 12.0, 4.0, 21.0, false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 19.0, 11.0, 20.0, false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 21.0, 5.0, 21.0, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 21.0, 20.0, 21.0, false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 22.0, 5.0, 21.0, false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 16.0, 21.0, 21.0, false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 19.0, 11.0, 11.0, false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 13.0, 20.0, 23.0, false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 9.0, 8.0, 13.0, false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 12.0, 10.0, 10.0, false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 5.0, 12.0, 21.0, false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 20.0, 23.0, 21.0, false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 5.0, 12.0, 30.0, false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 6.0, 12.0, 20.0, false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 3.0, 4.0, 3.0, false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 5.0, 13.0, 21.0, false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 11.0, 10.0, 11.0, false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 13.0, 13.0, 23.0, false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 21.0, 17.0, 21.0, false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 16.0, 5.0, 21.0, false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 20.0, 5.0, 21.0, false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 30.0, 23.0, 21.0, false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 21.0, 21.0, 20.0, false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 9.0, 12.0, 14.0, false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 20.0, 5.0, 20.0, false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 20.0, 22.0, 20.0, false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 17.0, 5.0, 10.0, false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 5.0, 5.0, 5.0, false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 24.0, 23.0, 24.0, false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 11.0, 12.0, 11.0, false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 11.0, 11.0, 12.0, false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 3.0, 5.0, 21.0, false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 16.0, 9.0, 6.0, false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 5.0, 22.0, 21.0, false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 12.0, 13.0, 21.0, false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 20.0, 22.0, 5.0, false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 5.0, 6.0, 6.0, false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 20.0, 20.0, 20.0, false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 3.0, 16.0, 5.0, false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 22.0, 13.0, 21.0, false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 16.0, 8.0, 19.0, false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 8.0, 16.0, 18.0, false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 24.0, 8.0, 7.0, false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 20.0, 22.0, 31.0, false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 31.0, 23.0, 21.0, false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 21.0, 20.0, 20.0, false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 17.0, 8.0, 20.0, false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 20.0, 21.0, 20.0, false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 7.0, 24.0, 6.0, false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 6.0, 21.0, 21.0, false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 4.0, 23.0, 21.0, false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 24.0, 8.0, 8.0, false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 19.0, 19.0, 19.0, false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 12.0, 13.0, 12.0, false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 23.0, 21.0, 21.0, false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 20.0, 11.0, 20.0, false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 24.0, 24.0, 24.0, false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 22.0, 13.0, 5.0, false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 16.0, 9.0, 15.0, false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 22.0, 9.0, 5.0, false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 20.0, 23.0, 5.0, false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 11.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 8.0, 12.0, 8.0, false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 10.0, 120.0, 240.0, false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 13.0, 14.0, 15.0, false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 25.0, 60.0, 65.0, true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 12.0, 35.0, 37.0, true)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 10001.0, 10000.0, 1.0, false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 399.0, 456.0, 762.0, false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 383.0, 226.0, 495.0, false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 77.0, 110.0, 138.0, false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 2020.0, 2021.0, 1.0, false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 14.0, 76.0, 110.0, false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 12.0, 15.0, 15.0, false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 10001.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 495.0, 226.0, 226.0, false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 495.0, 495.0, 495.0, false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 12.0, 383.0, 37.0, false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 10001.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 11.0, 383.0, 37.0, false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 11.0, 9.0, 36.0, false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 10001.0, 10000.0, 10001.0, false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 12.0, 35.0, 138.0, false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 13.0, 14.0, 16.0, false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 2020.0, 1.0, 2020.0, false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 12.0, 25.0, 37.0, false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 495.0, 60.0, 495.0, false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 495.0, 60.0, 496.0, false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 60.0, 496.0, 496.0, false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 11.0, 456.0, 9.0, false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 12.0, 14.0, 16.0, false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 13.0, 14.0, 13.0, false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 12.0, 226.0, 36.0, false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 76.0, 16.0, 2020.0, false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 25.0, 65.0, 37.0, false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 10001.0, 495.0, 10001.0, false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 25.0, 65.0, 16.0, false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 35.0, 138.0, 35.0, false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 9.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 15.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 11.0, 12.0, 14.0, false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 12.0, 14.0, 60.0, false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 11.0, 119.0, 120.0, false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 120.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 14.0, 10001.0, 2022.0, false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 65.0, 10001.0, 2022.0, false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 455.0, 399.0, 456.0, false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 16.0, 76.0, 2020.0, false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 10.0, 120.0, 10.0, false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 13.0, 456.0, 13.0, false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 2022.0, 75.0, 2020.0, false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 138.0, 138.0, 15.0, false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 119.0, 120.0, 240.0, false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 12.0, 2020.0, 37.0, false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 137.0, 36.0, 138.0, false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 496.0, 495.0, 495.0, false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 14.0, 60.0, 60.0, false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 13.0, 15.0, 13.0, false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 119.0, 383.0, 15.0, false)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 14.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 495.0, 59.0, 60.0, false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 383.0, 137.0, 495.0, false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 12.0, 2020.0, 12.0, false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 496.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 9.0, 10000.0, 10001.0, false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 2020.0, 2019.0, 2019.0, false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 65.0, 60.0, 60.0, false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 75.0, 2020.0, 76.0, false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 16.0, 75.0, 2020.0, false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 35.0, 12.0, 35.0, false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 11.0, 12.0, 456.0, false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 65.0, 37.0, 37.0, false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 35.0, 240.0, 138.0, false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 137.0, 36.0, 455.0, false)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 10.0, 76.0, 2022.0, false)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 384.0, 37.0, 11.0, false)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 384.0, 385.0, 11.0, false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 26.0, 25.0, 26.0, false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 10000.0, 35.0, 10000.0, false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 10.0, 384.0, 13.0, false)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 2020.0, 12.0, 2019.0, false)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 25.0, 383.0, 2019.0, false)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 25.0, 24.0, 65.0, false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 65.0, 10000.0, 10001.0, false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 11.0, 457.0, 9.0, false)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 14.0, 495.0, 14.0, false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 399.0, 120.0, 13.0, false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 65.0, 59.0, 65.0, false)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 2019.0, 138.0, 138.0, false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 10002.0, 10001.0, 10002.0, false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 226.0, 65.0, 60.0, false)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 10000.0, 10001.0, 2022.0, false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 495.0, 496.0, 226.0, false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 1.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 2020.0, 2019.0, 10000.0, false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 762.0, 120.0, 120.0, false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 2020.0, 2020.0, 24.0, false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 119.0, 383.0, 119.0, false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 15.0, 495.0, 14.0, false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 12.0, 66.0, 66.0, false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 2019.0, 2019.0, 2019.0, false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 11.0, 11.0, 9.0, false)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 13.0, 14.0, 9999.0, false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 14.0, 10001.0, 14.0, false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 25.0, 37.0, 37.0, false)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 137.0, 10.0, 455.0, false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 455.0, 38.0, 37.0, false)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 35.0, 138.0, 138.0, false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 12.0, 15.0, 25.0, false)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 456.0, 456.0, 495.0, false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 65.0, 10000.0, 65.0, false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 1.0, 13.0, 14.0, false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 66.0, 16.0, 16.0, false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 384.0, 12.0, 16.0, false)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 10.0, 9.0, 119.0, false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 119.0, 10.0, 10.0, false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 383.0, 762.0, 383.0, false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 2019.0, 138.0, 139.0, false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 137.0, 455.0, 455.0, false)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 14.0, 60.0, 14.0, false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 16.0, 10001.0, 35.0, false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 65.0, 2023.0, 2023.0, false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 65.0, 2023.0, 2019.0, false)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 16.0, 10001.0, 10002.0, false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 12.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 25.0, 384.0, 65.0, false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 37.0, 226.0, 495.0, false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 13.0, 10001.0, 13.0, false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 77.0, 110.0, 77.0, false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 9.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 2023.0, 120.0, 120.0, false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 15.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 16.0, 16.0, 75.0, false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 37.0, 385.0, 37.0, false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 61.0, 65.0, 60.0, false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 15.0, 2022.0, 2022.0, false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 2020.0, 1.0, 1.0, false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 34.0, 139.0, 138.0, false)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 66.0, 37.0, 36.0, false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 13.0, 16.0, 13.0, false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 10000.0, 383.0, 10001.0, false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 35.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 25.0, 762.0, 65.0, false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 16.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 37.0, 226.0, 37.0, false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 25.0, 37.0, 14.0, false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 10.0, 120.0, 496.0, false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 12.0, 14.0, 17.0, false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 10.0, 66.0, 76.0, false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 110.0, 77.0, 110.0, false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 12.0, 66.0, 65.0, false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 1.0, 455.0, 455.0, false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 12.0, 15.0, 12.0, false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 13.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 2022.0, 456.0, 2020.0, false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 383.0, 119.0, 119.0, false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 384.0, 15.0, 66.0, false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 25.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 14.0, 24.0, 60.0, false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 456.0, 456.0, 10.0, false)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 138.0, 138.0, 384.0, false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 10.0, 16.0, 120.0, false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 14.0, 15.0, 65.0, false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 10000.0, 10001.0, 10000.0, false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 2021.0, 66.0, 12.0, false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 9999.0, 456.0, 455.0, false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 35.0, 11.0, 12.0, false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 13.0, 2020.0, 12.0, false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 10001.0, 10002.0, 10001.0, false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 60.0, 60.0, 60.0, false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 9.0, 2020.0, 1.0, false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 10000.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 12.0, 75.0, 12.0, false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 139.0, 139.0, 139.0, false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 110.0, 77.0, 9999.0, false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 15.0, 10001.0, 15.0, false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 17.0, 2022.0, 1.0, false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 35.0, 35.0, 2020.0, false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 76.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 11.0, 2020.0, 37.0, false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 119.0, 2021.0, 66.0, false)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 2023.0, 65.0, 10000.0, false)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 24.0, 16.0, 16.0, false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 383.0, 36.0, 37.0, false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 456.0, 456.0, 38.0, false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 1.0, 12.0, 60.0, false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 36.0, 59.0, 496.0, false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 138.0, 35.0, 35.0, false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 383.0, 16.0, 36.0, false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 67.0, 16.0, 16.0, false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 65.0, 65.0, 59.0, false)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 2023.0, 67.0, 10000.0, false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 9999.0, 383.0, 75.0, false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 38.0, 495.0, 10000.0, false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 399.0, 59.0, 65.0, false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 495.0, 59.0, 67.0, false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 11.0, 13.0, 456.0, false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 2022.0, 2022.0, 2020.0, false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 76.0, 26.0, 26.0, false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 119.0, 66.0, 66.0, false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 10001.0, 16.0, 16.0, false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 59.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 16.0, 14.0, 15.0, false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 8.0, 10001.0, 10000.0, false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 26.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 384.0, 16.0, 66.0, false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 9.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 35.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 10002.0, 12.0, 66.0, false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 110.0, 138.0, 110.0, false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 10000.0, 65.0, 10000.0, false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 10001.0, 26.0, 10002.0, false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 11.0, 383.0, 383.0, false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 10.0, 240.0, 10.0, false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 495.0, 12.0, 495.0, false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 456.0, 456.0, 385.0, false)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 9999.0, 110.0, 75.0, false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 61.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 240.0, 67.0, 16.0, false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 17.0, 10000.0, 10001.0, false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 11.0, 9.0, 11.0, false)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 13.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 10002.0, 10001.0, 16.0, false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 11.0, 2020.0, 11.0, false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 13.0, 226.0, 226.0, false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 10001.0, 10000.0, 138.0, false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 119.0, 25.0, 15.0, false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 61.0, 59.0, 60.0, false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 12.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 12.0, 37.0, 37.0, false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 10000.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 399.0, 120.0, 398.0, false)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 75.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 456.0, 455.0, 385.0, false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 2022.0, 67.0, 10000.0, false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 495.0, 58.0, 65.0, false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 14.0, 1.0, 14.0, false)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 14.0, 496.0, 138.0, false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 10000.0, 495.0, 383.0, false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 10.0, 2021.0, 119.0, false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 119.0, 10.0, 2021.0, false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 13.0, 65.0, 59.0, false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 13.0, 495.0, 495.0, false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 77.0, 110.0, 76.0, false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 26.0, 10000.0, 26.0, false)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 37.0, 37.0, 37.0, false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 16.0, 495.0, 60.0, false)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 9.0, 9999.0, 67.0, false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 2020.0, 12.0, 75.0, false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 9.0, 9.0, 2020.0, false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 10000.0, 17.0, 457.0, false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 12.0, 37.0, 17.0, false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 456.0, 13.0, 455.0, false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 12.0, 15.0, 17.0, false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 10.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 456.0, 2021.0, 13.0, false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 26.0, 66.0, 26.0, false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 2022.0, 399.0, 2020.0, false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 10000.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 37.0, 38.0, 37.0, false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 25.0, 762.0, 10002.0, false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 13.0, 35.0, 35.0, false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 24.0, 10001.0, 16.0, false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 35.0, 35.0, 2023.0, false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 456.0, 455.0, 386.0, false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 67.0, 226.0, 495.0, false)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 65.0, 16.0, 9.0, false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 457.0, 137.0, 10.0, false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 10001.0, 16.0, 10001.0, false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 496.0, 16.0, 10002.0, false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 35.0, 240.0, 35.0, false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 26.0, 398.0, 26.0, false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 2021.0, 399.0, 139.0, false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 226.0, 35.0, 226.0, false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 383.0, 137.0, 137.0, false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 61.0, 226.0, 65.0, false)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 14.0, 14.0, 10001.0, false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 15.0, 12.0, 2022.0, false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 76.0, 75.0, 2020.0, false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 16.0, 16.0, 120.0, false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 9.0, 2022.0, 39.0, false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 12.0, 65.0, 65.0, false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 11.0, 456.0, 456.0, false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 2022.0, 15.0, 2022.0, false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 494.0, 495.0, 495.0, false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 119.0, 383.0, 14.0, false)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 58.0, 61.0, 66.0, false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 11.0, 494.0, 11.0, false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 13.0, 65.0, 67.0, false)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 10000.0, 13.0, 10000.0, false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 2019.0, 11.0, 11.0, false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 110.0, 8.0, 2019.0, false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 14.0, 383.0, 119.0, false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 10000.0, 10.0, 10000.0, false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 65.0, 383.0, 10000.0, false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 10001.0, 495.0, 8.0, false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 10001.0, 383.0, 10001.0, false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 10000.0, 495.0, 8.0, false)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 8.0, 9.0, 10000.0, false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 35.0, 35.0, 2021.0, false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 12.0, 36.0, 37.0, false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 495.0, 59.0, 75.0, false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 13.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 12.0, 13.0, 226.0, false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 2020.0, 494.0, 24.0, false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 110.0, 8.0, 60.0, false)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 137.0, 2021.0, 137.0, false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 384.0, 457.0, 12.0, false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 13.0, 15.0, 15.0, false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 10001.0, 2022.0, 13.0, false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 11.0, 11.0, 11.0, false)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 36.0, 59.0, 10000.0, false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 15.0, 12.0, 25.0, false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 16.0, 455.0, 495.0, false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 87.0, 24.0, 49.0, false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 87.0, 10001.0, 35.0, false)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 10001.0, 37.0, 495.0, false)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 38.0, 120.0, 38.0, false)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 399.0, 399.0, 37.0, false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 226.0, 66.0, 457.0, false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 61.0, 65.0, 65.0, false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 399.0, 119.0, 13.0, false)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 12.0, 15.0, 61.0, false)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 9.0, 12.0, 2022.0, false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 10.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 34.0, 17.0, 138.0, false)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 10000.0, 383.0, 383.0, false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 13.0, 65.0, 15.0, false)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 65.0, 58.0, 13.0, false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 2021.0, 13.0, 49.0, false)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 37.0, 58.0, 35.0, false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 10002.0, 16.0, 10003.0, false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 110.0, 2019.0, 110.0, false)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 59.0, 65.0, 59.0, false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 9.0, 2023.0, 2022.0, false)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 455.0, 10.0, 11.0, false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 136.0, 12.0, 137.0, false)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 226.0, 383.0, 35.0, false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 39.0, 38.0, 14.0, false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 77.0, 76.0, 110.0, false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 12.0, 386.0, 2023.0, false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 110.0, 2019.0, 12.0, false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 138.0, 2023.0, 67.0, false)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 385.0, 2022.0, 10001.0, false)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 16.0, 1.0, 383.0, false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 36.0, 60.0, 59.0, false)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 13.0, 10002.0, 15.0, false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 59.0, 65.0, 65.0, false)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 25.0, 10001.0, 25.0, false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 10.0, 11.0, 10.0, false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 58.0, 226.0, 383.0, false)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 495.0, 120.0, 67.0, false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 119.0, 120.0, 120.0, false)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 75.0, 10001.0, 16.0, false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 2019.0, 65.0, 37.0, false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 76.0, 120.0, 240.0, false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 16.0, 16.0, 14.0, false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 2021.0, 49.0, 13.0, false)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 10000.0, 9999.0, 119.0, false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 456.0, 456.0, 456.0, false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 76.0, 16.0, 76.0, false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 13.0, 13.0, 15.0, false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 36.0, 39.0, 35.0, false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 383.0, 10.0, 383.0, false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 10002.0, 10002.0, 457.0, false)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 10000.0, 2023.0, 10001.0, false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 9.0, 119.0, 10.0, false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 398.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 110.0, 8.0, 2023.0, false)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 120.0, 67.0, 120.0, false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 66.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 494.0, 16.0, 10002.0, false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 38.0, 65.0, 37.0, false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 35.0, 65.0, 15.0, false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 59.0, 11.0, 65.0, false)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 16.0, 49.0, 66.0, false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 76.0, 75.0, 11.0, false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 12.0, 16.0, 15.0, false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 76.0, 240.0, 120.0, false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 24.0, 65.0, 136.0, false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 137.0, 2020.0, 12.0, false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 87.0, 87.0, 35.0, false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 15.0, 14.0, 139.0, false)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 383.0, 119.0, 383.0, false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 137.0, 13.0, 226.0, false)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 38.0, 25.0, 37.0, false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 12.0, 384.0, 12.0, false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 49.0, 2022.0, 2022.0, false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 77.0, 2019.0, 139.0, false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 37.0, 457.0, 137.0, false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 67.0, 457.0, 67.0, false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 457.0, 2020.0, 37.0, false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 10002.0, 457.0, 457.0, false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 2023.0, 120.0, 136.0, false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 2023.0, 1.0, 120.0, false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 65.0, 138.0, 15.0, false)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 25.0, 12.0, 10.0, false)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 10.0, 76.0, 110.0, false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 10000.0, 65.0, 66.0, false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 398.0, 24.0, 65.0, false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 17.0, 75.0, 26.0, false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 10001.0, 10001.0, 10000.0, false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 2020.0, 15.0, 2020.0, false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 385.0, 2020.0, 12.0, false)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 15.0, 12.0, 2019.0, false)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 455.0, 455.0, 455.0, false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 2021.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 398.0, 496.0, 495.0, false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 11.0, 36.0, 35.0, false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 76.0, 12.0, 36.0, false)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 383.0, 37.0, 12.0, false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 67.0, 10.0, 240.0, false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 39.0, 496.0, 385.0, false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 66.0, 37.0, 398.0, false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 60.0, 65.0, 60.0, false)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 58.0, 62.0, 66.0, false)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 12.0, 74.0, 12.0, false)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 10002.0, 10002.0, 762.0, false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 9999.0, 75.0, 2020.0, false)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 495.0, 60.0, 75.0, false)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 10001.0, 762.0, 10002.0, false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 1.0, 455.0, 1.0, false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 139.0, 139.0, 138.0, false)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 77.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 383.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 60.0, 60.0, 61.0, false)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 60.0, 496.0, 15.0, false)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 2023.0, 49.0, 2019.0, false)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 457.0, 110.0, 10002.0, false)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 2022.0, 65.0, 383.0, false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 398.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 35.0, 35.0, 36.0, false)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 119.0, 384.0, 15.0, false)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 77.0, 77.0, 110.0, false)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 2020.0, 11.0, 24.0, false)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 2019.0, 65.0, 36.0, false)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 11.0, 25.0, 35.0, false)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 12.0, 15.0, 18.0, false)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 13.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 384.0, 2021.0, 12.0, false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 26.0, 25.0, 25.0, false)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 11.0, 383.0, 11.0, false)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 37.0, 37.0, 138.0, false)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 77.0, 26.0, 139.0, false)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 384.0, 11.0, 384.0, false)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 2019.0, 400.0, 2020.0, false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 139.0, 138.0, 138.0, false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 138.0, 138.0, 138.0, false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 64.0, 25.0, 65.0, false)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 35.0, 35.0, 35.0, false)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 14.0, 76.0, 18.0, false)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 120.0, 240.0, 240.0, false)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 37.0, 227.0, 495.0, false)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 383.0, 25.0, 383.0, false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 34.0, 2020.0, 74.0, false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 398.0, 59.0, 65.0, false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 457.0, 39.0, 457.0, false)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 384.0, 14.0, 75.0, false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 399.0, 39.0, 496.0, false)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 35.0, 34.0, 17.0, false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 25.0, 65.0, 25.0, false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 110.0, 2019.0, 2019.0, false)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 457.0, 12.0, 139.0, false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 26.0, 25.0, 15.0, false)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 385.0, 2021.0, 12.0, false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 762.0, 65.0, 25.0, false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 73.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 13.0, 12.0, 385.0, false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 139.0, 60.0, 61.0, false)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 120.0, 13.0, 120.0, false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 110.0, 138.0, 111.0, false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 2021.0, 65.0, 65.0, false)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 10.0, 120.0, 120.0, false)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 399.0, 39.0, 38.0, false)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 398.0, 58.0, 398.0, false)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 456.0, 457.0, 12.0, false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 49.0, 65.0, 15.0, false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 12.0, 456.0, 10.0, false)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 10001.0, 399.0, 10001.0, false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 385.0, 10001.0, 14.0, false)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 400.0, 87.0, 139.0, false)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 67.0, 15.0, 26.0, false)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 12.0, 456.0, 456.0, false)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 76.0, 60.0, 76.0, false)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 2022.0, 2020.0, 2020.0, false)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 15.0, 16.0, 12.0, false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 13.0, 60.0, 60.0, false)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 382.0, 11.0, 383.0, false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 8.0, 9.0, 10001.0, false)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 65.0, 37.0, 36.0, false)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 15.0, 15.0, 15.0, false)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 87.0, 138.0, 138.0, false)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 37.0, 24.0, 37.0, false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 10001.0, 17.0, 10001.0, false)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 17.0, 25.0, 25.0, false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 16.0, 121.0, 121.0, false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 495.0, 496.0, 496.0, false)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 65.0, 37.0, 65.0, false)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 2018.0, 2018.0, 18.0, false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 58.0, 65.0, 66.0, false)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 16.0, 75.0, 16.0, false)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 75.0, 11.0, 2020.0, false)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 14.0, 139.0, 10001.0, false)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 383.0, 37.0, 65.0, false)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 11.0, 37.0, 2018.0, false)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 37.0, 386.0, 68.0, false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 2018.0, 1.0, 9999.0, false)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 495.0, 496.0, 495.0, false)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 8.0, 7.0, 10.0, false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 110.0, 49.0, 49.0, false)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 456.0, 457.0, 456.0, false)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 495.0, 17.0, 496.0, false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 1.0, 1.0, 2.0, false)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 3.0, 4.0, 7.0, false)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 5.0, 3.0, 4.0, true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 4.0, 5.0, 3.0, true)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 1.0, 2.0, 1.0, false)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 2.0, 1.0, 1.0, false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 2.0, 2.0, 5.0, false)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 13.0, 14.0, 226.0, false)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 10001.0, 1.0, 1.0, false)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 60.0, 10000.0, 1.0, false)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 9.0, 495.0, 12.0, false)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 13.0, 60.0, 13.0, false)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 120.0, 120.0, 240.0, false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 457.0, 457.0, 456.0, false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 10000.0, 457.0, 10000.0, false)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 13.0, 2019.0, 226.0, false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 13.0, 120.0, 226.0, false)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 9.0, 12.0, 13.0, false)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 8.0, 12.0, 13.0, false)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 457.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 2021.0, 2.0, 2.0, false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 226.0, 457.0, 456.0, false)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 14.0, 10000.0, 10000.0, false)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 10.0, 495.0, 12.0, false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 14.0, 9.0, 495.0, false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 762.0, 763.0, 762.0, false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 10001.0, 1.0, 25.0, false)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 2021.0, 456.0, 2.0, false)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 9.0, 9.0, 12.0, false)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 10000.0, 10000.0, 1.0, false)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 10001.0, 1.0, 457.0, false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 2021.0, 2.0, 3.0, false)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 9.0, 12.0, 9.0, false)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 9.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 10000.0, 1.0, 1.0, false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 77.0, 13.0, 226.0, false)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 10.0, 495.0, 25.0, false)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 226.0, 240.0, 120.0, false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 10001.0, 2020.0, 457.0, false)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 14.0, 240.0, 14.0, false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 9.0, 12.0, 3.0, false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 2020.0, 225.0, 1.0, false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 77.0, 138.0, 77.0, false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 8.0, 456.0, 762.0, false)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 457.0, 77.0, 456.0, false)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 10001.0, 1.0, 10001.0, false)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 9.0, 12.0, 11.0, false)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 457.0, 457.0, 9.0, false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 12.0, 2.0, 3.0, false)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 226.0, 2.0, 2.0, false)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 8.0, 25.0, 12.0, false)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 120.0, 120.0, 120.0, false)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 2020.0, 1.0, 60.0, false)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 383.0, 227.0, 495.0, false)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 457.0, 12.0, 37.0, false)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 763.0, 763.0, 12.0, false)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 8.0, 495.0, 12.0, false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 763.0, 457.0, 456.0, false)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 10001.0, 3.0, 10001.0, false)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 65.0, 2.0, 3.0, false)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 10001.0, 14.0, 77.0, false)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 15.0, 226.0, 12.0, false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 14.0, 12.0, 15.0, false)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 13.0, 13.0, 226.0, false)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 11.0, 13.0, 14.0, false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 10001.0, 110.0, 2.0, false)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 763.0, 12.0, 763.0, false)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 60.0, 12.0, 763.0, false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 455.0, 2.0, 2.0, false)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 763.0, 227.0, 77.0, false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 226.0, 12.0, 240.0, false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 13.0, 226.0, 10000.0, false)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 10002.0, 65.0, 2.0, false)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 10000.0, 9999.0, 1.0, false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 9999.0, 9999.0, 2.0, false)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 763.0, 457.0, 763.0, false)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 13.0, 226.0, 227.0, false)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 2021.0, 8.0, 8.0, false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 11.0, 10000.0, 456.0, false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 226.0, 9.0, 240.0, false)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 1.0, 2019.0, 9999.0, false)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 138.0, 456.0, 10001.0, false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 457.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 35.0, 496.0, 495.0, false)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 14.0, 240.0, 495.0, false)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 226.0, 241.0, 12.0, false)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 763.0, 496.0, 763.0, false)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 65.0, 60.0, 3.0, false)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 12.0, 37.0, 225.0, false)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 457.0, 457.0, 457.0, false)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 65.0, 2.0, 65.0, false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 10000.0, 10001.0, 1.0, false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 225.0, 12.0, 225.0, false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 2020.0, 2021.0, 2020.0, false)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 11.0, 35.0, 37.0, false)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 242.0, 12.0, 13.0, false)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 225.0, 2020.0, 2021.0, false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 12.0, 2.0, 12.0, false)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 763.0, 762.0, 227.0, false)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 456.0, 12.0, 37.0, false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 763.0, 763.0, 763.0, false)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 457.0, 12.0, 10001.0, false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 138.0, 2020.0, 10002.0, false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 14.0, 457.0, 77.0, false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 11.0, 60.0, 763.0, false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 138.0, 3.0, 3.0, false)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 26.117120159873124, 94.48837938393268, 94.48837938393268, false)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 10000.0, 10001.0, 111.0, false)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 35.0, 37.0, 37.0, false)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 12.0, 11.0, 13.0, false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 120.0, 14.0, 25.0, false)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 1.0, 8.0, 2.0, false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 13.0, 36.0, 37.0, false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 10001.0, 13.0, 9.0, false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 14.0, 15.0, 15.0, false)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 241.0, 9.0, 9.0, false)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 2021.0, 2.0, 36.0, false)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 2.0, 2.0, 2021.0, false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 242.0, 226.0, 13.0, false)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 138.0, 137.0, 1.0, false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 10001.0, 2021.0, 10002.0, false)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 456.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 12.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 457.0, 456.0, 2022.0, false)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 383.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 763.0, 496.0, 764.0, false)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 10002.0, 763.0, 3.0, false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 15.0, 241.0, 10000.0, false)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 36.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 120.0, 2022.0, 240.0, false)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 10.0, 12.0, 9.0, false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 9999.0, 2.0, 2.0, false)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 1.0, 15.0, 227.0, false)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 94.48837938393268, 26.117120159873124, 93.65019636949225, false)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 60.0, 13.0, 763.0, false)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 2.0, 2021.0, 2021.0, false)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 496.0, 227.0, 495.0, false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 15.0, 495.0, 9999.0, false)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 14.0, 2.0, 15.0, false)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 399.0, 762.0, 762.0, false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 2.0, 26.0, 25.0, false)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 110.0, 241.0, 12.0, false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 225.0, 226.0, 240.0, false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 2020.0, 1.0, 10.0, false)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 138.0, 455.0, 10002.0, false)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 2019.0, 1.0, 1.0, false)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 10000.0, 10002.0, 111.0, false)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 10.0, 227.0, 227.0, false)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 15.0, 3.0, 1.0, false)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 2021.0, 13.0, 3.0, false)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 15.0, 496.0, 9999.0, false)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 26.0, 2.0, 2.0, false)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 2020.0, 457.0, 457.0, false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 94.82545294464254, 26.117120159873124, 94.48837938393268, false)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 241.0, 111.0, 12.0, false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 77.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 11.0, 12.0, 240.0, false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 242.0, 227.0, 495.0, false)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 137.0, 10000.0, 240.0, false)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 10001.0, 10.0, 1.0, false)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 13.0, 3.0, 3.0, false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 225.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 137.0, 240.0, 137.0, false)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 242.0, 496.0, 495.0, false)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 110.0, 26.0, 12.0, false)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 11.0, 61.0, 763.0, false)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 137.0, 9999.0, 240.0, false)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 10000.0, 60.0, 763.0, false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 77.0, 10002.0, 111.0, false)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 13.0, 456.0, 456.0, false)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 35.0, 457.0, 456.0, false)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 10.0, 12.0, 10001.0, false)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 13.0, 10002.0, 12.0, false)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 2021.0, 13.0, 9999.0, false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 2019.0, 2019.0, 457.0, false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 457.0, 456.0, 457.0, false)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 240.0, 9.0, 9.0, false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 457.0, 225.0, 3.0, false)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 94.48837938393268, 26.117120159873124, 26.117120159873124, false)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 10001.0, 8.0, 495.0, false)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 9999.0, 3.0, 3.0, false)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 8.0, 240.0, 9.0, false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 65.0, 60.0, 65.0, false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 11.0, 15.0, 240.0, false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 226.0, 120.0, 226.0, false)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 2.0, 25.0, 25.0, false)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 10001.0, 111.0, 77.0, false)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 2022.0, 77.0, 138.0, false)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 10000.0, 64.0, 10000.0, false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 10000.0, 35.0, 1.0, false)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 138.0, 37.0, 225.0, false)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 239.0, 240.0, 14.0, false)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 457.0, 456.0, 456.0, false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 138.0, 2.0, 36.0, false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 13.0, 26.0, 2.0, false)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 13.0, 239.0, 12.0, false)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 763.0, 13.0, 763.0, false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 37.0, 26.0, 26.0, false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 764.0, 3.0, 2.0, false)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 10001.0, 8.0, 10001.0, false)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 457.0, 61.0, 2022.0, false)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 64.0, 66.0, 64.0, false)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 60.0, 12.0, 3.0, false)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 10.0, 10000.0, 227.0, false)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 10001.0, 2022.0, 10001.0, false)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 14.0, 136.0, 77.0, false)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 763.0, 8.0, 763.0, false)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 111.0, 10002.0, 13.0, false)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 35.0, 457.0, 457.0, false)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 457.0, 10001.0, 10000.0, false)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 2021.0, 15.0, 14.0, false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 241.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 8.0, 12.0, 11.0, false)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 12.0, 10.0, 13.0, false)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 14.0, 12.0, 13.0, false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 9.0, 495.0, 9.0, false)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 11.0, 15.0, 15.0, false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 11.0, 10002.0, 111.0, false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 14.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 13.0, 120.0, 225.0, false)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 8.0, 11.0, 12.0, false)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 457.0, 10002.0, 226.0, false)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 2.0, 495.0, 495.0, false)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 226.0, 111.0, 226.0, false)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 9998.0, 2.0, 9999.0, false)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 9997.0, 2.0, 9999.0, false)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 458.0, 10003.0, 10002.0, false)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 11.0, 11.0, 764.0, false)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 14.0, 13.0, 13.0, false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 2019.0, 1.0, 2019.0, false)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 13.0, 456.0, 10.0, false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 64.0, 67.0, 120.0, false)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 12.0, 14.0, 12.0, false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 11.0, 12.0, 13.0, false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 2020.0, 2020.0, 2020.0, false)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 120.0, 3.0, 2.0, false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 14.0, 3.0, 14.0, false)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 35.0, 35.0, 13.0, false)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 10001.0, 2021.0, 136.0, false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 764.0, 3.0, 3.0, false)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 10002.0, 11.0, 13.0, false)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 26.117120159873124, 113.29820827740289, 26.117120159873124, false)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 60.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 13.0, 9.0, 10.0, false)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 60.0, 15.0, 13.0, false)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 10000.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 1.0, 9998.0, 227.0, false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 37.0, 36.0, 36.0, false)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 14.0, 763.0, 240.0, false)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 10002.0, 763.0, 2.0, false)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 15.0, 495.0, 1.0, false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 137.0, 762.0, 458.0, false)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 9.0, 455.0, 12.0, false)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 457.0, 10002.0, 10000.0, false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 456.0, 12.0, 11.0, false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 66.0, 455.0, 2.0, false)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 10000.0, 25.0, 10000.0, false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 35.0, 457.0, 455.0, false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 383.0, 2022.0, 495.0, false)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 225.0, 2020.0, 2020.0, false)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 12.0, 14.0, 14.0, false)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 456.0, 10003.0, 10002.0, false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 763.0, 12.0, 9.0, false)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 766.0, 765.0, 12.0, false)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 456.0, 14.0, 457.0, false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 12.0, 12.0, 13.0, false)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 8.0, 11.0, 8.0, false)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 762.0, 763.0, 67.0, false)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 1.0, 240.0, 1.0, false)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 11.0, 2.0, 37.0, false)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 60.0, 11.0, 3.0, false)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 15.0, 226.0, 15.0, false)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 456.0, 10.0, 456.0, false)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 12.0, 10002.0, 10001.0, false)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 764.0, 3.0, 764.0, false)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 763.0, 66.0, 457.0, false)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 10002.0, 10002.0, 10001.0, false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 13.0, 26.0, 26.0, false)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 10.0, 13.0, 2.0, false)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 12.0, 10001.0, 13.0, false)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 2.0, 239.0, 3.0, false)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 137.0, 496.0, 458.0, false)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 762.0, 763.0, 37.0, false)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 15.0, 455.0, 10001.0, false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 496.0, 35.0, 495.0, false)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 11.0, 8.0, 8.0, false)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 36.0, 61.0, 763.0, false)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 763.0, 77.0, 227.0, false)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 241.0, 112.0, 12.0, false)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 10001.0, 3.0, 456.0, false)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 65.0, 66.0, 64.0, false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 2.0, 64.0, 3.0, false)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 2020.0, 457.0, 2020.0, false)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 226.0, 10000.0, 226.0, false)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 10.0, 8.0, 8.0, false)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 9.0, 13.0, 15.0, false)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 10001.0, 2.0, 10001.0, false)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 457.0, 9.0, 10.0, false)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 15.0, 13.0, 15.0, false)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 457.0, 239.0, 12.0, false)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 2019.0, 10001.0, 10001.0, false)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 9.0, 10003.0, 9.0, false)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 2020.0, 458.0, 10001.0, false)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 77.0, 241.0, 241.0, false)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 36.0, 37.0, 65.0, false)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 2020.0, 15.0, 10000.0, false)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 11.0, 7.0, 8.0, false)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 240.0, 1.0, 240.0, false)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 2022.0, 75.0, 138.0, false)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 2021.0, 26.0, 65.0, false)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 60.0, 766.0, 15.0, false)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 14.0, 239.0, 12.0, false)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 137.0, 10000.0, 112.0, false)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 457.0, 227.0, 10001.0, false)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 9999.0, 495.0, 9999.0, false)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 9.0, 11.0, 9.0, false)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 14.0, 495.0, 495.0, false)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 66.0, 64.0, 64.0, false)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 66.0, 64.0, 66.0, false)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 12.0, 240.0, 15.0, false)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 763.0, 3.0, 764.0, false)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 764.0, 241.0, 241.0, false)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 110.0, 10002.0, 13.0, false)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 9999.0, 10000.0, 239.0, false)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 242.0, 241.0, 9.0, false)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 227.0, 9.0, 9.0, false)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 9998.0, 25.0, 495.0, false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 10001.0, 14.0, 383.0, false)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 239.0, 457.0, 1.0, false)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 2021.0, 2.0, 2020.0, false)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, 456.0, 2.0, 456.0, false)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 111.0, 1.0, 60.0, false)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 94.82545294464254, 94.82545294464254, 26.117120159873124, false)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 2.0, 64.0, 2.0, false)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, 111.0, 226.0, 225.0, false)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, 111.0, 1.0, 111.0, false)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 11.0, 25.0, 3.0, false)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 111.0, 67.0, 225.0, false)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 13.0, 242.0, 3.0, false)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 35.0, 35.0, 14.0, false)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 15.0, 14.0, 25.0, false)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 13.0, 120.0, 120.0, false)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, 494.0, 766.0, 495.0, false)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 242.0, 12.0, 226.0, false)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, 9.0, 2019.0, 13.0, false)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 120.27264036217386, 95.48313167066331, 26.117120159873124, false)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, 24.71115668501026, 93.15108572417166, 93.65019636949225, false)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, 24.0, 457.0, 65.0, false)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 64.0, 63.0, 64.0, false)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 1.0, 15.0, 228.0, false)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 240.0, 10.0, 10.0, false)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 2.0, 26.0, 2.0, false)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 242.0, 226.0, 226.0, false)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 9.0, 77.0, 12.0, false)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, 77.0, 10002.0, 8.0, false)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 10.0, 10.0, 10.0, false)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, 458.0, 457.0, 457.0, false)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, 495.0, 9999.0, 495.0, false)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, 2022.0, 9.0, 138.0, false)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, 12.0, 226.0, 226.0, false)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, 9997.0, 1.0, 9999.0, false)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, 13.0, 239.0, 11.0, false)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, 458.0, 27.0, 2.0, false)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, 27.0, 26.0, 2.0, false)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, 226.0, 12.0, 12.0, false)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, 7.0, 1.0, 137.0, false)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, 66.0, 762.0, 763.0, false)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, 7.0, 11.0, 8.0, false)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, 1.0, 15.0, 15.0, false)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, 136.0, 240.0, 137.0, false)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, 456.0, 12.0, 456.0, false)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, 111.0, 77.0, 77.0, false)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, 226.0, 8.0, 225.0, false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, 10000.0, 120.0, 226.0, false)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, 13.0, 457.0, 457.0, false)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, 8.0, 8.0, 8.0, false)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, 762.0, 494.0, 763.0, false)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, 25.16373529161418, 94.48837938393268, 94.48837938393268, false)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, 9997.0, 9999.0, 9997.0, false)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, 455.0, 3.0, 2.0, false)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, 13.0, 240.0, 15.0, false)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, 457.0, 77.0, 14.0, false)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, 2.0, 9.0, 2020.0, false)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, 59.0, 12.0, 8.0, false)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, 66.0, 66.0, 67.0, false)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, 12.0, 3.0, 12.0, false)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, 9.0, 239.0, 12.0, false)
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
	check(t, 1007, 1.0, 11.0, 765.0, false)
	if !t.Failed() { println("ok 1007 HEP_OK_TOKEN") }
	check(t, 1008, 138.0, 138.0, 456.0, false)
	if !t.Failed() { println("ok 1008 HEP_OK_TOKEN") }
}
