package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func equalResult(got, want any) bool {
	w, ok := want.(float64)
	if !ok {
		return got == want
	}
	g, ok := got.(float64)
	if !ok {
		return false
	}
	if g == w || (math.IsNaN(g) && math.IsNaN(w)) {
		return true
	}
	if math.IsInf(g, 0) || math.IsInf(w, 0) {
		return false
	}
	return math.Abs(g-w) <= 1e-06+1e-7*math.Abs(w)
}

func check(t *testing.T, c int, a, b, want any) {
	t.Helper()
	got := CompareOne(a, b)
	if !equalResult(got, want) {
		t.Fatalf("case %d: got %#v (%T), want %#v (%T)", c, got, got, want, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 1, 2, 2)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 1, float64(2.5), float64(2.5))
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 2, 3, 3)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 5, 6, 6)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 1, "2,3", "2,3")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "5,1", "6", "6")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "1", "2", "2")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "1", 1, nil)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 3, 3, nil)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, -1, -1, nil)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 0, 0, nil)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, float64(-2.5), float64(2.5), float64(2.5))
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 10, "10.0", nil)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "5,000", 5000, 5000)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "7.3", float64(7.3), nil)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, -3, "-3.0", nil)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "-4,1", "-4.0", "-4.0")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, float64(-2.0), 3, 3)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 1, 0, 1)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "77.3", "7.3", "77.3")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 10, 0, 10)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, float64(-1.0425166390148266), float64(-1.123543564552395), float64(-1.0425166390148266))
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "5,000", 4999, 4999)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "773.3", "7.3", "773.3")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 1, -1, 1)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "7.3", float64(-2.5), "7.3")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 5000, 0, 5000)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 4999, 5000, 5000)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 4999, -1, 4999)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "7.3", float64(-2.0), "7.3")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, -1, 10, 10)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "7.30", "-3.0", "7.30")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 10, "77.3", "77.3")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 5001, 0, 5001)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 5000, 5001, 5001)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 5000, 5000, nil)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 0, 5001, 5001)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, float64(-2.0), float64(2.5), float64(2.5))
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 10, -1, 10)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "5,0050", 10, 10)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 11, 10, 11)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "7.3", "7.3", nil)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, -1, -3, -1)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 10, 10, nil)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 10, "1.0", 10)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 0, 4999, 4999)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "5,000", "5,000", nil)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 4999, 5001, 5001)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "773.3", 5000, 5000)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 5000, 3, 5000)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 2, 1, 2)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "5,000", "05,000", nil)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 0, -1, 0)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 3, 0, 3)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 3, -1, 3)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, -1, "77.3", "77.3")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 1, 5001, 5001)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 5001, -3, 5001)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, float64(1.496091849454374), float64(2.5), float64(2.5))
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, float64(-2.0), 2, 2)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, -1, -2, -1)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, -3, 2, 2)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, float64(-1.0425166390148266), float64(-1.0425166390148266), nil)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 9, 10, 10)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 5002, -3, 5002)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 1, 1, nil)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, float64(1.496091849454374), 2, 2)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 4999, 1, 4999)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 1, 9, 9)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, -3, -3, nil)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 0, 1, 1)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, -3, -2, -2)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "11.0", "1.0", "11.0")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "7.3", "-4,1", "7.3")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 10, 5000, 5000)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 5002, 5000, 5002)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, -3, 5000, 5000)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, float64(7.3), float64(7.3), nil)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "7.3", float64(1.496091849454374), "7.3")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, float64(-2.0), 5002, 5002)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 41, 40, 41)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "-4.0", "-4.0", nil)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, float64(2.5), 5002, 5002)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 4999, 4999, nil)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 1, -2, 1)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, float64(-1.123543564552395), float64(2.5), float64(2.5))
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 9, "77.3", "77.3")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 41, -2, 41)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 5000, 2, 5000)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 9, "10.0", "10.0")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, float64(-1.123543564552395), 3, 3)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, float64(-2.0), float64(-2.0), nil)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 5002, "77.3", 5002)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 10, 5002, 5002)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 1, 10, 10)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 11, 0, 11)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 5000, 4998, 5000)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, float64(1.496091849454374), float64(-1.0425166390148266), float64(1.496091849454374))
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, -2, 4999, 4999)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "7.33", "7.3", "7.33")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, -2, 2, 2)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "-4,1", "7.3", "7.3")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 10, "-4,1", 10)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 40, -2, 40)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 11, 11, nil)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "05,000", "1.0", "05,000")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "11.0", "77.3", "77.3")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, -3, float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, float64(-9.876), "-9.123", "-9.123")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "-8,9", float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "1.23", "1,45", "1,45")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "-6.7", "6.7", "6.7")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "3", "3.0", nil)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "-2", "-2.0", nil)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "0", 0, nil)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 1, "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "1.25", "1,250", nil)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "1,45", "1.25", "1,45")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "15,415", "1,45", "15,415")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "3", "1.25", "3")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "6.7", "1.25", "6.7")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "1,45", "1.225", "1,45")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "1.25", "1.25", nil)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "1,45", 0, "1,45")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "0", "1.25", "1.25")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "1.25", "6.7", "6.7")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "00", 0, nil)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "15.25", "1.25", "15.25")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, float64(-7.915238266264661), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "7", "1.25", "7")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 1, -3, 1)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "1", "1.125", "1.125")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 1, "1,45", "1,45")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "3,415", "41,45", "41,45")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, float64(-8.74973784205587), float64(-9.876), float64(-8.74973784205587))
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "-9.123", "-9.123", nil)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "-9.12", "-9.123", "-9.12")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "1.205", "1.25", "1.25")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "3", "15.25", "15.25")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, -3, float64(-7.915238266264661), -3)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "-2.0", "1.25", "1.25")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "00", "00", nil)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "3", "1.205", "3")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "1.225", "1.225", nil)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "-8,9", "00", "00")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "1.23", "1.225", "1.23")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "15.25", "15.25", nil)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "3", "1.215", "3")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "6.7", "-15,4159", "6.7")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "1,250", "1.2", "1,250")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "3.0", "-2.0", "3.0")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "16.7", "16.7", nil)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "15,415", "1", "15,415")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "41,45", "41,45", nil)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, -2, -3, -2)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, float64(2.767386384178415), float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "41,45", "4,45", "41,45")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "145", "145", nil)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "-6.7", "-2.0", "-2.0")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, float64(-7.654), float64(-7.014581866391794), float64(-7.014581866391794))
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "00", "1.25", "1.25")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, float64(-8.74973784205587), float64(-8.74973784205587), nil)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "1.23", "16.7", "16.7")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "1,45", "1,45", nil)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "0", "1,45", "1,45")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "1,45", "1,4", "1,45")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "1,45", "1,", "1,45")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "33", "1.25", "33")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "00", -1, "00")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, float64(-12.967215344684003), float64(-4.51094653769451), float64(-4.51094653769451))
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "1.20", "33.0", "33.0")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "1.23", "-6.7", "1.23")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "1.23", "1.125", "1.23")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "1.215", "1.215", nil)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "1", "15,415", "15,415")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "1.25", "6337", "6337")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "-.123", "-.123", nil)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "0", -1, "0")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "1.25", "63371.25", "63371.25")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "1.23", "1.1", "1.23")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "0", "0", nil)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "33.0", "1.215", "33.0")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "1", "1.225", "1.225")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "1.0205", "1.25", "1.25")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "0", -2, "0")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "415", "41,45", "415")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, float64(-12.774935986016603), float64(-12.967215344684003), float64(-12.774935986016603))
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, ".0", "-2.0", ".0")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "1.1", "1.25", "1.25")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "1.23", "1.23", nil)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "000", "1,", "1,")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "415", "415", nil)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "2151,250", "1.2155", "2151,250")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, -2, -1, -1)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, float64(-7.915238266264661), float64(-7.014581866391794), float64(-7.014581866391794))
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "3", "3", nil)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "-9.12", "415", "415")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "1.20", "1.25", "1.25")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, float64(-12.774935986016603), float64(-12.774935986016603), nil)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 34, -2, 34)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "-2.000", "-2.0", nil)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "41,45", "6.7", "41,45")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "11.23", "1.225", "11.23")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "-9.12", "1.1", "1.1")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "1,250", "1,250", nil)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "1.2", "-9.1", "1.2")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "1.1", "33", "33")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "-6.7", "1.23", "1.23")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "63371.25", "-2", "63371.25")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "115.25", "15.25", "115.25")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "1,45", "0", "1,45")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "1,4", "1,45", "1,45")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, -3, 34, 34)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, -2, -2, nil)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "333", "1.1", "333")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, -2, float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "-2.000", "-9.1", "-2.000")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "1.0205", "1.1", "1.1")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "-8,9", "-8,9", nil)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "-2.0", "16.7", "16.7")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "1.03", "-6.7", "1.03")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "3.0", "-2.", "3.0")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "1.23", "415", "415")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "33", "1.205", "33")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "330003", "1.25", "330003")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, float64(-6.4514534689514935), float64(-9.876), float64(-6.4514534689514935))
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "63371.25", "1.0205", "63371.25")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "1.1", "1.2", "1.2")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "11", "1.225", "11")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "00", -3, "00")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "000", -2, "000")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, 1, 11, 11)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "333", "333", nil)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "1.23", "41,45", "41,45")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "-2.000", "63371.25", "63371.25")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "115.25", "11.23", "115.25")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "-.123", "4,45", "4,45")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "-6.7", "16.7", "16.7")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, float64(-8.298650833465093), float64(-7.014581866391794), float64(-7.014581866391794))
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "1.205", -1, "1.205")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "-2.0", "1.20000", "1.20000")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "00", "0", nil)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "41,45", "000", "41,45")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, -2, 34, 34)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "33", "4,45", "33")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "15", "1.25", "15")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "1.323", "1.23", "1.323")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, float64(-7.014581866391794), float64(-7.915238266264661), float64(-7.014581866391794))
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "15,4115", "6337", "6337")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, 1, 34, 34)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, ".7", "16.7", "16.7")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "7", "7", nil)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, float64(-8.298650833465093), float64(-12.967215344684003), float64(-8.298650833465093))
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "333", "33", "333")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "000", "00", nil)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, float64(-7.654), float64(-7.654), nil)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, 35, -2, 35)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "15.25", "21.25", "21.25")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "5", "-2.0", "5")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, -1, 34, 34)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "1.1", "1.1", nil)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "1.205", "1.205", nil)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "415", "-9.12", "415")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "-8,9", "3113", "3113")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "-9.12", "3", "3")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "6.7", "3,415", "6.7")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "1.23", "63371.25", "63371.25")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "21.20", "00", "21.20")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "3113", "63371.25", "63371.25")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, float64(-15.232196952601557), float64(-5.75363867961704), float64(-5.75363867961704))
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "11", "1.125", "11")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "13.323", "1.323", "13.323")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "11", "1.20", "11")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, 12, 11, 12)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "-84,45", float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, 84, -2, 84)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, -3, -1, -1)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "13.323", "1.225", "13.323")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "1.23", "15.25", "15.25")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "145", "1.0205", "145")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, 1, 35, 35)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "-2.000", "-9.123", "-2.000")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "3300", "4,45", "3300")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "3,415", "0", "3,415")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "3415", "3,415", "3415")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "1.00000001", "21.25", "21.25")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "33.0", "33.0", nil)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, float64(2.767386384178415), float64(-7.654), float64(2.767386384178415))
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "000", "-2.000", "000")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, float64(-15.232196952601557), float64(-15.232196952601557), nil)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "5", "-15,4159", "5")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, float64(2.767386384178415), float64(-8.226976895748662), float64(2.767386384178415))
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "1.00000001", "41,45", "41,45")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "-6.75", "-6.00075", "-6.00075")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, float64(-8.900537956858544), float64(-12.774935986016603), float64(-8.900537956858544))
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "-9.12", "1.11", "1.11")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "-6.00075", "7", "7")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "0", 84, 84)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "-6.7", "15,4115", "15,4115")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "1.133000323", "1.33000323", "1.33000323")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "-6.75", "21.25", "21.25")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, 12, 12, nil)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "1.1", "63371.25", "63371.25")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, float64(-5.75363867961704), float64(-12.774935986016603), float64(-5.75363867961704))
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "6337", "-84,45", "6337")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "11.1", "1.1", "11.1")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, float64(3.712550934925414), float64(2.767386384178415), float64(3.712550934925414))
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "-8,9", "1.25", "1.25")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "-9.12", "-9.12", nil)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "6.7", "-15,41159", "6.7")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, float64(-7.654), float64(-4.5668177959472835), float64(-4.5668177959472835))
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "-6.7", "-6.7", nil)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, 1, 70, 70)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "125", "21.25", "125")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "15,41", "1", "15,41")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "1.000000001", "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "-2.0", "115.25", "115.25")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "-15,41159", "11.23", "11.23")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, float64(-9.13887722899935), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "-2.000", "1.125", "1.125")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "00", "6.7", "6.7")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "11.23", "11.23", nil)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, -3, 11, 11)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "41,4", "4,45", "41,4")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, -2, 70, 70)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, 34, 34, nil)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, -4, 11, 11)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "1.20", "1.20", nil)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "-9.12", "44", "44")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "-6.7", "41,45", "41,45")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "151,411115", "15,4115", "151,411115")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "-6.7", "3415", "3415")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "-.123", "1.23", "1.23")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "1.20000", "1.215", "1.215")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, float64(-12.967215344684003), float64(-12.967215344684003), nil)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "-9.1", "1.23", "1.23")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "1.23", "1225", "1225")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "4,45", "4,45", nil)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "-.123", "1415.23", "1415.23")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "15,41", "11", "15,41")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "1.23", "13.02125", "13.02125")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "1.02205", "1.02205", nil)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "77", "7", "77")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, -4, -3, -3)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "6.7", "11", "11")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "115.25", "-2", "115.25")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, float64(-8.648925493228285), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, float64(-12.774935986016603), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "-2.0044", "000", "000")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "415", "1415.23", "1415.23")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, ".0", "115.25", "115.25")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, -2, 1, 1)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, ".7", "3.0", "3.0")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "41,45", "1.1", "41,45")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "1,545", "3415", "3415")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "00", "1.03", "1.03")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "-8,9", float64(-9.761009327429885), "-8,9")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, float64(2.8215418518706716), float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "-2.0", "1.11", "1.11")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, float64(-7.014581866391794), float64(-7.014581866391794), nil)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, float64(-7.947227268681752), float64(-7.947227268681752), nil)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "1.225", "15,4115", "15,4115")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, float64(2.8215418518706716), float64(-7.014581866391794), float64(2.8215418518706716))
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "-8,9", "13.02125", "13.02125")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "41,4", "33", "41,4")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, float64(-10.397627547678898), float64(-11.107660229810385), float64(-10.397627547678898))
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "-9.12", "11.23", "11.23")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "-125.00075", "7", "7")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "1.20000", "1.00000001", "1.20000")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, -1, 33, 33)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "0011", "0011", nil)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, 2, 34, 34)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "1225", "13.02125", "1225")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "1.25", "-2", "1.25")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, float64(2.767386384178415), float64(4.569736337135209), float64(4.569736337135209))
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "-2", "-2", nil)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "1,45", "145", "145")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "000", -3, "000")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, -1, 35, 35)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "33", "33", nil)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "155", "15", "155")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, -1, 36, 36)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "-8,9", "000", "000")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "1,250", "151,411115", "151,411115")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "63371.25", "6337", "63371.25")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, float64(-12.774935986016603), float64(-7.014581866391794), float64(-7.014581866391794))
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "1,545", "3333300", "3333300")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, float64(-8.648925493228285), float64(-98.33564388101799), float64(-8.648925493228285))
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "00", "-9.123", "00")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "0", "-9.123", "0")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "415", "-9.1", "415")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "155", "155", nil)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "1", "-9.12", "1")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, float64(-5.75363867961704), float64(-7.654), float64(-5.75363867961704))
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "1.000000001", "1.000000001", nil)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "00", "3,415", "3,415")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, float64(-9.761009327429885), float64(-8.226976895748662), float64(-8.226976895748662))
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "1.205", "1.00000001", "1.205")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "115.25", "15,415", "115.25")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, float64(-6.4514534689514935), float64(-7.654), float64(-6.4514534689514935))
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, float64(-6.122895581745484), float64(-6.122895581745484), nil)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, -1, 38, 38)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "15500", "67.7", "15500")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, float64(4.569736337135209), float64(2.767386384178415), float64(4.569736337135209))
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "11.23", ".7", "11.23")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "16.7", "16.77", "16.77")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "33", "77", "77")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "12257", "13.02125", "12257")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "-6.00075", "-6.00075", nil)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "-15,4159", "63371.25", "63371.25")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "1.125", "11.125", "11.125")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "55", "5", "55")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "03415", "1,45", "03415")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "1,5", "1.25", "1,5")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "1,45", "00", "1,45")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, float64(-69.38740384414959), float64(-69.38740384414959), nil)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, 1, "11", "11")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "-8,9", ".0", ".0")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, float64(-8.648925493228285), float64(-8.74973784205587), float64(-8.648925493228285))
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "2151,250", "-2", "2151,250")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "1", "12251", "12251")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "-91.12", "-9.12", "-9.12")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "41.22515", "-9.1", "41.22515")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, ".7", "1.2155", "1.2155")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "33.0", "-2.0", "33.0")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "1.233", "1.23", "1.233")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "-9.1", "1.0000", "1.0000")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "41,455", "-9.1", "41,455")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "415", "414,45", "415")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "1.125", "-8,9", "1.125")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "4,45", "1.1", "4,45")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "000", 0, nil)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "63371.25", "3415", "63371.25")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, float64(-9.13887722899935), float64(-4.5668177959472835), float64(-4.5668177959472835))
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "333", "3333", "3333")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "-15,41593", "3333", "3333")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, -3, 84, 84)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "1,45", "41,45", "41,45")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, 36, 84, 84)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "41,4", "1,", "41,4")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "-9.12", "-15,4159", "-9.12")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "151.25", "-2.0", "151.25")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "12257", "-9.1", "12257")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "1.3300023", "1,45", "1,45")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "1.2155", "155", "155")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, -4, -2, -2)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, float64(-7.915238266264661), float64(-4.51094653769451), float64(-4.51094653769451))
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "6337", "1.215", "6337")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "12215", "1225", "12215")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "5", "16.77", "16.77")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "-2.0", "1.02205", "1.02205")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, 75, -68, 75)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, -68, -68, nil)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "151.235", "155", "155")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, float64(-7.945789698508423), float64(-7.014581866391794), float64(-7.014581866391794))
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "0", "1,5", "1,5")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "00", 84, 84)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "3333300", "13415,545", "3333300")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "-9.12", "444", "444")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "1.2205", "1.00000001", "1.2205")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, float64(-12.774935986016603), float64(-7.915238266264661), float64(-7.915238266264661))
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "15500", "41,45", "15500")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "777", "000", "777")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "00", "3300", "3300")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "1", "1", nil)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "03415", "1.23", "03415")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, float64(-7.654), float64(-12.774935986016603), float64(-7.654))
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "1.20", "0011", "0011")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "-9.123", "1.5", "1.5")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, 11, 34, 34)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "111", "1", "111")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, float64(-15.232196952601557), float64(-7.014581866391794), float64(-7.014581866391794))
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, float64(-69.90474800626136), float64(-69.38740384414959), float64(-69.38740384414959))
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "00", "151.25", "151.25")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "-9444.12", "-9.12", "-9.12")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "15", "15", nil)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "11.23", "11.123", "11.23")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, float64(-15.232196952601557), float64(-5.649489992448723), float64(-5.649489992448723))
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, 0, -4, 0)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "1.0000000001", "1.000000001", "1.000000001")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, float64(-9.876), float64(-9.876), nil)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "-91.1215", "1.25", "1.25")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "0", "-91.1215", "0")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "55", "-2.0", "55")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "3113", "151.235", "3113")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "-91.12", "1.2333330025", "1.2333330025")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "0", "-2", "0")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "-125.00075", "77", "77")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "13415,5451", "1", "13415,5451")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "00", "01.03", "01.03")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, 34, 35, 35)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "3,4415", "3,4415", nil)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, float64(-8.298650833465093), float64(-12.0138597047669), float64(-8.298650833465093))
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, 34, 0, 34)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "115.25", "115.25", nil)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "-84,45", "-2.0", "-2.0")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, float64(-14.727099773983543), float64(-9.876), float64(-9.876))
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "1,45", "-9.1", "1,45")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "63371.25", "63371.25", nil)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "-15,41159", "-2.0", "-2.0")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "1,545", "-84,45", "1,545")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, float64(-8.298650833465093), float64(-8.298650833465093), nil)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "414,45", "414,45", nil)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "11", "21.125", "21.125")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "1.5", "1.233", "1.5")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, -1, 2, 2)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "1,250", "1.2155", "1,250")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "111.23", "11.23", "111.23")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "1", "15,41", "15,41")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "1.25", "1.33003", "1.33003")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "1.2205", "1.000000001", "1.2205")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "-91.1215", "-2.0", "-2.0")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "11.223", "11.23", "11.23")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "3415", "3415", nil)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "-15,4159", "13415,5451", "13415,5451")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, 11, 2, 11)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "-6.050075", "-6.00075", "-6.00075")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "33", "-9.123", "33")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, 1, -4, 1)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, float64(-5.75363867961704), float64(-4.9122923154404425), float64(-4.9122923154404425))
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "-6.050075", "-6.050075", nil)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, 38, -50, 38)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "9.1", "-9.1", "9.1")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "6337", "-.123", "6337")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, float64(-7.915238266264661), float64(-8.22566929632332), float64(-7.915238266264661))
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "0", "77", "77")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "3333", "33", "3333")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, float64(-9.084182019357039), float64(-9.084182019357039), nil)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "-2.0044", "-2", "-2")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "13.02125", "13.02125", nil)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "1.23", "63371.275", "63371.275")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "15500", "1.5", "15500")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "3415", "1.2", "3415")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, float64(-5.649489992448723), float64(-7.959931287366305), float64(-5.649489992448723))
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "1.2034155", "1.205", "1.205")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, -68, 12, 12)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "1.22205", "1.2205", "1.22205")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "115", "1.225", "115")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "55", "-2.0044", "55")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "1,54533", "33", "33")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "444", "12251", "12251")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "0", "1.5", "1.5")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "1.02125", "13.02125", "13.02125")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "-6.7333", "3333", "3333")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "1.2155", "-6.050075", "1.2155")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "-6.75", "33", "33")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "-11159", "-15,41159", "-15,41159")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "1.2", "1,45", "1,45")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "-2.0", "-2.0", nil)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "215150", "2151,2550", "215150")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "1.0205", "1,4", "1,4")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "1.125", "11.23", "11.23")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "41,4", "3,415", "41,4")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "115.255", "115.25", "115.255")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, float64(-4.51094653769451), float64(-5.4389252401123995), float64(-4.51094653769451))
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "41533", "1415.23", "41533")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "1.020000", "1.00000001", "1.020000")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "414", "41,4", "414")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, float64(-7.654), float64(-9.761009327429885), float64(-7.654))
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "15500", "1515", "15500")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "000", "000", nil)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, float64(3.14), float64(-6.122895581745484), float64(3.14))
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "3300", "3300", nil)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "1.0205", "11.1", "11.1")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "1.02125", "3,415", "3,415")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "01.03", "0", "01.03")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "1.5", "3,44115", "3,44115")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "1.2034155", "1.2034155", nil)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "1225", "1225", nil)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "11", "115", "115")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "1.2333330025", "-91.12", "1.2333330025")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "3113", "-2", "3113")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "-6.00075", "77", "77")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "1.1333000323", "1.1333000323", nil)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, float64(-9.876), float64(-13.001526912961886), float64(-9.876))
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "15500", "67.", "15500")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "12215", "11225", "12215")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "-2.", "-2.000", nil)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "3,4341515", "3,4341515", nil)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "13.323", "1.23", "13.323")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "5", "16.7", "16.7")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, float64(-8.74973784205587), float64(-5.75363867961704), float64(-5.75363867961704))
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "-9444.12", "1.2205", "1.2205")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "15,41000", "15,41000", nil)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "1,45", -50, "1,45")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "1.2125", "1.2", "1.2125")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, float64(3.712550934925414), float64(-6.06088794991491), float64(3.712550934925414))
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, float64(-7.947227268681752), float64(2.767386384178415), float64(2.767386384178415))
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, float64(-98.33564388101799), float64(-9.084182019357039), float64(-9.084182019357039))
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "701.037", "77", "701.037")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "1.23335", "9.1", "9.1")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, 75, 1, 75)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "1.20", "13.323", "13.323")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "0", "1.03", "1.03")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "1.123", "-6.7", "1.123")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "1.22205", "15,4115", "15,4115")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "-15,41159", 0, 0)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "-15,41593113", "155", "155")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "13.323", "-9.123", "13.323")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, float64(-69.90474800626136), float64(-5.75363867961704), float64(-5.75363867961704))
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "1.20", "11", "11")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "-6.7", "155", "155")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "12.2155", "1.2155", "12.2155")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "1.02205", "1225", "1225")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "3,4415", "71.33003", "71.33003")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "44115", "4415", "44115")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "441,45", "441,45", nil)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "13415,5451", "13415,5451", nil)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "1,", 2, 2)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, 1, "1.", nil)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 611, float64(-1.0), "-2,3", float64(-1.0))
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "5,1", -6, "5,1")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "1.1", "1.0", "1.1")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "1.", 1, nil)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "0.0", 0, nil)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, float64(-11.11171337843259), float64(-9.876), float64(-9.876))
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "-23", "-9.123", "-9.123")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "-2.0", "-2", nil)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, float64(-7.654), "-9.123", float64(-7.654))
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, 0, -3, 0)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, float64(-11.11171337843259), "-9.123", "-9.123")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, float64(3.14), float64(3.14), nil)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "-3.023", "-9.123", "-3.023")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "-26.73", "-9.123", "-9.123")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, float64(3.14), float64(3.5098365670180556), float64(3.5098365670180556))
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, -3, 0, 0)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "0", -3, "0")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "1.2", "1.25", "1.25")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, float64(3.5098365670180556), float64(3.14), float64(3.5098365670180556))
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "1,250", "-3.023", "1,250")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, 1, "1.2", "1.2")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "1,45", "1.23", "1,45")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "-26.73", "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "-6.7", "-2", "-2")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "-2", "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, ".2", "1.2", "1.2")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, float64(-11.11171337843259), float64(-11.11171337843259), nil)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, float64(4.452161057484629), float64(-9.876), float64(4.452161057484629))
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, float64(4.452161057484629), float64(4.452161057484629), nil)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "3.0", "3.0", nil)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, float64(-11.931240615627274), "-9.123", "-9.123")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "-9.123", "-2.03", "-2.03")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "1,250", "1.00000001", "1,250")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "1,250", "11.000000010", "11.000000010")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, float64(-9.876), float64(-9.707613442054273), float64(-9.707613442054273))
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "-23", "11.000000010", "11.000000010")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "1,250", "11.00000001", "11.00000001")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, float64(-5.403249230556667), ".2", ".2")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "-2.0", "-9.123", "-2.0")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
	check(t, 650, "-3.023", float64(-7.654), "-3.023")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 651, "-2", "-9.123", "-2")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "6.7", "6.7", nil)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, float64(-9.514520957128042), float64(-9.876), float64(-9.514520957128042))
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, float64(-9.514520957128042), float64(-9.514520957128042), nil)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "23", 0, "23")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, float64(1.9155795783061915), float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, 11, -2, 11)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, float64(-9.876), float64(-8.997546011069746), float64(-8.997546011069746))
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, float64(-9.876), float64(-9.514520957128042), float64(-9.514520957128042))
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, float64(-5.403249230556667), float64(-7.654), float64(-5.403249230556667))
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "-9.123", "-2.0", "-2.0")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "0", 11, 11)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, float64(-9.514520957128042), float64(-8.997546011069746), float64(-8.997546011069746))
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "1.00000001", "-6.7", "1.00000001")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "-21.00000001", "-2", "-2")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, float64(-6.410274451315487), "0", "0")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, float64(-9.876), float64(-12.944537034527363), float64(-9.876))
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, float64(2.1344375030805596), float64(2.1344375030805596), nil)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "1,250", "-2.03", "1,250")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, float64(2.506774567617957), float64(1.6388390454446027), float64(2.506774567617957))
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "-3.023", "-3.023", nil)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "23", "1.000000001", "23")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, float64(2.506774567617957), float64(1.0206072532818764), float64(2.506774567617957))
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "1.000000000", "1.000000001", "1.000000001")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, float64(-4.636255829707621), float64(-8.997546011069746), float64(-4.636255829707621))
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, float64(-6.410274451315487), "3", "3")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "1.23", "-9.2", "1.23")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, float64(-7.654), "11.000000010", "11.000000010")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "-2.73", "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, float64(-11.651945761505571), float64(-9.876), float64(-9.876))
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, float64(-4.636255829707621), float64(-4.636255829707621), nil)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, -4, "0", "0")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "116.700000001", "1.000000001", "116.700000001")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "1.000000001", "-9.2", "1.000000001")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "116.700000001", "116.700000001", nil)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "1.000000000", "6.7", "6.7")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "-8,9", "6.77", "6.77")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, -2, 11, 11)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, float64(-6.104752540884294), float64(-9.876), float64(-6.104752540884294))
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "-8,9", float64(-7.934743523840704), float64(-7.934743523840704))
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, float64(-9.514520957128042), float64(-6.104752540884294), float64(-6.104752540884294))
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, float64(-9.05245650953129), float64(-8.997546011069746), float64(-8.997546011069746))
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, float64(-11.11171337843259), float64(-11.931240615627274), float64(-11.11171337843259))
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, float64(2.091017020991142), float64(2.091017020991142), nil)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, float64(-5.403249230556667), float64(-5.403249230556667), nil)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "116.700000001", "-9.2", "116.700000001")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, float64(-9.686625445264218), "-9.123", "-9.123")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, float64(3.1711504871820364), float64(3.14), float64(3.1711504871820364))
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "116.7000000001", "116.700000001", "116.700000001")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
	check(t, 700, 0, "-22", 0)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 701, float64(-11.651945761505571), float64(-11.651945761505571), nil)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "1,250", "11.0000000100", "11.0000000100")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, float64(-4.636255829707621), float64(3.1711504871820364), float64(3.1711504871820364))
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "-22", "-22", nil)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "11.0000000100", "11.0000000100", nil)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "-9", "-9.123", "-9")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, float64(3.14), float64(2.091017020991142), float64(3.14))
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "-2.73", "-2.03", "-2.03")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "-2.03", "-2.03", nil)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, float64(-5.980190696257784), "3", "3")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "-33.023", "-3.023", "-3.023")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "6.7", "-2.0", "6.7")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, float64(3.865653910216933), float64(4.073918637875315), float64(4.073918637875315))
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "31.2", "33", "33")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "-2.023", "-2.03", "-2.023")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, float64(-5.980190696257784), float64(-9.514520957128042), float64(-5.980190696257784))
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, float64(-8.374241519953129), float64(-8.374241519953129), nil)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "23", "-9.123", "23")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, -3, float64(1.8062716857029506), float64(1.8062716857029506))
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, float64(3.1711504871820364), float64(3.1711504871820364), nil)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "-2", "-22", "-2")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, float64(-6.104752540884294), float64(1.6388390454446027), float64(1.6388390454446027))
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, float64(-5.980190696257784), float64(2.079441987825791), float64(2.079441987825791))
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, float64(3.5119518593157366), float64(2.506774567617957), float64(3.5119518593157366))
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, float64(-6.410274451315487), "-2.00", "-2.00")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "116.7000000001", "-6.7", "116.7000000001")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, float64(-6.410274451315487), "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "-8,9", "6.7", "6.7")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, 1, float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, float64(1.8180729788847423), float64(1.7876030675945356), float64(1.8180729788847423))
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, float64(-8.906662049468062), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, float64(-5.980190696257784), float64(-9.804910491929277), float64(-5.980190696257784))
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, float64(-11.651945761505571), float64(-12.944537034527363), float64(-11.651945761505571))
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "-89", "-8,9", "-8,9")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, float64(1.1541131551442234), float64(2.1344375030805596), float64(2.1344375030805596))
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, float64(-9.707613442054273), float64(-9.707613442054273), nil)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, float64(-8.906662049468062), float64(-11.11171337843259), float64(-8.906662049468062))
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "23", "33", "33")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, float64(4.063414424831626), float64(4.073918637875315), float64(4.073918637875315))
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "31.23", "1.23", "31.23")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, float64(-11.617559750797245), float64(-9.707613442054273), float64(-9.707613442054273))
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, float64(-11.651945761505571), float64(-9.05245650953129), float64(-9.05245650953129))
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, float64(1.8062716857029506), float64(-9.514520957128042), float64(1.8062716857029506))
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "-9.123", "-26.73", "-9.123")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "-2.73", "116.700000001", "116.700000001")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, float64(4.063414424831626), float64(-9.755810211622222), float64(4.063414424831626))
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, float64(-9.208288330318375), "-9.123", "-9.123")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, 0, 49, 49)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "1,5250", "11.00000001", "11.00000001")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, float64(-11.651945761505571), float64(1.1541131551442234), float64(1.1541131551442234))
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 751, float64(-7.7849907211524485), float64(-8.997546011069746), float64(-7.7849907211524485))
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "1.00000001", "11.00000001", "11.00000001")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, float64(-9.804910491929277), float64(2.8877032195044543), float64(2.8877032195044543))
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "-29.123", "-21.00000001", "-21.00000001")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, float64(1.8180729788847423), float64(-9.514520957128042), float64(1.8180729788847423))
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "1.000000001", "-29.123", "1.000000001")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, float64(3.898938614903911), float64(3.1711504871820364), float64(3.898938614903911))
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, float64(-8.543777712835121), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "-2.00", "3.0", "3.0")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "-26.73", "11.0000000100", "11.0000000100")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "1.2", "-2.00", "1.2")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, float64(-4.636255829707621), float64(-11.651945761505571), float64(-4.636255829707621))
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "1,45", "-21.00000001", "1,45")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, float64(-11.651945761505571), float64(-18.187100371299287), float64(-11.651945761505571))
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "3.0", "116.700000001", "116.700000001")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "116.7000000001", "-9.123", "116.7000000001")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "1.000000001", "11.0000000100", "11.0000000100")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "-2.03", "11.000000010", "11.000000010")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, 2, 2, nil)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, float64(1.9155795783061915), float64(-11.651945761505571), float64(1.9155795783061915))
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, float64(4.452161057484629), float64(2.506774567617957), float64(4.452161057484629))
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, float64(1.8180729788847423), float64(1.8180729788847423), nil)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "3.", "116.700000001", "116.700000001")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "-9.2", "-9.123", "-9.123")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, float64(3.5119518593157366), float64(4.452161057484629), float64(4.452161057484629))
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "-9.2", "-9.2", nil)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "116.700000001", "1.0001", "116.700000001")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, ".2", ".2", nil)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, float64(2.6874712351441374), float64(-9.514520957128042), float64(2.6874712351441374))
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, ".2", "-9.123", ".2")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, 0, 2, 2)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, float64(-4.636255829707621), float64(3.865653910216933), float64(3.865653910216933))
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, ".2", "-2.023", ".2")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "-9.1213", "-9.1213", nil)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "31.2", "-9.2", "31.2")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, float64(-11.651945761505571), float64(4.073918637875315), float64(4.073918637875315))
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "3.", "33.", "33.")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "23", float64(-11.11171337843259), "23")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, float64(-11.651945761505571), float64(-8.997546011069746), float64(-8.997546011069746))
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "-2.023", 11, 11)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, float64(-9.686625445264218), float64(-9.686625445264218), nil)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, float64(1.7459388376772054), float64(1.322437089578019), float64(1.7459388376772054))
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, float64(-7.934743523840704), float64(2.226295551080672), float64(2.226295551080672))
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "-6.72", "1.00000001", "1.00000001")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, float64(2.2929741837650237), float64(1.322437089578019), float64(2.2929741837650237))
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, float64(4.063414424831626), float64(3.14), float64(4.063414424831626))
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, float64(4.031158731806144), float64(-9.514520957128042), float64(4.031158731806144))
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, -3, 12, 12)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, 0, 11, 11)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 800, "3.0", "1.2", "3.0")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 801, "1123700000001", "116.700000001", "1123700000001")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, -2, float64(1.8062716857029506), float64(1.8062716857029506))
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, float64(-9.707613442054273), float64(-9.686625445264218), float64(-9.686625445264218))
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, float64(-4.636255829707621), float64(-15.114554817875211), float64(-4.636255829707621))
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "-21.00000001", "-21.00000001", nil)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, float64(1.6388390454446027), float64(1.6388390454446027), nil)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "-99.2", "-99.2", nil)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, float64(1.8180729788847423), float64(-6.410274451315487), float64(1.8180729788847423))
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, float64(-11.651945761505571), float64(0.2002599393512665), float64(0.2002599393512665))
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "8,9", "-8,9", "8,9")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, float64(-9.804910491929277), float64(-9.686625445264218), float64(-9.686625445264218))
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, float64(-7.187050569843611), float64(2.1344375030805596), float64(2.1344375030805596))
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "31.23", "1.000000001", "31.23")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, -3, -4, -3)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, float64(4.031158731806144), float64(-9.804910491929277), float64(4.031158731806144))
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, float64(3.898938614903911), float64(-5.403249230556667), float64(3.898938614903911))
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, float64(2.6874712351441374), float64(2.6874712351441374), nil)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, 12, 2, 12)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "-9.2", "11.0000000100", "11.0000000100")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "1.000000001", "1.0000001", "1.0000001")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "-9.2", "00100", "00100")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, float64(1.6412621306995587), float64(1.6388390454446027), float64(1.6412621306995587))
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, float64(-18.187100371299287), float64(-6.410274451315487), float64(-6.410274451315487))
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "-3.023", "-2", "-2")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, float64(1.6388390454446027), float64(-11.931240615627274), float64(1.6388390454446027))
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "1123700000001", "3.0", "1123700000001")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "1.0010000001", "1.000000001", "1.0010000001")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "111.0000", "11.0000000100", "111.0000")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "-22", "-26.73", "-22")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, float64(3.8141252898018707), float64(3.7057202433370326), float64(3.8141252898018707))
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "-9.123", "-9.1323", "-9.123")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, float64(3.865653910216933), float64(2.6874712351441374), float64(3.865653910216933))
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, float64(-5.980190696257784), float64(-6.631137567433889), float64(-5.980190696257784))
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "-2.0", float64(-7.654), "-2.0")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, float64(3.5119518593157366), float64(-9.707613442054273), float64(3.5119518593157366))
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "-20.03", "11.000000010", "11.000000010")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, float64(-4.076712034563361), float64(-9.05245650953129), float64(-4.076712034563361))
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, float64(1.6388390454446027), float64(2.8877032195044543), float64(2.8877032195044543))
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, float64(-6.410274451315487), "00", "00")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, 11, 1, 11)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "31.2", "-9.123", "31.2")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, float64(3.5605751592559205), float64(-9.876), float64(3.5605751592559205))
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "00100", "1.23", "00100")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, float64(4.063414424831626), float64(-9.208288330318375), float64(4.063414424831626))
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, float64(-5.403249230556667), float64(-6.410274451315487), float64(-5.403249230556667))
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "1.25", "-9.123", "1.25")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, float64(-7.934743523840704), float64(-7.934743523840704), nil)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, float64(-9.344465870872105), float64(-8.468456444880985), float64(-8.468456444880985))
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "1.0010000001", "11.000000010", "11.000000010")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 850, -3, "0", "0")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 851, "-9.123", "1.000000000", "1.000000000")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "116.700000001", "-9.92", "116.700000001")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "1.001", "-6.7", "1.001")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "33.", "116.700000001", "116.700000001")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "-9.", "-9.2", "-9.")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, -4, -4, nil)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "-9.11223", "-9.11223", nil)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, float64(1.5604055856320835), float64(1.1541131551442234), float64(1.5604055856320835))
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, float64(4.073918637875315), float64(4.452161057484629), float64(4.452161057484629))
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, float64(3.7057202433370326), float64(3.7057202433370326), nil)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "-6.72", "-9.123", "-6.72")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, float64(-3.105257478570193), float64(-4.636255829707621), float64(-3.105257478570193))
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "-9", "-93.123", "-9")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, float64(-8.468456444880985), float64(5.408759332706278), float64(5.408759332706278))
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "11.0000000010", "11.0000000010", nil)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "-20.03", "116.7000000001", "116.7000000001")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, float64(-13.993306012707142), float64(3.5119518593157366), float64(3.5119518593157366))
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, float64(-11.651945761505571), float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, float64(-5.403249230556667), float64(-9.755810211622222), float64(-5.403249230556667))
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, float64(-20.35575943991219), float64(-8.468456444880985), float64(-8.468456444880985))
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, float64(2.1344375030805596), float64(4.452161057484629), float64(4.452161057484629))
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, float64(-5.129467798985429), float64(-7.654), float64(-5.129467798985429))
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "1.00000001", "-9.123", "1.00000001")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, float64(-11.328754454519512), ".2", ".2")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, float64(-8.906662049468062), float64(-11.210098728611017), float64(-8.906662049468062))
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, 12, 1, 12)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "-2201", "-212.00000001", "-212.00000001")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, float64(3.898938614903911), float64(3.898938614903911), nil)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, float64(-9.876), float64(-6.104752540884294), float64(-6.104752540884294))
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, float64(-9.755810211622222), float64(3.865653910216933), float64(3.865653910216933))
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, float64(-6.104752540884294), float64(1.4502280067005207), float64(1.4502280067005207))
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, ".2", "1232", "1232")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, float64(3.14), float64(1.9155795783061915), float64(3.14))
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, float64(3.5605751592559205), float64(-13.304004571051902), float64(3.5605751592559205))
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, float64(-18.187100371299287), float64(-8.468456444880985), float64(-8.468456444880985))
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "1.000000000", "-9.1233", "1.000000000")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "1,5250", "1,5250", nil)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, -5, -4, -4)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, float64(-8.056337912443711), float64(-8.997546011069746), float64(-8.056337912443711))
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "11.000000010", "11.000000010", nil)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, float64(1.9155795783061915), float64(1.9155795783061915), nil)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "33", "116.7000000001", "116.7000000001")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, float64(-11.651945761505571), float64(0.6862384998319798), float64(0.6862384998319798))
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, float64(3.14), float64(1.3891044281947666), float64(3.14))
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "-26.73", ".2", ".2")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, 10, 11, 11)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, float64(-12.623799923993685), float64(-11.651945761505571), float64(-11.651945761505571))
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, 0, 48, 48)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, float64(-11.651945761505571), float64(-11.328754454519512), float64(-11.328754454519512))
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
	check(t, 900, float64(1.5604055856320835), float64(1.5604055856320835), nil)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 901, float64(-9.686625445264218), float64(-9.707613442054273), float64(-9.686625445264218))
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, float64(-11.05875160279082), float64(-11.651945761505571), float64(-11.05875160279082))
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, float64(2.1873356443842775), float64(1.9155795783061915), float64(2.1873356443842775))
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, float64(-6.484980695659161), float64(-6.642959048484541), float64(-6.484980695659161))
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "1,20", "-3.023", "1,20")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, float64(3.5119518593157366), float64(1.4502280067005207), float64(3.5119518593157366))
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, float64(-9.064301674215525), float64(-8.997546011069746), float64(-8.997546011069746))
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, float64(-13.962701352806974), "-9.123", "-9.123")
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, float64(-9.804910491929277), float64(4.073918637875315), float64(4.073918637875315))
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, float64(2.581352134350697), float64(3.14), float64(3.14))
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, float64(0.8812652369326962), float64(1.1019679079350322), float64(1.1019679079350322))
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, float64(-5.436029261483907), float64(-9.876), float64(-5.436029261483907))
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "-30.023", "-9.123", "-9.123")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, 11, -3, 11)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, float64(-7.934743523840704), float64(1.1541131551442234), float64(1.1541131551442234))
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, float64(-22.122410199397468), float64(-8.468456444880985), float64(-8.468456444880985))
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "-9", "3.0", "3.0")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, float64(1.910960686555556), float64(3.865653910216933), float64(3.865653910216933))
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, float64(1.5604055856320835), float64(-4.636255829707621), float64(1.5604055856320835))
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, float64(-5.436029261483907), float64(-5.436029261483907), nil)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, float64(-13.056145599512103), float64(3.5119518593157366), float64(3.5119518593157366))
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, float64(2.1344375030805596), float64(-13.962701352806974), float64(2.1344375030805596))
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, float64(-6.887985839769855), float64(-8.906662049468062), float64(-6.887985839769855))
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "11.000000001", "1,5250", "11.000000001")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, -3, 49, 49)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "1,20", "1,20", nil)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, float64(1.6388390454446027), float64(2.0493903471747634), float64(2.0493903471747634))
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, ".2", "-9.92", ".2")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, float64(1.7459388376772054), float64(1.7459388376772054), nil)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "1,250", "-9.1213", "1,250")
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, float64(-11.617559750797245), float64(-9.514520957128042), float64(-9.514520957128042))
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, float64(1.5604055856320835), float64(3.865653910216933), float64(3.865653910216933))
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, float64(2.226295551080672), float64(1.4502280067005207), float64(2.226295551080672))
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "-9.1213", "-91.1213", "-9.1213")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, float64(2.091017020991142), float64(2.971135439138305), float64(2.971135439138305))
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, float64(-15.114554817875211), float64(-13.962701352806974), float64(-13.962701352806974))
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "116.700000001", "1.0010000001", "116.700000001")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "-8,99", "-8,9", "-8,9")
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "00100", "00100", nil)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "-2.0300", "1232", "1232")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "1.3323", "31.23", "31.23")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "-29.123", "116.700000001", "116.700000001")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "-2.0300", "-8,9", "-2.0300")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, float64(2.226295551080672), float64(1.9861619902493355), float64(2.226295551080672))
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, float64(3.898938614903911), float64(4.044626695207136), float64(4.044626695207136))
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, float64(-8.056337912443711), float64(-4.636255829707621), float64(-4.636255829707621))
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "11237000000011,5250", float64(1.322437089578019), "11237000000011,5250")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, float64(-6.887985839769855), float64(-8.976482342288637), float64(-6.887985839769855))
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, float64(2.581352134350697), float64(-12.38768626074286), float64(2.581352134350697))
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
	check(t, 950, float64(-13.962701352806974), float64(-5.980190696257784), float64(-5.980190696257784))
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 951, float64(3.14), float64(2.7956678864919873), float64(3.14))
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, 3, -4, 3)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, float64(3.14), float64(4.488747947339361), float64(4.488747947339361))
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, float64(1.3891044281947666), float64(-6.104752540884294), float64(1.3891044281947666))
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, -63, 10, 10)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, float64(4.063414424831626), float64(-11.617559750797245), float64(4.063414424831626))
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "116.7000000001", "1,250", "116.7000000001")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, float64(2.1964045622059976), float64(1.8830987968399917), float64(2.1964045622059976))
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, -3, float64(2.971135439138305), float64(2.971135439138305))
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "31.23", "-2.023", "31.23")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, float64(1.8062716857029506), float64(-8.374241519953129), float64(1.8062716857029506))
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, float64(1.1541131551442234), float64(1.1541131551442234), nil)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, float64(1.4502280067005207), float64(-15.114554817875211), float64(1.4502280067005207))
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, float64(-5.403249230556667), float64(-13.962701352806974), float64(-5.403249230556667))
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "150", "51,250", "150")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "1.0010000001", "6.7", "6.7")
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, float64(2.226295551080672), float64(2.226295551080672), nil)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, float64(4.419932179709408), float64(1.322437089578019), float64(4.419932179709408))
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, 0, 10, 10)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, float64(-9.876), float64(5.408759332706278), float64(5.408759332706278))
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, float64(1.784943491672312), float64(2.0493903471747634), float64(2.0493903471747634))
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, float64(-11.94746282248088), float64(-11.651945761505571), float64(-11.651945761505571))
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, float64(1.322437089578019), float64(1.322437089578019), nil)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, float64(2.226295551080672), float64(-7.934743523840704), float64(2.226295551080672))
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, float64(-9.804910491929277), float64(2.757142833975825), float64(2.757142833975825))
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, float64(1.6412621306995587), float64(1.6412621306995587), nil)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, float64(2.2669562582463536), float64(1.8062716857029506), float64(2.2669562582463536))
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, float64(1.2806826733888153), float64(2.6845541156529644), float64(2.6845541156529644))
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, float64(-5.980190696257784), float64(2.6874712351441374), float64(2.6874712351441374))
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "-9.2", "51,250", "51,250")
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, float64(-9.707613442054273), float64(3.5605751592559205), float64(3.5605751592559205))
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, float64(-9.514520957128042), float64(2.1964045622059976), float64(2.1964045622059976))
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, float64(-14.862049118108715), float64(-12.000815116055994), float64(-12.000815116055994))
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "1123700000001", "1123700000001", nil)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "3", "33.0", "33.0")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, float64(1.5700165584201082), float64(1.1541131551442234), float64(1.5700165584201082))
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, float64(1.1019679079350322), float64(1.1019679079350322), nil)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, float64(-12.944537034527363), float64(-12.944537034527363), nil)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "-2.0", "3.0", "3.0")
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, float64(-9.514520957128042), float64(-9.208288330318375), float64(-9.208288330318375))
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "1,250", "1,2550", "1,2550")
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, float64(-22.122410199397468), float64(-9.876), float64(-9.876))
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, 2, 49, 49)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, float64(-9.208288330318375), float64(-8.997546011069746), float64(-8.997546011069746))
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "-21.00000001", "33.", "33.")
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, float64(-9.514520957128042), float64(-7.654), float64(-7.654))
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, float64(-11.617559750797245), float64(-11.617559750797245), nil)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, float64(-5.980190696257784), float64(-15.114554817875211), float64(-5.980190696257784))
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, float64(1.6412621306995587), float64(-7.654), float64(1.6412621306995587))
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
	check(t, 1000, float64(-6.104752540884294), float64(1.9455316441084491), float64(1.9455316441084491))
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1001, float64(1.9155795783061915), float64(3.1711504871820364), float64(3.1711504871820364))
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, float64(2.1140423577676475), float64(1.6388390454446027), float64(2.1140423577676475))
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "11.00000001", "11.00000001", nil)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, float64(1.8062716857029506), float64(-8.997546011069746), float64(1.8062716857029506))
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, float64(-7.654), float64(-9.804910491929277), float64(-7.654))
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
