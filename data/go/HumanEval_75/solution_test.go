package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, a int, expected bool) {
	t.Helper()
	result := IsMultiplyPrime(a)
	if result != expected {
		t.Fatalf("case %d: IsMultiplyPrime(%d) = %t, expected %t", c, a, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 5, false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 30, true)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 8, true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 10, false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 33, false)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 49, false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 77, false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 91, false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 99, true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 6, false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 90, false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 98, true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 25, false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 21, false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 48, false)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 20, true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 22, false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 32, false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 26, false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 78, true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 19, false)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 47, false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 31, false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 29, false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, -98, false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, -37, false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, -38, false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 28, true)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 18, true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 23, false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, -92, false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, -2, false)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 57, false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, -99, false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 58, false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 56, false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, -1, false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 92, true)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 1, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, -80, false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 34, false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, -75, false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, -100, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, -95, false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 16, false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, -94, false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 17, false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 59, false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, -7, false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 93, false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, -82, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, -15, false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, -81, false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, -96, false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, -74, false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 2, false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 3, false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 7, false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 97, false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 42, true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, -101, false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 43, false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 44, true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 45, true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, -56, false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 60, false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, -55, false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 46, false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 62, false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 55, false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 61, false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 41, false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 40, false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, -57, false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 63, true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, -102, false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 52, true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, -72, false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, -97, false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 94, false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 12, true)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 89, false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 53, false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 0, false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 64, false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, -58, false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 65, false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, -71, false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 95, false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 35, false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, -70, false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 96, false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, -59, false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 15, false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, -33, false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
}
