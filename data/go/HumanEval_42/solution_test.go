package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func equalValue[T int | float64](got, want T) bool {
	if got == want {
		return true
	}
	switch w := any(want).(type) {
	case float64:
		g := any(got).(float64)
		if math.IsInf(w, 0) || math.IsInf(g, 0) {
			return false
		}
		return math.Abs(g-w) <= 1e-06+1e-7*math.Abs(w)
	default:
		return false
	}
}

func check[T int | float64](t *testing.T, c int, l []T, want []T) {
	t.Helper()
	got := IncrList(l)
	if len(got) != len(want) {
		t.Fatalf("case %d: got %v, want %v", c, got, want)
	}
	for i := range want {
		if !equalValue(got[i], want[i]) {
			t.Fatalf("case %d: got %v, want %v", c, got, want)
		}
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{}, []int{})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{3, 2, 1}, []int{4, 3, 2})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{5, 2, 5, 2, 3, 3, 9, 0, 123}, []int{6, 3, 6, 3, 4, 4, 10, 1, 124})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{100, 200, 300, 400, 500}, []int{101, 201, 301, 401, 501})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{-1, -2, -3, -4, -5}, []int{0, -1, -2, -3, -4})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{0, 0, 0, 0}, []int{1, 1, 1, 1})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []float64{2.5, 3.7, 8.9, 1.2, 0.5}, []float64{3.5, 4.7, 9.9, 2.2, 1.5})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{1, 2, 3, 4, 5, 6}, []int{2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{10, 100, 1000, 10000}, []int{11, 101, 1001, 10001})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []float64{0.1, 0.2, 0.3}, []float64{1.1, 1.2, 1.3})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{-10, 0, 10}, []int{-9, 1, 11})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{2, 2, 2, 2}, []int{3, 3, 3, 3})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{1, 1, 1, 1, 1, 1, 1, 1}, []int{2, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{4, -2, -3, -4}, []int{5, -1, -2, -3})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{1, 1, 1, 1, 1, 1, 1}, []int{2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{-1, -5, -3, -5}, []int{0, -4, -2, -4})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{-1, -5, -3, -5, -3}, []int{0, -4, -2, -4, -2})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []float64{0.1, 0.2}, []float64{1.1, 1.2})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{1, 1, 1, 1, 1, 1, 1, 1, 1}, []int{2, 2, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{2, 200, 2, 2}, []int{3, 201, 3, 3})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []float64{0.1, 0.3}, []float64{1.1, 1.3})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{100, 300, 400, 500}, []int{101, 301, 401, 501})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{-1, -3, -4, -5, -1}, []int{0, -2, -3, -4, 0})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{10, 100, 1000, 10}, []int{11, 101, 1001, 11})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{-10, 0, 10, 0}, []int{-9, 1, 11, 1})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{0, 0, 0, 0, 0}, []int{1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{2, 2, 500, 3}, []int{3, 3, 501, 4})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{0, 0, 0, 6, 0, 0, 0}, []int{1, 1, 1, 7, 1, 1, 1})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{-1, -3, -5, -5}, []int{0, -2, -4, -4})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{2, 200, 3, 2}, []int{3, 201, 4, 3})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{0, 0, 0, 6, 0, 0}, []int{1, 1, 1, 7, 1, 1})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{-10, 0, 10, 0, 0}, []int{-9, 1, 11, 1, 1})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{1, 1, 1, 1, 10, 1, 1}, []int{2, 2, 2, 2, 11, 2, 2})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{2, -1, 500, 3}, []int{3, 0, 501, 4})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{-1, -5, -3, -5, -3, -3}, []int{0, -4, -2, -4, -2, -2})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{-5, 10, 100, 1000, 10000}, []int{-4, 11, 101, 1001, 10001})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{2, 2, 2, 2, 2}, []int{3, 3, 3, 3, 3})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []float64{0.14907947235135702, 0.1}, []float64{1.149079472351357, 1.1})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{-10, 0, 10, 10}, []int{-9, 1, 11, 11})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{2, 200, 2, 2, 2}, []int{3, 201, 3, 3, 3})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{2, 200, 300}, []int{3, 201, 301})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{2, -1, 500}, []int{3, 0, 501})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{-1, -2, -3, -4, -5, -4}, []int{0, -1, -2, -3, -4, -3})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{2, 200, 2, 2, 10000, 2}, []int{3, 201, 3, 3, 10001, 3})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{-10, 200, 10}, []int{-9, 201, 11})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []float64{0.1, 0.5, 0.3}, []float64{1.1, 1.5, 1.3})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []float64{3.7, 0.1, 1.2}, []float64{4.7, 1.1, 2.2})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []float64{-0.6821906440453559, 0.3, -0.6821906440453559}, []float64{0.3178093559546441, 1.3, 0.3178093559546441})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []float64{2.5}, []float64{3.5})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{6, 200, 10}, []int{7, 201, 11})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{1, 10000, 1, 1, 1, 1, 1, 1, 100, 1, 1}, []int{2, 10001, 2, 2, 2, 2, 2, 2, 101, 2, 2})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{2, 2, 500, 3, 2}, []int{3, 3, 501, 4, 3})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{200, 10, 200}, []int{201, 11, 201})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{-1, -2, 100, -4, -5}, []int{0, -1, 101, -3, -4})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{2, 2, 2, 200}, []int{3, 3, 3, 201})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{1, 2, 3, 4, 5, 6, 5}, []int{2, 3, 4, 5, 6, 7, 6})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{3, 2, 500, 3}, []int{4, 3, 501, 4})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{0, 0, 0, 100, 0}, []int{1, 1, 1, 101, 1})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []float64{3.5652526206208957, 3.7, 8.9, 1.2, 0.5}, []float64{4.565252620620896, 4.7, 9.9, 2.2, 1.5})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []float64{-0.6821906440453559, -0.7691785226568567, -0.6821906440453559, -0.6821906440453559}, []float64{0.3178093559546441, 0.2308214773431433, 0.3178093559546441, 0.3178093559546441})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{0, 400, 0, -1, 0, 0, 0}, []int{1, 401, 1, 0, 1, 1, 1})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []float64{-0.7691785226568567, 0.1, 1.2, -0.7691785226568567}, []float64{0.2308214773431433, 1.1, 2.2, 0.2308214773431433})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{1, 0, 0, 0}, []int{2, 1, 1, 1})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []float64{-0.6821906440453559, 0.3, -0.6821906440453559, -0.6821906440453559}, []float64{0.3178093559546441, 1.3, 0.3178093559546441, 0.3178093559546441})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{-10, 200, 10, -10}, []int{-9, 201, 11, -9})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{1, 1, 0, 0}, []int{2, 2, 1, 1})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{200, 1, 1, 1, 1, 1}, []int{201, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []float64{0.1, 1.2, 1.2, 0.1}, []float64{1.1, 2.2, 2.2, 1.1})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{-1, -2, -4, -4, -5, -4, -4}, []int{0, -1, -3, -3, -4, -3, -3})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{2, 2, 1, 2, 2, 2}, []int{3, 3, 2, 3, 3, 3})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{1, 2, 3, 4, 6}, []int{2, 3, 4, 5, 7})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{0, 0, 400, 0, -1, 0, -2}, []int{1, 1, 401, 1, 0, 1, -1})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []float64{3.5652526206208957, 3.7, 8.9, 0.5, 8.9}, []float64{4.565252620620896, 4.7, 9.9, 1.5, 9.9})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{4, -2, -3, 1000, 1000}, []int{5, -1, -2, 1001, 1001})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []float64{0.1, 0.3, 0.1}, []float64{1.1, 1.3, 1.1})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []float64{-0.6821906440453559, 0.3, -0.6752788781109065, -0.6821906440453559}, []float64{0.3178093559546441, 1.3, 0.3247211218890935, 0.3178093559546441})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{-1, -2, -3, -4, -5, -4, -4}, []int{0, -1, -2, -3, -4, -3, -3})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []float64{-0.7691785226568567, 0.1, 1.2, -0.7691785226568567, -0.7691785226568567, -0.7691785226568567}, []float64{0.2308214773431433, 1.1, 2.2, 0.2308214773431433, 0.2308214773431433, 0.2308214773431433})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []float64{0.5, 88.08080880531568, -21.596861567647125, 0.14907947235135702, -59.15962684129501, -0.6821906440453559, -0.6752788781109065, -4.166307314246723, 0.14907947235135702}, []float64{1.5, 89.08080880531568, -20.596861567647125, 1.149079472351357, -58.15962684129501, 0.3178093559546441, 0.3247211218890935, -3.1663073142467226, 1.149079472351357})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{1, 1, 1, 1, 10, 1, 1, 10}, []int{2, 2, 2, 2, 11, 2, 2, 11})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []float64{3.5652526206208957, 3.7, 8.9, 8.9}, []float64{4.565252620620896, 4.7, 9.9, 9.9})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{-1, -5, -5}, []int{0, -4, -4})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{0, 400, 0, 0, 0, 0}, []int{1, 401, 1, 1, 1, 1})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{200, 9, 2}, []int{201, 10, 3})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{-1, -2, 3, -3, -4, -5, -4, -4}, []int{0, -1, 4, -2, -3, -4, -3, -3})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{-1, -5, -3, -4, -3, -3}, []int{0, -4, -2, -3, -2, -2})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{-1, 0, -4, -4, -5, -4, -4}, []int{0, 1, -3, -3, -4, -3, -3})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []float64{3.5747542777313726, 3.7, 8.9, 0.5, 8.9}, []float64{4.5747542777313726, 4.7, 9.9, 1.5, 9.9})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []float64{0.5355425697452281}, []float64{1.535542569745228})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{1, 1, 1, 1, 1, 1}, []int{2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{-10, 1, 10, 1}, []int{-9, 2, 11, 2})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{-1, -3, -4, -5, -1, -5}, []int{0, -2, -3, -4, 0, -4})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{2, 501, 0, -1, 500}, []int{3, 502, 1, 0, 501})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{1, 10000, 1, 1, 1, 1, 1, 1, 100, 1, 1, 100}, []int{2, 10001, 2, 2, 2, 2, 2, 2, 101, 2, 2, 101})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{10, 1000, 100, 1000, 10000}, []int{11, 1001, 101, 1001, 10001})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []float64{-0.6821906440453559, -0.7691785226568567, -0.6821906440453559, 2.5}, []float64{0.3178093559546441, 0.2308214773431433, 0.3178093559546441, 3.5})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{-3, -4, -5, -1, -5}, []int{-2, -3, -4, 0, -4})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{1, 0, 0, -1}, []int{2, 1, 1, 0})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{2, 2, 1, 500, 2, 2, 2, 1}, []int{3, 3, 2, 501, 3, 3, 3, 2})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{1, 1, 1, 1, 1, -1}, []int{2, 2, 2, 2, 2, 0})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []float64{8.9, -0.6821906440453559, -0.7691785226568567, -0.6821906440453559, 2.5}, []float64{9.9, 0.3178093559546441, 0.2308214773431433, 0.3178093559546441, 3.5})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{-1, -2, -4, -4, -5, -4, -4, -5}, []int{0, -1, -3, -3, -4, -3, -3, -4})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{3, -1, 6, 0, 10, -5, 9, 0, -2, -7}, []int{4, 0, 7, 1, 11, -4, 10, 1, -1, -6})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []float64{1.5, 3.8, -2.1, 6.4, 7.9}, []float64{2.5, 4.8, -1.1, 7.4, 8.9})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{0, 1, 0, 1, 0}, []int{1, 2, 1, 2, 1})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{-8, 5, 9, -2, 6, 5, 0, -1, -8, 3}, []int{-7, 6, 10, -1, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{7}, []int{8})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 20}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []float64{-3.4, -2.0, -0.5, 1.0, 3.2, 5.9, 8.6}, []float64{-2.4, -1.0, 0.5, 2.0, 4.2, 6.9, 9.6})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10}, []int{2, -1, 4, -3, 6, -5, 8, -7, 10, -9})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{-5, -4, -3, -2, -1}, []int{-4, -3, -2, -1, 0})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{1, -2, 3, -4, 5, 7, 40000, 9, -10}, []int{2, -1, 4, -3, 6, 8, 40001, 10, -9})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{0, 0, 0, 1, 0}, []int{1, 1, 1, 2, 1})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 0, 20}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 1, 21})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{2, 1, 4, 6, 8, 10, 12, 14, 16, 18, 0, 20}, []int{3, 2, 5, 7, 9, 11, 13, 15, 17, 19, 1, 21})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{1, 4, 6, 8, 10, 12, 14, 16, 18, 20}, []int{2, 5, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{7, 7}, []int{8, 8})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{1, 4, 6, 8, 10, 14, 16, 18, 20}, []int{2, 5, 7, 9, 11, 15, 17, 19, 21})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{-5, -4, -3, -2, 0, -2, -1}, []int{-4, -3, -2, -1, 1, -1, 0})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{1, 4, 6, 8, 10, 16, 18, 20}, []int{2, 5, 7, 9, 11, 17, 19, 21})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{1, 4, 6, 8, 10, 20, 16, 18, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{7, 6}, []int{8, 7})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{1, 4, 6, 8, 10, 16, 18}, []int{2, 5, 7, 9, 11, 17, 19})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 20, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 21, 21})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{0, 0, 1, 0}, []int{1, 1, 2, 1})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{5, 9, -2, 6, 5, 0, -1, -8, 3}, []int{6, 10, -1, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{10000, 20000, 30000, 40000, 50000, -3, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, 30001, 40001, 50001, -2, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{1, 6, 8, 10, 12, 14, 16, 18, 20}, []int{2, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{90000, 4, 6, 8, 10, 12, 14, 18, 20}, []int{90001, 5, 7, 9, 11, 13, 15, 19, 21})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{0, 1, 0, 1, 0, 1}, []int{1, 2, 1, 2, 1, 2})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{-5, 20000, -3, -2, -2, -1}, []int{-4, 20001, -2, -1, -1, 0})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{2, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16}, []int{3, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{90000, 2, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16}, []int{90001, 3, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []float64{-3.4, -2.0, -0.5, 0.0, 3.2, 5.9, 8.6, 5.9}, []float64{-2.4, -1.0, 0.5, 1.0, 4.2, 6.9, 9.6, 6.9})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{1, 4, 6, 8, 10, 20, 16, 14, 20}, []int{2, 5, 7, 9, 11, 21, 17, 15, 21})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []float64{1.5, 3.8, -2.1, 6.4, 7.9, 6.4}, []float64{2.5, 4.8, -1.1, 7.4, 8.9, 7.4})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{0, 1, 0, 0, 1}, []int{1, 2, 1, 1, 2})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []float64{-0.5, 3.0555994730975744, 0.0, 3.2, 5.9, 8.6, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 4.2, 6.9, 9.6, 6.9})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{0, 1, 1, 0, 1}, []int{1, 2, 2, 1, 2})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{5, 9, 6, 5, 0, -1, -8, 3}, []int{6, 10, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{10000, 20000, 30000, 40000, 20000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, 30001, 40001, 20001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{1, 4, 6, 8, 10, 16, 9, 18, 9}, []int{2, 5, 7, 9, 11, 17, 10, 19, 10})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{1, 4, 6, 8, 10, 20, 16, 14, 4, 20}, []int{2, 5, 7, 9, 11, 21, 17, 15, 5, 21})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{0, 1, 1, 0}, []int{1, 2, 2, 1})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{1, 4, 6, 8, 10, 20, 16, 14, 20, 4}, []int{2, 5, 7, 9, 11, 21, 17, 15, 21, 5})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{0, 1, 0, 0, 1, 0, 1}, []int{1, 2, 1, 1, 2, 1, 2})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 19, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 20, 21})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{1, 4, 6, 8, 10, 14, 16, 20, 20}, []int{2, 5, 7, 9, 11, 15, 17, 21, 21})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{1, 4, 6, 8, 10, 20, 16, 14, 4, 20, 7}, []int{2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 8})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{0, 1, 0, 0, 1, 0}, []int{1, 2, 1, 1, 2, 1})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{3, -1, 0, 10, -5, 9, 0, -2, -7}, []int{4, 0, 1, 11, -4, 10, 1, -1, -6})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{3, -1, 0, 10, -5, 9, 0, -2, -7, -5}, []int{4, 0, 1, 11, -4, 10, 1, -1, -6, -4})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{1, 4, 6, 10, 20, 16, 18, 20, 20}, []int{2, 5, 7, 11, 21, 17, 19, 21, 21})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{0, 1, 0, 1}, []int{1, 2, 1, 2})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{1, 4, 6, 8, 10, 14, 9, 16, 20, 20}, []int{2, 5, 7, 9, 11, 15, 10, 17, 21, 21})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{-5, -4, 12, -3, -2, 0, -2, 90000, -1}, []int{-4, -3, 13, -2, -1, 1, -1, 90001, 0})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{5, 10, 6, 5, 0, -1, -8, 3}, []int{6, 11, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{1, -2, 3, -4, 7, 40000, 9, -10}, []int{2, -1, 4, -3, 8, 40001, 10, -9})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 0, 20, 16}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 1, 21, 17})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{1, 4, 6, 8, 17, 14, 9, 16, 20}, []int{2, 5, 7, 9, 18, 15, 10, 17, 21})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{90000, 2, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20}, []int{90001, 3, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{1, 4, 6, 8, 10, 20, 16, 15, 20, 4}, []int{2, 5, 7, 9, 11, 21, 17, 16, 21, 5})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{1, 5, 6, 8, 10, 12, 14, 16, 18, 20}, []int{2, 6, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{-4, 1, -2, 3, -4, 5, 7, 40000, 9, 6, 1}, []int{-3, 2, -1, 4, -3, 6, 8, 40001, 10, 7, 2})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{-5, 9, 20000, -2, -1}, []int{-4, 10, 20001, -1, 0})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{1, -2, 3, -4, 40000, 9, -10}, []int{2, -1, 4, -3, 40001, 10, -9})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{1, 4, 20, 6, 8, 10, 20, 16, 15, 20, 4}, []int{2, 5, 21, 7, 9, 11, 21, 17, 16, 21, 5})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{1, 4, 6, 8, 10, 20, 16, 15, 20, 4, 15}, []int{2, 5, 7, 9, 11, 21, 17, 16, 21, 5, 16})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{10000, 20000, 30000, 60000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, 30001, 60001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{1, 4, 6, 8, 10, 20, 16, 14, 4, 20, 20}, []int{2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 21})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{10000, 20000, 30000, 40000, 50000, -3, 60000, 70000, 80000, 90000, 20, -3}, []int{10001, 20001, 30001, 40001, 50001, -2, 60001, 70001, 80001, 90001, 21, -2})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{1, 4, 6, 8, 10, 20, 16, 14, 20, 20}, []int{2, 5, 7, 9, 11, 21, 17, 15, 21, 21})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{4, 6, 8, 10, 20, 16, 15, 20, 4}, []int{5, 7, 9, 11, 21, 17, 16, 21, 5})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{1, 4, 6, 8, 10, 20, 16, 14, 4, 20, 20, 20, 10}, []int{2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 21, 21, 11})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{-1, 0, 10, -5, 9, -2, -7}, []int{0, 1, 11, -4, 10, -1, -6})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 70000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 70001})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{0, 0, 1}, []int{1, 1, 2})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{1, 4, 6, 8, 10, 20, 16, 14, 4, 20, 7, 6}, []int{2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 8, 7})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{1, 4, 6, 8, 14, 16, 20, 20}, []int{2, 5, 7, 9, 15, 17, 21, 21})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{1, 4, 6, 8, 10, 20, 20, 16, 15, 20, 4}, []int{2, 5, 7, 9, 11, 21, 21, 17, 16, 21, 5})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{-8, 5, 9, -2, 1, 6, 5, 0, -1, -8, 3, 1}, []int{-7, 6, 10, -1, 2, 7, 6, 1, 0, -7, 4, 2})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{1, 6, 8, 10, 20, 16, 14, 20}, []int{2, 7, 9, 11, 21, 17, 15, 21})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{16, 4, 6, 8, 10, 12, 14, 16, 18, 20}, []int{17, 5, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{1, 4, 6, 15, 8, 10, 20, 16, 14, 20}, []int{2, 5, 7, 16, 9, 11, 21, 17, 15, 21})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{3, -1, 0, 10, 11, -5, 9, 0, -2, -7}, []int{4, 0, 1, 11, 12, -4, 10, 1, -1, -6})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{90000, 2, 17, 4, 6, 6, 8, 10, 12, 17, 16, 18, 20, 16, 20}, []int{90001, 3, 18, 5, 7, 7, 9, 11, 13, 18, 17, 19, 21, 17, 21})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{1, 4, 6, 10, 16, 18, 5, 20, 1}, []int{2, 5, 7, 11, 17, 19, 6, 21, 2})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{1, 4, 6, 8, 10, 12, 16, 18, 20}, []int{2, 5, 7, 9, 11, 13, 17, 19, 21})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 90000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 90001})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{1, 4, 6, 8, 10, 10, 16, 18, 18, 20}, []int{2, 5, 7, 9, 11, 11, 17, 19, 19, 21})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{2, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20}, []int{3, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{1, -2, 3, -4, 5, 40000, 9, -10}, []int{2, -1, 4, -3, 6, 40001, 10, -9})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []float64{-0.5, 3.0555994730975744, 0.0, 3.8745762456886825, 5.9, 8.6, 5.9, 5.9, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 4.874576245688683, 6.9, 9.6, 6.9, 6.9, 6.9})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{1, -2, 3, 1, -4, 5, 40000, 9, -10}, []int{2, -1, 4, 2, -3, 6, 40001, 10, -9})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []float64{1.5, 3.8, -2.1, 6.4, 7.9, -2.1}, []float64{2.5, 4.8, -1.1, 7.4, 8.9, -1.1})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{2, 4, 6, 8, 12, 12, 14, 16, 18, 20}, []int{3, 5, 7, 9, 13, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{1, -2, 3, 1, -4, 5, 40000, 9, 1, -10}, []int{2, -1, 4, 2, -3, 6, 40001, 10, 2, -9})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{3, -1, 0, 10, 11, -5, 9, 0, -2, -2, -7}, []int{4, 0, 1, 11, 12, -4, 10, 1, -1, -1, -6})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{-5, 9, 20000, -1, 9}, []int{-4, 10, 20001, 0, 10})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []int{1, -2, 3, 1, -4, -1, 5, 40000, 9, 1, -10}, []int{2, -1, 4, 2, -3, 0, 6, 40001, 10, 2, -9})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{1, -2, 3, 1, -4, 5, 40000, 9, -10, 1}, []int{2, -1, 4, 2, -3, 6, 40001, 10, -9, 2})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{-1, 0, 10, -5, -2, -7}, []int{0, 1, 11, -4, -1, -6})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{5, 9, -2, 6, 5, 0, -1, -8, 3, 5}, []int{6, 10, -1, 7, 6, 1, 0, -7, 4, 6})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{-5, 18, 9, 20000, 14, -1, 9, -5}, []int{-4, 19, 10, 20001, 15, 0, 10, -4})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{3, -2, 0, 10, 11, -5, 9, -2, -7}, []int{4, -1, 1, 11, 12, -4, 10, -1, -6})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{10000, 20000, 30000, 40000, 50000, -3, 60000, 70000, 80000, 90000, 20, -3, 20}, []int{10001, 20001, 30001, 40001, 50001, -2, 60001, 70001, 80001, 90001, 21, -2, 21})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{1, 6, 10, 16, 18, 5, 20, 1}, []int{2, 7, 11, 17, 19, 6, 21, 2})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{0, 0}, []int{1, 1})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 90000, 60000}, []int{20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 90001, 60001})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{0, 1, 0, 0, 1, 0, 1, 1}, []int{1, 2, 1, 1, 2, 1, 2, 2})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{-5, 20000, -3, -2, -2, -2}, []int{-4, 20001, -2, -1, -1, -1})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{5, 10, 5, 0, -1, -8, 3, 10}, []int{6, 11, 6, 1, 0, -7, 4, 11})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{1, 4, 6, 8, 20, 12, 14, 4, 20, 7, 20}, []int{2, 5, 7, 9, 21, 13, 15, 5, 21, 8, 21})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{1, 4, 6, 8, 10, 20, 16, 14, 20, 4, 4, 14}, []int{2, 5, 7, 9, 11, 21, 17, 15, 21, 5, 5, 15})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{0, 1, 0, 0, 1, 0, 1, 1, 1}, []int{1, 2, 1, 1, 2, 1, 2, 2, 2})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{60000, 4, 6, 8, 10, 16, 9, 18, 9}, []int{60001, 5, 7, 9, 11, 17, 10, 19, 10})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{10, 1, 4, 6, 8, 17, 14, 9, 16, 20}, []int{11, 2, 5, 7, 9, 18, 15, 10, 17, 21})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{1, 4, 6, 8, 10, 16, 20, 10}, []int{2, 5, 7, 9, 11, 17, 21, 11})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{0, 1, 1, 1}, []int{1, 2, 2, 2})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{1, 4, 6, 8, 4, 20, 16, 14, 4, 20, 20, 20, 3, 10, 1}, []int{2, 5, 7, 9, 5, 21, 17, 15, 5, 21, 21, 21, 4, 11, 2})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{1, -2, 3, 1, -4, -1, 5, 40000, 9, 1, -10, -1}, []int{2, -1, 4, 2, -3, 0, 6, 40001, 10, 2, -9, 0})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{5, 10, 6, 5, 0, -1, -8, 3, -1}, []int{6, 11, 7, 6, 1, 0, -7, 4, 0})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{2, -7, 4, 6, 8, 80000, 12, 14, 16, 18, 0, 20, 2}, []int{3, -6, 5, 7, 9, 80001, 13, 15, 17, 19, 1, 21, 3})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []float64{-3.4, -0.5, 0.0, 3.2, -0.5, 5.9, 8.6, 5.9, 5.9}, []float64{-2.4, 0.5, 1.0, 4.2, 0.5, 6.9, 9.6, 6.9, 6.9})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{-5, -4, -3, -2, -1, -3}, []int{-4, -3, -2, -1, 0, -2})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{90000, 2, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20, 17}, []int{90001, 3, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21, 18})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{1, 6, 8, 10, 20, 16, 4, 10000, 20, 7}, []int{2, 7, 9, 11, 21, 17, 5, 10001, 21, 8})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{5, 11, 6, 5, 0, -1, -8, 3}, []int{6, 12, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{-5, -4, -3, 8, -2, -1, -3, -3}, []int{-4, -3, -2, 9, -1, 0, -2, -2})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 70000, 90000, 100000, 90000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 70001, 90001, 100001, 90001})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{1, 4, 6, 8, 10, 20, 16, 16, 20, 4, 6}, []int{2, 5, 7, 9, 11, 21, 17, 17, 21, 5, 7})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{1, 4, 6, 100000, 8, 10, 20, 16, 14}, []int{2, 5, 7, 100001, 9, 11, 21, 17, 15})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{0, 0, 0, 1, 0, 0}, []int{1, 1, 1, 2, 1, 1})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{-5, 8, 9, 20000, -1, 9}, []int{-4, 9, 10, 20001, 0, 10})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{1, 4, 6, 10, 16, 18, 20}, []int{2, 5, 7, 11, 17, 19, 21})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{1, 0, 1, 0, 0, 1, 0}, []int{2, 1, 2, 1, 1, 2, 1})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{1, 4, 6, 8, 20, 50000, 14, 4, 7, 20}, []int{2, 5, 7, 9, 21, 50001, 15, 5, 8, 21})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{1, 10000, 4, 6, 8, 9999, 20, 50000, 14, 4, 7, 20}, []int{2, 10001, 5, 7, 9, 10000, 21, 50001, 15, 5, 8, 21})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{1, -2, 3, 1, -4, -1, 5, 40000, 9, 1, -10, 1}, []int{2, -1, 4, 2, -3, 0, 6, 40001, 10, 2, -9, 2})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{1, -2, 80000, 3, -4, 7, 40000, 9, -10, 7}, []int{2, -1, 80001, 4, -3, 8, 40001, 10, -9, 8})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{0, 1, 0, 1, 0, 1, 1}, []int{1, 2, 1, 2, 1, 2, 2})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{-2, 3, 1, -4, -1, 5, 40000, 9, 1, -10}, []int{-1, 4, 2, -3, 0, 6, 40001, 10, 2, -9})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{-5, 20000, -3, -10, -2, -2, -1}, []int{-4, 20001, -2, -9, -1, -1, 0})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{1, 4, 6, 8, 10, 20, 16, 15, 4, 15}, []int{2, 5, 7, 9, 11, 21, 17, 16, 5, 16})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{1, 4, 6, 15, 8, 10, 20, 6, 20}, []int{2, 5, 7, 16, 9, 11, 21, 7, 21})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{1, 6, 8, 10, 20, 16, 14, 20, 8}, []int{2, 7, 9, 11, 21, 17, 15, 21, 9})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{90000, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20, 17}, []int{90001, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21, 18})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{-5, -4, 12, -3, -2, 0, -2, 90000, -1, -3}, []int{-4, -3, 13, -2, -1, 1, -1, 90001, 0, -2})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{1, 5, 6, 8, 10, 12, 14, 16, 18, 20, 14}, []int{2, 6, 7, 9, 11, 13, 15, 17, 19, 21, 15})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []int{1, -2, 3, -4, 5, 7, 40000, 9, -10, 1}, []int{2, -1, 4, -3, 6, 8, 40001, 10, -9, 2})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{1, 4, 6, 8, 4, 20, 16, 14, 4, 20, 20, 20, 10, 1}, []int{2, 5, 7, 9, 5, 21, 17, 15, 5, 21, 21, 21, 11, 2})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{5, 6, 8, 10, 12, 14, 16, 18, 20}, []int{6, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 90000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 90001})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{1, 5, 6, 8, -1, 20, 16, 14, 4, 20, 7, 6}, []int{2, 6, 7, 9, 0, 21, 17, 15, 5, 21, 8, 7})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{1, 4, 6, 70000, 10, 20, 16, 14, 20, 20, 5}, []int{2, 5, 7, 70001, 11, 21, 17, 15, 21, 21, 6})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{10000, 20000, 30000, 40000, 50000, -3, -2, 70000, 80000, 90000, 20, -3}, []int{10001, 20001, 30001, 40001, 50001, -2, -1, 70001, 80001, 90001, 21, -2})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{10000, 20000, 30000, 60000, 40000, 50000, 60000, 70000, 90000, 100000}, []int{10001, 20001, 30001, 60001, 40001, 50001, 60001, 70001, 90001, 100001})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{0, 1, 0, 0, 0}, []int{1, 2, 1, 1, 1})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{1, 4, 6, 8, 12, 16, 18, 20, 16}, []int{2, 5, 7, 9, 13, 17, 19, 21, 17})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{5, 70000, 5, 0, -1, -8, 3, 10}, []int{6, 70001, 6, 1, 0, -7, 4, 11})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{-5, 20000, -3, -3}, []int{-4, 20001, -2, -2})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{1, 4, 6, 8, -4, 20, 16, 15, 20, 4, 15}, []int{2, 5, 7, 9, -3, 21, 17, 16, 21, 5, 16})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{1, 4, 6, 8, 10, 12, 16, 18, 19}, []int{2, 5, 7, 9, 11, 13, 17, 19, 20})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{7, -5, 8, 9, 20000, -1, 9}, []int{8, -4, 9, 10, 20001, 0, 10})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{1, 4, 6, 8, 20, 12, 16, 18}, []int{2, 5, 7, 9, 21, 13, 17, 19})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{1, 4, 12, 8, 17, 14, 9, 16, -10}, []int{2, 5, 13, 9, 18, 15, 10, 17, -9})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{1, -2, 3, 1, -3, -1, 5, 40000, 9, 1, 9999, -10}, []int{2, -1, 4, 2, -2, 0, 6, 40001, 10, 2, 10000, -9})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{-3, 1, 4, 6, 8, 10, 14, 9, 16, 20, 20}, []int{-2, 2, 5, 7, 9, 11, 15, 10, 17, 21, 21})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{90000, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20, 17, 20}, []int{90001, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21, 18, 21})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{4, 6, 8, 10, 20, 16, 15, 20, 4, 15}, []int{5, 7, 9, 11, 21, 17, 16, 21, 5, 16})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{10, 1, 4, 6, 8, 17, 14, 9, 20}, []int{11, 2, 5, 7, 9, 18, 15, 10, 21})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{1, 4, 6, 8, 10, 12, 16, 18, 20, 1}, []int{2, 5, 7, 9, 11, 13, 17, 19, 21, 2})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{1, 6, 8, 10, 20, 4, 10000, 18, 7, 1}, []int{2, 7, 9, 11, 21, 5, 10001, 19, 8, 2})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{-2, 3, 1, -1, 5, 40000, 9, 1, -10}, []int{-1, 4, 2, 0, 6, 40001, 10, 2, -9})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{1, 4, 6, 20, 10, 20, 16, 14, 20, 4, 4, 14}, []int{2, 5, 7, 21, 11, 21, 17, 15, 21, 5, 5, 15})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{7, -5, 8, 9, 20000, -1, 9, 20000}, []int{8, -4, 9, 10, 20001, 0, 10, 20001})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{0, 1, 0, 1, 1}, []int{1, 2, 1, 2, 2})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{9, 1, -2, 3, 1, -4, -1, 5, 40000, 9, 1, -10, 1}, []int{10, 2, -1, 4, 2, -3, 0, 6, 40001, 10, 2, -9, 2})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{5, 9, 6, 5, 0, 30000, 3, -8, 3}, []int{6, 10, 7, 6, 1, 30001, 4, -7, 4})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{10, 1, -7, 4, 6, 8, 17, 14, 9, 20}, []int{11, 2, -6, 5, 7, 9, 18, 15, 10, 21})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{1, 4, 6, 8, 10, 20, 50000, 14, 4, 20, 20}, []int{2, 5, 7, 9, 11, 21, 50001, 15, 5, 21, 21})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{1, 4, 6, 8, 10, 3, 16, 14, 4, 20, 20}, []int{2, 5, 7, 9, 11, 4, 17, 15, 5, 21, 21})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []float64{1.5, 3.8, 8.6, 6.4}, []float64{2.5, 4.8, 9.6, 7.4})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{1, 4, 6, 8, 10, 20, 50000, 14, 21, 4, 20, 20}, []int{2, 5, 7, 9, 11, 21, 50001, 15, 22, 5, 21, 21})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 70000, 100000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 70001, 100001})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{-5, -4, -3, 8, -2, -1, -3}, []int{-4, -3, -2, 9, -1, 0, -2})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 90000, 70000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 90001, 70001})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{-1, 0, 10, -5, 9, -2, 9}, []int{0, 1, 11, -4, 10, -1, 10})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{90000, 2, 17, 4, -7, 6, 8, 10, 12, 17, 13, 14, 16, 18, 20, 16, 20, 2}, []int{90001, 3, 18, 5, -6, 7, 9, 11, 13, 18, 14, 15, 17, 19, 21, 17, 21, 3})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{1, 4, 20, 6, 8, 16, 14, 9, 21, 16, 20}, []int{2, 5, 21, 7, 9, 17, 15, 10, 22, 17, 21})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{-2, -5, -4, -3, -2, -1, -3}, []int{-1, -4, -3, -2, -1, 0, -2})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{0, 0, 1, 0, 0}, []int{1, 1, 2, 1, 1})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{1, 4, 6, 8, 4, 6, 20, 16, 14, 4, 20, 20, 20, 3, 10, 1}, []int{2, 5, 7, 9, 5, 7, 21, 17, 15, 5, 21, 21, 21, 4, 11, 2})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{-3, 4, 6, 8, 10, 20, 16, 14, 4, 20, 20, 20}, []int{-2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 21, 21})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{90000, 2, 17, 4, 6, 6, 8, 10, 12, 16, 14, 16, 18, 20, 16, 20, 17, 90000}, []int{90001, 3, 18, 5, 7, 7, 9, 11, 13, 17, 15, 17, 19, 21, 17, 21, 18, 90001})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []float64{1.5, 8.6, 3.8, -2.1, 6.4, 1.5, 7.9, -2.1}, []float64{2.5, 9.6, 4.8, -1.1, 7.4, 2.5, 8.9, -1.1})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []float64{0.5090263789060623, -2.1, 6.4, 7.9}, []float64{1.5090263789060623, -1.1, 7.4, 8.9})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []float64{-0.5, 3.0555994730975744, 0.0, 3.8745762456886825, 5.9, 8.6, 5.9, 7.9, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 4.874576245688683, 6.9, 9.6, 6.9, 8.9, 6.9})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{1, 4, 6, 8, 14, 16, 20, 20, 14}, []int{2, 5, 7, 9, 15, 17, 21, 21, 15})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []int{1, 4, 6, 8, 10, 10, 20, 16, 14, 20}, []int{2, 5, 7, 9, 11, 11, 21, 17, 15, 21})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{1, 5, 6, 8, 10, 12, 14, 16, 18, 20, 14, 5}, []int{2, 6, 7, 9, 11, 13, 15, 17, 19, 21, 15, 6})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{1, 4, 6, 8, 10, 12, 16, 18, 20, 6, 10}, []int{2, 5, 7, 9, 11, 13, 17, 19, 21, 7, 11})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{6, 8, 10, 11, 14, 16, 18, 20, 12}, []int{7, 9, 11, 12, 15, 17, 19, 21, 13})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{7, 6, 6}, []int{8, 7, 7})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{1, 4, 6, -1, 16, 18, 5, 20, 12}, []int{2, 5, 7, 0, 17, 19, 6, 21, 13})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{90000, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 16, 20, 17, 20}, []int{90001, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 17, 21, 18, 21})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{-5, -3, 20000, -3, -2, -2}, []int{-4, -2, 20001, -2, -1, -1})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{1, -2, 80000, 3, -4, 7, 40000, 9, -10, 7, 7}, []int{2, -1, 80001, 4, -3, 8, 40001, 10, -9, 8, 8})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{-3, 1, 4, 6, 8, 2, 10, 14, 9, 16, 20, 20}, []int{-2, 2, 5, 7, 9, 3, 11, 15, 10, 17, 21, 21})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{100000, 20000, -3, -2, -2, -2, -2, -2}, []int{100001, 20001, -2, -1, -1, -1, -1, -1})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{5, 10, 5, 12, 0, -1, -8, 20000, 10}, []int{6, 11, 6, 13, 1, 0, -7, 20001, 11})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{1, 6, 8, 20, 17, 18}, []int{2, 7, 9, 21, 18, 19})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{1, 4, 13, 6, 8, 10, 20, 50000, 14, 4, 20, 20}, []int{2, 5, 14, 7, 9, 11, 21, 50001, 15, 5, 21, 21})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{3, -2, 0, 10, 11, -5, 11, 9, -2, -7}, []int{4, -1, 1, 11, 12, -4, 12, 10, -1, -6})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{1, 5, 6, 8, 5, -1, 20, 16, 14, 4, 20, 7, 6}, []int{2, 6, 7, 9, 6, 0, 21, 17, 15, 5, 21, 8, 7})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{1, -2, 3, 1, -4, 5, 40000, 9, -10, 8, 1}, []int{2, -1, 4, 2, -3, 6, 40001, 10, -9, 9, 2})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{-5, -4, 12, -3, -2, 0, -2, 90000, -1, -3, 0}, []int{-4, -3, 13, -2, -1, 1, -1, 90001, 0, -2, 1})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []float64{-3.4, -2.0, -0.5, 0.0, 5.9, 8.6, 3.8}, []float64{-2.4, -1.0, 0.5, 1.0, 6.9, 9.6, 4.8})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{1, 21, 4, 6, 8, 10, 16, 20, 10}, []int{2, 22, 5, 7, 9, 11, 17, 21, 11})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []float64{-3.4, -2.0, -0.5, 0.0, 5.9, 8.6, 3.8, 5.9}, []float64{-2.4, -1.0, 0.5, 1.0, 6.9, 9.6, 4.8, 6.9})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{1, 4, 6, 8, 18, 10, 19, 16, 14, 20, 20}, []int{2, 5, 7, 9, 19, 11, 20, 17, 15, 21, 21})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{19999, 30000, 40000, 50000, 60000, 70001, 80000, 70000, 90000, 100000, 90000, 60000}, []int{20000, 30001, 40001, 50001, 60001, 70002, 80001, 70001, 90001, 100001, 90001, 60001})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{9999, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{10000, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{0, 1, 0, 0, 0, 1, 0, 1, 1, 1}, []int{1, 2, 1, 1, 1, 2, 1, 2, 2, 2})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{4, 6, 8, 10, 20, 16, 15, 10, 20, 4}, []int{5, 7, 9, 11, 21, 17, 16, 11, 21, 5})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{2, 5, 6, 10, 12, 14, 16, 18, 0, 20, 16}, []int{3, 6, 7, 11, 13, 15, 17, 19, 1, 21, 17})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 19, 20, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 20, 21, 21})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{10000, 20000, -10, 40000, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, -9, 40001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{10000, -3, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 90000, 100000}, []int{10001, -2, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 90001, 100001})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{4, 6, 8, 10, 12, 14, 16, 18, 0, 20}, []int{5, 7, 9, 11, 13, 15, 17, 19, 1, 21})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{20000, 30000, 40000, 50000, 60000, 70000, 80000, 100000, 90000, 60000}, []int{20001, 30001, 40001, 50001, 60001, 70001, 80001, 100001, 90001, 60001})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{7, 8, 7}, []int{8, 9, 8})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{7, 5, 6, 8, 10, 12, 14, -8, 18, 20}, []int{8, 6, 7, 9, 11, 13, 15, -7, 19, 21})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{1, -2, 3, -4, 5, 7, 40000, 9, -10, 1, 3, 3, -2}, []int{2, -1, 4, -3, 6, 8, 40001, 10, -9, 2, 4, 4, -1})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{0, 1, 1}, []int{1, 2, 2})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []float64{-0.5, 3.0555994730975744, 0.0, 5.9, 8.6, 5.9, 7.041313375938212, 5.9, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 6.9, 9.6, 6.9, 8.041313375938213, 6.9, 6.9})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{-8, 5, 9, -2, 1, 6, 5, 0, -1, -7, 3, 0}, []int{-7, 6, 10, -1, 2, 7, 6, 1, 0, -6, 4, 1})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{90000, 2, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 19, 16, 20, 17}, []int{90001, 3, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 20, 17, 21, 18})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{1, 4, 6, 8, -4, 10, 12, 16, 18, 20}, []int{2, 5, 7, 9, -3, 11, 13, 17, 19, 21})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{-5, 8, 9, 20000, -1, 9, 9}, []int{-4, 9, 10, 20001, 0, 10, 10})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 19, 20, 20, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 20, 21, 21, 21})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{1, 4, 6, 8, 10, 20, 50000, 15, 4, 20, 10, 20}, []int{2, 5, 7, 9, 11, 21, 50001, 16, 5, 21, 11, 21})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{1, 4, 6, 8, 10, 16, 20, 10, 10}, []int{2, 5, 7, 9, 11, 17, 21, 11, 11})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{-8, 5, 9, -2, 1, 5, 0, -1, -8, 4, 1}, []int{-7, 6, 10, -1, 2, 6, 1, 0, -7, 5, 2})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{1, 6, 8, 10, 20, -5, 14, 20}, []int{2, 7, 9, 11, 21, -4, 15, 21})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{1, 4, 6, 8, 19, 4, 20, 16, 14, 4, 20, 20, 20, 3, 10, 1, 3}, []int{2, 5, 7, 9, 20, 5, 21, 17, 15, 5, 21, 21, 21, 4, 11, 2, 4})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{-5, -4, -3, 8, -2, 9999, -1, -3, 30000, -3}, []int{-4, -3, -2, 9, -1, 10000, 0, -2, 30001, -2})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{1, 4, 6, 20, 10, 20, 16, 14, 20, 4, 4, -7, 14}, []int{2, 5, 7, 21, 11, 21, 17, 15, 21, 5, 5, -6, 15})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{60000, 10, 4, 6, 8, 10, 16, 9, 18, 9}, []int{60001, 11, 5, 7, 9, 11, 17, 10, 19, 10})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []int{1, 4, 6, 19, 10, 20, 16, 14, 20, 20, 6}, []int{2, 5, 7, 20, 11, 21, 17, 15, 21, 21, 7})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{0, 0, 0, 0, 1, 0, 1}, []int{1, 1, 1, 1, 2, 1, 2})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{20, 1, 4, 6, 8, 10, 16, 14, 20, 4}, []int{21, 2, 5, 7, 9, 11, 17, 15, 21, 5})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{1, 4, 6, 8, 10, 20, 16, 16, 15, 20, 4}, []int{2, 5, 7, 9, 11, 21, 17, 17, 16, 21, 5})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{1, 4, 5, 6, 8, 17, 14, 9, 16, 20}, []int{2, 5, 6, 7, 9, 18, 15, 10, 17, 21})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{7, 6, 6, 7}, []int{8, 7, 7, 8})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{7, 5, 6, 8, 10, 12, -8, 18, 20}, []int{8, 6, 7, 9, 11, 13, -7, 19, 21})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{3, -2, 0, 10, 11, -5, 11, 9, -2, 0, -7}, []int{4, -1, 1, 11, 12, -4, 12, 10, -1, 1, -6})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{1, -2, 3, -4, 40000, 12, 9, -10}, []int{2, -1, 4, -3, 40001, 13, 10, -9})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{2, 4, 6, 6, 8, 9, 12, 17, 9, 14, 16, 18, 20}, []int{3, 5, 7, 7, 9, 10, 13, 18, 10, 15, 17, 19, 21})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{-5, -4, 12, -3, -2, 0, -2, -1, -2}, []int{-4, -3, 13, -2, -1, 1, -1, 0, -1})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 8}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 9})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{4, 6, 8, 10, 20, 16, 15, 10, 20, 4, 4}, []int{5, 7, 9, 11, 21, 17, 16, 11, 21, 5, 5})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{5, 1, 4, 6, 8, 10, 20, 16, 14, 16}, []int{6, 2, 5, 7, 9, 11, 21, 17, 15, 17})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{1, 4, 6, 8, 4, 20, 16, 14, 4, 20, 20, 3, 10, 1}, []int{2, 5, 7, 9, 5, 21, 17, 15, 5, 21, 21, 4, 11, 2})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{2, 1, 4, 6, 8, 10, 12, 14, 16, 18, 0, 19}, []int{3, 2, 5, 7, 9, 11, 13, 15, 17, 19, 1, 20})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{-5, 8, 21, 20000, -1, 9, -5}, []int{-4, 9, 22, 20001, 0, 10, -4})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []float64{1.5, 8.6, 3.8, -2.1, 6.4, 2.443642398169077, 1.5, 7.9, -2.1}, []float64{2.5, 9.6, 4.8, -1.1, 7.4, 3.443642398169077, 2.5, 8.9, -1.1})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{1, 4, 8, -4, 20, 16, 15, 20, 4, 15}, []int{2, 5, 9, -3, 21, 17, 16, 21, 5, 16})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{80000, -2, 3, -4, 40000, 12, 9, -10}, []int{80001, -1, 4, -3, 40001, 13, 10, -9})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{1, 4, 6, 8, 10, 20, 16, 20, 4, 15, 4}, []int{2, 5, 7, 9, 11, 21, 17, 21, 5, 16, 5})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{1, 4, 6, 8, 10, 14, 8, 16, 20, 20}, []int{2, 5, 7, 9, 11, 15, 9, 17, 21, 21})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 20, 9999, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 21, 10000, 21})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{-2, 80000, 3, -4, 7, 40000, 9, -10, 7, 7}, []int{-1, 80001, 4, -3, 8, 40001, 10, -9, 8, 8})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{1, 4, 6, 8, 10, 9, 16, 20, 20}, []int{2, 5, 7, 9, 11, 10, 17, 21, 21})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{1, 4, 6, 8, -4, 20, 16, 15, 20, 16, 4, 15, 20}, []int{2, 5, 7, 9, -3, 21, 17, 16, 21, 17, 5, 16, 21})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{6, 8, 10, 11, 14, 16, 18, 20, 12, 20}, []int{7, 9, 11, 12, 15, 17, 19, 21, 13, 21})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{80000, -2, 3, -4, 40000, 12, 9, -10, -1}, []int{80001, -1, 4, -3, 40001, 13, 10, -9, 0})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{-5, -4, 12, -3, -2, 0, -2, 90000, -1, -3, -3, 0}, []int{-4, -3, 13, -2, -1, 1, -1, 90001, 0, -2, -2, 1})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{0, 6, 8, 17, 20, 17}, []int{1, 7, 9, 18, 21, 18})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{1, 4, 6, 8, 4, 6, 20, 16, 14, 4, 20, 20, 20, 3, 10}, []int{2, 5, 7, 9, 5, 7, 21, 17, 15, 5, 21, 21, 21, 4, 11})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{-2, 3, 1, -5, -1, 5, 40000, 9, 1, -10}, []int{-1, 4, 2, -4, 0, 6, 40001, 10, 2, -9})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{1, 4, 6, 8, 4, 20, 16, 14, 4, 20, 3, 10, 1}, []int{2, 5, 7, 9, 5, 21, 17, 15, 5, 21, 4, 11, 2})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{1, 4, 6, 8, 10, 10, 2, 20, 16, 14, 20}, []int{2, 5, 7, 9, 11, 11, 3, 21, 17, 15, 21})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{-2, 3, 3, 1, -6, -4, -1, 5, 40000, 9, 1, -10, 5}, []int{-1, 4, 4, 2, -5, -3, 0, 6, 40001, 10, 2, -9, 6})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{1, 4, 6, 8, 10, 12, 16, 18, 20, 6, 10, 10}, []int{2, 5, 7, 9, 11, 13, 17, 19, 21, 7, 11, 11})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{1, 4, 6, 8, 10, 20, 16, 7, 15, 4, 15}, []int{2, 5, 7, 9, 11, 21, 17, 8, 16, 5, 16})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{-5, 20000, -3, -2, -2, -2, -2}, []int{-4, 20001, -2, -1, -1, -1, -1})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{1, 4, 5, 6, 8, 17, 40000, 9, 16, 20}, []int{2, 5, 6, 7, 9, 18, 40001, 10, 17, 21})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 0, 16, 20}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 1, 17, 21})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{1, 4, 6, 8, 4, 60000, 20, 16, 14, 4, 20, 20, 20, 3, 10, 1, 3}, []int{2, 5, 7, 9, 5, 60001, 21, 17, 15, 5, 21, 21, 21, 4, 11, 2, 4})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []float64{1.5, 8.6, 3.8, -2.707945416165158, 6.4, 2.443642398169077, 7.9, -2.1}, []float64{2.5, 9.6, 4.8, -1.707945416165158, 7.4, 3.443642398169077, 8.9, -1.1})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{1, 4, 6, 8, 10, 20, 50000, 14, 4, 20000, 20}, []int{2, 5, 7, 9, 11, 21, 50001, 15, 5, 20001, 21})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{-6, -5, 8, 21, 20000, -1, 9, -5}, []int{-5, -4, 9, 22, 20001, 0, 10, -4})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{-8, 5, 9, -2, 1, 6, 5, 0, -7, 3, 0}, []int{-7, 6, 10, -1, 2, 7, 6, 1, -6, 4, 1})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{0, 1, 0, 1, 0, 0, 0}, []int{1, 2, 1, 2, 1, 1, 1})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{3, -1, 6, 0, 10, -5, 9, 0, -7}, []int{4, 0, 7, 1, 11, -4, 10, 1, -6})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{0, 0, 0}, []int{1, 1, 1})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{0, 4, 6, 8, 10, 12, 14, 16, 18, 20}, []int{1, 5, 7, 9, 11, 13, 15, 17, 19, 21})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{1, 4, 6, 15, 8, 10, 20, 6, 20, 20}, []int{2, 5, 7, 16, 9, 11, 21, 7, 21, 21})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []float64{-0.5, 3.0555994730975744, 0.0, 8.6, 5.9, 7.041313375938212, 5.9, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 9.6, 6.9, 8.041313375938213, 6.9, 6.9})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{-40, 80000, 90000, 21, -3, 14, 18, -2, 87}, []int{-39, 80001, 90001, 22, -2, 15, 19, -1, 88})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{-5, -4, -3, -2}, []int{-4, -3, -2, -1})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{0, 1, 1, 1, 1}, []int{1, 2, 2, 2, 2})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []int{4, 6, 8, 10, 20, 16, 15, 20, 4, 15, 15}, []int{5, 7, 9, 11, 21, 17, 16, 21, 5, 16, 16})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []float64{1.5, 8.6, 3.8, -2.707945416165158, 6.6038246269482945, 2.443642398169077, 7.9, -2.1}, []float64{2.5, 9.6, 4.8, -1.707945416165158, 7.6038246269482945, 3.443642398169077, 8.9, -1.1})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{1, -2, -4, 40000, 12, 9, -10}, []int{2, -1, -3, 40001, 13, 10, -9})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{6, 8, 10, 11, 14, 10, 16, 18, 20, 12, 20}, []int{7, 9, 11, 12, 15, 11, 17, 19, 21, 13, 21})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{20000, -3, -3}, []int{20001, -2, -2})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{0, 0, 0, 0, 0}, []int{1, 1, 1, 1, 1})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{1, 4, 6, 8, 10, 20, 16, 14, 4, 20, 8, 6}, []int{2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 9, 7})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{6, 8, 10, -4, 14, 10, 16, 18, 20, 12, 20}, []int{7, 9, 11, -3, 15, 11, 17, 19, 21, 13, 21})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 70000}, []int{20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 70001})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{1, 4, 6, 8, 10, 20, 16, 7, 15, 4, 15, 8}, []int{2, 5, 7, 9, 11, 21, 17, 8, 16, 5, 16, 9})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{80000, -2, 3, -4, 40000, 12, 9, -10, 40000}, []int{80001, -1, 4, -3, 40001, 13, 10, -9, 40001})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{5, 70000, 0, -1, -8, 3, 10}, []int{6, 70001, 1, 0, -7, 4, 11})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{-8, 5, 9, -2, 1, 6, 5, 0, 0, -7, 3, 0}, []int{-7, 6, 10, -1, 2, 7, 6, 1, 1, -6, 4, 1})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{-5, 18, 9, 14, -1, 9, -5}, []int{-4, 19, 10, 15, 0, 10, -4})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{1, 8, 10, 20, -5, 14, 20, 20}, []int{2, 9, 11, 21, -4, 15, 21, 21})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{1, 4, 6, 87, 8, 10, 20, 50000, 15, 4, 20, 10, 19}, []int{2, 5, 7, 88, 9, 11, 21, 50001, 16, 5, 21, 11, 20})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{1, 4, 6, 8, 4, 6, 20, 16, 14, 4, 20, 20, 20, 3, 10, 1, 3}, []int{2, 5, 7, 9, 5, 7, 21, 17, 15, 5, 21, 21, 21, 4, 11, 2, 4})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{1, -2, 3, -4, 5, -6, 7, -8, 9, -10, 1}, []int{2, -1, 4, -3, 6, -5, 8, -7, 10, -9, 2})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{1, 4, 6, 2, 10, 20, 16, 5, 15, 4, 20}, []int{2, 5, 7, 3, 11, 21, 17, 6, 16, 5, 21})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{1, 4, 6, 8, 10, 20, 16, 14, 20, 4, 14}, []int{2, 5, 7, 9, 11, 21, 17, 15, 21, 5, 15})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{1, 4, 6, 8, 4, 60000, 20, 16, 14, 4, 20, 20, 20, 3, 10, 1, 3, 20}, []int{2, 5, 7, 9, 5, 60001, 21, 17, 15, 5, 21, 21, 21, 4, 11, 2, 4, 21})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 9999, 100000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 10000, 100001})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{2, 4, 6, 6, 8, 10, 12, 17, 14, 16, 20}, []int{3, 5, 7, 7, 9, 11, 13, 18, 15, 17, 21})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{10000, 20000, 30000, 7, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, 30001, 8, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{2, -7, 4, 6, 8, 80000, 5, 12, 14, 16, 18, 0, 20, 2}, []int{3, -6, 5, 7, 9, 80001, 6, 13, 15, 17, 19, 1, 21, 3})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{-5, -4, 12, -3, -2, 0, -2, 90000}, []int{-4, -3, 13, -2, -1, 1, -1, 90001})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []float64{1.5, 3.8, -2.1, 6.4, 3.8, 3.8}, []float64{2.5, 4.8, -1.1, 7.4, 4.8, 4.8})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []float64{-0.5, 1.5, 3.8, -2.1, 6.4, 7.9, 6.4}, []float64{0.5, 2.5, 4.8, -1.1, 7.4, 8.9, 7.4})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{2, 1, 4, 6, 8, 12, 14, 16, 18, 0, 19}, []int{3, 2, 5, 7, 9, 13, 15, 17, 19, 1, 20})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{5, 9, -9, 14, 6, 5, 0, -1, -8, 3}, []int{6, 10, -8, 15, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{1, -2, 3, -4, 9, -10}, []int{2, -1, 4, -3, 10, -9})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{-3, 4, 6, 8, 10, 20, 16, 14, 4, 20, 11, 20}, []int{-2, 5, 7, 9, 11, 21, 17, 15, 5, 21, 12, 21})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{6, 8, 10, 20, 16, 15, 10, 20, 4, 4}, []int{7, 9, 11, 21, 17, 16, 11, 21, 5, 5})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{1, 4, 6, 8, 10, 11, 6, 12, 17, 18, 20, 6, 10}, []int{2, 5, 7, 9, 11, 12, 7, 13, 18, 19, 21, 7, 11})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{7, -5, 8, 9, 20001, -1, 9, -1}, []int{8, -4, 9, 10, 20002, 0, 10, 0})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{9, 1, -2, 3, 1, -4, -1, 5, 40000, 9, 1, -10, 1, 9}, []int{10, 2, -1, 4, 2, -3, 0, 6, 40001, 10, 2, -9, 2, 10})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 1}, []int{1, 1, 2, 2, 1, 1, 2, 1, 2, 2, 2})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{10000, 20000, 30000, 7, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 70000}, []int{10001, 20001, 30001, 8, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 70001})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{-29, 67, 13, 11}, []int{-28, 68, 14, 12})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{-5, 18, -6, 9, 14, -1, 9, -5}, []int{-4, 19, -5, 10, 15, 0, 10, -4})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{0, 1, 0, 1, 0, 0, 1, 0, 0}, []int{1, 2, 1, 2, 1, 1, 2, 1, 1})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{1, 4, 6, 8, 10, 19, 20, 16, 18, 20, 19, 20, 20, 20}, []int{2, 5, 7, 9, 11, 20, 21, 17, 19, 21, 20, 21, 21, 21})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{2, 2, 4, 6, 8, 10, 12, 14, 16, 18, 0, 20}, []int{3, 3, 5, 7, 9, 11, 13, 15, 17, 19, 1, 21})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{1, 4, 6, 8, -40, 14, 16, 20, 20, 14}, []int{2, 5, 7, 9, -39, 15, 17, 21, 21, 15})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{6, 6, 7, 7}, []int{7, 7, 8, 8})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{90000, 2, 17, 4, 6, 6, 8, 12, 17, 16, 18, 20, 16, 20}, []int{90001, 3, 18, 5, 7, 7, 9, 13, 18, 17, 19, 21, 17, 21})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []int{17, 1, 4, 6, 8, 10, 16, 18}, []int{18, 2, 5, 7, 9, 11, 17, 19})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{1, -2, 3, 1, -4, 40000, 9, -10, 8, 1}, []int{2, -1, 4, 2, -3, 40001, 10, -9, 9, 2})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{2, 4, 6, 6, 8, 10, 80000, 17, 14, 16, 18, 20, 16, 20}, []int{3, 5, 7, 7, 9, 11, 80001, 18, 15, 17, 19, 21, 17, 21})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{1, 30000, 6, 10, 20, 16, 18, 20, 2}, []int{2, 30001, 7, 11, 21, 17, 19, 21, 3})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{-5, -4, 12, -2, 0, -2, 90000, -1}, []int{-4, -3, 13, -1, 1, -1, 90001, 0})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{-5, -4, 12, -3, -2, 0, -2, -1, -2, -1}, []int{-4, -3, 13, -2, -1, 1, -1, 0, -1, 0})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []float64{-0.5, 3.0555994730975744, 0.0, 5.9, 8.6, 5.9, 7.041313375938212, 5.9, 1.5, 5.9, 8.6}, []float64{0.5, 4.055599473097574, 1.0, 6.9, 9.6, 6.9, 8.041313375938213, 6.9, 2.5, 6.9, 9.6})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []float64{-0.5, 0.0, 4.228643506945893, 8.6, 5.9, 7.041313375938212, 5.9, 5.9}, []float64{0.5, 1.0, 5.228643506945893, 9.6, 6.9, 8.041313375938213, 6.9, 6.9})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{90000, 4, 6, 8, 10, 16, 20, 10}, []int{90001, 5, 7, 9, 11, 17, 21, 11})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{10000, 20000, -9, 60000, 70000, 80000, 90000, 100000}, []int{10001, 20001, -8, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{1, 6, 8, 10, 16, 20, 10}, []int{2, 7, 9, 11, 17, 21, 11})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{20, -5, 18, 9, 20000, -1, 9, -5}, []int{21, -4, 19, 10, 20001, 0, 10, -4})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []float64{1.5, 8.6, 3.8, -2.707945416165158, 2.443642398169077, 7.9, -2.1}, []float64{2.5, 9.6, 4.8, -1.707945416165158, 3.443642398169077, 8.9, -1.1})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{1, 4, 6, 8, 10, 17, 20, 17, 18, 20, 20, 9999, 20}, []int{2, 5, 7, 9, 11, 18, 21, 18, 19, 21, 21, 10000, 21})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{1, 4, 6, 8, -2, 20, 16, 15, 20, 4, 4}, []int{2, 5, 7, 9, -1, 21, 17, 16, 21, 5, 5})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{1, 4, 6, 8, 12, 16, 18, 19, 16}, []int{2, 5, 7, 9, 13, 17, 19, 20, 17})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{1, 5, 6, 8, -1, 20, 16, 14, 4, 67, 20, 7, 6}, []int{2, 6, 7, 9, 0, 21, 17, 15, 5, 68, 21, 8, 7})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{0, 1, 0, 1, 1, 0, 1}, []int{1, 2, 1, 2, 2, 1, 2})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{1, -9, 4, 6, 18, 8, 10, 16, 20, 10, 10}, []int{2, -8, 5, 7, 19, 9, 11, 17, 21, 11, 11})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{5, 11, 6, 5, 0, -1, -8, 3, -8}, []int{6, 12, 7, 6, 1, 0, -7, 4, -7})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{-2, 3, 1, -4, -1, 5, 40000, 9, -10, 5}, []int{-1, 4, 2, -3, 0, 6, 40001, 10, -9, 6})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{9, 1, -29, -2, 3, 1, -4, -1, 5, 0, 40000, 9, 1, -10, 1, 9}, []int{10, 2, -28, -1, 4, 2, -3, 0, 6, 1, 40001, 10, 2, -9, 2, 10})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{-29, 13, 11, -29}, []int{-28, 14, 12, -28})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{1, 19, 4, 6, 8, 10, 20, 16, 14, 4, 20, 20}, []int{2, 20, 5, 7, 9, 11, 21, 17, 15, 5, 21, 21})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{1, 5, 6, 13, 8, -1, 20, 16, 14, 4, 67, 1, 7, 6}, []int{2, 6, 7, 14, 9, 0, 21, 17, 15, 5, 68, 2, 8, 7})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []float64{2.443642398169077, -3.4, -2.0, -0.5, 0.0, 5.9, 8.6, 3.8}, []float64{3.443642398169077, -2.4, -1.0, 0.5, 1.0, 6.9, 9.6, 4.8})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{2, 1, 4, 6, 8, 10, 12, 14, 16, 18, 16, 19}, []int{3, 2, 5, 7, 9, 11, 13, 15, 17, 19, 17, 20})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{1, 4, 6, 8, 10, 20, 16, 100000, 15, 4, 15, 8}, []int{2, 5, 7, 9, 11, 21, 17, 100001, 16, 5, 16, 9})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{-5, -3, 20000, -3, -2, -3}, []int{-4, -2, 20001, -2, -1, -2})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{1, 4, 6, 8, 10, 20, 16, 4, 1, 20, 7, 6}, []int{2, 5, 7, 9, 11, 21, 17, 5, 2, 21, 8, 7})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{90000, 2, 17, 4, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20}, []int{90001, 3, 18, 5, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{5, 10, 5, 0, -1, -8, 3, -1}, []int{6, 11, 6, 1, 0, -7, 4, 0})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{1, -9, 4, 6, 18, 8, 10, 9}, []int{2, -8, 5, 7, 19, 9, 11, 10})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{90000, 2, 17, 4, 6, 8, 10, 12, 17, 14, 40000, 16, 18, 20, 16, 20}, []int{90001, 3, 18, 5, 7, 9, 11, 13, 18, 15, 40001, 17, 19, 21, 17, 21})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{49999, 1, 4, 13, 6, 8, -1, 10, 20, 50000, 14, 4, 20, 20, 4}, []int{50000, 2, 5, 14, 7, 9, 0, 11, 21, 50001, 15, 5, 21, 21, 5})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{20000, 30000, 40000, 50000, 19999, 60000, 70000, 100000, 90000, 60000}, []int{20001, 30001, 40001, 50001, 20000, 60001, 70001, 100001, 90001, 60001})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{-5, -4, -3, 8, -2, -1, -3, -3, -4}, []int{-4, -3, -2, 9, -1, 0, -2, -2, -3})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{-4, 1, -2, 3, -4, 5, -3, 7, 40000, 9, 6, 1}, []int{-3, 2, -1, 4, -3, 6, -2, 8, 40001, 10, 7, 2})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{60000, 4, 6, 8, 10, 7, 9, 18, 9, 8}, []int{60001, 5, 7, 9, 11, 8, 10, 19, 10, 9})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []float64{-0.5, 3.0555994730975744, 0.0, 5.9, 8.6, 5.9, 5.9, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 6.9, 9.6, 6.9, 6.9, 6.9})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{1, 4, 12, 8, 17, 14, 9, 16, -10, 8}, []int{2, 5, 13, 9, 18, 15, 10, 17, -9, 9})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{1, -2, 3, 1, -3, -1, 5, 40000, 9999, -10, 1}, []int{2, -1, 4, 2, -2, 0, 6, 40001, 10000, -9, 2})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{2, 4, 6, 8, 9, 12, 17, 9, 14, 16, 18, 20}, []int{3, 5, 7, 9, 10, 13, 18, 10, 15, 17, 19, 21})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{-8, 5, 8, -2, 6, 5, 0, -1, 70001, -8, 3}, []int{-7, 6, 9, -1, 7, 6, 1, 0, 70002, -7, 4})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{1, 2, 1, 4, 6, 8, 10, 12, 14, 16, 18, 0, 20, 10000}, []int{2, 3, 2, 5, 7, 9, 11, 13, 15, 17, 19, 1, 21, 10001})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{10000, 20000, 30000, 40000, 49999, -3, 60000, -7, 70000, 80000, 90000, 100000}, []int{10001, 20001, 30001, 40001, 50000, -2, 60001, -6, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{-5, 20000, -3, -7, -3, -5}, []int{-4, 20001, -2, -6, -2, -4})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []float64{1.5, 8.6, 3.8, -2.1, 2.443642398169077, 1.5, 7.9, -2.1, 8.6, 7.9}, []float64{2.5, 9.6, 4.8, -1.1, 3.443642398169077, 2.5, 8.9, -1.1, 9.6, 8.9})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{1, 4, 6, 8, 4, 6, 20, 16, 14, 5, 4, 20, 20, 20, 3, 10}, []int{2, 5, 7, 9, 5, 7, 21, 17, 15, 6, 5, 21, 21, 21, 4, 11})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{1, 4, 14, 15, 8, 10, 20, 16, 14, 20}, []int{2, 5, 15, 16, 9, 11, 21, 17, 15, 21})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []int{1, 4, 6, 8, 10, 10, 20, 16, 14, 49999, 20}, []int{2, 5, 7, 9, 11, 11, 21, 17, 15, 50000, 21})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{2, 4, 6, 8, 10, 14, 16, 18, 0, 20, 16}, []int{3, 5, 7, 9, 11, 15, 17, 19, 1, 21, 17})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{-8, 5, 8, 6, 5, 0, -1, 70001, -8, 3}, []int{-7, 6, 9, 7, 6, 1, 0, 70002, -7, 4})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{0, 4, 6, 8, 10, 20, 16, 14, 20, 4}, []int{1, 5, 7, 9, 11, 21, 17, 15, 21, 5})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{0, 1, 0, 0, 0, 1, 0, 1, 1, 0}, []int{1, 2, 1, 1, 1, 2, 1, 2, 2, 1})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{-6, -5, 8, 21, 20000, -1, 9}, []int{-5, -4, 9, 22, 20001, 0, 10})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{4, 6, 8, 10, 12, 14, 16, 20000, 0, 20}, []int{5, 7, 9, 11, 13, 15, 17, 20001, 1, 21})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []float64{-3.4, 0.0, 3.2, -0.5, 5.9, 7.780292177637895, 5.9, 5.9, 3.2}, []float64{-2.4, 1.0, 4.2, 0.5, 6.9, 8.780292177637895, 6.9, 6.9, 4.2})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{4, 6, 8, 10, 20, 16, 70001, 20, 4, 15}, []int{5, 7, 9, 11, 21, 17, 70002, 21, 5, 16})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{1, -2, 3, 10, 1, -4, -1, 5, 40000, 9, -10}, []int{2, -1, 4, 11, 2, -3, 0, 6, 40001, 10, -9})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{1, 6, 8, 10, 16, 20, 10, 20, 16}, []int{2, 7, 9, 11, 17, 21, 11, 21, 17})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{90000, 2, 17, 4, 6, 8, 10, 12, 16, 15, 16, 18, 20, 16, 20, 16}, []int{90001, 3, 18, 5, 7, 9, 11, 13, 17, 16, 17, 19, 21, 17, 21, 17})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{-29, 13, 11, -29, -29}, []int{-28, 14, 12, -28, -28})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{9, 1, -29, -2, 3, 1, -4, -1, -29, 5, 0, 40000, 9, 1, -10, 9, -4}, []int{10, 2, -28, -1, 4, 2, -3, 0, -28, 6, 1, 40001, 10, 2, -9, 10, -3})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{-5, -4, -3, 8, -2, -1, -3, -3, -3}, []int{-4, -3, -2, 9, -1, 0, -2, -2, -2})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{-5, -4, -3, 8, -2, -1, -3, -3, -3, -3}, []int{-4, -3, -2, 9, -1, 0, -2, -2, -2, -2})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{80000, -2, 3, -4, 40000, 12, 9, 3}, []int{80001, -1, 4, -3, 40001, 13, 10, 4})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{4, 6, 8, 20, 12, 20, 14, 4, 20, 20}, []int{5, 7, 9, 21, 13, 21, 15, 5, 21, 21})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{10000, 20000, -10, 40000, 15, 70000, 79999, 90000, 100000}, []int{10001, 20001, -9, 40001, 16, 70001, 80000, 90001, 100001})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{1, 6, 8, 10, 20, 16, 1, 14, 20}, []int{2, 7, 9, 11, 21, 17, 2, 15, 21})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{10000, 4, 6, 8, 10, 14, 16, 18}, []int{10001, 5, 7, 9, 11, 15, 17, 19})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []float64{-0.5, 1.5, 3.8, 6.4, 7.9, 6.4}, []float64{0.5, 2.5, 4.8, 7.4, 8.9, 7.4})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{6, 1, 3, -4, 5, 40000, 9, -10}, []int{7, 2, 4, -3, 6, 40001, 10, -9})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{1, 21, 4, 6, 8, 9, 10, 16, -40, 10}, []int{2, 22, 5, 7, 9, 10, 11, 17, -39, 11})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{-5, -4, 12, -3, -2, 0, -2, 20001, -1, -3}, []int{-4, -3, 13, -2, -1, 1, -1, 20002, 0, -2})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []float64{2.443642398169077, 5.9, -40.0, -0.5, 0.0, 5.9, 8.6, 3.8}, []float64{3.443642398169077, 6.9, -39.0, 0.5, 1.0, 6.9, 9.6, 4.8})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{-6, -5, 8, 21, 20000, -1, 10, -5}, []int{-5, -4, 9, 22, 20001, 0, 11, -4})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{80000, 7}, []int{80001, 8})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{1, 21, 6, 8, 9, 10, 16, -40, 10}, []int{2, 22, 7, 9, 10, 11, 17, -39, 11})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{-5, 20000, -3, -7, -3, 21, -5, -5, -5}, []int{-4, 20001, -2, -6, -2, 22, -4, -4, -4})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{1, 4, 6, 16, 18, 5, 20, 1}, []int{2, 5, 7, 17, 19, 6, 21, 2})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{0, 6, 5, 9999, 17, 20, 17}, []int{1, 7, 6, 10000, 18, 21, 18})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{1, 4, 6, 87, 8, 10, 20, 50000, 15, 4, 21, 10, 19}, []int{2, 5, 7, 88, 9, 11, 21, 50001, 16, 5, 22, 11, 20})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{17, 1, 6, 8, 10, 16, 18}, []int{18, 2, 7, 9, 11, 17, 19})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{2, 5, 6, 11, 12, 14, 16, 18, 0, 20, 2}, []int{3, 6, 7, 12, 13, 15, 17, 19, 1, 21, 3})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{-5, -4, 12, -3, -2, 0, -2, -2, -2}, []int{-4, -3, 13, -2, -1, 1, -1, -1, -1})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{90000, 17, 4, 6, 6, 8, 10, 12, 17, 14, 16, 18, 20, 17}, []int{90001, 18, 5, 7, 7, 9, 11, 13, 18, 15, 17, 19, 21, 18})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{-5, 9, 20000, 9}, []int{-4, 10, 20001, 10})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{7, -5, 8, 9, -1, 9}, []int{8, -4, 9, 10, 0, 10})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []float64{2.443642398169077, 5.870022616692514, -40.0, 0.5090263789060623, 0.0, 5.9, 8.6, 3.8}, []float64{3.443642398169077, 6.870022616692514, -39.0, 1.5090263789060623, 1.0, 6.9, 9.6, 4.8})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{-5, 14, -3, -7, -3, -5}, []int{-4, 15, -2, -6, -2, -4})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{1, 4, 6, 18, 19, 16, 14, 60000, 20, 20}, []int{2, 5, 7, 19, 20, 17, 15, 60001, 21, 21})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{1, -2, 3, 1, -4, -1, 5, 40000, 9, 1, -10, -10, 1}, []int{2, -1, 4, 2, -3, 0, 6, 40001, 10, 2, -9, -9, 2})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []float64{0.5071788072948802, 8.6, 3.8, -2.707945416165158, 2.443642398169077, 7.9, -2.1}, []float64{1.5071788072948802, 9.6, 4.8, -1.707945416165158, 3.443642398169077, 8.9, -1.1})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{-5, -4, -3, -2, -4, -1}, []int{-4, -3, -2, -1, -3, 0})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{-5, -1, 12, -3, -2, 0, -2, 90000}, []int{-4, 0, 13, -2, -1, 1, -1, 90001})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{1, 4, 8, 17, 14, 9, 16, 20}, []int{2, 5, 9, 18, 15, 10, 17, 21})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{1, 4, 6, 8, 10, 20, 16, 14, 20, 4, 4, -3}, []int{2, 5, 7, 9, 11, 21, 17, 15, 21, 5, 5, -2})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{1, -2, 3, 1, -4, 5, 40000, 9, 1, -10, -4}, []int{2, -1, 4, 2, -3, 6, 40001, 10, 2, -9, -3})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{1, 4, 6, 8, 87, 10, 12, 16, 18, 20, 1}, []int{2, 5, 7, 9, 88, 11, 13, 17, 19, 21, 2})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 0, 16}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 1, 17})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{6, 8, 10, 10, 14, 16, 18, 20, 12}, []int{7, 9, 11, 11, 15, 17, 19, 21, 13})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{1, 4, 6, 8, 18, 10, 19, 16, 14, 20, 20, 1}, []int{2, 5, 7, 9, 19, 11, 20, 17, 15, 21, 21, 2})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{0, 1, 1, 1, 0, 1}, []int{1, 2, 2, 2, 1, 2})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []float64{-0.5, 1.5, 3.8, -2.1, 6.4, 7.9, -2.707945416165158}, []float64{0.5, 2.5, 4.8, -1.1, 7.4, 8.9, -1.707945416165158})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{1, 4, 6, 8, 18, 10, 19, -2, 14, 20, 20, 1}, []int{2, 5, 7, 9, 19, 11, 20, -1, 15, 21, 21, 2})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{3, -2, 0, 10, 11, -5, 11, 9, -2, 0, -7, 0, 11}, []int{4, -1, 1, 11, 12, -4, 12, 10, -1, 1, -6, 1, 12})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{10000, -10, 40000, 60000, 70000, 80000, 90000, 100000}, []int{10001, -9, 40001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{2, 4, 8, 10, 12, 14, 100000, 16, 18, 0, 16, 20}, []int{3, 5, 9, 11, 13, 15, 100001, 17, 19, 1, 17, 21})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{16, 10, 4, 6, 8, 7, 10, 12, 14, 16, 18}, []int{17, 11, 5, 7, 9, 8, 11, 13, 15, 17, 19})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{1, 4, 6, 8, 10, 20, 20, 16, 15, 4, 6}, []int{2, 5, 7, 9, 11, 21, 21, 17, 16, 5, 7})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{4, 6, 8, 14, 10, 12, 14, 16, 20000, 0, 20}, []int{5, 7, 9, 15, 11, 13, 15, 17, 20001, 1, 21})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{3, -2, 6, 0, 10, -5, -6, 0, -2, -7, 10}, []int{4, -1, 7, 1, 11, -4, -5, 1, -1, -6, 11})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{3, -1, 0, 11, -5, 0, -2, -7}, []int{4, 0, 1, 12, -4, 1, -1, -6})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{1, 2, -2, 3, -4, 9, -10}, []int{2, 3, -1, 4, -3, 10, -9})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{-5, -4, 12, -3, -2, 0, 90000, -1, -3, 0}, []int{-4, -3, 13, -2, -1, 1, 90001, 0, -2, 1})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{1, 4, 6, 8, 19, 4, 20, 16, 14, 4, 20, 20, 20, 3, 10, 20, -9, 3}, []int{2, 5, 7, 9, 20, 5, 21, 17, 15, 5, 21, 21, 21, 4, 11, 21, -8, 4})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []float64{3.0555994730975744, 0.0, 3.8745762456886825, 5.9, 8.6, 5.9, 7.9, 5.9}, []float64{4.055599473097574, 1.0, 4.874576245688683, 6.9, 9.6, 6.9, 8.9, 6.9})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{90000, 2, 17, 4, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20, 17}, []int{90001, 3, 18, 5, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21, 18})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{-4, -5, -4, -3, -2, 0, -2, -1, -4}, []int{-3, -4, -3, -2, -1, 1, -1, 0, -3})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{-5, 20000, -3, -7, -3, -29, 21, -5, -5, -5}, []int{-4, 20001, -2, -6, -2, -28, 22, -4, -4, -4})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{1, 4, 6, 15, 8, 10, 20, 6, 20, 20, 20}, []int{2, 5, 7, 16, 9, 11, 21, 7, 21, 21, 21})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{3, -1, 6, -1, 10, 19, -5, 9, 0, -2, -7}, []int{4, 0, 7, 0, 11, 20, -4, 10, 1, -1, -6})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{3, -2, 0, 10, 11, -5, 11, 9, -2, 0, -7, -5}, []int{4, -1, 1, 11, 12, -4, 12, 10, -1, 1, -6, -4})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{1, 4, 6, 8, 10, 3, 16, 14, 4, 20}, []int{2, 5, 7, 9, 11, 4, 17, 15, 5, 21})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{5, 10, 6, 5, -29, 0, -1, -8, 3}, []int{6, 11, 7, 6, -28, 1, 0, -7, 4})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{10, 5, 0, -1, -8, 3, 10}, []int{11, 6, 1, 0, -7, 4, 11})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{1, -2, 3, 5, 1, -11, -4, 5, 40000, 9, 1, -10}, []int{2, -1, 4, 6, 2, -10, -3, 6, 40001, 10, 2, -9})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{1, 6, 8, 10, 11, 20, 16, -6, 20}, []int{2, 7, 9, 11, 12, 21, 17, -5, 21})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{-5, -4, -3, -2, -4, -1, -5}, []int{-4, -3, -2, -1, -3, 0, -4})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{1, 4, 6, 8, 10, 20, 16, 18, 20, 20, 9999, 20, 20}, []int{2, 5, 7, 9, 11, 21, 17, 19, 21, 21, 10000, 21, 21})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{-5, 18, -6, -7, 14, -1, 9, -1}, []int{-4, 19, -5, -6, 15, 0, 10, 0})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{1, 4, 6, 8, 14, 16, 20, 14}, []int{2, 5, 7, 9, 15, 17, 21, 15})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{-5, 9, 20000, 7, 8}, []int{-4, 10, 20001, 8, 9})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []float64{1.5, 3.4008996588420715, 1.8239643704054163, -2.1, 6.4, 7.9}, []float64{2.5, 4.4008996588420715, 2.8239643704054163, -1.1, 7.4, 8.9})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{1, 4, 6, 8, 10, 20, 20, 16, 15, 4, 80000}, []int{2, 5, 7, 9, 11, 21, 21, 17, 16, 5, 80001})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{90000, 4, 8, -29, 79999, 16, 20, 10, 79999}, []int{90001, 5, 9, -28, 80000, 17, 21, 11, 80000})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []float64{1.5, 0.5071788072948802, 3.8, -2.707945416165158, 7.9, -2.8003143062363973}, []float64{2.5, 1.5071788072948802, 4.8, -1.707945416165158, 8.9, -1.8003143062363973})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{2, -7, 4, 6, 80000, 5, 100000, 12, 14, 16, 18, 0, 20, 2}, []int{3, -6, 5, 7, 80001, 6, 100001, 13, 15, 17, 19, 1, 21, 3})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []float64{-0.5, 3.0555994730975744, 0.0, 5.9, 8.500534435887722, 8.6, 5.9, 7.041313375938212, 5.9, 5.9}, []float64{0.5, 4.055599473097574, 1.0, 6.9, 9.500534435887722, 9.6, 6.9, 8.041313375938213, 6.9, 6.9})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{1, 10000, 4, 20001, 8, 9999, 20, 50000, 14, 4, 7, 20, 9999}, []int{2, 10001, 5, 20002, 9, 10000, 21, 50001, 15, 5, 8, 21, 10000})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []float64{-3.4, 10.746488790862529, 0.0, 3.2, -0.5, 5.9, 7.780292177637895, 5.9, 5.9, 3.2}, []float64{-2.4, 11.746488790862529, 1.0, 4.2, 0.5, 6.9, 8.780292177637895, 6.9, 6.9, 4.2})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{-5, -4, 12, -3, -2, 0, -2, 90000, 90000, 12}, []int{-4, -3, 13, -2, -1, 1, -1, 90001, 90001, 13})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{20001, 2, 17, 4, 6, 6, 8, 10, 12, 16, 14, 16, 18, 20, 16, 20, 17, 90000, 17, 16}, []int{20002, 3, 18, 5, 7, 7, 9, 11, 13, 17, 15, 17, 19, 21, 17, 21, 18, 90001, 18, 17})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{5, 10, 6, 5, 0, -1, -8, 3, -1, 5}, []int{6, 11, 7, 6, 1, 0, -7, 4, 0, 6})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{1, 5, 6, 8, 10, 12, 14, 16, 1, 20, 14, 5, 10}, []int{2, 6, 7, 9, 11, 13, 15, 17, 2, 21, 15, 6, 11})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{1, 4, 6, 8, 17, 10, 20, 18, 20, 19, 20, 4}, []int{2, 5, 7, 9, 18, 11, 21, 19, 21, 20, 21, 5})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{1, -2, 3, 1, -3, -1, 5, 40000, 9, 1, -10, -1}, []int{2, -1, 4, 2, -2, 0, 6, 40001, 10, 2, -9, 0})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{-5, -4, 12, -3, -2, 0, -2, 90000, -1, -3, -3, 0, -1}, []int{-4, -3, 13, -2, -1, 1, -1, 90001, 0, -2, -2, 1, 0})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{1, -2, -4, 5, 7, 40000, 9, -10, 1, 3, 3, -2}, []int{2, -1, -3, 6, 8, 40001, 10, -9, 2, 4, 4, -1})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []int{1, 6, 15, 8, 10, 20, 6, 20, 6}, []int{2, 7, 16, 9, 11, 21, 7, 21, 7})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{1, 4, 6, 10, 16, 18, 12, 20}, []int{2, 5, 7, 11, 17, 19, 13, 21})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{-2, 6, 0, 10, -5, -6, 0, -2, -1, -7, 10}, []int{-1, 7, 1, 11, -4, -5, 1, -1, 0, -6, 11})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{4, 6, 8, 10, 12, 16, 18, 4, 0, 20}, []int{5, 7, 9, 11, 13, 17, 19, 5, 1, 21})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{90000, 2, 7, 17, 4, 6, 8, 10, 12, 17, 14, 16, 18, 20, 16, 20, 14}, []int{90001, 3, 8, 18, 5, 7, 9, 11, 13, 18, 15, 17, 19, 21, 17, 21, 15})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{1, 4, 6, 8, 11, 20, 16, 100000, 15, 4, 15, 8}, []int{2, 5, 7, 9, 12, 21, 17, 100001, 16, 5, 16, 9})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []float64{-0.5, 1.5, 3.711610788062952, -2.1, 6.4, 7.9, 6.4}, []float64{0.5, 2.5, 4.711610788062952, -1.1, 7.4, 8.9, 7.4})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{1, 4, 6, 8, 10, 20, 16, 100000, 15, 15, 8}, []int{2, 5, 7, 9, 11, 21, 17, 100001, 16, 16, 9})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{-3, 1, 4, 6, 8, 2, 10, 21, 14, 9, 16, 20, 20}, []int{-2, 2, 5, 7, 9, 3, 11, 22, 15, 10, 17, 21, 21})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{2, -7, 4, 6, 80000, 5, 100000, 12, 14, 16, 18, 0, 2}, []int{3, -6, 5, 7, 80001, 6, 100001, 13, 15, 17, 19, 1, 3})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{-5}, []int{-4})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{-3, -2, -1}, []int{-2, -1, 0})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{-5, 0, 5, -10, 20, -30}, []int{-4, 1, 6, -9, 21, -29})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []float64{2.5, 3.7, 1.1, 0.5}, []float64{3.5, 4.7, 2.1, 1.5})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{0}, []int{1})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []float64{2.0, 3.5, -4.0, 0.0, 5000000000.0}, []float64{3.0, 4.5, -3.0, 1.0, 5000000001.0})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []float64{0.0, 0.0, 0.0}, []float64{1.0, 1.0, 1.0})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []float64{1.5, -1.5, 0.0, 2.3, -2.3}, []float64{2.5, -0.5, 1.0, 3.3, -1.2999999999999998})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{20000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{20001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{100000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000}, []int{100001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{1, 0, 1, 0}, []int{2, 1, 2, 1})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{6, 20000, 20000, 49999, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{7, 20001, 20001, 50000, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{10000, 20000, 30000, 40000, 60000, 70000, 2, 14, 100000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 3, 15, 100001})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 99999}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100000})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 14, 100000, 10000}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 15, 100001, 10001})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{-5, 70000, -3, -3, -1}, []int{-4, 70001, -2, -2, 0})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -8, 3}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, -7, 4})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -8, 3, -1, 9}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, -7, 4, 0, 10})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{1, 0, 1, 0, 0}, []int{2, 1, 2, 1, 1})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{10000, 20000, 30000, 40000, 60000, 70000, 2, 60001, 100000, 60000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 3, 60002, 100001, 60001, 60001})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 5, 90000, 100000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 6, 90001, 100001})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{10000, 20000, 90000, 40000, 60000, 70000, 80000, 2, 100000, 60000}, []int{10001, 20001, 90001, 40001, 60001, 70001, 80001, 3, 100001, 60001})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -4}, []int{2, -1, 4, -3, 0, 6, -5, 8, -7, 10, -9, -3})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{20000, 30000, 90000, 40000, 60000, 70000, 80000, 2, 40000}, []int{20001, 30001, 90001, 40001, 60001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{20000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 3, 40000}, []int{20001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 4, 40001})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 14, 100001, 10000}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 15, 100002, 10001})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{3, -1, 6, 0, 10, -5, 9, 0, -2, -7, 3}, []int{4, 0, 7, 1, 11, -4, 10, 1, -1, -6, 4})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []float64{-0.5, 3.8, -2.1, 6.4, 7.9}, []float64{0.5, 4.8, -1.1, 7.4, 8.9})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 10000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 10001, 60001})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{10000, 20000, 30000, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, 60001})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{6, 20000, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 90000, 100000}, []int{7, 20001, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 10}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 11})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{10000, 20000, 40000, 60000, 70000, 80000, 2}, []int{10001, 20001, 40001, 60001, 70001, 80001, 3})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{0, 0, 1, 1, 0}, []int{1, 1, 2, 2, 1})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{-2, 3, -1, 6, 0, 10, -5, 9, 0, -2, -7, 3, 10, 10}, []int{-1, 4, 0, 7, 1, 11, -4, 10, 1, -1, -6, 4, 11, 11})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{1, -2, 0, -4, 5, -6, 7, -8, 9, -10, -6}, []int{2, -1, 1, -3, 6, -5, 8, -7, 10, -9, -5})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 8, 8}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 9, 9})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 8, 8, 4}, []int{3, 5, 7, 9, 11, 13, 15, 17, 19, 9, 9, 5})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{-5, -4, -2, -1}, []int{-4, -3, -1, 0})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{-5, 70000, -3, -2, -1}, []int{-4, 70001, -2, -1, 0})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{10000, 20000, 30000, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, -6, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, -5, 60001})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{20000, 30000, 90000, 40000, 60000, 70000, 80000, 2, 40000, 2}, []int{20001, 30001, 90001, 40001, 60001, 70001, 80001, 3, 40001, 3})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{100000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000}, []int{100001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{2, 11, 4, 6, 8, 10, 12, 14, -5, 16, 18, 8, 8, 4}, []int{3, 12, 5, 7, 9, 11, 13, 15, -4, 17, 19, 9, 9, 5})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{20000, 20000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000}, []int{20001, 20001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{-2, 3, -1, 6, 0, 10, -5, 1, -2, -7, 3, 10, 10}, []int{-1, 4, 0, 7, 1, 11, -4, 2, -1, -6, 4, 11, 11})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{-8, 40000, 5, 9, -2, 6, 5, 0, 1, -1, -8, 3, 0}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 2, 0, -7, 4, 1})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{40001, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 100000}, []int{40002, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 100001})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{-5, -3, -4, -2, -1}, []int{-4, -2, -3, -1, 0})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []float64{-0.5, 3.8, -2.1, 3.2, 7.9}, []float64{0.5, 4.8, -1.1, 4.2, 8.9})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 90000, 100000}, []int{7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{2, 4, 6, 8, 10, 20000, 12, 16, 18, 8, 8, 4}, []int{3, 5, 7, 9, 11, 20001, 13, 17, 19, 9, 9, 5})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{-10, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 10000, 60000}, []int{-9, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 10001, 60001})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{2, 4, 6, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 18}, []int{3, 5, 7, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 19})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{3, -1, 6, 0, 10, 9, 6, -2, -7}, []int{4, 0, 7, 1, 11, 10, 7, -1, -6})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{-8, 40000, 5, 9, -2, 5, 0, -1, -8, 3, 3}, []int{-7, 40001, 6, 10, -1, 6, 1, 0, -7, 4, 4})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{-10, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 10000, 60000, 70000}, []int{-9, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 10001, 60001, 70001})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []float64{-3.4, -2.0, -0.5, 1.0, 3.2, 5.9}, []float64{-2.4, -1.0, 0.5, 2.0, 4.2, 6.9})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []float64{3.8, -2.1, 6.4, 8.002455154762643}, []float64{4.8, -1.1, 7.4, 9.002455154762643})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{10000, 20000, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, 60000}, []int{10001, 20001, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, 60001})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -8, 3, 2, 9}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, -7, 4, 3, 10})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{1, 0, 1, 0, 0, 0}, []int{2, 1, 2, 1, 1, 1})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{1, 0, 0, 1, 1, 0}, []int{2, 1, 1, 2, 2, 1})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{2, 11, 4, 6, 8, 10, 12, 14, -5, 16, 8, 8, 4, 11}, []int{3, 12, 5, 7, 9, 11, 13, 15, -4, 17, 9, 9, 5, 12})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{2, 4, 6, 10, 12, 14, 16, 18, 7}, []int{3, 5, 7, 11, 13, 15, 17, 19, 8})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{10000, 20000, 10000, 40000, 70000, 29999, 2, 60001, 100000, 60000, -6, 60000}, []int{10001, 20001, 10001, 40001, 70001, 30000, 3, 60002, 100001, 60001, -5, 60001})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{10000, 20000, 30000, 40000, 60000, 70000, 29999, 2, 100000, 60000, -6, 60000, 10000, 70000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 30000, 3, 100001, 60001, -5, 60001, 10001, 70001})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{60001, 1, -2, 0, -4, 5, -6, 7, -8, 9, -10, -6}, []int{60002, 2, -1, 1, -3, 6, -5, 8, -7, 10, -9, -5})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -4, -10, 5}, []int{2, -1, 4, -3, 0, 6, -5, 8, -7, 10, -9, -3, -9, 6})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{6, 2, 20000, 49999, 30000, 90001, 40000, 50000, -6, 60000, 70000, 80000, 90000, 100000}, []int{7, 3, 20001, 50000, 30001, 90002, 40001, 50001, -5, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{-5, -4, -2, -1, -4}, []int{-4, -3, -1, 0, -3})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []float64{-3.4, -0.5, 1.0, 6.4, 5.9}, []float64{-2.4, 0.5, 2.0, 7.4, 6.9})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 8, 8}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 9, 9})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{20000, 30000, 90000, 50000, 40000, 60000, 70000, 80000, 2, 40000}, []int{20001, 30001, 90001, 50001, 40001, 60001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{1, -2, 3, -4, 5, -6, 7, -8, 8, 9, -10}, []int{2, -1, 4, -3, 6, -5, 8, -7, 9, 10, -9})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{6, 2, 20000, 49999, 30000, 12, 50000, -8, 60000, 70000, 80000, 90000, 100000}, []int{7, 3, 20001, 50000, 30001, 13, 50001, -7, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{10000, 20000, 30000, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, 60001, 60001}, []int{10001, 20001, 30001, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, 60002, 60002})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []float64{-3.4, -2.0, -0.5, 1.0, -0.5135530221691029, 3.2, 5.9, 8.6}, []float64{-2.4, -1.0, 0.5, 2.0, 0.4864469778308971, 4.2, 6.9, 9.6})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{2, 4, 6, 8, 10, 14, 16, 18, 8, 8, 6}, []int{3, 5, 7, 9, 11, 15, 17, 19, 9, 9, 7})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{2, -2, 3, -4, 5, -6, 7, -8, 9, -10}, []int{3, -1, 4, -3, 6, -5, 8, -7, 10, -9})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{10000, 20000, 30000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000}, []int{10001, 20001, 30001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{20000, 20000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000, 70000, 50000}, []int{20001, 20001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001, 70001, 50001})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 100000}, []int{7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 100001})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{6, 2, 20000, 49999, 30000, 12, 50000, 50001, -8, 60000, 70000, 80000, 90000, 100000}, []int{7, 3, 20001, 50000, 30001, 13, 50001, 50002, -7, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{6, 2, 20000, 49999, 30001, 40000, 50000, -6, 60000, 70000, 80000, 90000, 49998, 100000, 60000}, []int{7, 3, 20001, 50000, 30002, 40001, 50001, -5, 60001, 70001, 80001, 90001, 49999, 100001, 60001})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{60001, 1, -2, 0, -4, 5, -6, 7, -8, 9, -10, -6, -2}, []int{60002, 2, -1, 1, -3, 6, -5, 8, -7, 10, -9, -5, -1})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []int{20000, 20000, 7, 18, 30000, 40000, 50000, 70000, 80000, 90000, 100000}, []int{20001, 20001, 8, 19, 30001, 40001, 50001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []float64{-3.4, -2.0, -0.5, 1.0, 3.2, 5.9, 7.9}, []float64{-2.4, -1.0, 0.5, 2.0, 4.2, 6.9, 8.9})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{60001, 1, -2, 0, -4, 5, -6, 7, 60002, -8, 9, -10, -6}, []int{60002, 2, -1, 1, -3, 6, -5, 8, 60003, -7, 10, -9, -5})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{2, 4, 6, 10, 12, 14, 16, 18, 30000, 7, 14}, []int{3, 5, 7, 11, 13, 15, 17, 19, 30001, 8, 15})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []float64{-0.5, 3.8, -2.1, 3.2, 7.9, -0.5}, []float64{0.5, 4.8, -1.1, 4.2, 8.9, 0.5})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{0, 1, 1, 1, 0, 0}, []int{1, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []float64{-0.5, 3.8, -2.1, -2.1, 3.2, 7.9}, []float64{0.5, 4.8, -1.1, -1.1, 4.2, 8.9})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 40000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{1, 0, 0, 1, 1, 0, 0}, []int{2, 1, 1, 2, 2, 1, 1})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8, 12}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9, 13})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 100000, 49999}, []int{7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 100001, 50000})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{0, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -4, -6}, []int{1, -1, 4, -3, 0, 6, -5, 8, -7, 10, -9, -3, -5})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{10000, 20000, 40000, 60000, 70000, 80000, 90000, 99999}, []int{10001, 20001, 40001, 60001, 70001, 80001, 90001, 100000})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{20000, -1, 90000, 40000, 60000, 70000, 80000, 2, 40000}, []int{20001, 0, 90001, 40001, 60001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{10000, 20000, 30000, 2, 40000, 60000, 80000, 2, 100001, -1}, []int{10001, 20001, 30001, 3, 40001, 60001, 80001, 3, 100002, 0})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -1, -8, 3, -1, 3}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, 0, -7, 4, 0, 4})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{1, 0, 0, 0, 0}, []int{2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{10000, 20000, 30000, 2, 40000, 60000, 80000, 2, 100001, -1, 2}, []int{10001, 20001, 30001, 3, 40001, 60001, 80001, 3, 100002, 0, 3})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{-10, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000}, []int{-9, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{0, 1, 1, 0, 0}, []int{1, 2, 2, 1, 1})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{100000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 30000, 60000}, []int{100001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []float64{-0.5, 3.8, -2.1, 3.2, 9.406367499891232, 3.2}, []float64{0.5, 4.8, -1.1, 4.2, 10.406367499891232, 4.2})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{10000, 20000, 30000, 40000, 60000, 70000, 29999, 2, 100000, 60000, -6, 60000, 10000, 7}, []int{10001, 20001, 30001, 40001, 60001, 70001, 30000, 3, 100001, 60001, -5, 60001, 10001, 8})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{1, 0, 0, 1}, []int{2, 1, 1, 2})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{1, 1, 0, 0, 0}, []int{2, 2, 1, 1, 1})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -10, 5}, []int{2, -1, 4, -3, 0, 6, -5, 8, -7, 10, -9, -9, 6})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{10000, 20000, 10000, 70000, 29999, 2, 60001, 100000, 60000, -6, 60000}, []int{10001, 20001, 10001, 70001, 30000, 3, 60002, 100001, 60001, -5, 60001})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 30000}, []int{7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 30001})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{10000, 20000, 30000, 2, 40000, 80000, 2, 100001, -1, -1}, []int{10001, 20001, 30001, 3, 40001, 80001, 3, 100002, 0, 0})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{-5, 40001, -4, -2, -1}, []int{-4, 40002, -3, -1, 0})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{10000, 20000, 40000, 60000, 70000, 29999, 2, 100000, 60000, 60000}, []int{10001, 20001, 40001, 60001, 70001, 30000, 3, 100001, 60001, 60001})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []float64{3.8, -2.1, 9.406367499891232, 3.2, 7.9}, []float64{4.8, -1.1, 10.406367499891232, 4.2, 8.9})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{10000, 20000, 60000, 70000, 2}, []int{10001, 20001, 60001, 70001, 3})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{1, -2, -8, 3, -4, 5, -6, 6, 7, -8, 9, -10}, []int{2, -1, -7, 4, -3, 6, -5, 7, 8, -7, 10, -9})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{20000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000, 70000, 50000}, []int{20001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001, 70001, 50001})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{8, 7}, []int{9, 8})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{3, -1, 6, 0, 10, -5, 9, -2, -7, 3}, []int{4, 0, 7, 1, 11, -4, 10, -1, -6, 4})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{10000, 20000, 40000, 60000, 70000, 29999, 2, 100000, 9999, 60000, 60000}, []int{10001, 20001, 40001, 60001, 70001, 30000, 3, 100001, 10000, 60001, 60001})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{-8, 40000, 5, 9, -2, 6, 5, 0, 1, -1, -8, 3, 0, 0, -1}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 2, 0, -7, 4, 1, 1, 0})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{-8, 5, 9, -2, 6, 5, 0, -1, -8}, []int{-7, 6, 10, -1, 7, 6, 1, 0, -7})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{1, 0, 1, 0, 0, 0, 0}, []int{2, 1, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{10000, 20000, 30000, 2, 60000, -2, 9, 70000, 80000, 2, 40000}, []int{10001, 20001, 30001, 3, 60001, -1, 10, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 40000, 20, 80000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 40001, 21, 80001})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{6, 2, 20000, 10000, 30000, 40000, 50000, -6, 60000, 70000, 80000, 90000, 100000}, []int{7, 3, 20001, 10001, 30001, 40001, 50001, -5, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{1, -2, 3, -4, 5, -6, 7, -8, 8, 9, -10, 7}, []int{2, -1, 4, -3, 6, -5, 8, -7, 9, 10, -9, 8})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{-5, -2, -1, -2}, []int{-4, -1, 0, -1})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{20000, 20000, 7, 30000, 40000, 70000, 70000, 80000, 90000, 100000, 70000, 50000, 80001}, []int{20001, 20001, 8, 30001, 40001, 70001, 70001, 80001, 90001, 100001, 70001, 50001, 80002})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{-5, 70000, -3, -3, -1, -3}, []int{-4, 70001, -2, -2, 0, -2})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{10000, 20000, 30000, 40000, 90000, 60000, 70000, 12, 90000}, []int{10001, 20001, 30001, 40001, 90001, 60001, 70001, 13, 90001})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []float64{-0.5, 3.8, -2.1, 7.9, -0.5}, []float64{0.5, 4.8, -1.1, 8.9, 0.5})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []int{10000, 20000, 30000, 40000, 60000, 70000, 2, 60001, 60000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 3, 60002, 60001, 60001})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{2, 18, 6, 8, 10, 20000, 12, 16, 18, 8, 8, 4}, []int{3, 19, 7, 9, 11, 20001, 13, 17, 19, 9, 9, 5})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{10000, 20000, 30000, 2, 40000, 80000, 2, 100001, -1}, []int{10001, 20001, 30001, 3, 40001, 80001, 3, 100002, 0})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []float64{-0.5, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5}, []float64{0.5, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []int{100000, 20000, 40000, 60000, 70000, 80000, 2, 100000, 30000, 60000}, []int{100001, 20001, 40001, 60001, 70001, 80001, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{3, -1, 6, 0, 0, -5, 9, 0, -2, -7, 3}, []int{4, 0, 7, 1, 1, -4, 10, 1, -1, -6, 4})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{6, 20000, 49999, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{7, 20001, 50000, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{2, 4, 6, 8, 10, 20000, 16, 18, 8, 4, 18}, []int{3, 5, 7, 9, 11, 20001, 17, 19, 9, 5, 19})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []float64{-3.4, -2.0, -0.5, 7.9, 7.0, 5.9, 7.9}, []float64{-2.4, -1.0, 0.5, 8.9, 8.0, 6.9, 8.9})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{2, 30000, 4, 6, 8, 10, 30001, 14, -5, 16, 8, 8, 4, 11, 8}, []int{3, 30001, 5, 7, 9, 11, 30002, 15, -4, 17, 9, 9, 5, 12, 9})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{20000, 20000, 30000, 40000, 60000, 70000, 80000, 90000, 100000}, []int{20001, 20001, 30001, 40001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8, 12, 4}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9, 13, 5})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{10000, 20000, 30000, 2, 40000, 60000, 80000, 2, 100001, -1, 2, 2}, []int{10001, 20001, 30001, 3, 40001, 60001, 80001, 3, 100002, 0, 3, 3})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{-2, 3, -1, 6, 0, 10, 20, -5, 1, -2, -7, 3, 10, 10}, []int{-1, 4, 0, 7, 1, 11, 21, -4, 2, -1, -6, 4, 11, 11})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []float64{-0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, 3.2, 7.9}, []float64{0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 4.2, 8.9})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{1, -3, -1, -3, -1}, []int{2, -2, 0, -2, 0})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{-5, 70000, -3, -3, -4, 0}, []int{-4, 70001, -2, -2, -3, 1})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{10000, 20000, 30000, 40000, 50000, 60000, 2, 80000, 90000, 100000, 80000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 3, 80001, 90001, 100001, 80001})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{10000, 20000, 30000, 40000, 50000, 60000, 2, 80000, 90000, 100000, 80000, 90000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 3, 80001, 90001, 100001, 80001, 90001})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 14, 100001, 10000, 60000}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 15, 100002, 10001, 60001})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{1, 1, 0}, []int{2, 2, 1})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{1, 0, 0, 1, 1, 0, 0, 1, 1}, []int{2, 1, 1, 2, 2, 1, 1, 2, 2})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 7, 4, 90001, 8, 8, 12, 4}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 8, 5, 90002, 9, 9, 13, 5})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 90001, 7, 8, 12, 4}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 90002, 8, 9, 13, 5})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{20000, 10000, 40000, 70000, 9999, 2, 60001, 100000, 60000, -6, 20000, 60000}, []int{20001, 10001, 40001, 70001, 10000, 3, 60002, 100001, 60001, -5, 20001, 60001})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{20000, 20000, 7, 18, 30000, 40000, 50000, 11, 80000, 90000, 100000}, []int{20001, 20001, 8, 19, 30001, 40001, 50001, 12, 80001, 90001, 100001})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{14, 10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{15, 10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{100000, 20000, 100000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 30000, 60000}, []int{100001, 20001, 100001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{10000, 40000, 70000, 9999, 2, 60001, 100000, 60000, -6, 20000, 60000}, []int{10001, 40001, 70001, 10000, 3, 60002, 100001, 60001, -5, 20001, 60001})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{10000, 20000, 30000, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, -6}, []int{10001, 20001, 30001, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, -5})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{-10, 10000, 20000, 30000, 40000, 50001, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000}, []int{-9, 10001, 20001, 30001, 40001, 50002, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{14, 10000, 30000, 40000, 50000, -10, 60000, 70000, 80000, 90000, 100000}, []int{15, 10001, 30001, 40001, 50001, -9, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{1, 1}, []int{2, 2})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{20000, 20000, 30000, 40000, 60000, 70000, 80000, 90000, 3, 40000}, []int{20001, 20001, 30001, 40001, 60001, 70001, 80001, 90001, 4, 40001})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{1, -2, -8, 3, -4, 5, -6, -5, 6, 7, -8, 9, -10}, []int{2, -1, -7, 4, -3, 6, -5, -4, 7, 8, -7, 10, -9})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 70000, 14, 100001, 10000}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 70001, 15, 100002, 10001})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []float64{8.6, -0.5, 3.8, -2.1, 3.2, 7.9, -0.5, 3.2, 8.6}, []float64{9.6, 0.5, 4.8, -1.1, 4.2, 8.9, 0.5, 4.2, 9.6})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{100000, 20000, 100000, 30000, 40000, 60000, 70000, 14, 2, 100000, 30000, 60000}, []int{100001, 20001, 100001, 30001, 40001, 60001, 70001, 15, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{10000, 20000, 30000, 2, 40000, 60000, 80000, 2, 100002, -1, 2, 2, 2}, []int{10001, 20001, 30001, 3, 40001, 60001, 80001, 3, 100003, 0, 3, 3, 3})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []float64{1.5, 3.8, -2.1, 7.9, 3.8}, []float64{2.5, 4.8, -1.1, 8.9, 4.8})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{2, 4, 30000, 4, 6, 8, 10, 30001, 14, -5, 16, 8, 8, 4, 11, 8}, []int{3, 5, 30001, 5, 7, 9, 11, 30002, 15, -4, 17, 9, 9, 5, 12, 9})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 90000, 49998, 100000, 60000}, []int{7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 90001, 49999, 100001, 60001})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{1, 0, 0}, []int{2, 1, 1})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{40000, 70000, 9999, 2, 60001, -10, 60000, 7, 20000, 60000}, []int{40001, 70001, 10000, 3, 60002, -9, 60001, 8, 20001, 60001})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []float64{-3.4, -2.0, 8.6, 1.0, 3.2, 5.9, 8.6}, []float64{-2.4, -1.0, 9.6, 2.0, 4.2, 6.9, 9.6})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{1, -2, 0, -4, 5, -6, 7, -8, 9, -10, -6, -6}, []int{2, -1, 1, -3, 6, -5, 8, -7, 10, -9, -5, -5})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{10000, 30000, 40000, 60000, 70000, 80000, 2, 40000}, []int{10001, 30001, 40001, 60001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{-10, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000, 6}, []int{-9, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001, 7})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{20000, 20000, 30000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{20001, 20001, 30001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{20000, 20000, 7, 18, 30000, 40000, 50000, 40000, 70000, 80000, 90000, 100000}, []int{20001, 20001, 8, 19, 30001, 40001, 50001, 40001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []int{4, 2, 4, 6, 8, 10, 12, 14, 16, 18, -6, 8, 8, 4, 4}, []int{5, 3, 5, 7, 9, 11, 13, 15, 17, 19, -5, 9, 9, 5, 5})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{6, 2, 20000, 10000, 30000, 40000, 50000, -6, 60000, 2, 80000, 90000, 100000}, []int{7, 3, 20001, 10001, 30001, 40001, 50001, -5, 60001, 3, 80001, 90001, 100001})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []float64{-3.4, -0.5, 3.8, 3.2, 7.9, -0.5}, []float64{-2.4, 0.5, 4.8, 4.2, 8.9, 0.5})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []float64{-0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, 3.2, 7.9, -0.694286281155515}, []float64{0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 4.2, 8.9, 0.30571371884448495})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{-5, 70000, -3, -2, -1, -1}, []int{-4, 70001, -2, -1, 0, 0})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{10000, 1, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, 60000, 60001}, []int{10001, 2, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, 60001, 60002})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []float64{3.8, -2.1, 9.406367499891232, 3.2, 7.9, -2.1}, []float64{4.8, -1.1, 10.406367499891232, 4.2, 8.9, -1.1})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{1, 0, 1, 0, 1, 1, 0}, []int{2, 1, 2, 1, 2, 2, 1})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{3, -10, 10000, 20000, 30000, 40000, 50001, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000}, []int{4, -9, 10001, 20001, 30001, 40001, 50002, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{-4, -2, -1}, []int{-3, -1, 0})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{3, -1, 0, 10, -5, -2, -7, 3, 0}, []int{4, 0, 1, 11, -4, -1, -6, 4, 1})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{20000, 70000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000}, []int{20001, 70001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 14, 100001, 10000, 59999}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 15, 100002, 10001, 60000})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{10000, 20000, 30000, 40000, 50000, 70000, 80000, 90000, 100000, 20000}, []int{10001, 20001, 30001, 40001, 50001, 70001, 80001, 90001, 100001, 20001})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -4, 1}, []int{2, -1, 4, -3, 0, 6, -5, 8, -7, 10, -9, -3, 2})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []float64{-0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, 3.2, -0.7414188614596702, 7.9, -0.694286281155515}, []float64{0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 4.2, 0.2585811385403298, 8.9, 0.30571371884448495})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{20000, 30000, 40000, 50000, 60000, 2, 80000, 90000, 100000, 80000}, []int{20001, 30001, 40001, 50001, 60001, 3, 80001, 90001, 100001, 80001})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 10000, 60000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 10001, 60001, 60001})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{20000, 20000, 30000, 50000, 59999, 60000, 70000, 80000, 60000, 100000}, []int{20001, 20001, 30001, 50001, 60000, 60001, 70001, 80001, 60001, 100001})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{10000, 20000, 30000, 40000, 70000, 29999, 2, 100000, 60000, -6, 60000, 10000, 70000}, []int{10001, 20001, 30001, 40001, 70001, 30000, 3, 100001, 60001, -5, 60001, 10001, 70001})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{100000, 6, 30000, 40000, 60000, 70000, 80000, 2, 100000}, []int{100001, 7, 30001, 40001, 60001, 70001, 80001, 3, 100001})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{0, 0, 1, 1, 1, 0, 0}, []int{1, 1, 2, 2, 2, 1, 1})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{10000, 40000, 69999, 9999, 2, 60001, 100000, 60000, -6, 20000, 60000, 60000}, []int{10001, 40001, 70000, 10000, 3, 60002, 100001, 60001, -5, 20001, 60001, 60001})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{2, -2, 3, -4, 5, -6, 7, -8, 9, -10, 9}, []int{3, -1, 4, -3, 6, -5, 8, -7, 10, -9, 10})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{20000, 20000, 7, 30000, 40000, 70000, 49999, 80000, 90000, 100000, 70000, 50000, 80001}, []int{20001, 20001, 8, 30001, 40001, 70001, 50000, 80001, 90001, 100001, 70001, 50001, 80002})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{10000, 20000, 30000, 40000, 50000, 60000, 2, 80000, 90000, 100000, 80000, 90000, 20000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 3, 80001, 90001, 100001, 80001, 90001, 20001})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{50001, 6, 2, 20000, 49999, 30000, 12, 50000, 50001, -8, 60000, 70000, 80000, 90000, 100000}, []int{50002, 7, 3, 20001, 50000, 30001, 13, 50001, 50002, -7, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{-4, -2, -1, -4}, []int{-3, -1, 0, -3})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{-4, 1, -1, -1}, []int{-3, 2, 0, 0})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{20000, 20000, 30000, 14, 50000, 60000, 70000, 80000, 90000, 100000, 80000}, []int{20001, 20001, 30001, 15, 50001, 60001, 70001, 80001, 90001, 100001, 80001})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{1, 0, 0, 1, 0, 0}, []int{2, 1, 1, 2, 1, 1})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{4, 6, 8, 10, 10, 20000, 16, 18, 8, 4, 18, 10}, []int{5, 7, 9, 11, 11, 20001, 17, 19, 9, 5, 19, 11})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []float64{-0.5, 6.4, 5.9}, []float64{0.5, 7.4, 6.9})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{10000, 20000, 40000, 60000, 70000, 29999, 2, 30001, 100000, 60000, 60000}, []int{10001, 20001, 40001, 60001, 70001, 30000, 3, 30002, 100001, 60001, 60001})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{-5, -4, -3, -1}, []int{-4, -3, -2, 0})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{0, 1, 1, 1, 0}, []int{1, 2, 2, 2, 1})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{-10, 10000, 20000, 30000, 40000, 50001, 60000, 70000, 79999, 2, 100000, 60000, 6, 60000}, []int{-9, 10001, 20001, 30001, 40001, 50002, 60001, 70001, 80000, 3, 100001, 60001, 7, 60001})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{1, 1, 1}, []int{2, 2, 2})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{20000, 20000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000, 70000, 50000, 100000}, []int{20001, 20001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001, 70001, 50001, 100001})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -8, -1, 9, -8, -8}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, -7, 0, 10, -7, -7})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{7, 7, 7, 7}, []int{8, 8, 8, 8})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []float64{-2.1, 3.2, 7.9, -2.1}, []float64{-1.1, 4.2, 8.9, -1.1})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{-5, 12, 70000, -3, -3, -4, 0, 70000}, []int{-4, 13, 70001, -2, -2, -3, 1, 70001})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{10000, 20000, 30000, 40000, 60000, 70000, 80000, 50000, 100000, 60000, 10000, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 80001, 50001, 100001, 60001, 10001, 60001})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{1, 0, 1, 0, 0, 0, 1, 0}, []int{2, 1, 2, 1, 1, 1, 2, 1})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{60001, 1, -2, 0, -4, 5, -6, 7, 60002, -8, 49999, -10, -6, -4}, []int{60002, 2, -1, 1, -3, 6, -5, 8, 60003, -7, 50000, -9, -5, -3})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{10000, 30000, 60000, 70000, 80000, 2, 40000}, []int{10001, 30001, 60001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{2, 4, 100001, 8, 10, 20000, 12, 16, 18, 8, 7, 4, 90001, 8, 8, 12, 4, 18}, []int{3, 5, 100002, 9, 11, 20001, 13, 17, 19, 9, 8, 5, 90002, 9, 9, 13, 5, 19})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{3, 7}, []int{4, 8})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []float64{-0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, -0.5, -0.7414188614596702, 7.9, -0.694286281155515}, []float64{0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 0.5, 0.2585811385403298, 8.9, 0.30571371884448495})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []int{40000, 70000, 9999, 2, 60001, -10, 60000, -5, 7, 20000, 60000}, []int{40001, 70001, 10000, 3, 60002, -9, 60001, -4, 8, 20001, 60001})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{10000, 20000, 40000, 59999, 60000, 70000, 30000, 2, 100000, 9999, 60000, 60000}, []int{10001, 20001, 40001, 60000, 60001, 70001, 30001, 3, 100001, 10000, 60001, 60001})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []float64{-2.417196937882896, -2.0, -0.5, 1.0, 3.2, 5.9, 7.9}, []float64{-1.417196937882896, -1.0, 0.5, 2.0, 4.2, 6.9, 8.9})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{7, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000}, []int{8, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{0}, []int{1})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []float64{-0.5, 3.8, -2.1, 3.2, 7.9, -0.5, 3.8}, []float64{0.5, 4.8, -1.1, 4.2, 8.9, 0.5, 4.8})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{1, -2, 3, -4, -1, -1, -6, 7, -8, 9, -10, -4}, []int{2, -1, 4, -3, 0, 0, -5, 8, -7, 10, -9, -3})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{2, 4, 100001, 8, 9999, 10, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8, 12}, []int{3, 5, 100002, 9, 10000, 11, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9, 13})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 14, 100002, 10000}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 15, 100003, 10001})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{2, -4, -1, -5}, []int{3, -3, 0, -4})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{2, -2, 3, -4, 5, -6, -6, 7, -8, 9, -10}, []int{3, -1, 4, -3, 6, -5, -5, 8, -7, 10, -9})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{2, 4, 100001, 8, 9, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8, 12}, []int{3, 5, 100002, 9, 10, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9, 13})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{10000, 20000, 40000, 70000, 2, 100000, 9999, 60000, 60000}, []int{10001, 20001, 40001, 70001, 3, 100001, 10000, 60001, 60001})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{14, 10000, 20000, 30000, 40000, 50000, 60000, 70000, 80000, 90001, 100000}, []int{15, 10001, 20001, 30001, 40001, 50001, 60001, 70001, 80001, 90002, 100001})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{-10, 10000, 20000, -8, 40000, 60000, 70000, 80000, 2, 100000, 60000, 10000, 60000}, []int{-9, 10001, 20001, -7, 40001, 60001, 70001, 80001, 3, 100001, 60001, 10001, 60001})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{100000, 20000, 100000, 30000, 40000, 60000, 70000, 60001, 2, 100000, 30000, 60000}, []int{100001, 20001, 100001, 30001, 40001, 60001, 70001, 60002, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{2, -2, 3, -4, 5, -6, -6, 7, -8, 9, -10, -8}, []int{3, -1, 4, -3, 6, -5, -5, 8, -7, 10, -9, -7})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{10000, 49999, 10001, 20000, 30000, 40000, 60000, 70000, 14, 100001, 10000, 60000}, []int{10001, 50000, 10002, 20001, 30001, 40001, 60001, 70001, 15, 100002, 10001, 60001})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{50001, 6, 2, 20000, 49999, 30000, 12, 50000, 50001, -9, 60000, 80000, 90000, 100000}, []int{50002, 7, 3, 20001, 50000, 30001, 13, 50001, 50002, -8, 60001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{3, -10, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000, 30000}, []int{4, -9, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001, 30001})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{20000, 20000, 7, 30000, 40000, 70000, 49999, 80000, 90000, 100000, 70000, 50000, 80001, 70000}, []int{20001, 20001, 8, 30001, 40001, 70001, 50000, 80001, 90001, 100001, 70001, 50001, 80002, 70001})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{6, 20000, 20000, 49999, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 30000}, []int{7, 20001, 20001, 50000, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 30001})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 90000, 49998, 40000, 100000, 60000}, []int{7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 90001, 49999, 40001, 100001, 60001})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{10000, 1, 60000, 70000, 29999, 2, 60001, 100000, 60000, 60000, 60001}, []int{10001, 2, 60001, 70001, 30000, 3, 60002, 100001, 60001, 60001, 60002})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{1, -2, 3, -4, -1, -4, 5, 2, 7, -2, -8, 9, -10, -4, 1}, []int{2, -1, 4, -3, 0, -3, 6, 3, 8, -1, -7, 10, -9, -3, 2})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{50001, -3, 6, 2, 20000, 49999, 30000, 12, 50000, 50001, -8, 60000, 70000, 80000, 90000, 100000}, []int{50002, -2, 7, 3, 20001, 50000, 30001, 13, 50001, 50002, -7, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{-4, 1, 1, -1}, []int{-3, 2, 2, 0})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{1, 49998, -2, 3, -4, 5, -6, 7, -8, 8, 9, -10, 7, 7}, []int{2, 49999, -1, 4, -3, 6, -5, 8, -7, 9, 10, -9, 8, 8})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{1, -2, 3, -4, -1, 5, -6, 7, -8, 9, -10, -10, 5, -10}, []int{2, -1, 4, -3, 0, 6, -5, 8, -7, 10, -9, -9, 6, -9})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{5, 10000, 40000, 70000, 29999, 2, 60001, 100000, 60000, -6, 60000, 40000, 10000}, []int{6, 10001, 40001, 70001, 30000, 3, 60002, 100001, 60001, -5, 60001, 40001, 10001})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{4, 4, 60001, 8, 3, 10, 12, 14, 16, 18, -6, 8, 8, 4, 4}, []int{5, 5, 60002, 9, 4, 11, 13, 15, 17, 19, -5, 9, 9, 5, 5})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{10000, 20000, 30000, 2, 60000, -2, 9, 80000, 2, 40000}, []int{10001, 20001, 30001, 3, 60001, -1, 10, 80001, 3, 40001})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{20000, 20000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000, 70000, 50001, 100000, 20000}, []int{20001, 20001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001, 70001, 50002, 100001, 20001})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{10000, 20000, 30000, 40000, 90000, 60000, 70000, 12, 90000, 90000}, []int{10001, 20001, 30001, 40001, 90001, 60001, 70001, 13, 90001, 90001})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{0, 1, 0, 0, 1, 0, 0}, []int{1, 2, 1, 1, 2, 1, 1})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{-8, 40000, 5, 9, -2, 6, 6, 0, -1, -8, 3, -1, 9, 0}, []int{-7, 40001, 6, 10, -1, 7, 7, 1, 0, -7, 4, 0, 10, 1})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{10000, 20000, 30000, 60000, 70000, 80000, 2}, []int{10001, 20001, 30001, 60001, 70001, 80001, 3})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []float64{2.5111971756682676, -0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, 3.2, 7.9}, []float64{3.5111971756682676, 0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 4.2, 8.9})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{0, 0, 1, 1, 1, 1, 0}, []int{1, 1, 2, 2, 2, 2, 1})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{14, 10000, 20000, 30001, 40000, 50000, 60000, 70000, 80000, 90000, 100000}, []int{15, 10001, 20001, 30002, 40001, 50001, 60001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{1, 1, 1, 1}, []int{2, 2, 2, 2})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{2, 4, 8, 9, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8, 12}, []int{3, 5, 9, 10, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9, 13})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{9999, 7}, []int{10000, 8})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{1, 90001, -2, 0, -4, 5, -6, 7, -8, 9, -10, -6, 9}, []int{2, 90002, -1, 1, -3, 6, -5, 8, -7, 10, -9, -5, 10})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{2, 4, 100001, 8, 9999, 10, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 9, 8, 12, 8, 8}, []int{3, 5, 100002, 9, 10000, 11, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 10, 9, 13, 9, 9})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{10000, 20000, 30000, 7, 2, 40000, 60000, 80000, 2, 100002, -1, 2, 2}, []int{10001, 20001, 30001, 8, 3, 40001, 60001, 80001, 3, 100003, 0, 3, 3})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{3, -1, 6, 0, 10, 9, 6, -2, -7, 6}, []int{4, 0, 7, 1, 11, 10, 7, -1, -6, 7})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{10000, 20000, 40000, 70000, 2, 1, 100000, 9999, 60000, 60000}, []int{10001, 20001, 40001, 70001, 3, 2, 100001, 10000, 60001, 60001})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{2, 4, 100001, 8, 9999, 11, 20000, 12, 16, 18, 8, 8, 4, 90001, 8, 8, 12}, []int{3, 5, 100002, 9, 10000, 12, 20001, 13, 17, 19, 9, 9, 5, 90002, 9, 9, 13})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{40000, 70000, 60001, -10, 60000, -5, 7, 20000, 60000, 60001}, []int{40001, 70001, 60002, -9, 60001, -4, 8, 20001, 60001, 60002})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []int{20000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000}, []int{20001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{1, 40001, 49998, -2, 3, -4, 5, -6, 7, -8, 8, 9, -10, 7, 7}, []int{2, 40002, 49999, -1, 4, -3, 6, -5, 8, -7, 9, 10, -9, 8, 8})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []float64{-3.4, -2.0, -0.5, 1.0, 3.2, 5.9, -3.4}, []float64{-2.4, -1.0, 0.5, 2.0, 4.2, 6.9, -2.4})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{60001, 1, -2, 0, -4, 5, -6, 7, -8, 49999, -6, -4, 60000}, []int{60002, 2, -1, 1, -3, 6, -5, 8, -7, 50000, -5, -3, 60001})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []int{2, -2, 3, -4, 5, -6, -6, 7, -8, 9, -10, -10, 2}, []int{3, -1, 4, -3, 6, -5, -5, 8, -7, 10, -9, -9, 3})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{40000, 70000, 60001, -10, 60000, -5, 7, 20, 20000, 60000, 60001}, []int{40001, 70001, 60002, -9, 60001, -4, 8, 21, 20001, 60001, 60002})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []float64{-0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, -0.7414188614596702, 7.9, -0.694286281155515}, []float64{0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 0.2585811385403298, 8.9, 0.30571371884448495})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []float64{-0.694286281155515, 3.8, -2.1, 3.2, 7.9, -0.5, -0.5, -0.7414188614596702, 7.9, -0.694286281155515, 7.9, -0.5}, []float64{0.30571371884448495, 4.8, -1.1, 4.2, 8.9, 0.5, 0.5, 0.2585811385403298, 8.9, 0.30571371884448495, 8.9, 0.5})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []float64{-0.5, 3.8, -2.1, 1.5, 3.2, 7.34483500474661, -0.7414188614596702, 3.8, 1.5}, []float64{0.5, 4.8, -1.1, 2.5, 4.2, 8.34483500474661, 0.2585811385403298, 4.8, 2.5})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -8, -1, 9, -8, -8, 40000}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, -7, 0, 10, -7, -7, 40001})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{1, -2, -3, 3, -4, -1, -1, -6, 7, -8, 9, -10, -4, 3, -4}, []int{2, -1, -2, 4, -3, 0, 0, -5, 8, -7, 10, -9, -3, 4, -3})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{10000, 20000, 30000, 40000, 60000, 70000, 2, 100000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 3, 100001})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []float64{-3.4, -2.0, -0.5, 1.0, 3.2, -1.0, 5.9}, []float64{-2.4, -1.0, 0.5, 2.0, 4.2, 0.0, 6.9})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{-5, 100001, 70000, -3, -2, -1}, []int{-4, 100002, 70001, -2, -1, 0})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{-10, 10000, 20000, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000, 7, 6, 10000}, []int{-9, 10001, 20001, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001, 8, 7, 10001})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{10000, 20000, 30000, 40000, 60000, 70000, 2, 100000, 60000, 10000, 60000, 60000, 40000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 3, 100001, 60001, 10001, 60001, 60001, 40001})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{10000, 20000, 40000, 6, 70000, 59999, 2, 100000, 9999, 60000, 60000}, []int{10001, 20001, 40001, 7, 70001, 60000, 3, 100001, 10000, 60001, 60001})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []float64{1.5, 3.8, -2.1, 7.9, 3.8, 3.8}, []float64{2.5, 4.8, -1.1, 8.9, 4.8, 4.8})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{10000, 20000, 30000, 40000, 50000, 60000, 70000, 5, 90000, 90000, 100000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 70001, 6, 90001, 90001, 100001})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{6, 6}, []int{7, 7})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{7, 3, -1, 6, 0, 10, -5, 9, 60002, 0, -2, -7}, []int{8, 4, 0, 7, 1, 11, -4, 10, 60003, 1, -1, -6})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{2, 4, 30000, 4, 6, 10, 30001, 14, -5, 16, 8, 8, 4, 11, 8}, []int{3, 5, 30001, 5, 7, 11, 30002, 15, -4, 17, 9, 9, 5, 12, 9})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{-10, 70000, 7, 30000, 40000, 50000, 70000, 80000, 90000, 100000}, []int{-9, 70001, 8, 30001, 40001, 50001, 70001, 80001, 90001, 100001})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{-78, -17, 90, 16, -35, -6, -8, 4, 49, 40001}, []int{-77, -16, 91, 17, -34, -5, -7, 5, 50, 40002})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{69999, -5, 70000, -3, -2, -1}, []int{70000, -4, 70001, -2, -1, 0})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{0, 1, 1, 1, 0, 0, 0}, []int{1, 2, 2, 2, 1, 1, 1})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{-5, -4, -3, -2, -1, -2, -4}, []int{-4, -3, -2, -1, 0, -1, -3})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{-4, -3, -2}, []int{-3, -2, -1})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []float64{-3.4, -2.0, -0.5, 7.9, 7.0, 5.9, 6.4, 7.9}, []float64{-2.4, -1.0, 0.5, 8.9, 8.0, 6.9, 7.4, 8.9})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{20000, 20000, 7, 30000, 40000, 70000, 49999, 80000, 90000, 100000, 70000, 80001, 70000}, []int{20001, 20001, 8, 30001, 40001, 70001, 50000, 80001, 90001, 100001, 70001, 80002, 70001})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{-2, 3, -1, 90001, 0, 10, 20, -5, 1, -2, -7, 10, 3, 10, 10}, []int{-1, 4, 0, 90002, 1, 11, 21, -4, 2, -1, -6, 11, 4, 11, 11})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{2, 4, 30000, 4, 6, 8, 30001, 14, -5, 16, 8, 8, 4, 11, 8}, []int{3, 5, 30001, 5, 7, 9, 30002, 15, -4, 17, 9, 9, 5, 12, 9})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{20000, 7, 30000, 40000, 70000, 49999, 80000, 90000, 100000, 70000, 50000, 80001}, []int{20001, 8, 30001, 40001, 70001, 50000, 80001, 90001, 100001, 70001, 50001, 80002})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{10000, 20000, 10001, 30000, 40000, 60000, 70000, 29999, 2, 100000, -78, 60000, -6, 60000, 10000, 70000}, []int{10001, 20001, 10002, 30001, 40001, 60001, 70001, 30000, 3, 100001, -77, 60001, -5, 60001, 10001, 70001})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{-10, 10000, 20000, 30000, 40000, 50001, 60000, 70000, 79999, 2, 100000, 60000, 6, 60000, 20000, 20000}, []int{-9, 10001, 20001, 30001, 40001, 50002, 60001, 70001, 80000, 3, 100001, 60001, 7, 60001, 20001, 20001})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{10000, 20000, 30000, 40000, 60000, 70000, 2, 60001, 60000}, []int{10001, 20001, 30001, 40001, 60001, 70001, 3, 60002, 60001})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{3, -10, 10000, 20000, 30000, 40000, 50001, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000, 60000}, []int{4, -9, 10001, 20001, 30001, 40001, 50002, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001, 60001})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{10000, 1, 60000, 29999, 2, 60001, 100000, 60000, 60000, 60001}, []int{10001, 2, 60001, 30000, 3, 60002, 100001, 60001, 60001, 60002})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{20000, 20000, 7, 30000, 40000, 70000, 49999, 80000, 90000, 100000, 70000, 49999, 80001, 70000}, []int{20001, 20001, 8, 30001, 40001, 70001, 50000, 80001, 90001, 100001, 70001, 50000, 80002, 70001})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{1, -2, 3, -4, 5, -6, 7, -8, 8, 9}, []int{2, -1, 4, -3, 6, -5, 8, -7, 9, 10})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{-5, -2, -1}, []int{-4, -1, 0})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{3, -6, -1, 6, 0, 10, -5, 9, 0, -2, -7, 3, 6}, []int{4, -5, 0, 7, 1, 11, -4, 10, 1, -1, -6, 4, 7})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{-2, -1}, []int{-1, 0})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{10000, 30000, 20000, 30000, 40000, 90000, 60000, 70000, 12, 90000}, []int{10001, 30001, 20001, 30001, 40001, 90001, 60001, 70001, 13, 90001})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{1, 0, 0, 0, 1}, []int{2, 1, 1, 1, 2})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{19999, 6, 2, 20000, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 100000}, []int{20000, 7, 3, 20001, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 100001})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{0, 0, 1, 1, 0, 0, 0}, []int{1, 1, 2, 2, 1, 1, 1})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{7, 30000, 40000, 60000, 70000, 80000, 2, 100000, -8, 60000}, []int{8, 30001, 40001, 60001, 70001, 80001, 3, 100001, -7, 60001})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{10000, 20000, 30001, 40000, 60000, 70000, 29999, 2, 60001, 100000, 60000, 60001, 60001}, []int{10001, 20001, 30002, 40001, 60001, 70001, 30000, 3, 60002, 100001, 60001, 60002, 60002})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{4, 2, 4, 6, 8, 10, 12, 14, 16, 18, -6, 8, 8, 30000}, []int{5, 3, 5, 7, 9, 11, 13, 15, 17, 19, -5, 9, 9, 30001})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []int{10000, 40000, 20000, 40000, 60000, 70000, 80000, 90000, 99999}, []int{10001, 40001, 20001, 40001, 60001, 70001, 80001, 90001, 100000})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{2, 4, 6, 8, 10, 20000, 16, 18, 8, 4, 18, 2}, []int{3, 5, 7, 9, 11, 20001, 17, 19, 9, 5, 19, 3})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{1, -2, 3, -4, 5, -6, 7, -9, -8, 8, 9, -10, 7}, []int{2, -1, 4, -3, 6, -5, 8, -8, -7, 9, 10, -9, 8})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{10000, 20000, 40000, 60000, 70000, 80000, 2, 60000, 20000}, []int{10001, 20001, 40001, 60001, 70001, 80001, 3, 60001, 20001})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{-10, 10000, -5, 30000, 40000, 60000, 70000, 80000, 2, 100000, 60000, 6, 60000, 6}, []int{-9, 10001, -4, 30001, 40001, 60001, 70001, 80001, 3, 100001, 60001, 7, 60001, 7})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{20000, 20000, 7, 30000, 40000, 50000, 70000, 14, 90000, 100000, 70000, 50000, 80000}, []int{20001, 20001, 8, 30001, 40001, 50001, 70001, 15, 90001, 100001, 70001, 50001, 80001})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{5, 10000, 40000, 70000, 29999, 2, 60001, 100000, 60000, -5, 60000, 40000, 10000}, []int{6, 10001, 40001, 70001, 30000, 3, 60002, 100001, 60001, -4, 60001, 40001, 10001})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{20000, 20000, 7, 30000, 40000, 70000, 49999, 80000, 90000, 6, 100000, 70000, 80001, 7, 20000}, []int{20001, 20001, 8, 30001, 40001, 70001, 50000, 80001, 90001, 7, 100001, 70001, 80002, 8, 20001})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{1, -2, 3, -4, 5, -6, 7, -8, 8, 9, -10, 7, 3}, []int{2, -1, 4, -3, 6, -5, 8, -7, 9, 10, -9, 8, 4})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{100000, 20000, 100000, 30000, 40000, 60000, 29999, 70000, 60001, 2, 100000, 30000, 60000}, []int{100001, 20001, 100001, 30001, 40001, 60001, 30000, 70001, 60002, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []float64{-0.694286281155515, 4.488801273710582, -2.1, 3.2, 7.9, -0.5, -0.5, 3.2, -0.7414188614596702, 7.9, -0.694286281155515}, []float64{0.30571371884448495, 5.488801273710582, -1.1, 4.2, 8.9, 0.5, 0.5, 4.2, 0.2585811385403298, 8.9, 0.30571371884448495})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{10000, 49999, 20000, 30000, 40000, 60000, 70000, 14, 100001, 59999}, []int{10001, 50000, 20001, 30001, 40001, 60001, 70001, 15, 100002, 60000})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{40001, 10000, 20000, 30000, 40000, 60000, 70000, 99999, 2, 100000, 100000}, []int{40002, 10001, 20001, 30001, 40001, 60001, 70001, 100000, 3, 100001, 100001})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{100000, 20000, 100000, 30000, 40000, 60000, 29999, 70000, 60001, 2, 100000, 60000, 60000}, []int{100001, 20001, 100001, 30001, 40001, 60001, 30000, 70001, 60002, 3, 100001, 60001, 60001})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{100000, 6, 30000, 40000, 60000, 69999, 80000, 2, 100000}, []int{100001, 7, 30001, 40001, 60001, 70000, 80001, 3, 100001})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{0, 6}, []int{1, 7})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{-2, 3, -1, 6, 14, 0, 10, 20, -5, 1, -2, -7, 3, 10, 10}, []int{-1, 4, 0, 7, 15, 1, 11, 21, -4, 2, -1, -6, 4, 11, 11})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{10000, 1, 3, -4, 5, -6, 7, -8, 9, -10}, []int{10001, 2, 4, -3, 6, -5, 8, -7, 10, -9})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{10000, 20000, 29999, 40000, 60000, 70000, 2, 100000, 60000, 10000, 60000, 60000, 40000}, []int{10001, 20001, 30000, 40001, 60001, 70001, 3, 100001, 60001, 10001, 60001, 60001, 40001})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{1, -2, 3, -4, 5, -6, 7, -9, 8, 9, -10, -2, 8}, []int{2, -1, 4, -3, 6, -5, 8, -8, 9, 10, -9, -1, 9})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{20000, 20000, 30000, 40000, -3, 70000, 80000, 90000, 3, 40000}, []int{20001, 20001, 30001, 40001, -2, 70001, 80001, 90001, 4, 40001})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{-8, 40000, 5, 9, -2, 6, 5, 0, -1, -8, -78, 2, 9, -8}, []int{-7, 40001, 6, 10, -1, 7, 6, 1, 0, -7, -77, 3, 10, -7})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{7, 3, -1, 6, 0, 10, -5, 9, 60002, 0, -2, -7, 0, -5}, []int{8, 4, 0, 7, 1, 11, -4, 10, 60003, 1, -1, -6, 1, -4})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{1, 1, 0, 0, 0, 0}, []int{2, 2, 1, 1, 1, 1})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{6, 20000, 20000, 49999, 30000, 40000, 50000, 60000, 70000, 80000, 90000, 100000, 60000, 100000}, []int{7, 20001, 20001, 50000, 30001, 40001, 50001, 60001, 70001, 80001, 90001, 100001, 60001, 100001})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []float64{-2.0, -0.5, 1.0, 3.2, -0.5, -3.4}, []float64{-1.0, 0.5, 2.0, 4.2, 0.5, -2.4})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{1, 90001, 3, -4, -1, 5, -6, 7, -8, 9, -10, 19999, -10, 5}, []int{2, 90002, 4, -3, 0, 6, -5, 8, -7, 10, -9, 20000, -9, 6})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []int{10000, 20000, 10001, 30000, 40000, 60000, 70000, 29999, 2, 100000, -78, 60000, -6, 60000, 10000, 70000, 10000}, []int{10001, 20001, 10002, 30001, 40001, 60001, 70001, 30000, 3, 100001, -77, 60001, -5, 60001, 10001, 70001, 10001})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []int{2, 4, 20001, 100001, 8, 10, 20000, 12, 16, 18, 8, 8, 4, 8, 8, 8}, []int{3, 5, 20002, 100002, 9, 11, 20001, 13, 17, 19, 9, 9, 5, 9, 9, 9})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []int{100000, 20000, 40000, 60000, 80000, 80000, 2, 100000, 30000, 60000}, []int{100001, 20001, 40001, 60001, 80001, 80001, 3, 100001, 30001, 60001})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []int{2, 4, 30000, 4, 6, 8, 30001, 14, -5, 16, 8, 8, 4, 11, 8, -5}, []int{3, 5, 30001, 5, 7, 9, 30002, 15, -4, 17, 9, 9, 5, 12, 9, -4})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []int{2, 4, 7, 8, 10, 20000, 16, 18, 8, 4, 18}, []int{3, 5, 8, 9, 11, 20001, 17, 19, 9, 5, 19})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []int{10000, 20000, 59999, 40000, 70000, 2, 1, 100001, 9999, 60000, 100000}, []int{10001, 20001, 60000, 40001, 70001, 3, 2, 100002, 10000, 60001, 100001})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []int{2, -2, 3, 3, -4, 5, 6, -6, -8, 9, -10, 9}, []int{3, -1, 4, 4, -3, 6, 7, -5, -7, 10, -9, 10})
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []int{50001, -3, 6, 2, 20000, 49999, 30000, 12, 50000, 50001, -8, 60000, 70000, 80000, 100000}, []int{50002, -2, 7, 3, 20001, 50000, 30001, 13, 50001, 50002, -7, 60001, 70001, 80001, 100001})
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []int{1, 1, 1, 0, 0, 1}, []int{2, 2, 2, 1, 1, 2})
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []int{6, 2, 19999, 49999, 30000, 40000, 50000, -6, 60000, 70000, 80000, 100000, 49999}, []int{7, 3, 20000, 50000, 30001, 40001, 50001, -5, 60001, 70001, 80001, 100001, 50000})
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []int{-5, -4, -3, 1, -2}, []int{-4, -3, -2, 2, -1})
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []int{100000, 20000, 30000, 40000, 60000, 80000, 2, 100000}, []int{100001, 20001, 30001, 40001, 60001, 80001, 3, 100001})
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []int{10000, 20000, 30000, 40000, 50000, 60000, 80000, 2, 80000, 90000, 100000, 80000}, []int{10001, 20001, 30001, 40001, 50001, 60001, 80001, 3, 80001, 90001, 100001, 80001})
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []float64{-2.0, -0.5, 1.0, -0.5135530221691029, 3.2, 5.9, 8.6}, []float64{-1.0, 0.5, 2.0, 0.4864469778308971, 4.2, 6.9, 9.6})
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []float64{-0.5, 8.6, 5.9}, []float64{0.5, 9.6, 6.9})
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []int{2, -1, 3, -4, 5, -6, 90001, -8, 9, -10, -8}, []int{3, 0, 4, -3, 6, -5, 90002, -7, 10, -9, -7})
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []int{1, -2, 3, -4, 5, -6, 7, -8, 8, 9, 90000, 7, -2}, []int{2, -1, 4, -3, 6, -5, 8, -7, 9, 10, 90001, 8, -1})
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []float64{-0.694286281155515, -0.5, 8.6}, []float64{0.30571371884448495, 0.5, 9.6})
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []int{-4, 1, 0, -1, -1, -1}, []int{-3, 2, 1, 0, 0, 0})
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []int{20000, 20000, 7, -10, 40000, 70000, 49999, 80000, 90000, 100000, 70000, 50000, 80001, 70000}, []int{20001, 20001, 8, -9, 40001, 70001, 50000, 80001, 90001, 100001, 70001, 50001, 80002, 70001})
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []int{2, 4, 30000, 4, 6, 8, 10, 30001, 14, -5, 16, 8, 9, 4, 11, 8}, []int{3, 5, 30001, 5, 7, 9, 11, 30002, 15, -4, 17, 9, 10, 5, 12, 9})
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []int{1, 40001, 49998, -2, 3, -4, 5, -6, 7, -8, 8, 9, -10, 7, 7, 8}, []int{2, 40002, 49999, -1, 4, -3, 6, -5, 8, -7, 9, 10, -9, 8, 8, 9})
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []float64{-3.4, -2.0, -0.5, 1.0, 3.2, 5.9, 7.9, 7.9}, []float64{-2.4, -1.0, 0.5, 2.0, 4.2, 6.9, 8.9, 8.9})
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []int{20000, 30000, 90000, 50000, 40000, 70000, 80000, 2, 40000}, []int{20001, 30001, 90001, 50001, 40001, 70001, 80001, 3, 40001})
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
}
