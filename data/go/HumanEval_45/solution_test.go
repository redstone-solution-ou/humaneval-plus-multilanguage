package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func closeEnough(got, want float64) bool {
	if got == want {
		return true
	}
	if math.IsNaN(want) {
		return math.IsNaN(got)
	}
	if math.IsInf(want, 0) || math.IsInf(got, 0) {
		return false
	}
	return math.Abs(got-want) <= 1e-06+1e-7*math.Abs(want)
}

func check(t *testing.T, c int, a, h float64, want float64) {
	t.Helper()
	got := TriangleArea(a, h)
	if !closeEnough(got, want) {
		t.Fatalf("case %d: TriangleArea(%v, %v) = %v, want %v", c, a, h, got, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 5.0, 3.0, 7.5)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 2.0, 2.0, 2.0)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 10.0, 8.0, 40.0)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 4.0, 6.0, 12.0)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 7.0, 2.0, 7.0)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 12.0, 5.0, 30.0)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 3.0, 4.0, 6.0)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 6.0, 10.0, 30.0)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 9.0, 12.0, 54.0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 15.0, 20.0, 150.0)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 25.0, 30.0, 375.0)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 1.0, 1.0, 0.5)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 10.0, 7.0, 35.0)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 30.0, 30.0, 450.0)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 12.0, 4.0, 24.0)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 26.0, 25.0, 325.0)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 1.0, 4.0, 2.0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 4.0, 7.0, 14.0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 19.0, 20.0, 190.0)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 6.0, 6.0, 18.0)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 10.0, 1.0, 5.0)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 20.0, 20.0, 200.0)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 12.0, 12.0, 72.0)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 6.0, 5.0, 15.0)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 7.0, 7.0, 24.5)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 4.0, 12.0, 24.0)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 10.0, 10.0, 50.0)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 19.0, 12.0, 114.0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 26.0, 11.0, 143.0)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 2.0, 11.0, 11.0)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 11.0, 7.0, 38.5)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 5.0, 19.0, 47.5)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 6.0, 2.0, 6.0)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 26.0, 12.0, 156.0)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 1.0, 25.0, 12.5)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 16.0, 15.0, 120.0)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 4.0, 3.0, 6.0)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 9.0, 9.0, 40.5)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 12.0, 13.0, 78.0)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 6.0, 11.0, 33.0)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 15.0, 21.0, 157.5)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 6.0, 16.0, 48.0)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 29.0, 30.0, 435.0)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 29.0, 29.0, 420.5)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 4.0, 4.0, 8.0)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 6.0, 15.0, 45.0)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 21.0, 30.0, 315.0)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 26.0, 26.0, 338.0)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 5.0, 7.0, 17.5)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 13.0, 12.0, 78.0)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 19.0, 19.0, 180.5)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 11.0, 11.0, 60.5)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 6.0, 21.0, 63.0)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 1.0, 16.0, 8.0)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 8.0, 7.0, 28.0)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 20.0, 19.0, 190.0)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 5.0, 20.0, 50.0)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 15.0, 15.0, 112.5)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 4.0, 10.0, 20.0)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 9.0, 10.0, 45.0)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 29.0, 10.0, 145.0)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 27.0, 26.0, 351.0)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 15.0, 8.0, 60.0)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 14.0, 15.0, 105.0)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 3.0, 2.0, 3.0)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 13.0, 13.0, 84.5)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 4.0, 9.0, 18.0)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 25.0, 25.0, 312.5)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 14.0, 6.0, 42.0)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 6.0, 7.0, 21.0)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 29.0, 15.0, 217.5)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 15.0, 13.0, 97.5)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 13.0, 20.0, 130.0)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 11.0, 26.0, 143.0)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 11.0, 8.0, 44.0)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 26.0, 15.0, 195.0)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 20.0, 22.0, 220.0)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 3.0, 3.0, 4.5)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 3.0, 14.0, 21.0)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 11.0, 10.0, 55.0)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 5.0, 11.0, 27.5)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 26.0, 13.0, 169.0)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 20.0, 16.0, 160.0)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 29.0, 13.0, 188.5)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 5.0, 6.0, 15.0)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 3.0, 12.0, 18.0)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 5.0, 21.0, 52.5)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 16.0, 20.0, 160.0)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 8.0, 21.0, 84.0)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 21.0, 14.0, 147.0)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 8.0, 10.0, 40.0)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 14.0, 14.0, 98.0)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 7.0, 3.0, 10.5)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 5.0, 4.0, 10.0)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 29.0, 26.0, 377.0)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 2.0, 3.0, 3.0)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 12.0, 28.0, 168.0)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 2.0, 14.0, 14.0)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 21.0, 20.0, 210.0)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 27.0, 4.0, 54.0)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 30.0, 29.0, 435.0)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 25.0, 21.0, 262.5)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 10.5, 3.5, 18.375)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 1000.0, 0.001, 0.5)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 2.5, 4.0, 5.0)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 1.0, 10.0, 5.0)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 1000000000000.0, 0.1, 50000000000.0)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 5.5, 5.5, 15.125)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 1000.234, 550.123, 275125.864391)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 1e-06, 500000000.0, 250.0)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 1e-50, 1e+50, 0.5)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 1e+50, 1e-50, 0.5)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 1e-06, 1e-06, 5e-13)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 2.5171570275185937, 4.0, 5.034314055037187)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 2.5, 1000000000000.0, 1250000000000.0)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 2.5, 5.0, 6.25)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 10.5, 3.7763622848915785, 19.825901995680788)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 10.5, 10.5, 55.125)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 0.09250267285921429, 1000.0, 46.25133642960714)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 3.0140143224731513, 5.0, 7.535035806182878)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 3.0140143224731513, 3.7763622848915785, 5.691005006755327)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 500000000.0, 500000000.0, 1.25e+17)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 2.5, 1.0, 1.25)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 1e-50, 1e-50, 5e-101)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 3.0140143224731513, 3.0140143224731513, 4.542141168036644)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 1e+50, 1e+50, 5.000000000000001e+99)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 5.5, 5.933203128831868, 16.316308604287634)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 4.0, 10.5, 21.0)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 304.11337213124403, 304.11337213124403, 46242.471554518255)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 6.351228473089266e-51, 1e+50, 0.3175614236544633)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 2.5171570275185937, 2.5171570275185937, 3.1680397505931213)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 2.5, 999999999999.0, 1249999999998.75)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 11.32261214198862, 10.5, 59.44371374544025)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 3.7763622848915785, 550.123, 1038.7318746257051)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 4.0, 5.0, 10.0)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 14.768668237973262, 14.768668237973262, 109.05678076166014)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 500000001.0, 1000000000000.0, 2.500000005e+20)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 6.351228473089266e-51, 1000000000000.0, 3.175614236544633e-39)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 1.0, 1.0, 0.5)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 1000000000000.0, 999999999999.0, 4.999999999995e+23)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 1000000000000.0, 500000000.0, 2.5e+20)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 2.5, 2.5, 3.125)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 550.123, 550.123, 151317.65756450003)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 5.594645686633063, 5.933203128831868, 16.5970846463185)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 10.860558211363623, 3.7763622848915785, 20.506701211131563)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 2.5, 10.5, 13.125)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 1000000000001.0, 0.1, 50000000000.05)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 10.5, 2.944801050034961, 15.460205512683546)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 304.7017291578964, 1e+50, 1.5235086457894822e+52)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 2.944801050034961, 1e-50, 1.4724005250174806e-50)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 1000000000000.0, 1000000000000.0, 5e+23)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 2.944801050034961, 1000000000000.0, 1472400525017.4805)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 2.5171570275185937, 500000001.0, 629289258.138227)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 3.7763622848915785, 400.0476921945371, 755.3625084806825)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 6.351228473089266e-51, 6.351228473089266e-51, 2.0169051558689905e-101)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 5.933203128831868, 1000000000000.0, 2966601564415.9336)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 1000.0, 0.0008819244812954113, 0.4409622406477056)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 2.5171570275185937, 3.5, 4.405024798157539)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 2.5171570275185937, 2.654434753799174, 3.3408145473075894)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 3.9008879248837105, 550.123, 1072.9840839504009)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 2.5, 1.912103537027174, 2.3901294212839677)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 3.0140143224731513, 1000000000001.0, 1507007161238.0825)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 0.9697216977517569, 6.351228473089266e-51, 3.079462028866711e-51)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 5.933203128831868, 5.594645686633063, 16.5970846463185)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 3.4652809018704174, 2.5, 4.331601127338022)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 3.7763622848915785, 3.7763622848915785, 7.130456053375772)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 1001.0, 0.0008819244812954113, 0.44140320288835333)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 3.7763622848915785, 550.9464604050861, 1040.2867170341392)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 500000001.0, 1.9656455435118383, 491411386.8607823)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 1001.0, 0.0010065362974608783, 0.5037714168791696)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 3.6046772448926214, 3.6046772448926214, 6.49684901992333)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 10.5, 3.0140143224731513, 15.823575192984045)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 1000000000000.0, 999999999998.0, 4.99999999999e+23)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 3.280012252143434, 999999999998.0, 1640006126068.437)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 1000000000000.0, 0.0008819244812954113, 440962240.6477056)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 3.9008879248837105, 3.9008879248837105, 7.608463301251771)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 11.32261214198862, 0.0008819244812954113, 0.004992844420116219)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 999999999998.0, 5.0, 2499999999995.0)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 2.944801050034961, 6.140317150374408e-51, 9.041006195985119e-51)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 2.702723670662734, 999999999998.0, 1351361835328.6643)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 0.6146614673790448, 1e-06, 3.073307336895224e-07)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 2.968862381334059, 999999999999.0, 1484431190665.5452)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 3.4652809018704174, 3.7763622848915785, 6.5430780521892595)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 2.5, 2.7863944083610077, 3.48299301045126)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 5.933203128831868, 1000.234, 2967.295749182007)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 2.5, 10.96884213871541, 13.711052673394262)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 0.4033919011136194, 0.4033919011136194, 0.08136251294203004)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 3.3276207140237215, 3.0140143224731513, 5.014748245912916)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 5.371412117716168, 5.933203128831868, 15.934839591539488)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 3.875523280977146, 3.0140143224731513, 5.840441337971628)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 6.351228473089266e-51, 2.944801050034961, 9.351552138282607e-51)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 999999999998.0, 1000000000000.0, 4.99999999999e+23)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 1e-50, 7.812178926069052e+49, 0.3906089463034526)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 1e-50, 5.594645686633063, 2.7973228433165314e-50)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 13.480958308989692, 0.0008819244812954113, 0.005944593582010399)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 5.933203128831868, 1e+50, 2.966601564415934e+50)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 0.6146614673790448, 1e+50, 3.073307336895224e+49)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 3.4652809018704174, 1e+50, 1.7326404509352088e+50)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 1000000000001.0, 0.0008819244812954113, 440962240.64814657)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 500000000.0, 1000000000000.0, 2.5e+20)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 3.7763622848915785, 399.4602512887493, 754.2533136400727)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 3.5, 6.351228473089266e-51, 1.1114649827906215e-50)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 1.0673642213468528e-50, 9.84945648409047e-51, 5.256478725415468e-101)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 2.944801050034961, 304.11337213124403, 447.77668879088014)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 3.7454685188344277, 500000000.0, 936367129.708607)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 6.351228473089266e-51, 3.0140143224731513, 9.571346791595166e-51)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 2.944801050034961, 4.0, 5.889602100069922)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 0.4936953752559635, 0.9517175397135795, 0.234929273953289)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 7.969905813228654e+49, 399.4602512887493, 1.591830289449991e+52)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 1.637374596492362, 1e+50, 8.186872982461811e+49)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 304.7017291578964, 5.594645686633063, 852.3491073714305)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 3.5, 3.7763622848915785, 6.608633998560262)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, 3.5, 1e-50, 1.75e-50)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, 420.7690765020686, 3.280012252143434, 690.0638631249313)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, 0.1, 0.1, 0.005000000000000001)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, 589.979065005584, 550.9464604050861, 162523.43878896433)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, 1.0, 9.0, 4.5)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, 550.9464604050861, 2.944801050034961, 811.2138575569713)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, 999999999998.0, 999999999999.0, 4.999999999985e+23)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, 999999999999.0, 999999999998.0, 4.999999999985e+23)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, 1000000000001.0, 500000001.0, 2.5000000050025e+20)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, 304.11337213124403, 0.9697216977517569, 147.4526677660609)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, 3.875523280977146, 3.9008879248837105, 7.558990984684724)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, 3.7454685188344277, 3.7454685188344277, 7.014267212789881)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, 500000001.0, 9.0, 2250000004.5)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, 3.0140143224731513, 550.123, 829.0393005609487)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, 3.4652809018704174, 4.283908123603071, 7.422472503044629)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, 2.5, 2.0296538480668818, 2.5370673100836023)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, 3.3276207140237215, 3.3276207140237215, 5.536529808199871)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, 5.933203128831868, 5.933203128831868, 17.601449683990133)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, 1.9656455435118383, 1.9656455435118383, 1.931881201363975)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 6.351228473089266e-51, 0.001, 3.175614236544633e-54)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, 1.1490554776938622e+50, 2.702723670662734, 1.5527897192339383e+50)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, 5.933203128831868, 1e-06, 2.9666015644159337e-06)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, 9.0, 999999999999.0, 4499999999995.5)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, 2.654434753799174, 2.5171570275185937, 3.3408145473075894)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, 2.5, 0.09250267285921429, 0.11562834107401787)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, 5.0, 1.0, 2.5)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, 3.0, 5.0, 7.5)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, 0.7817326614876008, 9.84945648409047e-51, 3.849820915757175e-51)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, 2.5, 1000000000001.0, 1250000000001.25)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, 999999999999.0, 500000001.0, 2.5000000049975e+20)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, 9.994131567452262, 3.2184036971992116, 16.082574993491857)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, 2.968862381334059, 1000000000001.0, 1484431190668.514)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, 0.000892498679469718, 0.3939374001878353, 0.00017579430473068844)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, 2.5, 0.18106944719981674, 0.22633680899977093)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, 14.438338770643817, 0.0008819244812954113, 0.006366762215533737)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, 3.7763622848915785, 2.654434753799174, 5.012053645976332)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, 1001.0, 1001.0, 501000.5)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 3.6046772448926214, 2.5171570275185937, 4.536769329458912)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, 1001.0, 999999999998.0, 500499999998999.0)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, 1000.0, 0.6146614673790448, 307.3307336895224)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, 13.480958308989692, 15.841514130026637, 106.7793957690801)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, 0.09171547982908979, 0.001, 4.5857739914544895e-05)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, 3.0140143224731513, 3.280012252143434, 4.943001952923863)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, 2.968862381334059, 1000000000000.0, 1484431190667.0295)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 8.7345680037675, 1.4378969913777674e-06, 6.2797045268009e-06)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, 6.60477221802488, 5.933203128831868, 19.593727594603504)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, 1.0673642213468528e-50, 1.097798385610294e+50, 0.5858753595263818)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, 2.944801050034961, 500000001.0, 736200263.9811407)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, 304.11337213124403, 277.92691648636287, 42260.645889353225)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, 2.944801050034961, 2.944801050034961, 4.3359266121435045)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, 1001.0, 3.2184036971992116, 1610.8110504482054)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, 8.436986216437411, 1e+50, 4.218493108218706e+50)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, 6.140317150374408e-51, 5.0, 1.535079287593602e-50)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, 2.441907709963407, 10.96884213871541, 13.39245009395033)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, 3.0140143224731513, 14.768668237973262, 22.256488796552865)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, 3.033319650274528, 3.4652809018704174, 5.255652326682288)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, 2.607199296199486, 10.5, 13.6877963050473)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, 1.1516831895873947, 0.7697217147886755, 0.44323777979125034)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, 1000000000001.0, 10.0, 5000000000005.0)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, 7.812178926069052e+49, 10.5, 4.101393936186253e+50)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, 3.0140143224731513, 4.644005626042233, 6.998549735268592)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 3.0140143224731513, 7.671717478682375e-51, 1.1561333179358145e-50)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, 9.994131567452262, 7.969905813228654e+49, 3.98261436388049e+50)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 0.20898316984005957, 0.20898316984005957, 0.02183698263819959)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, 1.1516831895873947, 1001.0, 576.4174363884911)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, 3.6621164999522327, 3.7454685188344277, 6.858171031437603)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, 1e+50, 2.7863944083610077, 1.393197204180504e+50)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, 0.6026770947089608, 1.5515192066475425, 0.4675325439237463)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 1e-06, 1000000000001.0, 500000.0000005)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, 0.1, 1000000000000.0, 50000000000.0)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, 3.0140143224731513, 3.2582396789187547, 4.910190529155724)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, 0.0718661171503449, 2.944801050034961, 0.1058157086231356)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, 1.1490554776938622e+50, 8.7345680037675, 5.018251605009294e+50)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, 1001.0, 2.03121563844987, 1016.6234270441598)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, 5.0, 5.0, 12.5)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, 0.0008819244812954113, 0.0008819244812954113, 3.888953953540901e-07)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, 1000.0, 1000.0, 500000.0)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, 3.862761898750768, 1000000000000.0, 1931380949375.384)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, 3.0, 999999999999.0, 1499999999998.5)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, 1.1516831895873947, 1.1516831895873947, 0.6631870845890975)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, 2.8981476266724497, 2.7863944083610077, 4.03769117078242)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, 0.4033919011136194, 3.0140143224731513, 0.607914483763061)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, 10.5, 10.04973171300669, 52.76109149328512)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, 0.6146614673790448, 0.6146614673790448, 0.18890435974028028)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, 1.955633115846987, 2.5171570275185937, 2.4613178204011636)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, 7.969905813228654e+49, 0.000892498679469718, 3.5565652069023016e+46)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, 11.111073757664684, 399.4602512887493, 2219.216157662281)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, 304.7017291578964, 1.9656455435118383, 299.4677980097851)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, 549.6669048346089, 3.9008879248837105, 1072.0944958887646)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 4.794518953850641, 4.794518953850641, 11.493705999416523)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, 5.734287213931633, 5.933203128831868, 17.01134541965987)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, 3.7454685188344277, 11.111073757664684, 20.808088484890213)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, 7.969905813228654e+49, 3.0140143224731513, 1.2010705134916596e+50)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, 3.280012252143434, 3.280012252143434, 5.379240187105521)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, 3.037956426981518, 2.7863944083610077, 4.232472400492844)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, 1.725006778745118, 1.1516831895873947, 0.9933306545025273)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, 1001.0, 1000000000000.0, 500500000000000.0)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, 7.812178926069052e+49, 11.279588112345333, 4.405908027300161e+50)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, 999999999998.0, 999999999998.0, 4.99999999998e+23)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, 14.768668237973262, 2.702723670662734, 19.957814615467615)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 1e+50, 0.42877480808894286, 2.1438740404447144e+49)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, 0.6026770947089608, 2.998900970971135, 0.9036844622523826)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, 1.1516831895873947, 14.438338770643817, 8.314196023859207)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, 1.4378969913777674e-06, 1.4378969913777674e-06, 1.0337738789066177e-12)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, 2.654434753799174, 550.123, 730.1328050321315)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, 0.6251271674999125, 0.6251271674999125, 0.19539198777323183)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, 3.7454685188344277, 9.0, 16.854608334754925)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, 2.5171570275185937, 2.702723670662734, 3.401589940524775)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, 2.8981476266724497, 2.8981476266724497, 4.199629832993576)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, 3.280012252143434, 5.933203128831868, 9.73048947851214)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, 14.438338770643817, 1.9656455435118383, 14.190328130115107)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, 4.665398666653302, 5.5, 12.829846333296581)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, 5.235248373941634, 2.5171570275185937, 6.588971117636237)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 999999999999.0, 999999999999.0, 4.99999999999e+23)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, 3.4652809018704174, 3.4652809018704174, 6.004085864433927)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, 1.3916697224644832e+50, 13.480958308989692, 9.380520754213477e+50)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, 2.2789244163895868, 1000.234, 1139.728842351511)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, 0.09171547982908979, 3.5, 0.16050208970090712)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, 8.7345680037675, 5.594645686633063, 24.433406603440503)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, 333.51227550642744, 5.734287213931633, 956.2275885628756)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, 5.235248373941634, 2.998900970971135, 7.84999571594431)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, 5.594645686633063, 2.7863944083610077, 7.794444728997699)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, 11.15441836003326, 1.0, 5.57720918001663)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, 500000001.0, 1000000000001.0, 2.5000000050025e+20)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, 9.84945648409047e-51, 4.283908123603071, 2.1097083322635055e-50)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, 304.7017291578964, 304.01008824251437, 46316.1997844694)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, 2.851524593655582, 3.7763622848915785, 5.384194964960861)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, 3.066985889062573, 999999999998.0, 1533492944528.2197)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, 9.33264056665255, 8.7345680037675, 40.75829184207298)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, 589.979065005584, 1000000000000.0, 294989532502792.0)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, 304.01008824251437, 5.0, 760.025220606286)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, 999999999997.0, 2.03121563844987, 1015607819221.8881)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, 1e-06, 0.09250267285921429, 4.6251336429607146e-08)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, 2.0296538480668818, 4.644005626042233, 4.712861944670434)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, 1.9129099568914203, 2.8053940598661615, 2.6832331150610127)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, 1000000000001.0, 1000000000002.0, 5.000000000015e+23)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, 6.827786770016711e-51, 6.351228473089266e-51, 2.1682416870956165e-101)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, 7.671717478682375e-51, 2.8981476266724497, 1.1116884901672436e-50)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, 3.687208350682112, 3.049326487166235, 5.621751043717746)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, 589.979065005584, 589.979065005584, 174037.64857243153)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, 3.5, 13.480958308989692, 23.59167704073196)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, 7.812178926069052e+49, 7.812178926069052e+49, 3.0515069786458705e+99)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, 0.5969764171560052, 1.097798385610294e+50, 3.2767987350063996e+49)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, 3.2582396789187547, 304.7017291578964, 496.39563208870686)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, 2.856544549823999, 1001.0, 1429.7005471869115)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, 9.560154963854028, 2.301688592769729, 11.002249812706857)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, 1.7837741983252546, 5.0, 4.459435495813136)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, 3.6046772448926214, 1e+50, 1.8023386224463109e+50)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, 9.84945648409047e-51, 3.3511589168364306, 1.650354696132609e-50)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, 550.9464604050861, 550.9464604050861, 151771.00111644654)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, 1.9656455435118383, 2.5171570275185937, 2.4739192467307145)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, 11.279588112345333, 11.279588112345333, 63.61455399208108)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, 2.441907709963407, 14.779981384753318, 18.045675248272378)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, 0.18106944719981674, 0.0008819244812954113, 7.984478915007262e-05)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, 3.7763622848915785, 2.312809121647276, 4.367002569570996)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, 1.4378969913777674e-06, 6.351228473089266e-51, 4.5662061565039337e-57)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, 3.6338864535323308, 3.0140143224731513, 5.4762929085938055)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, 3.0, 1000.0, 1500.0)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, 8.0, 999999999997.0, 3999999999988.0)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 3.9008879248837105, 0.20898316984005957, 0.407609961866505)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, 1.725006778745118, 2.654434753799174, 2.2894589720201015)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, 500000002.0, 0.1, 25000000.1)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, 2.5, 1.9656455435118383, 2.4570569293897977)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, 3.037956426981518, 0.4033919011136194, 0.6127435092902065)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, 0.22415785893309084, 0.20898316984005957, 0.02342260995219912)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, 6.60477221802488, 5.5, 18.16312359956842)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, 6.60477221802488, 2.1246067258982233, 7.016271738720693)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, 549.6669048346089, 6.351228473089266e-51, 1.7455300483502078e-48)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, 8.0, 8.0, 32.0)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, 1.514708903074948, 1.1516831895873947, 0.8722323903948901)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, 304.11337213124403, 4.283908123603071, 651.39687268468)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, 999.0, 500000000.0, 249750000000.0)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, 6.0, 0.0011763529060220604, 0.003529058718066181)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, 304.01008824251437, 0.000892498679469718, 0.13566430115095826)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, 8.436986216437411, 8.436986216437411, 35.59136820817743)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, 3.6338864535323308, 1e-06, 1.8169432267661652e-06)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, 0.11289334265091495, 0.13099553205389838, 0.007394261742949832)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, 4.0, 13.11648252834381, 26.23296505668762)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, 0.000892498679469718, 0.000892498679469718, 3.9827694642759523e-07)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, 0.4033919011136194, 0.001, 0.0002016959505568097)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, 0.6237210212535688, 0.001, 0.0003118605106267844)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, 7.969905813228654e+49, 1.282144501068545e-50, 0.5109285456232675)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, 5.5, 1.1490554776938622e+50, 3.1599025636581213e+50)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, 2.234984698888863, 333.51227550642744, 372.69741632423614)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, 0.0011763529060220604, 6.351228473089266e-51, 3.735643035564306e-54)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, 1.0673642213468528e-50, 10.04973171300669, 5.36336203229908e-50)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, 9.560154963854028, 4.27091147693402, 20.415287778195957)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, 7.812178926069052e+49, 1.4378969913777674e-06, 5.616554286949744e+43)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, 999999999997.0, 999999999998.0, 4.999999999975e+23)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, 1.2556785207164284e+50, 1.097798385610294e+50, 6.892409264440086e+99)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, 2.5171570275185937, 304.11337213124403, 382.7505559112691)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, 0.8887622085921509, 4.283908123603071, 1.9036878226696614)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, 999999999998.0, 500000000.0, 2.499999999995e+20)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, 0.001, 0.001, 5e-07)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, 1.545815336874533, 304.11337213124403, 235.05155739455464)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, 8.0, 1.0, 4.0)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, 1.1516831895873947, 0.1, 0.057584159479369734)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, 10.0, 4.0, 20.0)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, 5.594645686633063, 0.0718661171503449, 0.20103273116512174)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, 2.998900970971135, 2.998900970971135, 4.496703516845808)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, 4.0, 6.140317150374408e-51, 1.2280634300748817e-50)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, 11.15441836003326, 3.2184036971992116, 17.949710645018904)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, 1.813583165985591, 2.998900970971135, 2.7193781587055468)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, 1.9656455435118383, 550.9464604050861, 541.4827273044394)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 589.979065005584, 6.60477221802488, 1948.3386688825876)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, 1000000000000.0, 4.0, 2000000000000.0)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, 14.05568828938279, 1e-50, 7.027844144691395e-50)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, 1000.0, 1001.0, 500500.0)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, 8.7345680037675, 304.7017291578964, 1330.7189870975963)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, 3.7763622848915785, 9.560154963854028, 18.051304321608683)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, 2.905964252318878, 1.955633115846987, 2.8414999626511634)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, 13.604205114667401, 14.779981384753318, 100.53494917457503)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, 1.0, 500000001.0, 250000000.5)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, 7.8458823990267295, 9.560154963854028, 37.50392578143517)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, 1001.0, 0.001, 0.5005000000000001)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, 2.702723670662734, 10.0, 13.513618353313671)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, 14.779981384753318, 14.779981384753318, 109.2239248668273)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, 0.09171547982908979, 0.0005869312950948745, 2.6915342678167752e-05)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, 0.6237210212535688, 400.0476921945371, 124.759077562855)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, 4.879498151942725, 4.794518953850641, 11.697423187384285)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, 5.734287213931633, 1001.0, 2870.0107505727824)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, 2.5171570275185937, 999999999999.0, 1258578513758.0383)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, 4.27091147693402, 0.001, 0.0021354557384670103)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, 333.51227550642744, 1.097798385610294e+50, 1.8306461881608581e+52)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, 8.0, 4.0, 16.0)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, 3.875523280977146, 2.944801050034961, 5.706322513628218)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 0.6026770947089608, 3.174698774390269, 0.956659116962813)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, 0.6026770947089608, 2.490929195847712, 0.7506129854396136)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, 4.0, 2.5171570275185937, 5.034314055037187)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, 333.51227550642744, 0.42686056688899165, 71.18161949355559)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, 6.351228473089266e-51, 6.827786770016711e-51, 2.1682416870956165e-101)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, 10.04973171300669, 10.04973171300669, 50.49855375170619)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, 500000002.0, 500000001.0, 1.2500000075e+17)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, 3.259484252759964, 3.7838976206198947, 6.166777354233222)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, 500000002.0, 500000000.0, 1.250000005e+17)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, 1e-50, 2.1246067258982233, 1.0623033629491117e-50)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, 3.3197661199970594, 304.7017291578964, 505.7692385814523)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, 333.51227550642744, 11.111073757664684, 1852.83974611925)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, 18.950769019824136, 1.9656455435118383, 18.62524733496976)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 12.240281538434914, 12.240281538434914, 74.9122460700753)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, 13.319692463483465, 10.04973171300669, 66.92966787888298)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, 10.5, 1.955633115846987, 10.267073858196682)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, 13.604205114667401, 1001.0, 6808.9046598910345)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, 2.851524593655582, 2.851524593655582, 4.065596254111316)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, 5.5, 3.0429731122338364, 8.36817605864305)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, 0.42686056688899165, 10.04973171300669, 2.1449170880481563)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, 14.779981384753318, 1e+50, 7.38999069237666e+50)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, 2.510668457454576, 7.812178926069052e+49, 9.806895606836467e+49)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, 9.84945648409047e-51, 2.654434753799174, 1.3072369798701181e-50)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, 5.933203128831868, 999999999999.0, 2966601564412.9673)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, 6.098851344083411, 5.5, 16.77184119622938)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, 2.510668457454576, 2.510668457454576, 3.1517280516286696)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, 1.2271875063959215e-50, 2.1246067258982233, 1.303645415013522e-50)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, 9.994131567452262, 9.994131567452262, 49.94133289377291)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, 1.9656455435118383, 54.72828094135602, 53.788200768220165)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, 400.0476921945371, 8.436986216437411, 1687.5984324814528)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, 2.0870142809524648, 3.7454685188344277, 3.908423143832663)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 0.15679708927114747, 3.0525124431290185, 0.23931253302329458)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, 1.0, 13.604205114667401, 6.802102557333701)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, 9.560154963854028, 9.560154963854028, 45.69828146645141)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, 2.2789244163895868, 2.968862381334059, 3.3829064848613597)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, 0.0005869312950948745, 9.84945648409047e-51, 2.8904771250939145e-54)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, 2.702723670662734, 9.0, 12.162256517982303)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, 8.7345680037675, 8.7345680037675, 38.14633910621948)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, 1.9197013252602397, 2.441907709963407, 2.3438667334899748)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, 1.514708903074948, 1.4693169600875302, 1.1127937404418)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 8.020029419215433, 8.7345680037675, 35.02574617717658)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, 0.6026770947089608, 0.6026770947089608, 0.18160984024341686)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, 10.0, 1000000000001.0, 5000000000005.0)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, 1.0673642213468528e-50, 11.121686262046902, 5.935444998576841e-50)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, 10.220255434568307, 3.4652809018704174, 17.70802798482345)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, 54.72828094135602, 14.866896817750803, 406.81985288400887)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, 0.9036234950966294, 1.4378969913777674e-06, 6.496587524688532e-07)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, 303.4087129268291, 0.5969764171560052, 90.56392318848668)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, 0.6251271674999125, 1e-50, 3.1256358374995625e-51)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, 2.312809121647276, 2.5171570275185937, 2.9108518669317736)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, 2.3175034167817614, 1.9656455435118383, 2.277695131635264)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, 8.7345680037675, 3.875523280977146, 16.925510823939508)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 1.8626364849141614, 3.174698774390269, 2.9566548828957937)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, 0.8887622085921509, 6.827786770016711e-51, 3.03413942475816e-51)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, 1.2769285921500888, 999999999999.0, 638464296074.4059)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 3.0905822402815604, 6.354357897088894, 9.819332832567909)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, 15.918799001546322, 15.918799001546322, 126.70408082581609)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, 3.4652809018704174, 999999999998.0, 1732640450931.7434)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, 13.11648252834381, 2.654434753799174, 17.408423535417732)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, 11.111073757664684, 3.0905822402815604, 17.169843612948487)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, 11.716851810187464, 12.240281538434914, 71.70878245040765)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, 14.768668237973262, 3.0140143224731513, 22.256488796552865)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, 3.0429731122338364, 4.402642372417788, 6.698561181024359)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, 13.11648252834381, 0.000892498679469718, 0.005853221667917239)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, 0.22415785893309084, 0.22415785893309084, 0.025123372860733725)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, 14.768668237973262, 3.862761898750768, 28.523924482466878)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, 11.32261214198862, 2.5171570275185937, 14.250396361537005)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, 3.7454685188344277, 1.0, 1.8727342594172138)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, 2.8053940598661615, 304.7017291578964, 427.40421050525526)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, 0.0005869312950948745, 0.3939374001878353, 0.000115607094239277)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, 590.4954617610108, 589.979065005584, 174189.98020990085)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, 2.5, 2.0427652504617875, 2.5534565630772343)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, 2.905964252318878, 3.037956426981518, 4.414096388455338)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, 1.1516831895873947, 0.8655397197246333, 0.49841377256352265)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, 5.734287213931633, 999.0, 2864.276463358851)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, 500000002.0, 9.0, 2250000009.0)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, 7.671717478682375e-51, 3.3813368428220913, 1.2970330479195459e-50)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 0.23363542862130937, 1e-50, 1.1681771431065469e-51)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, 1000000000001.0, 1000000000001.0, 5.00000000001e+23)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, 3.0429731122338364, 5.734287213931633, 8.72464090491012)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 333.51227550642744, 3.2582396789187547, 543.3314647307627)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, 303.4087129268291, 2.312809121647276, 350.863219422215)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, 12.240281538434914, 1.6547629986987604, 10.127382491728817)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 2.998900970971135, 13.303574826111191, 19.948051731706)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, 9.387886646384953, 9.560154963854028, 44.874825561268025)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, 2.8851910418849274, 2.0276571353113435, 2.9250891014071714)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, 0.562579842154142, 4.0666300912371804, 1.1439020574137486)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, 11.15441836003326, 3.6046772448926214, 20.10403902121218)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, 0.000892498679469718, 0.5866217721476052, 0.00026177957849496175)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, 9.0, 6.0, 27.0)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, 3.7454685188344277, 5.683494585385186e+49, 1.0643675023263072e+50)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, 0.43727468144641113, 11.111073757664684, 2.4292956189552015)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, 0.0010065362974608783, 0.7697217147886755, 0.0003873764224393158)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, 13.11648252834381, 13.11648252834381, 86.0210569581742)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, 0.13099553205389838, 3.862761898750768, 0.2530022750621918)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, 3.033319650274528, 7.812178926069052e+49, 1.1848417923952908e+50)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, 1000.0, 3.3813368428220913, 1690.6684214110458)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, 5.235248373941634, 188.0942895677646, 492.36016180367324)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, 15.513891130838266, 2.0296538480668818, 15.743914416098276)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, 1001.0, 999999999999.0, 500499999999499.5)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, 0.562579842154142, 1.955633115846987, 0.5500998848123054)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, 4.866060163973655, 550.123, 1338.4658077928398)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, 3.6621164999522327, 3.6621164999522327, 6.7055486296111955)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, 3.144025426925843, 3.9008879248837105, 6.132245411711187)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, 1.2271875063959215e-50, 3.0640156914299244, 1.880060887961932e-50)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, 2.0870142809524648, 6.351228473089266e-51, 6.627552262464608e-51)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, 11.111073757664684, 1.0, 5.555536878832342)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, 2.5, 5.292469980695496, 6.61558747586937)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, 2.3175034167817614, 0.000892498679469718, 0.0010341843695721407)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, 3.3813368428220913, 6.354357897088894, 10.743112234952092)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, 13.604205114667401, 1000.0, 6802.102557333701)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, 0.0005869312950948745, 0.8655397197246333, 0.00025400617432701683)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, 8.436986216437411, 3.9008879248837105, 16.4558688270555)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, 3.8815947842262033, 0.562579842154142, 1.0918534905081592)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, 9.0, 999999999997.0, 4499999999986.5)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, 3.7763622848915785, 10.702461747984978, 20.208186450292636)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, 1.6547629986987604, 1.4378969913777674e-06, 1.1896893686361e-06)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, 999999999999.0, 1000000000000.0, 4.999999999995e+23)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, 2.5, 6.909600955216463, 8.637001194020579)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, 1000000000002.0, 499999999.0, 2.499999995005e+20)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, 2.5, 2.407256478248396, 3.009070597810495)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, 1000.0, 0.4936953752559635, 246.84768762798177)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, 15.918799001546322, 11.279588112345333, 89.77874799032833)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, 499999999.0, 500000000.0, 1.2499999975e+17)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, 15.841514130026637, 15.513891130838266, 122.88176278043466)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, 7.151031704481794e+49, 999999999999.0, 3.5755158522373217e+61)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, 0.6026770947089608, 3.3276207140237215, 1.002740392110587)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, 1.7837741983252546, 1.710390000212614e-50, 1.5254747757263939e-50)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, 9.586130448338354, 10.860558211363623, 52.055363877951976)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, 500000000.0, 499999999.0, 1.2499999975e+17)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, 0.6146614673790448, 1.2819212511615293e+50, 3.939737986516633e+49)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, 5.594645686633063, 5.594645686633063, 15.65003017948097)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, 1.6859502932503763, 1.1516831895873947, 0.9708403056081983)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, 304.3562548680278, 5.594645686633063, 851.3827042486025)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, 6.909600955216463, 1000000000001.0, 3454800477611.686)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, 6.60477221802488, 3.5, 11.55835138154354)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, 500000001.0, 499999999.0, 1.25e+17)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, 0.4936953752559635, 0.4936953752559635, 0.12186756177456332)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, 4.794518953850641, 11.32261214198862, 27.14323926093192)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, 5.5, 5.150384751173319, 14.163558065726628)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, 15.691840496308831, 7.812178926069052e+49, 6.129373281825039e+50)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, 3.441306763932948, 1.955633115846987, 3.3649667346677514)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, 5.4705078542636985, 6.140317150374408e-51, 1.6795326599396645e-50)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, 2.312809121647276, 2.312809121647276, 2.674543016587422)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, 5.594645686633063, 3.8700323087876214, 10.82572978174463)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, 8.0, 999999999998.0, 3999999999992.0)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, 54.72828094135602, 413.092534152517, 11303.922131937827)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, 0.6026770947089608, 2.8596777431094558, 0.8617311370105424)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, 0.4033919011136194, 8.436986216437411, 1.701705954759045)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, 11.75986472241807, 14.779981384753318, 86.90529084227816)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, 0.18106944719981674, 3.0429731122338364, 0.27549472963804333)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, 2.7863944083610077, 6.60477221802488, 9.201750188401327)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, 10.0, 3.0, 15.0)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 5.933203128831868, 2.905964252318878, 8.620838097065961)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, 9.560154963854028, 3.9008879248837105, 18.646546529257623)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, 295.64175607593984, 0.000892498679469718, 0.1319299384469424)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, 5.784457831984944, 4.665398666653302, 13.493400928327404)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, 10.0, 999.0, 4995.0)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, 8.7345680037675, 2.8053940598661615, 12.25195259663319)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, 1.1490554776938622e+50, 249.75027757548597, 1.4348846225183737e+52)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, 550.9464604050861, 304.8895804612961, 83988.91758477139)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, 2.441907709963407, 10.04973171300669, 12.270258676527396)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, 0.1485905046419096, 0.1485905046419096, 0.011039569034868678)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, 2.441907709963407, 2.441907709963407, 2.981456631989365)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, 0.6146614673790448, 1.514708903074948, 0.4655165985080755)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, 499999999.0, 499999999.0, 1.249999995e+17)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, 3.033319650274528, 0.0008819244812954113, 0.0013375794295857708)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, 1000.0, 0.0006140392383884579, 0.30701961919422893)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, 1000.234, 1.3630788305486801e+50, 6.816988954975143e+52)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, 4.0, 500000000.0, 1000000000.0)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, 1.3630788305486801e+50, 1.3630788305486801e+50, 9.289919491449786e+99)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 5.974924402089755, 5.5, 16.431042105746826)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, 1e+50, 3.5, 1.7500000000000002e+50)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, 1.2548915767220992e-06, 500000000.0, 313.7228941805248)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, 1000.234, 1.2548915767220992e-06, 0.000627592610675526)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, 5.5, 3.5, 9.625)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, 0.001, 1.3630788305486801e+50, 6.8153941527434e+46)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, 1000.234, 1e-06, 0.000500117)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, 550.0032433265208, 1.3630788305486801e+50, 3.7484888885574753e+52)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, 8.069041860932906e+49, 1.0598538918942554e+50, 4.276002710083703e+99)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, 0.001, 1001.0, 0.5005000000000001)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, 550.0032433265208, 550.0032433265208, 151251.783834846)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 550.123, 549.9027289880141, 151257.06948953666)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, 485.63510270157553, 0.001, 0.24281755135078778)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, 3.5, 1e-06, 1.75e-06)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, 1.2548915767220992e-06, 1.2548915767220992e-06, 7.87376434664038e-13)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, 6.0, 500000000.0, 1500000000.0)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, 1.1500693869738566e-06, 1.2548915767220992e-06, 7.216061931797205e-13)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, 0.001, 1000.0, 0.5)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, 1.3630788305486801e+50, 8.907222302866668e+49, 6.070623080014309e+99)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, 8.069041860932906e+49, 1.0580805187525374e+50, 4.2688479990259145e+99)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, 6.0, 500000001.0, 1500000003.0)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, 8.114184754387546e+49, 1.0598538918942554e+50, 4.299925145743337e+99)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 1001.0, 0.0005508636405061713, 0.27570725207333874)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, 2.797297289894419, 3.5, 4.895270257315233)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, 5.974924402089755, 550.0032433265208, 1643.113899890069)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, 0.000804346648273894, 1001.0, 0.40257549746108395)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, 6.92924132889435, 5.5, 19.055413654459464)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, 549.3492377394188, 550.123, 151104.82535646114)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, 4.772674948554135, 5.5, 13.124856108523872)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, 1000.1834270152505, 1000.234, 500208.734968586)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, 8.015043666335268e+49, 8.069041860932906e+49, 3.233686143043222e+99)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, 500000001.0, 500000001.0, 1.250000005e+17)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, 5.7817609749760175, 5.5, 15.899842681184047)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, 1000.234, 294.02079955093836, 147044.80020901666)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, 1e-06, 1e+50, 5e+43)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, 1000.234, 1000.234, 500234.027378)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, 767.3290355151506, 0.4542507960587521, 174.27991261087584)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, 500000001.0, 1001.0, 250250000500.5)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, 0.0010316265792822956, 0.0010316265792822956, 5.321266995408453e-07)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, 499999999.0, 1000.0, 249999999500.0)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, 6.146820248386406, 5.974924402089755, 18.363393148671673)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, 6.172984176264254, 4.312744584715087, 13.311252038857793)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, 8.069041860932906e+49, 6.270108721907589e+49, 2.529688487483643e+99)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, 0.13932135029960732, 8.114184754387546e+49, 5.652395882808803e+48)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, 1e-50, 0.0006140392383884579, 3.0701961919422893e-54)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, 1000.234, 1000.0, 500117.0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, 294.02079955093836, 1e+50, 1.470103997754692e+52)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, 1000.234, 0.000804346648273894, 0.4022674326947951)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 1001.0743515844817, 1000.0, 500537.1757922409)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, 594.6585361139911, 1.3630788305486801e+50, 4.052832309910245e+52)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, 1459.3869630288782, 1001.0743515844817, 730477.4288624901)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, 3.5, 3.5, 6.125)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, 1000.0, 0.0006647983494232811, 0.33239917471164054)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, 1000.234, 639.7025803616297, 319926.1353827171)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, 5.5, 767.3290355151506, 2110.1548476666644)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, 0.13932135029960732, 0.11937813506723759, 0.008315961486908222)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, 0.001, 4.0, 0.002)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, 1e-50, 5.5, 2.75e-50)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, 5.7817609749760175, 1e-06, 2.8908804874880085e-06)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, 9.983327741112275, 3.5142315083049835, 17.541862452775987)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, 499999999.0, 5.0, 1249999997.5)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, 1000.234, 916.7189142883354, 458466.7132571395)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, 1001.0743515844817, 500000000.0, 250268587896.12042)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, 6.172984176264254, 4.3000771926188825, 13.27215423337559)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, 5.974924402089755, 0.4542507960587521, 1.3570570830200674)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, 5.974924402089755, 8.907222302866668e+49, 2.660998994611808e+50)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, 1e-06, 0.1, 5e-08)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, 5.903881784005102, 5.974924402089755, 17.63762366915264)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, 0.0006140392383884579, 1e+50, 3.0701961919422897e+46)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, 0.0006647983494232811, 2.9883899064023636, 0.0009933383386047424)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, 500000001.0, 0.24470918674655573, 61177296.808993526)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, 0.5520481891140395, 0.1, 0.027602409455701978)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, 500000001.0, 0.19124041832697045, 47810104.67736282)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, 5.5, 7.603869644900625, 20.91064152347672)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, 0.0006140392383884579, 0.0006140392383884579, 1.8852209314033871e-07)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, 1.1500693869738566e-06, 8.907222302866668e+49, 5.121961846748865e+43)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, 8.907222302866668e+49, 0.001, 4.453611151433334e+46)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, 1000.234, 600.8571902460975, 300498.89541430754)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, 0.0006140392383884579, 5.5, 0.0016886079055682592)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, 9.29913366383325e+49, 5.903881784005102, 2.7450492922466875e+50)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, 5.7817609749760175, 4.837574582905011, 13.98484996848804)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, 1002.0, 1001.0, 501501.0)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, 0.0005508636405061713, 1e+50, 2.7543182025308565e+46)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, 594.6585361139911, 1.5911495641287068e+50, 4.730953352715959e+52)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, 1.4121078546231256e+50, 1.4121078546231256e+50, 9.970242965441632e+99)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, 500000001.0, 1002.0, 250500000501.0)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, 8.720589016261991e+49, 1.0598538918942554e+50, 4.621275104247784e+99)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, 500000001.0, 499999998.0, 1.2499999975e+17)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, 6.0, 1000.0, 3000.0)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, 6.193315905177731e+49, 1e+50, 3.0966579525888655e+99)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, 6.911842232100844, 1e-50, 3.4559211160504224e-50)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, 1e-50, 0.0006647983494232811, 3.3239917471164056e-54)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, 1001.0, 1.2548915767220992e-06, 0.0006280732341494106)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, 5.974924402089755, 5.386215851000227, 16.091116261531944)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, 6.92924132889435, 1.0580805187525374e+50, 3.665847629919028e+50)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, 8.015043666335268e+49, 639.7025803616297, 2.5636220575329036e+52)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, 9.29913366383325e+49, 5.974924402089755, 2.7780810323165795e+50)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, 1.3630788305486801e+50, 0.0010316265792822956, 7.030941756255234e+46)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, 0.0010154651915701967, 0.0010316265792822956, 5.237904409799015e-07)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, 767.3290355151506, 767.3290355151506, 294396.9243723056)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, 1e+50, 8.015043666335268e+49, 4.0075218331676345e+99)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, 1.2609505278442564e+50, 8.907222302866668e+49, 5.615783332212929e+99)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, 294.02079955093836, 1.4121078546231256e+50, 2.075945402342258e+52)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, 5.267448154730178, 6.172984176264254, 16.257937054220868)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, 6.526686994059155, 5.5, 17.948389233662674)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, 822.2055060209535, 767.3290355151506, 315451.0789651523)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, 500000000.0, 1001.0, 250250000000.0)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, 1e-50, 0.2517146114391781, 1.2585730571958905e-51)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, 5.5, 8.015043666335268e+49, 2.204137008242199e+50)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, 4.9260977190598565, 5.5, 13.546768727414605)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, 499999999.0, 10.0, 2499999995.0)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, 3.5, 1.0598538918942554e+50, 1.854744310814947e+50)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, 10.5, 10.490447249302113, 55.07484805883609)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, 1001.0743515844817, 999.0, 500036.6386164486)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, 500000001.0, 0.202258074315077, 50564518.679898284)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, 9.29913366383325e+49, 8.114184754387546e+49, 3.772744430204388e+99)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, 549.9027289880141, 803.43737854765, 220906.20351716445)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, 5.903881784005102, 9.29913366383325e+49, 2.7450492922466875e+50)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, 5.974924402089755, 5.974924402089755, 17.84986080534381)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, 0.9280621984315783, 1001.0, 464.49513031500493)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 294.02079955093836, 294.02079955093836, 43224.11528428654)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, 0.202258074315077, 1e-06, 1.011290371575385e-07)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, 594.6585361139911, 594.6585361139911, 176809.38728661742)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, 8.015043666335268e+49, 0.000804346648273894, 3.223436754392838e+46)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, 6.193315905177731e+49, 6.193315905177731e+49, 1.9178580950663725e+99)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, 1.3343133651227918e+50, 8.907222302866668e+49, 5.942512882417403e+99)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, 1.1500693869738566e-06, 0.7032009952181469, 4.0436496874497005e-07)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, 1000.234, 1.5911495641287068e+50, 7.957609465633565e+52)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, 8.069041860932906e+49, 8.069041860932906e+49, 3.255471827674379e+99)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, 8.015043666335268e+49, 0.0006140392383884579, 2.4607756542633705e+46)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, 2.5, 8.907222302866668e+49, 1.1134027878583335e+50)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, 10.404351965432616, 10.5, 54.62284781852123)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, 803.43737854765, 1.0580805187525374e+50, 4.2505071913943816e+52)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, 0.0010154651915701967, 1001.0, 0.5082403283808834)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, 4.312744584715087, 6.146820248386406, 13.25483286972276)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, 0.7868446941255465, 1e-50, 3.934223470627732e-51)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, 5.5, 822.2055060209535, 2261.065141557622)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, 9.361837597510845e+49, 8.069041860932906e+49, 3.777052973478528e+99)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, 594.6585361139911, 595.5863196317731, 177085.24448087488)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 550.123, 3.5, 962.7152500000001)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, 6.270108721907589e+49, 0.5520481891140395, 1.7307010827386147e+49)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, 1.0598538918942554e+50, 1.0598538918942554e+50, 5.616451360817001e+99)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, 0.8037417021210681, 0.7032009952181469, 0.2825959824149312)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, 500000001.0, 0.22507983497707104, 56269958.85680768)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, 0.2517146114391781, 916.7189142883354, 115.3757726545168)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, 3.518685967627258, 594.6585361139911, 1046.2083232770337)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, 10.5, 0.1, 0.525)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, 1.4121078546231256e+50, 485.63510270157553, 3.4288457150280156e+52)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, 0.4542507960587521, 8.720589016261991e+49, 1.9806672513691098e+49)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, 3.5142315083049835, 8.069041860932906e+49, 1.417824057476115e+50)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, 1.2548915767220992e-06, 8.114184754387546e+49, 5.091211050123904e+43)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, 1e-06, 3.5, 1.75e-06)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, 999.0, 499999998.0, 249749999001.0)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, 4.962880154636738, 8.907222302866668e+49, 2.2102738399917364e+50)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, 1000.1834270152505, 1e+50, 5.000917135076253e+52)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, 500000003.0, 500000002.0, 1.2500000125e+17)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, 0.9280621984315783, 549.3492377394188, 254.91513064157837)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, 1e-06, 916.7189142883354, 0.0004583594571441677)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, 1000.2394268990636, 550.123, 275127.3571219968)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, 7.6737498519983935, 7.6737498519983935, 29.443218395522685)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 2.5, 1.276203748094594e+50, 1.5952546851182424e+50)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, 0.8037417021210681, 548.8276535424473, 220.5578362146592)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, 0.4542507960587521, 4.837574582905011, 1.0987360526390937)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, 999.0, 499999999.0, 249749999500.5)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, 7.105759464034772, 767.3290355151506, 2726.227778070228)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, 695.8091600969792, 1000.234, 347985.98972022097)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, 1.3630788305486801e+50, 9.992176917724965e+49, 6.81006241382403e+99)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, 3.5, 7.105759464034772, 12.43507906206085)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, 500000003.0, 1.3630788305486801e+50, 3.407697096817883e+58)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, 6.061930287127616, 4.312744584715087, 13.071778509365)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, 485.63510270157553, 1.3128947147670992e+50, 3.18793879821138e+52)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, 6.061930287127616, 548.8276535424473, 1663.4774877110715)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 1000.234, 0.07797070380124412, 38.99447447296681)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, 0.9280621984315783, 499999998.0, 232015548.6798324)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, 3.5, 10.5, 18.375)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, 639.7025803616297, 0.1, 31.985129018081484)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, 9.88396784199347, 9.88396784199347, 48.846410150780535)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, 8.907222302866668e+49, 8.907222302866668e+49, 3.966930457634269e+99)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, 1e-06, 0.5520481891140395, 2.7602409455701975e-07)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, 549.3492377394188, 803.43737854765, 220683.8557382542)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, 0.000804346648273894, 0.000804346648273894, 3.234867652947237e-07)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, 5.5, 7.6737498519983935, 21.10281209299558)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, 4.312744584715087, 4.312744584715087, 9.299882926494655)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, 549.9727652573737, 3.5, 962.4523392004039)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, 500000003.0, 499999998.0, 1.2500000025e+17)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, 0.0008410540816875681, 0.000804346648273894, 3.3824951581123664e-07)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, 0.2517146114391781, 0.000804346648273894, 0.00010123290201633425)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, 4.772674948554135, 4.772674948554135, 11.389213082278108)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, 0.001, 3.0, 0.0015)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, 1000.1960098031524, 9.992176917724965e+49, 4.997067741177836e+52)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 550.123, 600.8571902460975, 165272.68003487698)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, 0.19124041832697045, 0.19124041832697045, 0.018286448800937327)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, 6.0, 1000000000001.0, 3000000000003.0)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, 1001.0, 10.0, 5005.0)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, 8.160241711251553e+49, 9.29913366383325e+49, 3.7941589201057783e+99)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, 6.739083222128726, 0.1, 0.33695416110643633)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, 639.0733523762065, 0.1, 31.953667618810325)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, 294.10124115248755, 295.00098750371177, 43380.07828302555)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, 8.069041860932906e+49, 8.907222302866668e+49, 3.593637481323317e+99)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, 0.9247881751012205, 0.24470918674655573, 0.11315208112092552)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, 5.267448154730178, 8.015043666335268e+49, 2.1109413485159752e+50)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, 822.2055060209535, 0.1, 41.11027530104768)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, 456.1578303814912, 0.38843387915427663, 88.59357778084058)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, 6.172984176264254, 0.22507983497707104, 0.6947071298548146)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, 1.2334585447714025e+50, 5.267448154730178, 3.248589467796147e+50)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, 485.63510270157553, 2.5, 607.0438783769694)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, 999.6965952529107, 550.123, 274978.0450351585)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, 10.490447249302113, 1e+50, 5.245223624651057e+50)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, 594.6585361139911, 550.123, 163567.66893131856)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 522.7942554783411, 550.123, 143800.57210325575)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, 0.22507983497707104, 0.13932135029960732, 0.015679213267109162)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, 916.7189142883354, 1.3128947147670992e+50, 6.017777087480945e+52)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, 1.2478458236610548, 1e-50, 6.239229118305274e-51)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, 0.38843387915427663, 1e-50, 1.942169395771383e-51)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, 0.0010154651915701967, 0.000804346648273894, 4.083930116391477e-07)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, 9.361837597510845e+49, 1e-06, 4.680918798755423e+43)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, 456.1578303814912, 1e+50, 2.280789151907456e+52)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, 3.71357594772759, 9.29913366383325e+49, 1.7266519554357548e+50)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, 5.974924402089755, 803.43737854765, 2400.238799317689)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, 10.5, 6.193315905177731e+49, 3.2514908502183088e+50)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, 1e-06, 0.0008410540816875681, 4.2052704084378403e-10)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, 0.11937813506723759, 1000.234, 59.70303477542166)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, 4.837574582905011, 916.7189142883354, 2217.3480597147645)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, 414.7107377757936, 0.1, 20.73553688878968)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, 500000001.0, 500000000.0, 1.2500000025e+17)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, 4.0, 500000001.0, 1000000002.0)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, 1.0, 0.001, 0.0005)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, 499999999.0, 999.0, 249749999500.5)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, 499999997.0, 499999997.0, 1.249999985e+17)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, 0.001, 0.0009276711988323191, 4.638355994161596e-07)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, 455.7970383157958, 1e+50, 2.2789851915789793e+52)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 3.9404843496046933, 0.0010154651915701967, 0.0020007123474753458)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, 10.422002958791852, 10.422002958791852, 54.30907283653306)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, 999.6965952529107, 0.001, 0.4998482976264554)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, 2.5128675755458665, 7.105759464034772, 8.927916278400577)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, 9.29913366383325e+49, 822.2055060209535, 3.8228994498142505e+52)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, 8.160241711251553e+49, 7.6737498519983935, 3.130982681199386e+50)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, 549.3492377394188, 10.490447249302113, 2881.459599974849)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, 5.5, 549.3492377394188, 1510.7104037834015)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, 7.30990076118675e+49, 1.4121078546231256e+50, 5.161184140693687e+99)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, 550.123, 1.0580805187525374e+50, 2.910372146088511e+52)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, 6.526686994059155, 455.7970383157958, 1487.4223009531934)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, 0.0006140392383884579, 8.015043666335268e+49, 2.4607756542633705e+46)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, 577.5592552891643, 695.8091600969792, 200935.5101644951)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, 1.2609505278442564e+50, 0.0010316265792822956, 6.504150398420877e+46)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, 1.2334585447714025e+50, 7.526549464352233, 4.641843374724942e+50)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, 549.3492377394188, 5.5, 1510.7104037834015)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, 500000003.0, 6.146820248386406, 1536705071.3168318)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, 4.312744584715087, 6.92924132889435, 14.942024008686543)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, 9.29913366383325e+49, 9.29913366383325e+49, 4.3236943448918403e+99)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, 8.114184754387546e+49, 550.123, 2.2318998298189702e+52)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, 455.7970383157958, 550.123, 125372.21705470028)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, 1000.0, 10.0, 5000.0)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, 7.974496839187692, 5.5, 21.929866307766154)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, 0.0014082326823942387, 0.001, 7.041163411971193e-07)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, 6.061930287127616, 6.061930287127616, 18.373499402997552)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, 5.267448154730178, 4.791542019359697, 12.619599584094173)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, 549.9092533811172, 8.015043666335268e+49, 2.2037733391857397e+52)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, 500000001.0, 3.0, 750000001.5)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, 549.9727652573737, 5.7817609749760175, 1589.9055357323646)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, 7.769321291285576, 1.2334585447714025e+50, 4.79156786690529e+50)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, 5.147431849021719e+49, 8.114184754387546e+49, 2.0883606516790466e+99)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, 0.11937813506723759, 0.2517146114391781, 0.015024610441391716)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, 1001.3872384163295, 1001.0743515844817, 501231.54019130097)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, 4.327812772387224, 4.658083846954506, 10.079657383850163)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, 484.7742452591313, 1.3128947147670992e+50, 3.182287722279615e+52)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, 4.312744584715087, 9.939539320939666, 21.43334719047261)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 456.1578303814912, 456.1578303814912, 104039.98310917465)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, 0.0010366218326548584, 0.0010366218326548584, 5.372924119683587e-07)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, 1000.234, 499999997.0, 250058498499.64902)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, 548.8276535424473, 548.8276535424473, 150605.89664645426)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, 696.3053462592248, 485.63510270157553, 169075.1591711274)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, 5.267448154730178, 9.939539320939666, 26.178004027475843)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, 10.0, 0.001, 0.005)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, 999.6965952529107, 999.6965952529107, 499696.64128013095)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, 4.9260977190598565, 0.0009276711988323191, 0.002284899488302705)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, 0.7087647107963838, 0.8735022534214422, 0.309553786013119)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, 0.5520481891140395, 8.720589016261991e+49, 2.4070926872176075e+49)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, 5.0, 499999999.0, 1249999997.5)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, 6.193315905177731e+49, 8.625076751984068, 2.6708912515720802e+50)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, 3.2405719205775565, 7.658048480320529, 12.408228435874168)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, 1.0598538918942554e+50, 8.069041860932906e+49, 4.276002710083703e+99)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, 0.15523794245751846, 0.7032009952181469, 0.0545817378158722)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, 1000.0, 0.1, 50.0)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, 6.92924132889435, 6.92924132889435, 24.00719269702877)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, 1001.3872384163295, 600.8571902460975, 300845.36121156736)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, 0.2872373907775382, 0.38843387915427663, 0.055786366968936)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 6.0, 1002.0, 3006.0)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, 549.9027289880141, 2.5, 687.3784112350177)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 1.2609505278442564e+50, 0.000804346648273894, 5.071206653553626e+46)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, 7.769321291285576, 0.13932135029960732, 0.5412161666066976)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, 499999998.0, 499999999.0, 1.2499999925e+17)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, 6.92924132889435, 5.903881784005102, 20.454710829317328)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, 549.9727652573737, 0.0006647983494232811, 0.18281049328542984)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, 7.056912549536895, 0.13932135029960732, 0.49158929267386237)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, 2.5, 1.0186449354129719e+50, 1.273306169266215e+50)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, 4.837574582905011, 4.837574582905011, 11.701063922584298)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, 0.0008410540816875681, 1e+50, 4.205270408437841e+46)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, 171.65942130687165, 1.4121078546231256e+50, 1.212008085737469e+52)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, 499999997.0, 0.0006140392383884579, 153509.8086760556)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, 1000.1960098031524, 1e-06, 0.0005000980049015761)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, 1.4121078546231256e+50, 3.5, 2.47118874559047e+50)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, 5.147431849021719e+49, 548.8276535424473, 1.4125264717341253e+52)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, 1.0, 499999999.0, 249999999.5)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, 1000.234, 499999998.0, 250058498999.76602)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 4.3000771926188825, 7.6737498519983935, 16.49885836022041)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, 549.9727652573737, 1459.3869630288782, 401311.54181877634)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, 4.3000771926188825, 0.202258074315077, 0.4348626661926388)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, 522.7942554783411, 550.1316336478457, 143802.8289140045)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, 5.147431849021719e+49, 5.147431849021719e+49, 1.3248027320161576e+99)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, 7.056912549536895, 595.5863196317731, 2101.500286670976)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, 7.603869644900625, 0.202258074315077, 0.7689720158602343)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, 5.5379365114689865, 639.7025803616297, 1771.3161381327961)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, 0.11937813506723759, 550.123, 32.83632889879697)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, 0.22507983497707104, 6.172984176264254, 0.6947071298548146)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, 3.905142554837278, 3.905142554837278, 7.625069186800512)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, 484.7742452591313, 0.19124041832697045, 46.35421472874882)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, 500000001.0, 599.4476511090689, 149861913076.99106)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, 10.329830569369943, 0.1, 0.5164915284684971)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, 1001.0, 3.0, 1501.5)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, 0.9280621984315783, 5.386215851000227, 2.4993716619531425)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, 600.8571902460975, 0.0010366218326548584, 0.31143084085837924)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, 999.0, 999.0, 499000.5)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, 10.329830569369943, 1.3630788305486801e+50, 7.040186686131394e+50)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, 1001.0, 6.229947285377706, 3118.0886163315417)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, 1.9634064227234154, 550.123, 540.0575157439367)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, 0.13932135029960732, 11.178404308824208, 0.7786951912501686)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, 639.7025803616297, 639.7025803616297, 204609.69566066362)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, 1.2691522215004502e+50, 1.2691522215004502e+50, 8.053736806697638e+99)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, 500000003.0, 1000.0, 250000001500.0)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, 594.6585361139911, 1000.234, 297398.8431057209)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, 550.123, 11.178404308824208, 3074.74865679165)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, 10.5, 10.14613224857702, 53.267194305029356)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, 6.911842232100844, 5.998834559163835, 20.731499024707322)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, 696.3053462592248, 696.3053462592248, 242420.5676145895)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, 1e-50, 8.015043666335268e+49, 0.40075218331676343)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, 1e-50, 4.772674948554135, 2.3863374742770674e-50)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, 500000001.0, 1.0, 250000000.5)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, 5.0, 500000001.0, 1250000002.5)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, 1.2609505278442564e+50, 1.2609505278442564e+50, 7.949981168353544e+99)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, 171.65942130687165, 639.7025803616297, 54905.48737669495)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, 695.4045369598745, 696.3053462592248, 242106.94844904065)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, 6.92924132889435, 1.409139478012455e+50, 4.882133754610257e+50)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 549.9027289880141, 171.65942130687165, 47197.99211657599)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, 7.603869644900625, 7.603869644900625, 28.909416788320577)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, 0.2517146114391781, 0.2517146114391781, 0.03168012280598821)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, 1.3343133651227918e+50, 0.0014082326823942387, 9.395118446606762e+46)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, 500000001.0, 1000.0, 250000000500.0)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, 7.582770372047262, 1.0580805187525374e+50, 4.011590804418569e+50)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, 3.8487886624206227, 3.8487886624206227, 7.406587083988763)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, 9.88396784199347, 696.3053462592248, 3441.1298253171535)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, 999.0, 10.0, 4995.0)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, 0.7032009952181469, 0.38843387915427663, 0.1365735451988664)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, 6.739083222128726, 295.00098750371177, 994.0181026988349)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, 500000000.0, 500000001.0, 1.2500000025e+17)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, 639.7025803616297, 171.65942130687165, 54905.48737669495)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, 1000.1960098031524, 1000.1960098031524, 500196.0290130738)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, 8.720589016261991e+49, 4.837574582905011, 2.1093249886514814e+50)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, 1001.3872384163295, 803.899039609307, 402507.1196199517)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, 0.11937813506723759, 2.9142916394548886, 0.17395135048008348)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 4.091243020011593, 9.29913366383325e+49, 1.9022507847156307e+50)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, 6.0, 599.4476511090689, 1798.342953327207)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, 334.99192343571764, 550.123, 92143.38094811366)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, 1.2334585447714025e+50, 1.2334585447714025e+50, 7.607099908347929e+99)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, 6.992183551199873, 7.231551081385231, 25.282166260461732)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, 7.658048480320529, 1e+50, 3.829024240160265e+50)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, 8.19868343255902e+49, 8.907222302866668e+49, 3.651374796231658e+99)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, 1000.0, 999.0, 499500.0)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, 4.772674948554135, 10.5, 25.05654347990921)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, 1.0, 5.0, 2.5)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, 500000001.0, 5.0, 1250000002.5)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, 0.7883243761745513, 0.8037417021210681, 0.3168045879650315)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, 1001.0, 2.797297289894419, 1400.0472935921568)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, 6.92924132889435, 7.512522727184062, 26.02804148273095)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, 1000.234, 163.36233559394003, 81700.28119023451)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, 5.974924402089755, 0.38600856735515987, 1.1531860042530258)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, 8.015043666335268e+49, 639.9920782277771, 2.564782226552145e+52)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, 0.8978611439326938, 0.8037417021210681, 0.3608242220464163)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, 485.63510270157553, 485.63510270157553, 117920.72648798491)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, 0.0009276711988323191, 0.1442589155457731, 6.691242056329881e-05)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, 519.8238114362156, 549.9027289880141, 142926.26625086291)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, 7.853555205001856, 5.398908191906165, 21.20031176593591)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, 1.2609505278442564e+50, 0.13932135029960732, 8.78386651001322e+48)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, 1001.0, 1000.0, 500500.0)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, 639.7025803616297, 4.837574582905011, 1547.304471688085)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, 0.11937813506723759, 1000.5238317055768, 59.72033455966921)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, 1.2609505278442564e+50, 6.92924132889435, 4.368715255614784e+50)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, 500000001.0, 4.358967740434391, 1089741937.2880816)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, 6.229947285377706, 7.769321291285576, 24.20123104393589)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, 6.739083222128726, 600.8571902460975, 2024.6133048414417)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, 3.71357594772759, 3.5, 6.498757908523282)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, 8.160241711251553e+49, 0.000804346648273894, 3.281831534775006e+46)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, 0.8978611439326938, 8.069041860932906e+49, 3.622439577849006e+49)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
}
