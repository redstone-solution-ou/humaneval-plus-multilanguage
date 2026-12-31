package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected bool) {
	t.Helper()
	result := IsEqualToSumEven(n)
	if result != expected {
		t.Fatalf("case %d: IsEqualToSumEven(%d) = %t, expected %t", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 4, false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 6, false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 8, true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 10, true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 11, false)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 12, true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 13, false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 16, true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 20, true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 22, true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 24, true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 30, true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 36, true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 40, true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 42, true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 48, true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 50, true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 28, true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 41, false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 21, false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 39, false)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 23, false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 25, false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 35, false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 19, false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 49, false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 51, false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 52, true)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 47, false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 37, false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 34, true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, -79, false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 29, false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 53, false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 57, false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 56, true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, -2, false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 0, false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 2, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 5, false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 9, false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 15, false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 27, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 100, true)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 105, false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, -3, false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 76, true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 101, false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 98, true)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 3, false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 97, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 7, false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 1, false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 99, false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, -50, false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 102, true)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, -71, false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, -1, false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, -72, false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, -27, false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 104, true)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 96, true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, -26, false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, -39, false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, -55, false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, -29, false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, -66, false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 14, true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, -42, false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 77, false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, -38, false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, -30, false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, -25, false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, -34, false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 78, true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 103, false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, -65, false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, -49, false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, -18, false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, -7, false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 75, false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, -37, false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, -73, false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, -51, false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 106, true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 64, true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, -52, false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, -8, false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, -6, false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, -10, false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 107, false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 26, true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 18, true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 108, true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 109, false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 17, false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 110, true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 31, false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, -98, false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, -87, false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, -5, false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, -40, false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, -88, false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, -4, false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 55, false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, -86, false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 32, true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 54, true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, -68, false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, -90, false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, -91, false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, -78, false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, -80, false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
}
