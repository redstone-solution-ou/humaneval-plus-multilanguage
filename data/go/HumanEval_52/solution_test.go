package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

// The float literals of the cases can use math (for example for -0.0).
var _ = math.Copysign

func check(t *testing.T, c int, l []float64, threshold float64, expected bool) {
	t.Helper()
	result := BelowThreshold(l, threshold)
	if result != expected {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []float64{1.0, 2.0, 4.0, 10.0}, 100.0, true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []float64{1.0, 20.0, 4.0, 10.0}, 5.0, false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []float64{1.0, 20.0, 4.0, 10.0}, 21.0, true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []float64{1.0, 20.0, 4.0, 10.0}, 22.0, true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []float64{1.0, 8.0, 4.0, 10.0}, 11.0, true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []float64{1.0, 8.0, 4.0, 10.0}, 10.0, false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []float64{0.0, 0.0, 0.0, 0.0}, 1.0, true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []float64{1.0, 3.0, 5.0, 7.0}, 10.0, true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []float64{-1.0, -2.0, -3.0, -4.0}, 0.0, true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []float64{2.0, 4.0, 6.0, 8.0}, 7.0, false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []float64{}, 5.0, true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []float64{1.0, 2.0, 3.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []float64{-4.0, -3.0, -2.0, -1.0}, -5.0, false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []float64{1.0, 2.0, 4.0, 10.0}, 0.0, false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []float64{1.0, 4.0, 7.0, 10.0}, 6.0, false)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []float64{3.5, 2.2, 1.1}, 5.0, true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []float64{1.0, 3.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []float64{1.0, 4.0, 7.0, 10.0}, -2.0, false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []float64{1.0, 4.0, -4.0, 7.0, 10.0}, 6.0, false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []float64{1.0, 2.0, 3.0, -1.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []float64{1.0, 3.0, 5.0, 7.0, 5.0}, 10.0, true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []float64{4.0, -4.0, 7.0, 10.0}, 6.0, false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []float64{-4.0, -3.0, -2.0, -1.0}, -1.0, false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []float64{1.0, 4.0, 7.0, 10.0, 7.0}, 6.0, false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []float64{-4.0, -3.0, -2.0, 4.0, -4.0}, -1.0, false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []float64{1.0, 2.0, 3.0, -1.0, 4.0}, 5.0, true)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []float64{1.0, 3.0, 5.0, 7.0}, 11.0, true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []float64{0.0, -1.0, 0.0, 0.0, 0.0}, 0.0, false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []float64{1.0, 4.0, 7.0, 9.0}, 10.0, true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []float64{1.0, 2.0, -4.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []float64{1.0, 0.0}, 5.0, true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []float64{-1.0, -2.0, -4.0}, 0.0, true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []float64{1.0, 0.0}, 4.0, true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []float64{1.0, 3.0, 7.0, 5.0}, 10.0, true)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []float64{1.0, 2.0, 3.0, -1.0, 4.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []float64{1.0, 3.0, 10.0, 4.0}, 5.0, false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []float64{3.0, 1.0, 4.0, 7.0, 10.0, 7.0}, 6.0, false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []float64{1.1, 3.5, 2.2, 1.1}, 5.0, true)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []float64{-4.0, -3.0, 4.0, -4.0}, -1.0, false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []float64{1.0, 4.0, 7.0, 9.0, 1.0}, 10.0, true)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []float64{1.0, 4.0, 7.0, 10.0, 7.0}, 5.0, false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []float64{3.5, 2.6445924145352944, 2.2, 1.1}, 3.0, false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []float64{0.0, -1.0, -2.0, -4.0}, 0.0, false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []float64{1.0, 3.0, 7.0, 5.0}, -3.0, false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []float64{0.0, 0.0, 2.0, 0.0, 0.0}, 1.0, false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []float64{-1.0, -2.0, -4.0}, -4.0, false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []float64{1.0, 0.0, 0.0}, 3.0, true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []float64{1.0, 3.0, 7.0, 5.0}, -1.0, false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []float64{4.0, -4.0, 7.0, 10.0}, -2.0, false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []float64{1.0, 4.0, 7.0, 9.0}, 6.0, false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []float64{7.0, -2.0, -3.0, -3.0, -4.0}, 0.0, false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []float64{1.0, 0.0, 0.0}, -4.0, false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []float64{3.5, 2.2, 1.1}, -4.0, false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []float64{-4.0, -3.0, -2.0, 4.0}, -1.0, false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []float64{1.0, 2.0, 3.0, 4.0}, 1.0, false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []float64{4.0, -4.0, 7.0, 10.0}, 7.0, false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []float64{0.0, -1.0, 0.0, 0.0, 0.0}, 8.0, true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []float64{1.0, 2.0, 5.0, 3.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []float64{-1.0, 8.0, -2.0, -4.0, 8.0}, -2.0, false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []float64{1.0, 3.0, 7.0, 5.0}, 8.0, true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []float64{-1.0, -2.0, -4.0}, -5.0, false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []float64{2.0, 4.0, 6.0, 8.0}, 6.0, false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []float64{-3.0, -2.0, 4.0}, -1.0, false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []float64{1.0, 4.0, 7.0, 9.0, 1.0}, 11.0, true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []float64{1.0, 4.0, 7.0, 9.0, 9.0}, 10.0, true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []float64{-2.0, -4.0}, -4.0, false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []float64{1.0, 5.0, 7.0}, 10.0, true)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []float64{4.0, -4.0, 7.0, 10.0, -4.0}, 7.0, false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []float64{1.0, 3.0, 4.0}, 2.0, false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []float64{1.0, -3.0, 2.0, 3.0, 4.0}, 1.0, false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []float64{6.0, 4.0, -4.0, 7.0, 10.0}, 7.0, false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []float64{3.5, 2.2, 3.5}, 5.0, true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []float64{1.0, 2.0, -5.0, -4.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []float64{1.0, 3.0, 7.0, 5.0}, 9.0, true)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []float64{-2.0, -4.0}, -5.0, false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []float64{1.0, 4.0, 7.0, 10.0, 7.0}, 4.0, false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []float64{1.0, 0.0, 0.0}, 5.0, true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []float64{1.0, 3.0, 7.0, 11.0}, -3.0, false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []float64{-1.0, 8.0, -2.0, 8.0}, -2.0, false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []float64{1.0, 0.0, 2.0, 0.0, 0.0}, 2.0, false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []float64{-3.0, -3.0, -2.0, 4.0}, -1.0, false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []float64{3.5, 3.5, 2.2, 3.5, 3.5}, 5.0, true)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []float64{4.0, -4.0, -2.0, 7.0, 10.0}, 6.0, false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []float64{1.0, 0.0, 2.0, 0.0, 0.0}, 3.0, true)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []float64{1.0, 2.0, 3.0, -1.0, 4.0, 4.0}, 5.0, true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []float64{1.0, 3.0, 7.0, 5.0, 3.0}, 9.0, true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []float64{1.0, 8.0, 7.0, 5.0}, -3.0, false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []float64{-2.0, -3.0, -3.0, -4.0}, 0.0, true)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []float64{-3.0, -2.0, 4.0, 4.0, -2.0}, 0.0, false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []float64{-1.0, 1.0, 2.0, 3.0, -1.0, 4.0, 4.0}, 4.0, false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []float64{3.0, 5.0, 7.0}, 11.0, true)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []float64{-4.0, -3.0, -2.0, 4.0}, 0.0, false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []float64{-3.0, -2.0, 4.0}, 8.0, true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []float64{0.0, 1.0, 0.0}, 4.0, true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []float64{1.0, 2.0, -5.0, -4.0, 4.0}, 11.0, true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []float64{-4.0, -3.0, -2.0, 4.0, -2.0}, 1.0, false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []float64{3.0, 1.0, 1.0, 4.0, 7.0, 10.0, 7.0}, 6.0, false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []float64{1.0, 1.0, 1.0}, 4.0, true)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []float64{5.5, 6.2, 7.9, 8.1}, 9.0, true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 15.0, false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []float64{100.0, -200.0, 300.0, -400.0, 500.0, -600.0}, 100.0, false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 31.25}, 2000.0, true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []float64{10000000.0, 9000000.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3}, 0.0, false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []float64{}, 0.0, true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []float64{10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []float64{}, -1.0, true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []float64{10000000.0, 9000000.0, 8000001.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []float64{}, 1.0, true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 20.0, false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 31.25}, 125.0, false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []float64{100.0, -200.0, 300.0, -400.0, 500.0, -600.0}, 1.0, false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []float64{5.5, 6.2, 7.9, 8.1}, 500.0, true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []float64{100.0, 2000000.0, 300.0, -400.0, 500.0, -600.0}, 100.0, false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []float64{10000000.0, 9000000.0, 8000000.0, 7000000.0, 6000000.0, -200.0, 10000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 14.0, false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []float64{100.0, -200.0, -400.0, 500.0, -600.0}, 8000001.0, true)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []float64{5.5, 6.2, 7.9, 8.1}, 501.0, true)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 7000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []float64{5.5, 6.2, 7.9, 8.1}, 10.0, true)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []float64{}, 7000000.0, true)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []float64{5.5, 6.2, 7.9, 8.1, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0}, 10000001.0, false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []float64{5.5, 6.2, 7.9, 8.1, 6.2, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []float64{62.5, 16.953176162073675, 2.9851560365316985}, 1.0, false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []float64{2000000.0, 8000001.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []float64{100.0, 2000000.0, 300.0, -400.0, 500.0, -600.0}, -1.0, false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []float64{10000000.0, 9000000.0, 8000000.0, 7000000.0, 6000000.0, -200.0, 10000000.0}, 10000002.0, true)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []float64{0.1, 5.5, 6.2, 7.9, 8.1}, 500.0, true)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []float64{5.5, 6.2, 7.9, 8.1}, 100.0, true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []float64{10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000002.0, true)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []float64{10000000.0, 9000000.0, 8000001.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 7000000.0}, 125.0, false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 10000002.0, true)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []float64{100.0, -200.0, -400.0, 500.0, -600.0}, 8000002.0, true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []float64{5.5, 6.2, 7.9, 8.565673083320917}, 10.0, true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 499.0, true)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []float64{10.0, 20.0, 21.0, -30.0, 40.0, -50.0}, 15.0, false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []float64{100.0, 2000000.0, 300.0, 500.0, -600.0}, 8000000.0, true)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 200.0, 7000000.0, 6000000.0, 2000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 31.25}, 1999.0, true)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []float64{5.5, 6.2, 8.565673083320917}, 10.0, true)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0}, 10.0, false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []float64{100.0, 250.0, 2000000.0, 300.0, -400.0, 500.0, -600.0}, 100.0, false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []float64{5.5, 6.2, 7.9, 8.1, 5.6573184258702085, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []float64{5.5, 6.2, 7.9, 6.287047990560678, 8.1}, 10000000.0, true)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []float64{62.5, 16.953176162073675, 2.9851560365316985, 16.953176162073675}, 1.0, false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 10000003.0, true)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []float64{10.0, 20.0, 1.0, 40.0, -50.0}, 15.0, false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []float64{2000000.0, 8000001.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 2000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []float64{2000000.0, 8000001.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 2000000.0, 6000000.0, 2000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []float64{}, 1000.0, true)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []float64{2000000.0, 8000001.0, 1000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 2000000.0, 6000000.0, 2000000.0, 2000000.0}, 499.0, false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []float64{10.0, 20.0, -30.0, 40.0, 499.0}, 14.0, false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []float64{5.5, 7.9, 8.1}, 9.0, true)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []float64{}, -2.0, true)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 19.0, false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []float64{100.0, 250.0, 2000000.0, 300.0, -400.0, 500.0, -600.0}, 1999.0, false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []float64{1000.0, 500.0, 126.0, 250.0, 125.0, 62.5, 31.25, 31.25, 500.0}, 2000.0, true)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []float64{7.468707181862638, 5.5, 6.2, 7.9, 8.565673083320917}, 10.0, true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, -50.0, false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 10000001.0}, 10.0, false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 13.0, false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []float64{100.0, -200.0, 300.0, -400.0, 500.0}, 1.0, false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []float64{5.5, 6.2, 8.565673083320917, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []float64{}, 1001.0, true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []float64{10000000.0, 9000000.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 8000002.0, false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []float64{10.0, 20.0, 21.0, -30.0, 40.0, -50.0}, 14.0, false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []float64{100.0, 200.0, 300.0, 0.1, 0.2}, 0.0, false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 10000001.0}, 0.0, false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []float64{100.0, 200.0, 300.0, 0.1, 0.2}, 9000000.0, true)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []float64{-200.0, 10.0, 20.0, -30.0, 40.0, -50.0}, 8000000.0, true)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []float64{10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 100.0, false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []float64{5.5, 6.2, 7.9}, 11.0, true)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []float64{16.953176162073675, 2.9851560365316985}, 1.0, false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []float64{100.0, -200.0, 300.0, -400.0, 500.0, 300.0}, 1.0, false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []float64{-200.0, 300.0, -400.0, 500.0, -600.0}, 100.0, false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []float64{10.0, 20.0, -30.0, 40.0, -50.0, 20.0}, 499.0, true)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []float64{10.0, 20.0, -30.0, 40.0, 20.0, -50.0}, 19.0, false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []float64{5.5, 2.8, 6.2, 8.1}, 9.0, true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []float64{0.1, 5.5, 7.9, 8.1}, 500.0, true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []float64{100.0, -200.0, 300.0, -400.0, 500.0, 499.0, -600.0}, 1.0, false)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []float64{10.0, 20.0, 1.0, 40.0, 9.0, -50.0, -50.0}, 499.0, true)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []float64{100.0, -200.0, 300.0, 0.0, 500.0, 300.0}, 9.0, false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []float64{2000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, -51.0, false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []float64{-200.0, 300.0, -400.0, -600.0, 300.0}, 100.0, false)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []float64{5.5, 6.2, 7.9, 8.1, 6.2, 6.2}, 8000001.0, true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 10000001.0}, 8000001.0, false)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []float64{5.5, 2.8, 6.2, 8.1}, 7000001.0, true)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []float64{-200.0, 300.0, 8000000.0, -400.0, -600.0, 300.0}, 100.0, false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []float64{5.5, 6.2, 7.9}, 13.0, true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []float64{1000.0, 500.0, 250.0, 125.0, 6.635714530100879, 62.5, 31.25}, 2000000.0, true)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []float64{100.0, 250.0, 2000000.0, 300.0, -400.0, 500.0, -600.0}, 1998.0, false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []float64{10000000.0, 9000000.0, 1998.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 100.0, false)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []float64{100.0, 2000000.0, 300.0, -400.0, 500.0, -600.0}, -2.0, false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []float64{5.5, 6.2, 7.9, 8.1, 5.6573184258702085, 6.2, 7.9}, 10.0, true)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []float64{1.5, 1000.0, 500.0, 250.0, 125.0, 6.635714530100879, 62.5, 31.25}, 2000000.0, true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 1001.0, 2000000.0, 7000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []float64{10000000.0, 8000002.0, 9000000.0, 8000001.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 7000000.0}, 125.0, false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []float64{10.0, 20.0, 1.0, 40.0, 9.0, -50.0, -50.0}, 500.0, true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 6000000.0, 2000.0, 8000000.0}, -199.0, false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []float64{-200.0, 300.0, 8000000.0, -400.0, -600.0, 300.0}, 1001.0, false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0, 8000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 200.0, false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []float64{100.0, -200.0, 300.0, -400.0, 500.0, 499.0, -600.0}, 10000001.0, true)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []float64{10.0, 20.0, 21.0, 300.0, -30.0, 40.0, -50.0, 10.0}, 10.0, false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []float64{100.0, -200.0, -400.0, 500.0, -600.0}, 10.0, false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []float64{9.263975784000001, 5.5, 6.2, 8.565673083320917, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []float64{5.5, 2.8, 6.2, 8.1}, 10000001.0, true)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 9999999.0, false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3, 0.2}, -1.0, false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []float64{5.5, 6.2, 3.18463343128131, 7.9, 8.1, 5.6573184258702085, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []float64{100.0, -400.0, 499.0, -600.0}, 8000001.0, true)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []float64{8000001.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 6000000.0, 2000.0, 8000000.0}, 7000001.0, false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []float64{10.0, -400.0, 20.0, -30.0, 40.0, 499.0}, 40.0, false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []float64{8000001.0, 9999998.0, 10000000.0, 9000000.0, 10.0, 9999999.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []float64{5.5, 2.1549458848411773, 6.2, 7.9}, 10.0, true)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []float64{5.5, 2.1549458848411773, 6.2, 7.9}, 9.0, true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []float64{10000000.0, 9000000.0, 8000000.0, 6000000.0, -200.0, 10000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 12.0, false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []float64{10000000.0, 9000000.0, 8000001.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, -200.0, false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []float64{10000000.0, 9000000.0, 1998.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 6000000.0}, 100.0, false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []float64{100.0, 300.0, 0.1, 0.2}, 9000000.0, true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []float64{5.5, 6.2, 7.9, 5.5}, 11.0, true)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []float64{1000.0, 500.0, 250.0, 125.0, 6.635714530100879, 62.5, 31.25}, 2000001.0, true)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []float64{9.0, 20.0, 2000.0, 40.0, -50.0}, 499.0, false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []float64{10.0, 20.0, 21.0, -30.0, 40.0, -50.0}, 7000001.0, true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []float64{-200.0, 10.0, 20.0, -30.0, 40.0, 8000000.0, -50.0}, 8000000.0, false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []float64{2000000.0, 8000001.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 2000000.0, 6000000.0, 2000000.0, 2000000.0}, 10000002.0, true)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []float64{100.0, -200.0, 0.0, 500.0, 300.0}, 9.0, false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []float64{100.0, -200.0, 300.0, -400.0, 500.0, -600.0, 500.0}, 19.0, false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []float64{100.0, 2000000.0, 10000002.0, 500.0, 8000002.0}, 8000000.0, false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []float64{2000000.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 7000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []float64{5.5, 2.8, 8.1}, 7000001.0, true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []float64{}, 999.0, true)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []float64{-200.0, 300.0, 8000000.0, -400.0, -600.0, 300.0, 300.0}, 125.0, false)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []float64{5.5, 6.2, 8.462009039856612, 8.565673083320917}, 10.0, true)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []float64{2000000.0, 8000001.0, 1000.0, 10000000.0, 8000001.0, 10.0, 8000000.0, 2000000.0, 6000000.0, 2000000.0, 2000000.0}, 9999998.0, false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []float64{5.5, 6.2, 7.9, 8.1, 8.855464118192813, 5.6573184258702085, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []float64{8000001.0, 9999998.0, 10000000.0, 9000000.0, 10.0, 9999999.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 9999998.0}, 20.0, false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []float64{10000000.0, 9000000.0, 8000001.0, 8000000.0, 7000000.0, 6000001.0, 2000000.0, 7000000.0}, 125.0, false)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []float64{10.0, 20.0, 1000.0, -30.0, 40.0, -50.0}, 15.0, false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []float64{10.0, 20.0, -30.0, 0.0, 40.0, -50.0}, 13.0, false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000001.0, 2000000.0, 8000000.0}, -50.0, false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []float64{2000000.0, 10000000.0, 10.0, 200.0, 7000000.0, 6000000.0, 2000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []float64{100.0, -200.0, 300.0, 9999998.0, -400.0, 500.0, 499.0, -600.0}, 10000002.0, true)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []float64{2000000.0, 10000000.0, 9000000.0, -30.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, -2.0, false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []float64{100.0, -200.0, -400.0, 500.0}, 6000000.0, true)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []float64{2000000.0, 8000001.0, 10000000.0, 9000000.0, 10.0, 8000000.0, 7000000.0, 2000000.0, 6000000.0, 10.0, 2000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []float64{100.0, -200.0, -400.0, 500.0, -600.0}, 40.0, false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []float64{5.5, 6.2, 7.9, 6.287047990560678, 7.938381848412779, 8.1, 7.9}, 10000000.0, true)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []float64{10.0, 6000001.0, -30.0, 40.0, -50.0}, 13.0, false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []float64{5.5, 6.2, 7.9, 8.1}, 9999999.0, true)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []float64{10.0, 20.0, -30.0, 40.0, -50.0, 20.0}, 126.0, true)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []float64{10000000.0, 9000000.0, 8000001.0, 8000000.0, 7000000.0, 6000000.0, 2000001.0}, 10000001.0, true)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []float64{5.5, 6.2, 7.9, 8.1, 8.855464118192813, 5.6573184258702085, 11.869088428731756, 6.2}, 10000001.0, true)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []float64{100.0, 9999999.0, -400.0, 19.0}, 8000001.0, false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []float64{8000001.0, 1000.0, 9999998.0, 10000000.0, 9000000.0, 10.0, 9999999.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 9999998.0}, 20.0, false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []float64{}, 2000.0, true)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 7999999.0}, 125.0, false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []float64{-200.0, 10.0, 20.0, -30.0, 40.0, -50.0}, 9000000.0, true)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []float64{-200.0, 10.0, -200.0, 11.0, -30.0, 40.0, -50.0}, 8000000.0, true)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []float64{5.5, 2.1549458848411773, 6.2, 7.9}, 9999999.0, true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []float64{10.0, 20.0, -30.0, 40.0, 500.0, 20.0}, 126.0, false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []float64{10000000.0, 9000000.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0, 6000000.0}, 99.0, false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []float64{2.194922883433771, 6.2, 7.9, 8.1}, 9999999.0, true)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []float64{1.0, 0.0, 1.0, 0.0, 0.0, 0.0, 1.0, 0.0, 1.0, 0.0}, -1.0, false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []float64{1000.0, 500.0, 250.0, 125.0, 6.635714530100879, 62.5, 31.25, 31.25}, 499.0, false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []float64{2000000.0, 501.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0, 8000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []float64{10.0, 20.0, 14.0, 40.0, -50.0}, 12.0, false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []float64{10.0, 20.0, -30.0, 40.0, -50.0, -50.0}, 12.0, false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 10000001.0}, 8000002.0, false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []float64{5.5, 6.2, 7.9, 8.1, 6.2, 6.2}, 1.0, false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 7999999.0}, 200.0, false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []float64{100.0, -200.0, 300.0, -400.0, 500.0}, 12.0, false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []float64{0.1}, 1001.0, true)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []float64{100.0, -200.0, 300.0, -400.0, 500.0, 499.0, -600.0}, 9000000.0, true)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []float64{1000.0, 500.0, 250.0, 125.0, 6.635714530100879, 62.5, 31.25, 31.25, 100.0}, 499.0, false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []float64{2000000.0, 10000001.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 8000000.0}, 10000001.0, false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []float64{2000000.0, 10000002.0, 8000002.0}, 2000.0, false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []float64{5.5, 6.2, 7.934953681964755, 8.1, 5.6573184258702085, 6.2}, 10.0, true)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []float64{10.0, 20.0, -30.0, 40.0, -50.0, -50.0}, -61.0, false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 8000000.0}, 9999999.0, false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []float64{100.0, 2000000.0, 300.0, -400.0, 500.0}, -1.0, false)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []float64{10.0, 20.0, -30.0, 40.0, 499.0, -30.0}, 14.0, false)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []float64{5.5, 2.8, 6.2, 8.1}, 2000001.0, true)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []float64{100.0, 2000.0, -200.0, 0.0, 500.0, 300.0}, 13.0, false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []float64{2000000.0, 9000000.0, 8000000.0, 6000000.0, 2000001.0, 8000000.0}, -51.0, false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []float64{100.0, 9999999.0, -400.0}, 8000001.0, false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []float64{8000001.0, 9999998.0, 9000000.0, 10.0, 9999999.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []float64{100.0, -200.0, 300.0, -400.0, 500.0, -600.0, 300.0}, 1.0, false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []float64{2000000.0, 9000000.0, 8000000.0, 6000000.0, 2000001.0, 8000000.0}, -52.0, false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []float64{2000000.0, 10000000.0, 200.0, 7000000.0, -30.0, 6000000.0, 2000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []float64{5.5, 6.2, 7.9, 8.565673083320917}, 13.0, true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []float64{6.2, 7.9, 8.1, 6.2, 6.2}, 8000001.0, true)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []float64{10000000.0, 9000000.0, 10000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0, 10000001.0, 10000000.0}, 10.0, false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []float64{2000000.0, 10000000.0, 9000000.0, 8000000.0, 6000000.0, 2000000.0, 7999999.0, 2000000.0}, 200.0, false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []float64{10000000.0, 9000000.0, 10000001.0, 9.0, 8000000.0, 6000000.0, 10000001.0}, -400.0, false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []float64{10.0, 20.0, 21.0, 300.0, -30.0, 40.0, 11.0, 10.0}, 10.0, false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []float64{10.0, 20.0, -30.0, -50.0, 40.0}, 13.0, false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []float64{5.5, 2.1549458848411773, 6.2, 7.9}, -30.0, false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []float64{-200.0, 300.0, 8000000.0, -400.0, -600.0, 300.0, -200.0}, 100.0, false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []float64{10000000.0, 9000000.0, 10000001.0, 2000001.0, 10.0, 8000000.0, 6000000.0, 2000000.0}, 10.0, false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []float64{5.5, 6.2, 7.9}, -1.0, false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []float64{9.0, 20.0, 40.0, -50.0}, 499.0, true)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []float64{-200.0, 300.0, 8000000.0, -600.0, 300.0}, 100.0, false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []float64{100.0, 9999999.0, -400.0, 19.0}, 8000000.0, false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []float64{2.194922883433771, 6.2, 7.9, 8.1}, 9999998.0, true)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []float64{5.5, 2.194922883433771, 6.2, 8.1}, 125.0, true)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []float64{100.0, 1999999.0, 2000000.0, 300.0, 500.0, -600.0}, 8000000.0, true)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 16.0, false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []float64{5.0}, 5.0, false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []float64{10.0}, 5.0, false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []float64{4.0}, 5.0, true)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []float64{5.0, 5.0, 5.0}, 5.0, false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []float64{1.0, 2.0, 3.0, 4.0}, 5.0, true)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []float64{10.0, 20.0, 30.0}, 5.0, false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []float64{-5.0, 10.0, -3.0, 1.0}, 0.0, false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []float64{0.0, 0.0, 0.0, 0.0}, 5.0, true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []float64{-5.0, -4.0, -3.0}, -6.0, false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []float64{10000000.0, 9000000.0, 8000000.0, 7000000.0, 6000000.0, 2000000.0}, 2000.0, false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 6000000.0, true)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3}, 6000000.0, true)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []float64{10.0, 20.0, -30.0, 40.0, -50.0, 20.0}, 6000000.0, true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 2000000.0}, 2000.0, false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []float64{5.5, 6.2, 7.9, 8.1}, 300.0, true)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []float64{6.2, 7.9, 8.1}, 300.0, true)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3}, 40.0, false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []float64{5.5, 6.2, 7.9}, -200.0, false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []float64{5.5, 6.2, 7.9}, 8000000.0, true)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []float64{5.5, 6.2, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3, 0.2}, 0.0, false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []float64{5.5, 6.2, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []float64{6.2, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3, 0.2, 100.0}, 0.0, false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []float64{100.0, -200.0, 300.0, -400.0, 500.0, -600.0}, 2000.0, true)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []float64{6.2, 7.9}, -201.0, false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 30.807804019985152}, 2000.0, true)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []float64{1000.0, 0.7, 500.0, 250.0, 125.0, 62.5, 31.25}, 2000.0, true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []float64{6.4133956835438735, 7.9}, -200.0, false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []float64{10.0, 20.0, 15.0, 40.0, -50.0, 20.0}, 6000000.0, true)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []float64{7.9, 7.9, 7.9}, 1000.0, true)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []float64{10.0, 20.0, -30.0, 40.0, -50.0, 20.0}, 9.0, false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []float64{100.0, 200.0, 300.0, 0.06967522411157957, 0.2, 0.3, 0.2, 100.0}, 0.0, false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 30.807804019985152}, 8000000.0, true)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []float64{10.0, 20.0, -30.0, -51.0, 40.0, -50.0, 20.0}, 6000000.0, true)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []float64{5.766499924540022, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []float64{5.5, 6.2, 7.9, 6.2}, 300.0, true)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []float64{10.0, 20.0, -51.0, 40.0, -50.0, 20.0}, 6000000.0, true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []float64{5.5, 6.2, 7.9, 6.2}, 301.0, true)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3, 0.2}, 40.0, false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 500.0, 2000000.0}, 2000.0, false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []float64{10.0, 20.0, -51.0, 40.0, -50.0, 200.0, 20.0}, 6000000.0, true)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []float64{5.5, 6.2212876393256, 6.2, 7.9, 6.2}, 302.0, true)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 30.807804019985152, 500.0}, 2001.0, true)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []float64{1000.0, 500.0, 250.0, 62.5, 30.807804019985152}, 2000.0, true)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []float64{5.5, 5.50048632089892, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []float64{1000.0, 500.0, 250.0, 62.5, 30.807804019985152, 62.5}, 2000.0, true)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []float64{5.5, 6.2, 8.8519061638015}, 300.0, true)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []float64{5.5, 5.50048632089892, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []float64{5.5, 7.9}, -200.0, false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 100.0, 8000000.0}, 2000.0, false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []float64{5.5, 7.9}, -199.0, false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3, 0.2, 100.0}, 9.0, false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []float64{1000.0, 500.0, 250.0, 62.5, 30.807804019985152}, -200.0, false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []float64{500.0, 250.0, 62.5, 30.807804019985152}, 2000.0, true)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []float64{6.576799211228067, 5.5, 5.50048632089892, 6.2212876393256, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3}, 302.0, true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []float64{6.2, 7.9}, 250.0, true)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []float64{6.576799211228067, 5.5, 5.50048632089892, 6.2212876393256, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []float64{10.0, 20.0, -30.0, 39.0, 40.0, -50.0}, 6000000.0, true)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []float64{5.5, 7.9}, 2001.0, true)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []float64{5.871122108907659, 6.2, 7.9, 6.2}, 301.0, true)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []float64{5.5, 6.2212876393256, 6.2, 7.9, 6.2}, -200.0, false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []float64{10.0, 20.0, -30.0, 39.0, 40.0, -50.0}, 302.0, true)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []float64{1000.0, 500.0, 250.0, 6000000.0, 62.5, 31.25}, 2000.0, false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 2000000.0}, 10000000.0, false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []float64{5.5, 5.50048632089892, 0.5, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []float64{6.2, 7.9}, 299.0, true)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []float64{1000.0, 500.0, 250.0, 125.0, 30.807804019985152, 500.0}, 2001.0, true)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []float64{10.0, 20.0, -30.0, -51.0, 40.0, -50.0, 20.0}, -399.0, false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 500.0, 2000000.0}, 15.0, false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []float64{5.5, 6.6284378542197375, 5.50048632089892, 7.9, 7.9}, 300.0, true)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []float64{6.990844960737688, 5.5, 6.2, 7.9, 8.1}, 300.0, true)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []float64{6.2}, -201.0, false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []float64{100.0, 200.0, 0.1, 0.2, 0.3, 0.2}, 0.0, false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []float64{5.5, 6.38359489632532, 8.8519061638015}, 300.0, true)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []float64{6.2, 7.9, 7.9}, 299.0, true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []float64{1.430414675639685, 6.2, 7.9, 0.32055210364227493}, 300.0, true)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []float64{100.0, 200.0, 300.0, 0.2, 0.3}, 1.0, false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []float64{7.9, 7.9, 7.9, 7.9}, 1000.0, true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []float64{5.5, 6.878384299672373, 7.9}, 15.0, true)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []float64{30.0, 97.0, 90.0, -200.0, 59.0}, 0.0, false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []float64{30.0, 97.0, 90.0, 59.0}, 0.0, false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []float64{5.5, 6.6284378542197375, 5.50048632089892, 7.9, 7.9}, 299.0, true)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []float64{1000.0, 500.0, 250.0, 125.0, 62.5, 30.807804019985152}, 7999999.0, true)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []float64{6.2, 7.9, 6.2}, -201.0, false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []float64{1000.0, 500.0, 250.0, 62.5, 62.534685136963134, 30.807804019985152, 62.5}, 2000.0, true)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 100.0, 8000000.0}, -50.0, false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []float64{6.110733640513043, 5.5, 6.2}, 8000000.0, true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []float64{10.0, 20.0, -51.0, 40.0, -50.0, 20.0, 40.0}, 6000000.0, true)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []float64{10.0, 20.0, -51.0, 40.0, -50.0, 20.0, -51.0}, 6000001.0, true)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []float64{100.0, 200.0, 300.0, 0.1, 0.2, 0.3, 0.2, 100.0}, 8.0, false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []float64{2.5, 7.9, 7.9, 7.9}, 1000.0, true)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []float64{1000.0, 500.0, 250.0, 62.5, 30.807804019985152, 62.5}, 200.0, false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []float64{-400.0, 100.0, -200.0, 300.0, -400.0, 500.0, -600.0, -600.0}, 302.0, false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []float64{100.0, 200.0, 300.0, 0.06967522411157957, 0.2, 0.3, 0.2, 100.0, 0.2}, 0.0, false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []float64{10000000.0, 9000000.0, 8000000.0, 2000.0, 6000000.0, 100.0, 8000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []float64{5.871122108907659, 6.2, 7.9}, 301.0, true)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []float64{7.9, 7.9, 7.9, 7.9, 7.9}, 1000.0, true)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []float64{6.576799211228067, 5.5, 1.5311576847949309, 5.50048632089892, 6.2212876393256, 7.9, 7.9}, -199.0, false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []float64{3.284373826304595, 1000.0, 500.0, 250.0, 62.5, 30.807804019985152, 500.0}, 2000.0, true)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []float64{7.9, 7.9, 7.9, 7.9, -0.28791951724548404, -0.28791951724548404}, 1000.0, true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []float64{0.2, 62.5, -63.579573934400166, 0.5, 98.82739614126038, -0.28791951724548404, -50.78504214587984, 58.062454697705476, 55.110190228263775, 10.520189946545017}, 0.0, false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []float64{10.0, 20.0, -30.0, 40.0, -50.0}, 59.0, true)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []float64{1000.0, 500.0, 250.0, 62.5, 30.807804019985152, -50.78504214587984, 62.5}, 2000.0, true)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []float64{10000001.0, -200.0, 300.0, -400.0, 500.0, -600.0}, 1999.0, false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []float64{5.5, 6.2}, 300.0, true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []float64{10000000.0, 9000000.0, 7999999.0, 2000.0, 6000000.0, 2000000.0}, 10000001.0, true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
}
