package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

// sumTerms adds the terms xs[i] * x^i left to right, in doubles.
func sumTerms(xs []float64, x float64) float64 {
	sum := 0.0
	for i, coeff := range xs {
		sum += coeff * math.Pow(x, float64(i))
	}
	return sum
}

// bracketsZero reports whether the sum of the terms at x - d and at x + d
// have opposite signs, or one of them is 0, with d = 1e-6 * max(1, |x|):
// then a zero lies within d of x, even when the rounding errors of the sum
// exceed the tolerance.
func bracketsZero(xs []float64, x float64) bool {
	if math.IsNaN(x) || math.IsInf(x, 0) {
		return false
	}
	d := 1e-6 * math.Max(1, math.Abs(x))
	below := sumTerms(xs, x-d)
	above := sumTerms(xs, x+d)
	if below == 0 || above == 0 {
		return true
	}
	return (below < 0 && above > 0) || (below > 0 && above < 0)
}

func check(t *testing.T, c int, xs []float64, expected float64) {
	t.Helper()
	got := FindZero(slices.Clone(xs))
	value := sumTerms(xs, got)
	// The negated comparison also rejects NaN.
	if !(math.Abs(value) <= 1e-4) && !bracketsZero(xs, got) {
		t.Fatalf("case %d: FindZero(%v) = %v, where the sum of the terms is %v; expected a zero, such as %v", c, xs, got, value, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []float64{-10.0, -2.0}, -5.0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []float64{-3.0, -6.0, -7.0, 7.0}, 1.6679422344071086)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []float64{8.0, 3.0}, -2.6666666666666665)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []float64{-10.0, -8.0}, -1.25)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []float64{-3.0, 6.0, 9.0, -10.0}, 0.3763741272657057)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []float64{10.0, 7.0, 3.0, -3.0}, 2.4815587522079756)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []float64{8.0, -2.0, -10.0, -5.0, 3.0, 1.0, -2.0, -6.0}, 0.7057115511709099)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []float64{1.0, -7.0, -8.0, 2.0}, 0.12543848593595794)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []float64{1.0, 1.0}, -1.0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []float64{-9.0, 4.0, 7.0, -7.0, 2.0, -8.0}, -0.8164280553160108)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []float64{10.0, 9.0, 1.0, 8.0, -4.0, -8.0}, -1.2766986846872457)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []float64{-3.0, -1.0}, -3.0)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []float64{-3.0, -7.0}, -0.42857142857142855)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []float64{-2.0, 4.0, 10.0, 1.0, -5.0, 1.0, 1.0, -4.0}, 0.2908351937976529)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []float64{10.0, -8.0, 9.0, 10.0, -5.0, 7.0}, -1.07310389015689)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []float64{-5.0, 4.0, 2.0, -2.0}, -1.4836825707186396)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []float64{1.0, -9.0, -3.0, -9.0}, 0.10615823036409335)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []float64{2.0, -2.0, -8.0, -4.0, 8.0, 1.0}, 1.190784602236192)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []float64{10.0, 5.0, 2.0, 10.0}, -0.8933423025111595)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []float64{-6.0, -2.0, -6.0, -3.0, 7.0, 7.0, -2.0, 8.0}, 0.960070610877989)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []float64{8.0, 2.0, 1.0, -3.0, -6.0, 6.0, 5.0, -8.0}, 1.1312650071522643)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []float64{-7.0, -6.0}, -1.1666666666666667)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []float64{3.0, 9.0, -8.0, 2.0}, -0.26616881903379663)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []float64{9.0, 4.0, 6.0, -2.0, 7.0, -10.0, -7.0, 7.0}, -1.2858021693375896)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []float64{10.0, 1.0, -7.0, -1.0, 3.0, -5.0}, 1.0328693958196171)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []float64{-10.0, -2.0, 6.0, -5.0, 6.0, -7.0, 10.0, -1.0}, -0.7015198788268473)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []float64{-6.0, 1.0, -5.0, 7.0}, 1.1949840263103098)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []float64{9.0, 1.0}, -9.0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []float64{-10.0, -7.0, 1.0, -1.0, -3.0, -9.0, -3.0, 8.0}, 1.5114667445873764)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []float64{-8.0, 5.0}, 1.6)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []float64{7.0, -6.0}, 1.1666666666666667)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []float64{5.0, 7.0, -5.0, -2.0}, -0.5472144844465354)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []float64{-4.0, 7.0, -4.0, -1.0, 2.0, 10.0, 1.0, 4.0}, 0.6221469265945829)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []float64{-7.0, -3.0, -3.0, -8.0, 1.0, -10.0, 8.0, 7.0}, -2.004351767658384)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []float64{8.0, -3.0, -10.0, -8.0}, 0.6355658373975246)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []float64{-3.0, -8.0}, -0.375)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []float64{1.0, -8.0}, 0.125)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []float64{-2.0, 5.0, -4.0, 7.0}, 0.4360396215500477)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []float64{8.0, 8.0, 5.0, -3.0}, 2.902142910961136)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []float64{3.0, -4.0, -7.0, -7.0, 3.0, 1.0, 3.0, 3.0}, 0.3945686794027269)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []float64{-9.0, 10.0, 10.0, -7.0, -9.0, 2.0, 1.0, -7.0}, -1.0938426014292066)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []float64{-4.0, -4.0, 7.0, 4.0}, -0.5930703238279362)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []float64{3.0, -5.0, -2.0, 4.0}, 0.651387813458446)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []float64{-8.0, 4.0, 7.0, -7.0}, -0.9312933493196134)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []float64{10.0, 7.0}, -1.4285714285714286)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []float64{-8.0, -3.0}, -2.6666666666666665)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []float64{3.0, 5.0, 5.0, -4.0}, 2.0420076280017767)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []float64{-9.0, -5.0, 2.0, -10.0, 2.0, -2.0, 4.0, -1.0}, -0.6912828061190064)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []float64{7.0, 5.0, -6.0, -4.0, -1.0, -4.0, -9.0, 8.0}, -0.7303538546846042)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []float64{1.0, -9.0}, 0.1111111111111111)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []float64{8.0, 5.0}, -1.6)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []float64{-9.0, 6.0, -8.0, -5.0}, -2.408522928295524)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []float64{9.0, -8.0}, 1.125)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []float64{2.0, -7.0, 8.0, -3.0}, 0.6666666532827593)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []float64{8.0, 8.0, 6.0, 1.0, -2.0, -4.0, 1.0, -3.0}, 1.2670063990533957)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []float64{2.0, -6.0, 10.0, -1.0, 4.0, 1.0}, -4.721426613958775)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []float64{-10.0, 4.0}, 2.5)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []float64{-8.0, 7.0}, 1.1428571428571428)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []float64{6.0, -2.0, -6.0, 1.0}, 0.9066403799501622)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []float64{-3.0, 1.0}, 3.0)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []float64{-5.0, 4.0, 7.0, -1.0, 9.0, 10.0}, 0.5266727586362528)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []float64{7.0, -1.0}, 7.0)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []float64{-6.0, -2.0}, -3.0)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []float64{-7.0, 7.0}, 1.0)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []float64{-2.0, -1.0, 9.0, -4.0}, -0.3903882210991383)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []float64{-4.0, 10.0, -2.0, 6.0, 5.0, -2.0}, 0.3859218130812834)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []float64{-8.0, 10.0}, 0.8)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []float64{-2.0, -9.0, -10.0, 1.0, -6.0, 10.0, -2.0, -5.0}, -1.901648978305854)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []float64{7.0, 3.0, 7.0, -10.0, -7.0, -8.0, -6.0, 7.0}, -1.1438701575748802)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []float64{1.0, 8.0}, -0.125)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []float64{3.0, -6.0, -9.0, -1.0}, 0.3303230498267381)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []float64{-9.0, 1.0, -4.0, -3.0, -7.0, 1.0}, 7.473522339226053)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []float64{9.0, -6.0, -3.0, -5.0, -5.0, 3.0, -10.0, -5.0}, 0.6800906584848322)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []float64{3.0, -3.0, -2.0, -5.0, -7.0, 2.0}, 0.5000000002574285)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []float64{5.0, -3.0}, 1.6666666666666667)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []float64{4.0, 1.0, -1.0, -3.0}, 1.091414272383764)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []float64{-10.0, -4.0, 2.0, 1.0}, 2.117942271455217)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []float64{-8.0, -2.0, 1.0, 10.0, 6.0, 2.0}, 0.8199922739620269)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []float64{-10.0, -7.0, -2.0, -5.0, 8.0, -2.0}, -0.7751167178723505)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []float64{-7.0, 9.0}, 0.7777777777777778)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []float64{1.0, 1.0, 3.0, 9.0, 6.0, -7.0, 2.0, 8.0}, -1.0796475563152408)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []float64{-2.0, -9.0, 3.0, -10.0}, -0.2000001230542504)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []float64{1.0, 3.0, -8.0, 1.0}, -0.21122096950972186)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []float64{-7.0, -1.0, 6.0, -1.0, 3.0, 1.0}, -3.6929551973151455)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []float64{-1.0, 7.0, -6.0, -4.0, 3.0, 2.0, -5.0, 9.0}, 0.1700721777911341)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []float64{2.0, 7.0, -10.0, -1.0, -1.0, -4.0}, -0.2187870224956706)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []float64{8.0, 9.0, 10.0, 1.0, 4.0, 4.0, 4.0, -4.0}, 2.018535319876459)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []float64{-5.0, -8.0, -1.0, 6.0, 10.0, 9.0, 1.0, -8.0}, -0.7318775289282917)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []float64{-1.0, -3.0, -4.0, -6.0}, -0.4203806159365355)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []float64{-9.0, -3.0}, -3.0)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []float64{9.0, -8.0, 4.0, 3.0, 10.0, 8.0, -4.0, 2.0}, -1.2079210931679463)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []float64{2.0, -3.0, -6.0, 10.0, -10.0, -7.0, 3.0, -3.0}, 0.4243726070846436)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []float64{6.0, 4.0, -9.0, 7.0}, -0.5456791535804649)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []float64{-7.0, 4.0, -6.0, 4.0}, 1.5720203886659294)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []float64{4.0, 9.0, 6.0, 3.0, 7.0, 4.0}, -1.4282609139932103)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []float64{5.0, 4.0, -2.0, -3.0}, 1.3137955382283977)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []float64{6.0, 5.0, 10.0, -3.0, -2.0, 4.0}, -1.3557374680626677)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []float64{-1.0, -3.0}, -0.3333333333333333)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []float64{1.0, 1.0, 7.0, -8.0, -6.0, -6.0}, 0.6961120651027431)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []float64{5.0, 10.0, -3.0, 1.0}, -0.4350015266201541)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []float64{1.0, -20.0, 156.0, -864.0, 2667.0, -4392.0, 3744.0, -1440.0}, 0.08765110993608646)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []float64{0.0, 2.0}, 0.0)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []float64{-1.0, -1.0, 1.0, 1.0}, -1.0)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []float64{1.0, -1.0, 0.0, 1.0}, -1.3247187886152572)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []float64{6.0, -1.0, 2.0, 1.0, -3.0, 1.0}, -1.187718733839051)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []float64{-1.0, 10.0, 1.0, 1.0}, 0.09892473118279571)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []float64{-1.0, -36.0, 6.0, -1440.0, 1.0, 1.0}, -0.026880431062172767)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []float64{3744.0, 1.0, 0.0, 2.0}, -12.310957080300778)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []float64{1.0, -20.0, 156.0, -864.0, 2667.0, -4391.0, 3743.0, -1440.0}, 0.0876518285627503)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []float64{1.0, -20.0, 156.0, -864.0, 2667.0, -4391.0, 3743.0, -4.0, -1440.0, -4391.0}, 0.08765955480418011)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []float64{0.0, -36.0, 0.0, 54.0, 7.0, 54.0}, 0.0)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []float64{-3.0, 2.0}, 1.5)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []float64{0.0, -36.0, 0.0, -3.0, 7.0, 54.0}, 0.0)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []float64{-20.0, 156.0, -864.0, 2667.0, -4391.0, 3743.0, -4.0, -1440.0, -1440.0, -4391.0}, -1.2319217662490156)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []float64{6.0, 1.0, -1.0, 2.0, 1.0, -3.0, -4.0, 1.0}, -1.0427678679212786)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []float64{6.0, 1.0, -1.0, 2.0, 1.0, -2.0, -4.0, 1.0}, -1.0000000433947065)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []float64{0.0, 0.0, 6.0, -1.0}, 0.0)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []float64{0.0, -36.0, 0.0, -4.0, 7.0, 54.0}, 0.0)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []float64{2667.0, 6.0, 1.0, -1.0, -2.0, -4.0, 1.0, -1.0}, 3.013477073559148)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []float64{0.0, -1.0, -36.0, 6.0, -1440.0, 1.0, 1.0, -36.0}, 0.0)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []float64{6.0, -1.0, -4392.0, 2.0, 1.0, -3.0, 1.0, 1.0}, 5.25961050782721)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []float64{-36.0, -20.0, 6.0, -1440.0, 1.0, 1.0}, -0.2752700060363878)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []float64{2.0, 5.0, -36.0, 1.0, 54.0, 7.0}, -0.1789964601028071)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 124, []float64{0.0, -36.0, 0.0, 4.0, -4.0, 7.0, 54.0, 7.0}, 0.0)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []float64{-36.0, 6.0, 6.0, -1441.0}, -0.2956779104314713)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []float64{0.0, -1.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []float64{2667.0, 6.0, 1.0, -1.0, 1.0, -1.0}, 5.035609876270756)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []float64{0.0, 6.0, -1440.0, 1.0, 1.0, -36.0}, 0.0)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []float64{-36.0, 6.0, -1440.0, -36.0}, -40.00479101796987)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 131, []float64{6.0, 1.0, -1.0, 1.0, -3.0, -4.0, 1.0, 6.0}, -0.9679272934146625)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []float64{-4392.0, -1.0, 6.0, -2.0}, -12.059193544116292)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []float64{2667.0, 6.0, 1.0, -1.0, -2.0, 1.0, -1.0, 2667.0}, -0.999571390253503)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []float64{6.0, -1.0, 2.0, 1.0, -3.0, 3744.0}, -0.279583081619898)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []float64{1.0, -1.0, 0.0, -1441.0}, 0.08592245940460468)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []float64{-4.0, -1.0, 0.0, 1.0}, 1.7963219840368871)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []float64{0.0, -1.0, 1.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []float64{-4392.0, -20.0, 6.0, 4.0}, 9.993842479732482)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []float64{1.0, 2.0}, -0.5)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []float64{6.0, -1.0, -4392.0, 2.0, 1.0, 3743.0, 1.0, 1.0}, 1.0539274665497185)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []float64{5.0, 10.0, 7.0, 10.0, -3.0, 1.0}, -0.5222723524388438)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 143, []float64{1.0, -20.0, 156.0, -864.0, 2667.0, -4392.0, 3743.0, -1440.0}, 0.08765104090435215)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []float64{0.0, -1.0, -36.0, 6.0, -1440.0, 1.0, 1.0, -36.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []float64{-3.0, 6.0, -2.0, 6.0}, 0.4698598482945698)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 148, []float64{1.0, -1.0, 10.0, 1.0}, -10.10871065774252)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []float64{-3.0, 6.0, -2.0, 6.0, -2.0, -2.0}, 0.4908906634053691)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
	check(t, 150, []float64{6.0, -2.0, 2.0, 1.0, -3.0, 3744.0}, -0.28204015546382133)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 153, []float64{6.0, -1.0, -4392.0, 2.0, 1.0, 1.0, 1.0, 6.0}, 3.6952282777127046)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []float64{6.0, 2.0, 1.0, -3.0, 1.0, 2.0}, -1.7050011720152574)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []float64{0.0, -36.0, 0.0, -4.0, -5.0, 7.0, 54.0, -36.0}, 0.0)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []float64{0.0, -36.0, 0.0, -3.0, -5.0, 7.0, 54.0, -36.0}, 0.0)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 157, []float64{-36.0, -19.0, 6.0, -1440.0, 3743.0, 1.0}, -0.23739246939517453)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []float64{5.0, 10.0, 1.0, 1.0}, -0.5128118794785461)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 160, []float64{6.0, 2.0, 1.0, -3.0, 1.0, 1.0}, -2.4337642991974264)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []float64{6.0, -36.0}, 0.16666666666666666)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []float64{-1.0, -4391.0, -1440.0, 0.0, 0.0, -4391.0}, -0.00022775556742004268)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 166, []float64{0.0, -4.0, 0.0, -4.0, 6.0, 54.0}, 0.0)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []float64{2.0, 7.0, -36.0, 0.0, 54.0, 7.0}, -0.15960655634153423)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []float64{6.0, -1.0, -4392.0, 2.0, 1.0, 0.0, 1.0, 6.0}, 3.7038807193975494)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []float64{7.0, -1.0, -4392.0, 2.0, 1.0, 0.0, 1.0, 6.0}, 3.7038682771815767)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []float64{0.0, -3.0, 4.0, 7.0, 54.0, -36.0}, 0.0)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []float64{6.0, 10.0, 1.0, -1.0, 2.0, 1.0, 1.0, -2.0, -4.0, 1.0}, -0.725666737291203)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []float64{2667.0, 6.0, 1.0, -1.0, -2.0, 1.0, 0.0, 2667.0}, -0.9996249061964145)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 174, []float64{-20.0, 156.0, 7.0, -3.0, -4391.0, 3743.0, -4.0, -1440.0, -1440.0, -4391.0}, 0.13592995267624453)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []float64{6.0, 5.0, 10.0, 7.0, 10.0, -3.0, -37.0, 1.0}, -0.7997218514303636)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []float64{6.0, 1.0, -1.0, -864.0, 1.0, -36.0, -2.0, -4.0}, 0.1923322178554387)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []float64{7.0, -1.0, -4392.0, -19.0, 1.0, 0.0, 1.0, 6.0}, 3.717098467380883)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []float64{0.0, 2.0, 0.0, 1.0, 54.0, 7.0}, 0.0)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 180, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []float64{0.0, -3.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []float64{1.0, -2.0, 3.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 0.7470540755685257)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0}, 0.17509038597365037)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []float64{-2.0, -5.0, -10.0, -17.0, -26.0, -37.0}, -0.5459242539281914)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []float64{2.0, 5.0, 10.0, 17.0, 26.0, 37.0}, -0.5459242539281914)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []float64{0.0, 2.0, 0.0, 3.0, 0.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.729149434497905)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 193, []float64{0.0, 0.0, -1186740000.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []float64{1.0, -2.0, 3.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -11.0}, 0.7327024614607108)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []float64{1.0, 3.0, 10.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 1.113014636061806)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []float64{1.0, 3.0, 10.0, -4.0, 4.0, 8.0, 2.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 1.1816808514865689)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 198, []float64{2.0, 5.0, 17.0, 26.0, 4.0, 4.0}, -0.5739001515549846)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []float64{2.0, 5.0, 10.0, 17.0, 26.0, 17.0}, -0.9248819991566677)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
	check(t, 200, []float64{3.0, 5.0, 17.0, 26.0, 4.0, 4.0}, -0.6527869018674961)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []float64{2.0, 5.0, -6.0, 26.0, 4.0, 4.0}, -0.2484578818328632)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []float64{9450000.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.898489322406963)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []float64{9450000.0, 9.0, -7.0, 3.0, 2.0, 8.0, 1.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.897891162989776)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []float64{5.0, 17.0, 26.0, 3.0, 4.0, 4.0}, -1.8906678814142326)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []float64{9450000.0, 9.0, 9450000.0, -7.0, 3.0, 2.0, 6.0, 8.0, 2.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.902387859881303)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []float64{2.0, 5.0, 10.0, 17.0, 26.0, 37.0, 10.0, 2.0}, -0.5796651080897091)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 208, []float64{9450000.0, 9.0, 3.0, 2.0, 8.0, 2.0, -4.0, -8.0, -10.0, 6.0, -1.0, 5.0}, -3.665723089670468)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []float64{-2.0, -5.0, -10.0, -17.0}, -0.4833255278784593)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 211, []float64{2.0, 2.0, 26.0, 3.0, 4.0, 4.0}, -2.094796793706258)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []float64{9450000.0, 9.0, -7.0, 3.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.897688242113599)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []float64{1.0, -2.0, 4.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -11.0}, 0.8210131082675783)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.729154043920292)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []float64{5.0, 17.0, 26.0, 3.0, 4.0, 26.0, 4.0, 26.0}, -0.6899567475717312)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []float64{9450000.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 7.0, 5.0, -1.0, 9450000.0}, -1.0000001953601731)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []float64{9450000.0, 9.0, -7.0, 3.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, 17.0, -1.0}, 17.3124550475086)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []float64{-1.0, -3.0, 1.0, -3.0}, -0.2836797141610737)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 220, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, 5.0, -1.0, 9450000.0}, -0.9999998697597553)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []float64{0.0, 2.0, -630000.0, 3.0, 0.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, -0.9226778791152658)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0}, -1.0)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []float64{26.0, -2.0, 4.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -11.0}, 1.166730084177469)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 226, []float64{-2.0, -5.0, -11.0, -17.0}, -0.5178219626443163)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []float64{9450000.0, -2.0, -7.0, 3.0, 2.0, 8.0, 1.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.897890240743194)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []float64{0.0, 0.0, 0.0, -4.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []float64{26.0, 1.0, 3.0, -4.0, 5.0, -10.0, 7.0, 21000.0, -8.0, 9.0, -10.0, 26.0}, -0.3853553170647028)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []float64{1.0, 3.0, 10.0, -4.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0}, -0.7646575582441326)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []float64{-5.0, 26.0, 1.0, 3.0, -10.0, -4.0, 5.0, -10.0, 7.0, 21000.0, -8.0, 9.0, -10.0, 26.0}, 0.19038947452065735)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []float64{9.0, -6.0, 4.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, -0.9284016805579992)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []float64{1.0, -630000.0, 3.0, -4.0, 5.0, -10.0, 7.0, -8.0, -8.0, 9.0, -10.0, 26.0}, 1.5873015873015873e-06)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []float64{9.0, -6.0, -8.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, -0.8486830407749522)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []float64{9450000.0, 6.0, 9.0, 8.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 7.0, 5.0, -1.0, 9450000.0}, -1.0000000732600918)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []float64{1.0, 3.0, 10.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, 9.0, -10.0, 9.0}, -1.1221055003177514)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []float64{9450000.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 7.0, -22.0, -1.0, 9450000.0}, -1.000000415140824)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []float64{9.0, -6.0, -8.0, 2.0, -630000.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0, 10.0, -8.0}, 0.06079481887265221)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []float64{1.0, -630000.0, 3.0, -4.0, 5.0, -10.0, 7.0, -8.0, -8.0, 9.0, -10.0, 26.0, 5.0, -10.0}, 1.5873015873015873e-06)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []float64{2.0, 5.0, 10.0, 26.0, 37.0, 10.0}, -2.9061917837411917)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []float64{26.0, 1.0, 3.0, -4.0, 4.0, -10.0, 7.0, 21000.0, -8.0, 9.0, -10.0, 26.0}, -0.38530897935358976)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []float64{1.0, 3.0, 10.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, -8.0, -8.0}, 0.9387715798839086)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []float64{0.0, 2.0, 0.0, 2.0, 0.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []float64{9450000.0, 9.0, -7.0, 3.0, 2.0, 1.0, -4.0, 6.0, 5.0, -1.0}, 7.14926290058329)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []float64{9.0, -7.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1186740000.0, -1.0}, 0.09570808786613672)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []float64{9450000.0, -2.0, -7.0, 3.0, 2.0, 8.0, 1.0, -2.0, -4.0, 6.0, 5.0, -1.0}, 6.027365935970987)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0, 9.0, 6.0}, -1.0000000244201048)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []float64{1.0, -2.0, 4.0, -4.0, 5.0, 7.0, -8.0, 9.0}, -0.8908393230030833)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []float64{1.0, 3.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -11.0, -6.0}, -0.23241393638551022)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
	check(t, 250, []float64{5.0, 10.0, 17.0, 26.0, 37.0, 10.0, 2.0, 2.0}, -1.9689693015892136)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []float64{-10.0, 10.0, 0.0, -83.0, 0.0, 0.0, 0.0, 1.0}, 3.011631720480615)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []float64{1.0, 3.0, 4.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, 9.0, -10.0, 8.0}, -1.1084579746969052)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []float64{-300.0, -6.0, 4.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, 1.2745307907851684)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 2.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0}, -0.9999999918599795)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []float64{-11.0, 5.0, 10.0, 17.0, 26.0, 17.0}, 0.534706246036787)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []float64{-2.0, -5.0, -10.0, -17.0, -26.0, -1186740000.0, -37.0, -1186740000.0}, -0.017440952634088524)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []float64{9.0, -6.0, 21000.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, -2.344060747978516)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []float64{2.0, 5.0, 26.0, 37.0, 10.0, 2.0}, -0.7469291874230286)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0, -1.0, 2.0}, -1.1945763425538987)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []float64{1.0, 3.0, 10.0, -4.0, 5.0, 8.0, 2.0, -6.0, 7.0, -8.0, 9.0, -9.0}, 1.2179657600280238)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []float64{2.0, 5.0, 10.0, 17.0, 26.0, 37.0, 26.0, 2.0}, -11.482057030882961)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []float64{0.0, -78840000.0, 0.0, 3.0, 0.0, 4.0, 26.0, 5.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []float64{2.0, 5.0, -6.0, 26.0, -630000.0, 4.0}, -0.04101613212295667)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []float64{1.0, -2.0, 4.0, -4.0, 5.0, -6.0, 7.0, 9.0, -11.0, -4.0}, 0.9652944878329875)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []float64{9450000.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 6.0, 5.0, -1.0, 6.0, -10.0}, 2.9360469310675854)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []float64{-2.0, -5.0, -10.0, 6.0, -17.0, -26.0, -1186740000.0, -37.0, -1186740000.0, -1186740000.0}, -1.4655712173592748)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []float64{-2.0, -5.0, -4.0, -10.0, -17.0, -37.0}, -0.4079231066606431)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 37.0, 10.0, 2.0, 10.0}, -0.07366840251514217)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []float64{9450000.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 6.0, 5.0, -1.0, 9450000.0}, -1.0000001872201598)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []float64{0.0, 0.0, 0.0, 2.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 271, []float64{5.0, 17.0, 26.0, 3.0, 4.0, -6.0, 26.0, 4.0, 26.0, 26.0}, -1.4908516055875025)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []float64{2.0, 6.0, 17.0, 26.0, 4.0, 4.0}, -0.5154673591639428)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []float64{17.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 7.0, -22.0, -1.0, 9450000.0}, -0.3604592161872438)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []float64{0.0, 1.0, 2.0, -3.0, -630000.0, 3.0, 0.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []float64{9.0, -6.0, 20999.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, -2.3440476479552648)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []float64{2.0, 5.0, 10.0, 17.0, -7.0, 37.0}, -0.3960021902905575)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []float64{-300.0, -6.0, 2.0, 2.0, 8.0, -4.0, -10.0, -6.0, 6.0, 5.0, -1.0, 8.0}, 1.3781133167668724)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []float64{1.0, 3.0, 80.0, -4.0, 5.0, 8.0, 2.0, -6.0, 7.0, -8.0, 9.0, -9.0}, 1.3992023469925534)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []float64{9450000.0, 6.0, 9.0, -7.0, 4.0, 2.0, 8.0, 2.0, -4.0, -10.0, 7.0, -22.0, -1.0, 9450000.0}, -1.0000004232808333)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []float64{26.0, 6.0, 1.0, 3.0, -4.0, 5.0, -6.0, 7.0, -1186740000.0, 21000.0, -8.0, 9.0, -10.0, 21000.0}, -0.10995065356385858)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []float64{0.0, 2.0, 0.0, 3.0, -4.0, 0.0, 4.0, 8.0, 5.0, -5.0, 0.0, -5.0}, 0.0)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []float64{0.0, 0.0, 2.0, 0.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -6.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0}, 1.24639971101275)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []float64{26.0, 1.0, 2.0, 80.0, -4.0, 5.0, 8.0, 2.0, -6.0, 7.0, -8.0, 9.0, -9.0, -8.0}, -2.061094622289427)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 286, []float64{1.0, 3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 1.0273102504113836)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []float64{5.0, 10.0, 17.0, 37.0, 26.0, 2.0}, -0.641380217817809)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []float64{9450000.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -78840000.0, 6.0, 5.0, -1.0, 9450000.0}, -1.699958805224867)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []float64{26.0, -2.0, 4.0, -4.0, 5.0, -6.0, -26.0, -8.0, 9.0, -11.0}, 0.9393895300020506)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []float64{1.0, 10.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0}, -0.09668465417043581)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 292, []float64{27.0, 1.0, 3.0, -4.0, 4.0, -10.0, 7.0, 21000.0, -9.0, 9.0, -10.0, 26.0}, -0.38737619446311455)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []float64{2.0, 10.0, 26.0, 4.0, 37.0, 10.0}, -3.7597274923300157)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []float64{-630000.0, 3.0, -4.0, 5.0, -11.0, 7.0, -8.0, -8.0, 9.0, -10.0, 37.0, 26.0}, 2.4077116560402225)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []float64{0.0, 2.0, 0.0, 3.0, -4.0, 0.0, 4.0, 8.0, 5.0, -5.0, 0.0, -5.0, -5.0, 3.0}, 0.0)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []float64{1.0, 3.0, 10.0, -9.0, -4.0, 5.0, -6.0, 3.0, 7.0, -8.0, 9.0, -10.0}, 1.0194917057335786)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []float64{0.0, -37.0, -78840000.0, 0.0, 3.0, 0.0, 4.0, 26.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []float64{2.0, 3.0, 4.0, 4.0}, -0.8253145957454253)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []float64{-2.0, -7.0, 3.0, 2.0, 8.0, 1.0, -2.0, -4.0, 5.0, -1.0}, -0.2573697512579964)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
	check(t, 300, []float64{9450000.0, 5.0, 9.0, 3.0, 2.0, 8.0, 2.0, -4.0, 3.0, -8.0, -10.0, 6.0, -1.0, 5.0}, -2.9872853665027503)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []float64{-630000.0, 2.0, -630000.0, 3.0, 0.0, 4.0, 0.0, 5.0}, 10.476754533045337)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []float64{1.0, 3.0, 80.0, -4.0, 17.0, 8.0, 2.0, -6.0, 7.0, -8.0, 9.0, -9.0}, 1.432399620368445)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0, 2.0, -6.0}, 1.148637756878802)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []float64{2.0, -6.0, 26.0, 4.0, 4.0, 4.0}, -2.1353397737473174)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 306, []float64{1.0, 4.0, -4.0, 7.0, -8.0, 9.0}, -0.19528378809233582)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []float64{-2.0, -5.0, -10.0, 6.0, -17.0, -26.0, -1186740000.0, -37.0, -1186740000.0, -1186740000.0, -26.0, -1186740000.0}, -0.9999999990169147)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 37.0, 10.0, 2.0, 20999.0}, -0.07366837560225578)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []float64{0.0, 2.0, 0.0, 0.0, 3.0, -4.0, 0.0, 4.0, 8.0, 5.0, -5.0, 0.0, -5.0, -5.0, 27.0, 3.0}, 0.0)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 26.0, 0.0, 0.0, 0.0, 0.0, 1.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []float64{3.0, 9450000.0, 5.0, 17.0, 26.0, 4.0}, -3.174603174603175e-07)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []float64{-300.0, 3.0, -6.0, 4.0, 2.0, 8.0, -4.0, -10.0, 27.0, 26.0, 6.0, 5.0, -1.0, 8.0}, 1.1714899909141792)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []float64{2.0, 5.0, -300.0, 17.0, 26.0, 17.0}, -0.07361741842500544)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 2.0, -4.0, 4.0, 6.0, -11.0, -1.0, 9450000.0}, -0.9999998778997338)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 317, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -6.0, 37.0, 1935360000.0, -1663750000.0, 725760000.0}, 0.3371337789842996)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 319, []float64{-10.0, 10.0, 0.0, 27.0, 0.0, 0.0, 0.0, 10.0}, 0.546014278312076)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []float64{27.0, 5.0, 10.0, 26.0, 37.0, 10.0}, -2.9496641120244247)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 322, []float64{1.0, -2.0, 4.0, -1663750000.0, 5.0, 3.0, -1.0, 9.0}, 0.000843451274783286)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []float64{2.0, 16.0, 6.0, 17.0, 9.0, 26.0, 4.0, 4.0}, -0.129061171465517)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []float64{1.0, 10.0, -3.0, 5.0, -6.0, -1186740000.0, 9.0, 7.0, -8.0, 9.0}, 0.015768585576767354)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []float64{3.0, 9450000.0, -1.0, 17.0, 26.0, 4.0}, -3.174603174603175e-07)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []float64{2.0, 5.0, -300.0, 17.0, 26.0, 37.0, 10.0, 2.0}, -0.0736165749518459)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []float64{27.0, -37.0, -78840000.0, 0.0, 3.0, 0.0, 4.0, 26.0, 0.0, 26.0}, 0.0005849711305693053)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 328, []float64{1.0, -2.0, 3.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, 3.0}, -3.8844379083769205)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 330, []float64{17.0, 6.0, 9.0, -7.0, 4.0, 2.0, 8.0, -4.0, -10.0, 7.0, -7.0, -22.0, -1.0, 9450000.0}, -0.36048927052403407)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []float64{-2.0, -3.0, -11.0, -17.0}, -0.6528011083876162)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []float64{17.0, -6.0, 6.0, 9.0, -7.0, 4.0, 2.0, 8.0, -4.0, -10.0, 7.0, -7.0, -22.0, -1.0, 9450000.0, 9450000.0}, -1.0000002116368185)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []float64{9449999.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0, 9.0, 6.0}, -1.000000016280084)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []float64{0.0, 2.0, -630000.0, 3.0, 1.0, 0.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []float64{0.0, 2.0, 0.0, 3.0, 0.0, 4.0, 8.0, 5.0, -5.0, 0.0, -5.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []float64{0.0, -6.0, -8.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, 0.0)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 9449999.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -1186740000.0}, -0.33030454145497606)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []float64{-26.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0, -26.0}, 0.34127560145126634)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []float64{9.0, -7.0, 3.0, 2.0, -4.0, -10.0, 6.0, 5.0, -1.0, -1.0, 2.0, 2.0}, -1.5338373758770694)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []float64{2.0, 5.0, 9.0, 17.0, 26.0, 37.0}, -0.512313250823589)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []float64{2.0, 5.0, 10.0, 26.0, 37.0, 5.0}, -6.661259909470976)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []float64{1.0, 3.0, 10.0, -4.0, 5.0, -22.0, 7.0, -8.0, 9.0, -10.0, -8.0, -8.0, 5.0, -8.0}, 0.8239889192431975)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []float64{2.0, 5.0, 17.0, 26.0, 37.0, 2.0}, -17.795900857532047)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []float64{-4.0, 1.0, -2.0, 4.0, -4.0, 5.0, -6.0, 7.0, 9.0, -11.0, -4.0, -6.0}, -1.0952853052070364)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []float64{3.0, 5.0, 17.0, 26.0, 4.0, -9.0}, 2.2069681385603857)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 347, []float64{1.0, -300.0}, 0.0033333333333333335)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []float64{9450000.0, 5.0, 9.0, 3.0, 8.0, 2.0, -4.0, 3.0, -8.0, -10.0, 6.0, -1.0, 5.0, -1.0}, 4.987793087536496)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []float64{27.0, 5.0, 26.0, 37.0, 10.0, 26.0}, -0.9653828707596185)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
	check(t, 350, []float64{0.0, -7.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 26.0, 0.0, 0.0, -1.0, 1.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []float64{-630000.0, 3.0, 5.0, -11.0, 7.0, -8.0, -8.0, 9.0, -10.0, 37.0, 26.0, -10.0}, -2.6520884482032887)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []float64{-2.0, -3.0, -11.0, -16.0}, -0.6815088864662953)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 354, []float64{-630000.0, 2.0, -630000.0, 2.0, 10.0, 4.0, 0.0, 5.0}, 10.47317383480969)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []float64{1.0, 3.0, 10.0, -4.0, 5.0, -6.0, 8.0, 7.0, 10.0, -8.0, 9.0, 9.0, -10.0, 9.0}, -1.1198323957713934)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []float64{-2.0, -5.0, -11.0, -18.0}, -0.5000000000301613)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 7.0, 5.0, -1.0, 2.0, -6.0, 3.0}, -1.010715854936165)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, -4.0, 6.0, -5.0, 5.0, -1.0}, 1.4729385880464159)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []float64{-2.0, -15.0}, -0.13333333333333333)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []float64{2.0, 10.0, 26.0, 17.0}, -1.0882039695992465)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []float64{0.0, -4.0, 0.0, 0.0, 2.0, 0.0, 1.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []float64{2.0, 5.0, 3.0, 26.0, 4.0, 4.0}, -0.3089562991224795)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 364, []float64{9.0, -6.0, 21000.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 1935360000.0}, -0.2809922124567525)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []float64{2.0, 2.0, 26.0, 3.0, -10.0, 4.0}, -1.2177639468692476)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []float64{1.0, 3.0, 10.0, 0.0, -4.0, 5.0, -6.0, 3.0, 7.0, -8.0, 9.0, -10.0}, 1.137963787375853)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []float64{0.0, 2.0, -630000.0, 3.0, 16.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []float64{1.0, -2.0, 4.0, -1663750000.0, 5.0, -4.0, -1.0, 9.0}, 0.0008434512747832859)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []float64{26.0, 1.0, 2.0, -4.0, 5.0, -10.0, 7.0, 21000.0, -8.0, 9.0, -10.0, 26.0}, -0.3850429813410197)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, -18.0, 6.0, 2.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0}, -1.000000154660365)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []float64{-10.0, 20999.0, 0.0, -1.0, 0.0, 0.0, 0.0, 1.0}, 0.00047621315300728606)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []float64{9.0, -6.0, 3.0, 8.0, -10.0, 6.0, 5.0, -1.0, 2.0, -6.0}, 1.229331858062003)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []float64{0.0, 2.0, 0.0, 80.0, 0.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []float64{-300.0, -300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -6.0, 37.0, 1935360000.0, -1663750000.0, 725760000.0, -300.0}, -0.05437924670999594)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 37.0, 2.0, 20999.0, 37.0}, -0.49367193482909716)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []float64{-26.0, 9.0, -6.0, 3.0, -7.0, 2.0, -4.0, -10.0, 6.0, -1.0, 9450000.0, -26.0}, 0.2756710776301124)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, -3.0, 6.0, 5.0, -1.0, -7.0}, 1.015960263332632)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []float64{26.0, 1.0, 2.0, 80.0, -4.0, 5.0, 8.0, 2.0, -6.0, 7.0, -8.0, 9.0, -9.0, -8.0, -8.0, 7.0}, -0.6742558237587978)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []float64{-11.0, 5.0, 10.0, 25.0, 26.0, 17.0}, 0.5134268332440799)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []float64{1.0, 3.0, 10.0, -4.0, -7.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -3.0}, 2.0683668375269484)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []float64{9.0, -6.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0, -6.0}, 1.8946799633108025)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 382, []float64{1.0, 3.0, 10.0, 0.0, -4.0, 5.0, -6.0, 3.0, 7.0, -9.0, 9.0, -10.0}, 1.1183141216670036)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 384, []float64{8.0, -16.0, 26.0, 3.0, 4.0, 4.0}, -2.3011595258841133)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []float64{-300.0, -300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -6.0, 36.0, 1935360000.0, -1663750000.0, 725760000.0, -300.0}, -0.0543792467099166)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []float64{1.0, 3.0, 10.0, -4.0, 5.0, 10.0, 7.0, -8.0, 9.0, -10.0, -8.0, -8.0}, 1.0434608090205786)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []float64{26.0, -2.0, 4.0, -4.0, 5.0, -6.0, -8.0, 9.0, -11.0, -6.0}, 1.0422375426360488)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 389, []float64{9.0, -7.0, 3.0, 2.0, 8.0, 17.0, -10.0, 6.0, 5.0, -1.0}, 5.828232261723868)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []float64{-5.0, -2.0, -5.0, -11.0, -18.0, -5.0}, -2.9702535868305366)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []float64{0.0, 1935360000.0, 0.0, 3.0, 0.0, 4.0, 26.0, 5.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []float64{-6.0, -2.0, -5.0, -11.0, -18.0, -5.0}, -2.973340421305587)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []float64{9.0, -6.0, -8.0, 2.0, -630000.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, -15.0, 10.0, -8.0}, 0.06079481887267009)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []float64{5.0, 17.0, 26.0, 3.0, 4.0, -6.0}, 2.154399055594508)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []float64{9450000.0, 9.0, -7.0, 17.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.897729083432785)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []float64{-300.0, -300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -6.0, 37.0, 1935360001.0, -1663750000.0, 725760000.0, -300.0, 725760000.0, -300.0}, -0.05437924668260829)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []float64{1.0, -2.0, 3.0, -4.0, 5.0, -26.0, 7.0, -8.0, 9.0, 3.0}, 0.4727622564009544)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 399, []float64{-2.0, -1.0}, -2.0)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
	check(t, 400, []float64{3.0, 5.0, 17.0, 26.0, 4.0, -83.0}, 0.8563786651224601)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []float64{3.0, 5.0, 17.0, 21000.0, 4.0, -9.0}, -0.051021445889027545)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []float64{9450000.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 7.0, 4.0, -1.0, 9450000.0}, -1.0000002035001887)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []float64{9.0, -7.0, 3.0, -1186740000.0, 2.0, 8.0, 17.0, 6.0, 5.0, -1.0}, 0.0019636973677250934)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []float64{2.0, 5.0, -300.0, 17.0, 26.0, 17.0, -300.0, 26.0}, -0.07361644581708267)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 406, []float64{1.0, 2.0, 3.0, 5.0, -6.0, 7.0, -8.0, 21000.0, -10.0, 5.0}, -0.22554025571562075)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 37.0, 10.0, 2.0, 20999.0, -10.0, 2.0}, -0.0736683756015033)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []float64{-2.0, -5.0, -10.0, -17.0, -26.0, -1186740000.0, -1186740000.0, -26.0}, -0.01750319069760856)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []float64{1.0, -2.0, 3.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 0.8271583621080975)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []float64{9450000.0, 8.0, -7.0, 3.0, 2.0, 1.0, -4.0, 6.0, 5.0, -1.0}, 7.14926250477305)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []float64{1.0, -2.0, 3.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, 5.0, -3.0}, 0.8871767884179983)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []float64{9.0, -6.0, -8.0, 6.0, -630000.0, -4.0, -10.0, 26.0, 6.0, 395580000.0, -1.0, -15.0, 10.0, -8.0}, 0.2755860233474346)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []float64{-300.0, -6.0, 4.0, -11.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, 8.0}, 1.2872738985265073)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []float64{0.0, -4.0, 0.0, 0.0, 1.0, 2.0, 0.0, 1.0, 0.0, 80.0}, 0.0)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []float64{1.0, 4.0, -4.0, 16.0, 7.0, -8.0, 9.0, -8.0}, -0.18963573700895797)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []float64{0.0, 2.0, 0.0, 3.0, 0.0, 5.0, 0.0, 26.0, 9450000.0, -18.0}, 0.0)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []float64{9.0, -6.0, 2.0, 8.0, -4.0, -10.0, 26.0, 6.0, 5.0, -15.0, -1.0, 8.0, 4.0, -6.0}, 1.4280840227692182)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []float64{27.0, 1.0, 3.0, -4.0, 4.0, -10.0, 7.0, 7.0, 21000.0, -9.0, 9.0, -10.0, 26.0, -9.0}, 5.418540589369122)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []float64{-26.0, 9.0, -6.0, 3.0, 2.0, -630000.0, 6.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0, -26.0}, 0.6792063086944856)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []float64{0.0, 2.0, 0.0, 3.0, -4.0, 0.0, 4.0, 8.0, 5.0, -5.0, 25.0, -5.0}, 0.0)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []float64{26.0, -2.0, 4.0, -4.0, 4.0, -6.0, 7.0, -8.0, 9.0, -11.0}, 1.1579490435316253)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 424, []float64{2.0, 5.0, -300.0, 16.0, 26.0, 37.0, 10.0, 2.0}, -0.07362465161707288)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []float64{2.0, 2.0, 16.0, 3.0, 4.0, 4.0}, -1.7904382901365838)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []float64{1.0, 3.0, 5.0, -6.0, 7.0, -8.0, -10.0, 5.0}, 0.9123136001758723)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []float64{9450000.0, 5.0, 9.0, 3.0, 2.0, -15.0, 2.0, -4.0, 3.0, -8.0, -10.0, 6.0, -1.0, 5.0}, -2.98742229312026)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []float64{-300.0, -630000.0, 9450000.0, -78840000.0, 9449999.0, 395580000.0, -1186740000.0, 1935360001.0, 1935360000.0, -1663750000.0, 725760000.0, -1186740000.0}, -0.0004728238117990442)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []float64{0.0, -630000.0, 3.0, 16.0, 4.0, 0.0, -630001.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []float64{3.0, 9450000.0, -1.0, 16.0, 26.0, 4.0}, -3.174603174603175e-07)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []float64{1.0, 3.0, 10.0, 10.0, -4.0, 5.0, -6.0, 3.0, 7.0, -8.0, 9.0, -10.0}, -0.8742137505993305)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 433, []float64{0.0, 0.0, 0.0, -4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 37.0, 9.0, 2.0, 20999.0}, -0.07366837584069015)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []float64{0.0, -78840000.0, 3.0, 0.0, 4.0, 26.0, -1663750000.0, 5.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []float64{1.0, -6.0, -1.0, 0.0, 0.0, 0.0, 26.0, 0.0, 0.0, -10.0}, 0.16235281930866205)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 438, []float64{-6.0, 21000.0, 3.0, 2.0, 8.0, -4.0, 26.0, 6.0, 5.0, -1.0, 1935360000.0, 26.0}, 0.00028571428571428574)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 36.0, 9.0, 2.0, 20999.0}, -0.07366837260161659)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 440, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, -3.0, 6.0, 80.0, 5.0, -1.0}, -0.8700002424292173)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []float64{1.0, -2.0, 4.0, -1663750000.0, 5.0, -4.0, -1.0, -3.0}, 0.0008434512747832863)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, -4.0, 6.0, -5.0, 4.0, 5.0, -1.0, 3.0}, -1.2774676547440378)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []float64{9450000.0, 6.0, 9.0, -7.0, 3.0, 2.0, 8.0, 2.0, -4.0, -10.0, 6.0, -27.0, -1.0, 9450000.0}, -1.0000004477009652)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []float64{9.0, -7.0, 2.0, 8.0, -4.0, -10.0, 6.0, -8.0, -1186740000.0, -1.0}, 0.09570808650930328)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []float64{5.0, 17.0, 25.0, 3.0, 4.0, -6.0}, 2.139583178524197)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []float64{26.0, -2.0, 4.0, -5.0, 5.0, -6.0, -8.0, 9.0, -11.0, -6.0}, 1.0362779015329158)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []float64{-2.0, -3.0, -11.0, -15.0, -17.0, -3.0}, -4.7719855054734595)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []float64{1.0, 3.0, 4.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 1.0209971460966847)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []float64{5.0, -300.0, 17.0, 26.0, 17.0, -300.0, 26.0, 26.0}, 0.01668284346552921)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
	check(t, 450, []float64{9.0, -6.0, 2.0, 8.0, 7.0, -10.0, 26.0, 6.0, 5.0, -1.0, 7.0, -6.0}, 1.836604948449632)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []float64{-11.0, 5.0, 10.0, 17.0, 26.0, -9.0}, 0.560373818860445)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []float64{9.0, -7.0, 2.0, -4.0, -10.0, 6.0, -8.0, -1186740000.0}, 0.06864945369845278)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []float64{0.0, 0.0, 2.0, 0.0, 1.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []float64{1.0, 1.0, 0.0, -1186740000.0, 1.0, -1186740000.0}, 0.0009448250906302011)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 456, []float64{2.0, 2.0, 6.0, 17.0, 26.0, 4.0, 4.0, 4.0}, -1.826783325663966)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []float64{80.0, -11.0, 5.0, 10.0, 17.0, 10.0, 26.0, -9.0, 10.0, 5.0}, -3.092258179194818)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []float64{-2.0, -5.0, -10.0, -17.0, -26.0, -38.0}, -0.5405726943607678)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []float64{2.0, 5.0, 3.0, 26.0, 4.0, 4.0, 26.0, 4.0}, -0.3111264927626728)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []float64{5.0, 10.0, 17.0, 38.0, 26.0, 2.0}, -0.6133234179460287)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []float64{1.0, 3.0, 10.0, -4.0, 5.0, -6.0, 3.0, 7.0, -9.0, 9.0, -10.0, -6.0}, -0.9756489293364773)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 26.0, 37.0, -4.0, 2.0, 20999.0}, -0.07366837894035135)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []float64{-27.0, 4.0, -4.0, 16.0, 7.0, -8.0, 9.0, -83.0}, -0.8730127576718605)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []float64{-8.0, 2.0, 9.0, 17.0, 26.0, 37.0}, 0.4967398160914861)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []float64{1.0, 1.0, 0.0, 1.0}, -0.6823278039465127)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, -4.0, 7.0, 5.0, -1.0, 2.0, -6.0, 3.0}, -1.0693522745359416)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []float64{-26.0, -1.0, 26.0, 0.0, 3.0, 0.0, 5.0, 0.0, 26.0, 5.0, -1.0, 0.0, 0.0, 4.0}, -1.4066947829450651)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []float64{27.0, -37.0, -78840000.0, 0.0, 4.0, 0.0, 4.0, 26.0, 0.0, 26.0}, 0.0005849711305693066)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []float64{5.0, 17.0, 26.0, 3.0, 4.0, -6.0, 4.0, 9450000.0, 26.0, 9450000.0}, -0.11950056082267327)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []float64{1.0, 3.0, 4.0, -10.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0}, 0.8718687782435086)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []float64{9.0, -6.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0, -10.0}, 0.985029716311757)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []float64{1.0, -2.0, -6.0, 3.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, 5.0, -3.0, 3.0}, 0.2848543405095187)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []float64{9450000.0, 9.0, -6.0, 3.0, -7.0, 2.0, 6.0, 1.0, -4.0, -10.0, 5.0, -11.0, -1.0, 9450000.0}, -0.9999999918599797)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []float64{-4.0, 1.0, -2.0, 4.0, -4.0, -26.0, -6.0, 7.0, 9.0, -11.0, -4.0, -6.0}, -0.8258335212963668)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []float64{1.0, 3.0, 10.0, -4.0, 4.0, 8.0, 2.0, -6.0, 7.0, -8.0, 8.0, -10.0}, 1.1612913909014462)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []float64{2.0, 5.0, -300.0, 10.0, 17.0, 25.0, 37.0, -300.0, -4.0, 2.0, 20999.0, 37.0}, -0.07366852433574356)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []float64{-26.0, 9.0, 3.0, 2.0, -630000.0, 6.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0, -26.0, -630000.0}, 0.6822619029413265)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []float64{1.0, 3.0, 5.0, -6.0, 7.0, -8.0, 26.0, -10.0}, 2.361960065188891)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []float64{2.0, 5.0, -6.0, 26.0, 6.0, 4.0}, -0.2490666710552679)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []float64{9.0, -10.0, -8.0, 2.0, -630000.0, -4.0, -10.0, 26.0, 6.0, 5.0, -1.0, -15.0, 10.0, -8.0}, 0.06036913535825374)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 482, []float64{9.0, -6.0, 20999.0, 2.0, 8.0, -5.0, -4.0, 26.0, 6.0, 5.0, -1.0, 8.0}, -2.3465896321352457)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []float64{26.0, 1.0, 3.0, -4.0, 4.0, -10.0, 7.0, 21000.0, 9.0, -10.0, 26.0, 21000.0}, -0.384142820095581)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []float64{2.0, 5.0, 3.0, 27.0, 4.0, 4.0, 26.0, 4.0}, -0.30817332504689704)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []float64{2.0, -1186740000.0, 26.0, 3.0, -10.0, 4.0}, 1.6852891113470517e-09)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []float64{-11.0, 5.0, 27.0, 17.0}, 0.4915363118189463)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []float64{1.0, 3.0, 10.0, -4.0, 3.0, 8.0, 2.0, -6.0, 7.0, -8.0, 8.0, -10.0}, 1.1533061399049718)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []float64{1.0, -2.0, -6.0, 3.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, 5.0, -3.0, -3.0}, 0.2848542545172484)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []float64{-2.0, -6.0, -4.0, -10.0, -17.0, -37.0}, -0.3532547371359646)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []float64{2.0, 5.0, -300.0, 17.0, 26.0, 17.0, -299.0, 26.0}, -0.07361644903831517)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []float64{-6.0, -2.0, -15.0, -11.0, -5.0, -15.0}, -0.9637550647875017)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 492, []float64{-6.0, 21000.0, 2.0, 8.0, -4.0, -10.0, 26.0, -300.0, -37.0, 5.0, -1.0, 1935360000.0}, 0.00028571428571428574)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []float64{-8.0, 5.0, -300.0, 10.0, 17.0, 26.0, 26.0, 36.0, 9.0, 2.0, 20999.0, 9.0}, 0.5859513700256415)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []float64{-26.0, 2.0, 16.0, 3.0, 4.0, 4.0}, 0.9602952973878143)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []float64{4.0, 17.0, 26.0, 3.0, 4.0, 4.0}, -1.880302268168891)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []float64{26.0, -2.0, 3.0, -4.0, 5.0, -6.0, 7.0, 21000.0, -8.0, 9.0, -10.0, 7.0}, -0.3876841664215098)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []float64{26.0, 1.0, -2.0, 3.0, -4.0, 6.0, -6.0, 7.0, 21000.0, -8.0, 9.0, -10.0}, 13.091719521058346)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []float64{26.0, -2.0, 4.0, -5.0, 5.0, -6.0, -8.0, 9.0, -1186740000.0, -7.0, -11.0, -6.0}, 0.11020581408675346)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []float64{26.0, 1.0, 3.0, -4.0, 4.0, -10.0, 21000.0, 9.0, -10.0, 21000.0}, -1.0004268866305837)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
	check(t, 500, []float64{6.0, 9450000.0, 9.0, -6.0, -7.0, 2.0, 6.0, 1.0, -4.0, -10.0, 6.0, -11.0, -1.0, 9450000.0, 9.0, 6.0}, -6.34920634920635e-07)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 502, []float64{1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0}, -1.0)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []float64{-4.0, 7.0, -4.0, -1.0, 2.0, 10.0, -1.0, -4.0}, 0.6685233265271321)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []float64{0.0, 5.0, 0.0, 4.0, 0.0, -3.0}, 0.0)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -3.0, 0.0, 0.0, 0.0, -10.0, -3.0}, 0.0)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0}, -1.2707940171564798)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []float64{1.0, -3.0, 0.0, 1.0}, 0.34729635316386803)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []float64{0.0, 2.0, 0.0, 3.0, 1.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0}, 0.17512599177964117)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []float64{0.0, 5.0, 10.0, 17.0, 26.0, 37.0}, 0.0)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 5.0, 5.0, -1.0}, 5.561291981100573)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, 3.0}, 0.5015178169368306)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []float64{0.0, 2.0, 0.0, 5.0, 1.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []float64{0.0, 2.0, 0.0, 3.0, 1.0, 0.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []float64{9.0, 4.0, -6.0, 3.0, 2.0, 8.0, -4.0, 725760000.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0}, -0.07382122524916646)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []float64{0.0, 2.0, 0.0, 6.0, 1.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0}, 0.4985511146109586)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []float64{-2.0, -5.0, -10.0, -37.0, -17.0, -26.0, -37.0, -5.0}, -0.35743623742995195)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []float64{-2.0, -17.0, -10.0, 3.0, -26.0, -37.0}, -0.12798862608245573)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []float64{0.0, 0.0, 0.0, -1.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -3.0, -4.0, -10.0, 6.0, 5.0, -8.0, -1.0}, 1.0000000004319263)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -9.0, 9.0, -10.0, 3.0}, 0.49756624822288065)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -8.0, -2.0, -10.0, 3.0}, 0.4833209751708676)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -300.0, -1186740000.0, -1663750000.0, 725760000.0, -78840000.0}, -0.6505040365341035)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []float64{-1.0, 5.0, 10.0, 17.0, 26.0, 37.0}, 0.14489952801455072)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0, 9.0}, -1.1888384382382953)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []float64{-2.0, -6.0, -10.0, -17.0, -26.0, -37.0}, -0.4770919150025491)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 529, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -9.0, 8.0, 9.0, -10.0}, 0.5090263979780976)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []float64{7.0, -10.0, -17.0, -26.0, -37.0, -37.0}, 0.3387187669074771)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 5.0, -6.0, 5.0, -1.0, 8.0}, -0.9698355422791762)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, -8.0}, -0.6092612482411652)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []float64{1.0, -2.0, 3.0, -7.0, -4.0, -6.0, 7.0, -8.0, -1186740000.0, 9.0, -10.0, -3.0}, 0.0721205720034339)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []float64{-2.0, -5.0, -10.0, -17.0, -27.0, -37.0}, -0.5564214901356638)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []float64{-300.0, 21000.0, -630001.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0}, 0.17512167771396808)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0}, -1.278164396460054)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []float64{-300.0, 21000.0, -630001.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, 7.0, -630000.0, -1186740000.0}, 0.08827426641682591)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0, 0.0, 0.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []float64{-2.0, -6.0, -10.0, -7.0, -26.0, -37.0}, -0.7257656595623371)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []float64{-5.0, -10.0, -17.0, -27.0, -18.0, -7.0}, -0.7217843541033326)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []float64{-300.0, 21000.0, 9450000.0, -78840000.0, -300.0, -1186740000.0, -1663750000.0, 725760000.0, -78840000.0, -300.0}, 0.004707047938731294)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []float64{-2.0, -6.0, -10.0, -17.0, -26.0, -36.0}, -0.4810973495929388)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []float64{-2.0, 3.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, 3.0}, 2.4284120321686435)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 544, []float64{-2.0, -6.0, -10.0, -7.0, -26.0, -38.0}, -0.711959640416942)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []float64{-2.0, -6.0, -10.0, 9.0, -26.0, -10.0}, -2.9925215335549638)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []float64{2.0, 5.0, 17.0, 26.0, 37.0, 5.0}, -6.696128485733853)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []float64{-300.0, 21000.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -630000.0}, -0.02338951751578517)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []float64{-300.0, 21000.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, 725760000.0, -630000.0}, -0.023392794628534157)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []float64{1.0, -2.0, 3.0, -4.0, 5.0, -6.0, 7.0, -8.0, 9.0, -5.0}, 1.0000018110947835)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
	check(t, 550, []float64{-2.0, -6.0, -10.0, -7.0, 4.0, -38.0}, -0.43187263715169827)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []float64{1.0, 3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, -8.0, -8.0}, 0.8443622297615769)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []float64{-6.0, -10.0, -7.0, 4.0, -38.0, 4.0}, 9.416725706757301)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 554, []float64{-2.0, -6.0, 9450000.0, -10.0, -17.0, -38.0, -26.0, -37.0}, -0.0004597263554724856)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, -8.0, -37.0, -10.0, -8.0}, 0.6051780556448757)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []float64{-300.0, 21000.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -630000.0, -1663750000.0, -78840000.0}, -0.023389517516574587)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []float64{-1663750000.0, 10.0, 17.0, 26.0, 9.0, -1.0}, -68.21485410643007)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []float64{0.0, 0.0, 0.0, -1663750000.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0, -1663750000.0}, 0.0)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []float64{0.0, -1186740000.0, 0.0, 0.0, 0.0, 0.0, 0.0, -3.0, 0.0, 0.0, -10.0, -3.0}, 0.0)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, 8.0}, -0.6002190527859554)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0}, 0.17512674723302937)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []float64{-9.0, 1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -9.0, 9.0, -10.0, 3.0, -2.0}, -0.863183500655786)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []float64{2.0, 5.0, 10.0, 4.0, 26.0, 37.0}, -0.838367510473851)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []float64{1.0, -26.0, 3.0, -4.0, -6.0, 7.0, -9.0, 9.0, -10.0, 3.0}, 0.0386243146835278)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []float64{0.0, 10.0, 17.0, 26.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []float64{-1663750000.0, 10.0, 10.0, 26.0, 9.0, -1.0}, -68.21512706882596)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []float64{1.0, -36.0, 0.0, 1.0}, 0.02777837319024381)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []float64{0.0, 17.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0, 0.0, 0.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []float64{0.0, 2.0, 0.0, 3.0, 1.0, 0.0, 1.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []float64{9.0, -7.0, 3.0, 8.0, -4.0, -10.0, -6.0, 5.0, -1.0, 8.0}, -0.9743370341669462)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []float64{-9.0, 1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -9.0, 9.0, 3.0, -3.0, -6.0}, -0.9130269485076518)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, 5.0, -8.0, 9.0, -10.0}, 1.1086015574335162)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 575, []float64{9.0, -7.0, 3.0, 8.0, -4.0, -10.0, -6.0, -7.0, 5.0, -1.0, 8.0, -4.0}, 0.8805322945945755)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []float64{0.0, 10.0, 26.0, 37.0, 0.0, 26.0}, 0.0)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []float64{0.0, 0.0, 0.0, 0.0, -26.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -3.0, -4.0, -10.0, 6.0, 5.0, -8.0, 2.0}, 1.0632025034280095)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []float64{-300.0, 21000.0, 4.0, -630001.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, 7.0, -630000.0}, 0.014357474141825834)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []float64{-2.0, -6.0, -10.0, -7.0, -26.0, -630001.0}, -0.0760197914882536)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9449999.0, -630000.0}, 0.17512674722921054)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 583, []float64{1.0, 1935360000.0, 3.0, -7.0, -4.0, -6.0, 7.0, -8.0, -1186740000.0, 9.0, -10.0, -3.0}, -5.166997354497355e-10)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -8.0, 8.0, -10.0, -3.0}, 0.4966918261420203)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []float64{-1.0, -6.0, -10.0, -7.0, -26.0, -38.0}, -0.5656644078934369)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []float64{2.0, -36.0, -4.0, 1.0}, 0.05522142218457339)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, 5.0, -8.0, 10.0, -10.0}, 1.1444130686975609)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []float64{-300.0, 21000.0, -630000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 1.0, -1663750000.0, 725760000.0, 1.0, -630000.0}, -0.023389577254018537)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []float64{-300.0, 21000.0, -630001.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, 7.0, -629999.0, -1186740000.0}, 0.08827426641681362)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0}, 0.04632750665163643)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []float64{-2.0, -6.0, 4.0, -7.0, 395580000.0, -630001.0}, -0.008378527691372813)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []float64{-2.0, -6.0, -9.0, -8.0, -26.0, -630002.0}, -0.07596311919214628)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []float64{0.0, -1186740000.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0, -3.0}, 0.0)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []float64{-8.0, 4.0, -6.0, 3.0, 2.0, 8.0, -4.0, 725760000.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0}, 0.0726331068588413)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -3.0, -4.0, -10.0, 5.0, -8.0, 2.0, 9.0}, -1.4870888861093583)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []float64{1.0, 3.0, 5.0, -6.0, -8.0, 9.0, -10.0, -8.0, -8.0, -6.0}, 0.7206489410490603)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 597, []float64{-3.0, -2.0, 3.0, 3.0, -6.0, -3.0, 5.0, -6.0, 37.0, -630001.0, -38.0, -8.0, 9.0, -10.0, 3.0, -10.0}, -0.2497128540366759)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []float64{-300.0, 21000.0, -630001.0, -78840000.0, -36.0, -1186740000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, 725760000.0, -630000.0}, -0.024743338247187885)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []float64{1.0, -630002.0, 1935360000.0, 3.0, -7.0, -4.0, -6.0, 7.0, -4.0, -8.0, -1663750000.0, -1186740000.0, 9.0, -10.0, -3.0, 9.0}, 1.5951126848920865e-06)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
	check(t, 600, []float64{1.0, -630002.0, 1935360000.0, 3.0, -7.0, -630002.0, -4.0, -6.0, 7.0, -4.0, -8.0, -1663750000.0, -1186740000.0, 9.0, -10.0, 8.0, -3.0, 9.0}, 1.5951126848920865e-06)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, 5.0}, -1.1411309270284238)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []float64{1.0, 3.0, -4.0, -6.0, 7.0, -8.0, 8.0, -10.0, -3.0, -8.0}, -0.29461883849001824)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []float64{-9.0, 3.0, 5.0, -6.0, -8.0, 9.0, -10.0, -8.0, -8.0, -6.0}, -1.6130623077604314)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []float64{-1.0, 2.0, 0.0, 3.0, 1.0, 0.0, -17.0, 0.0, 5.0, 3.0}, 0.4177079510447607)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []float64{0.0, 9450001.0, 0.0, 0.0, 0.0, 0.0, -10.0, 0.0, 0.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []float64{0.0, 0.0, 0.0, 0.0, 0.0, 8.0}, 0.0)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []float64{-1.0, 2.0, 0.0, 3.0, -36.0, 0.0, -17.0, 0.0, 5.0, 3.0}, 1.6921365878856063)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []float64{-2.0, -6.0, -10.0, -3.0, -17.0, -37.0}, -0.6697724893102126)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []float64{-5.0, -1186740000.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0, -3.0}, -4.213222778367629e-09)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []float64{-2.0, -6.0, 9450000.0, -11.0, -10.0, -17.0, -38.0, -26.0, -37.0, 9450000.0}, -0.00045972635545627296)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []float64{-2.0, -6.0, -10.0, -7.0, -26.0, 3.0}, 8.971053771008108)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []float64{0.0, 9450001.0, 0.0, 0.0, 0.0, 0.0, -10.0, 0.0, 0.0, 1.0, -10.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []float64{0.0, -8.0, 2.0, 0.0, 3.0, 1.0, 0.0, 1.0, 5.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, 1935360000.0, -1663750000.0, 725760000.0, 9449999.0, -630000.0, 1935360000.0}, 0.04632747785339615)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []float64{0.0, 2.0, 0.0, 3.0, 1.0, 1.0, 4.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []float64{-2.0, -4.0, -10.0, -17.0, -26.0, -37.0}, -0.6017145467657871)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []float64{1.0, -2.0, 3.0, 8.0, -6.0, 37.0, 5.0, -8.0, 10.0, -10.0}, -1.1144845330504607)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []float64{-2.0, -17.0, -10.0, 21000.0, 3.0, -10.0, -26.0, -37.0}, 0.051724295834049604)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []float64{2.0, -2.0, 3.0, -4.0, 8.0, -6.0, 7.0, -8.0, 9.0, -10.0, 3.0, 3.0}, -2.7746611002270165)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []float64{0.0, 0.0, 0.0, 0.0, -1.0, 0.0, 0.0, -3.0, 0.0, 0.0, 0.0, -10.0, -3.0, -3.0}, 0.0)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []float64{-2.0, -4.0, -10.0, -17.0, -26.0, 395580000.0}, 0.022117196687583756)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []float64{0.0, 10.0, 17.0, 26.0, 0.0, 27.0}, 0.0)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, 5.0, 6.0}, -1.1211184079318846)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []float64{-17.0, -6.0, -10.0, 3.0, -26.0, -37.0}, -1.1420929133971702)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, 5.0, -8.0, 8.0, -10.0}, 1.0767546123788132)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []float64{-1.0, -1186740000.0, 0.0, 0.0, 0.0, 0.0, 0.0, -3.0, 4.0, 0.0, -10.0, -3.0}, -8.426445556735258e-10)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 628, []float64{0.0, 5.0, 10.0, 18.0, 26.0, 37.0}, 0.0)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []float64{0.0, 2.0, 0.0, 5.0, 1.0, -1663750000.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []float64{-300.0, 21000.0, -630001.0, 9450000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -1186740000.0}, 0.019828449532191532)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []float64{0.0, 0.0, 0.0, 0.0, -630000.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []float64{0.0, 0.0, 0.0, 0.0, -630000.0, 1.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []float64{-300.0, 21000.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, -630000.0, -1663750000.0, -78840000.0, -1663750000.0}, -0.02338960865663902)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []float64{-300.0, 21000.0, -630002.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -630000.0}, -0.0233895229274179)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []float64{1.0, -2.0, 3.0, 5.0, -6.0, -78840000.0, 27.0, 10.0, 5.0, -8.0, 10.0, -10.0}, 0.026073148428645068)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []float64{0.0, 0.0, 0.0, 0.0, 0.0, -27.0}, 0.0)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []float64{9450000.0, -17.0, -6.0, -10.0, 3.0, -26.0, -37.0, 9450000.0}, -1.000000196522804)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []float64{-28.0, -2.0, -5.0, -10.0, -17.0, -27.0, -17.0, -37.0}, -0.9587994285221882)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []float64{1.0, -2.0, 3.0, -7.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0, 3.0}, 0.4183971799705861)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 6.0, 395580000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, 395580000.0}, 0.251679230421936)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 642, []float64{-1663750000.0, 10.0, 395580000.0, 10.0, 26.0, 9.0, -1.0, 395580000.0}, 1.1617492493573909)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []float64{-1663750000.0, 10.0, 395580000.0, 9.0, -10.0, 9.0, -1.0, 395580000.0}, 1.1617492580471367)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -630000.0, 6.0, 5.0, -1.0, 2.0, 3.0, 9.0}, 0.10592616055101826)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []float64{-9.0, 2.0, -2.0, 3.0, -4.0, -6.0, 8.0, -9.0, 9.0, -10.0, 3.0, -2.0}, -0.8672095544537338)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []float64{0.0, 0.0, -629999.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []float64{0.0, 0.0, -7.0, -1.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 649, []float64{9.0, -6.0, 395580000.0, 0.0, 3.0, 2.0, -78840000.0, 8.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0, 9.0, -1.0}, 1.4966571661280466)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 650, []float64{11.0, 9450001.0, 0.0, 0.0, 0.0, 0.0, -10.0, 0.0, 0.0, 1.0, -10.0, -10.0}, -1.1640210408443344e-06)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []float64{9450000.0, -2.0, 3.0, -4.0, -6.0, 7.0, -8.0, 8.0, -10.0, -3.0}, 5.012466869139458)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []float64{0.0, 2.0, 0.0, 1.0, -1663750000.0, 0.0, 5.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -3.0, -2.0, -10.0, 3.0}, 0.49952516619183285)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []float64{0.0, 2.0, 0.0, 10.0, 1.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []float64{0.0, -3.0, 0.0, 2.0}, 0.0)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []float64{-2.0, -6.0, 4.0, -7.0, 395580000.0, -630000.0}, -0.008378527691416879)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []float64{0.0, -17.0, 0.0, 0.0, 0.0, 0.0, -10.0, 0.0, 0.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []float64{-300.0, 20999.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, 1935360000.0, -629999.0, -1663750000.0, -301.0, 725760000.0, 9449999.0, -630000.0, 1935360000.0}, 0.04614604523073008)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []float64{-2.0, -6.0, -7.0, 4.0, -38.0, -7.0}, -5.559033395229633)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []float64{-1663750000.0, 10.0, 10.0, 26.0, 9.0, -1.0, -1.0, 26.0}, 13.04201282531339)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []float64{-630000.0, -2.0, -10.0, 9.0, -26.0, -10.0}, -9.730454390642176)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []float64{-300.0, 21000.0, -78840000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, 9450000.0, 725760000.0, -630000.0}, -0.18741674478088172)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []float64{-2.0, -5.0, -9.0, -37.0, -17.0, -26.0, -37.0, -17.0}, -0.3443234988340114)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 665, []float64{1.0, -2.0, 3.0, 4.0, -4.0, -6.0, 7.0, -3.0, -2.0, -10.0, 3.0, 4.0}, -2.0561896805931)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []float64{1.0, -630002.0, 1935360000.0, -7.0, -4.0, -6.0, 7.0, -4.0, -8.0, 26.0, 9.0, -10.0, -3.0, 9.0}, 1.5951126848920862e-06)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []float64{-300.0, 21000.0, -1.0, 9450000.0, -78840000.0, -300.0, -1186740000.0, -1663750000.0, 725760000.0, -78840000.0}, 0.013337236099604821)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []float64{8.0, -1663750000.0, 10.0, 10.0, 26.0, -1.0, -1.0, 26.0}, 4.808414725770098e-09)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []float64{-300.0, 21000.0, 4.0, -630001.0, 9450000.0, 1935360000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, 7.0, -630000.0}, 0.014299325612076136)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []float64{1.0, -630002.0, 1935360000.0, 3.0, -7.0, -4.0, -6.0, 7.0, -7.0, -4.0, -8.0, -1663750000.0, -1186740000.0, -7.0, 9.0, -10.0, -3.0, 9.0}, 1.5951126848920865e-06)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []float64{-2.0, 3.0, 4.0, -4.0, -6.0, 7.0, -3.0, -2.0, -10.0, -300.0, 3.0, 4.0}, -0.6010979284777185)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []float64{0.0, 0.0, 0.0, 0.0, -1.0, 0.0, 1.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []float64{-300.0, 21000.0, -630000.0, 9450000.0, 395580000.0, -1186740000.0, -1186740000.0, -1663750000.0, 725760000.0, 21000.0}, 0.019838648508797664)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 7.0, 5.0, -1663750000.0, 9.0, -10.0}, 0.04753369598089132)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []float64{-2.0, -6.0, -8.0, -7.0, 4.0, -38.0}, -0.39312368565346617)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []float64{0.0, 0.0, 0.0, -26.0}, 0.0)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []float64{-2.0, -6.0, -9.0, -8.0, -26.0, -300.0}, -0.3203623663078556)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []float64{0.0, 0.0, 0.0, 0.0, -629999.0, -1.0}, 0.0)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []float64{1.0, -2.0, -1663750001.0, 4.0, -4.0, -6.0, 7.0, -3.0, -2.0, -10.0, 3.0, 4.0}, 2.4515757583523056e-05)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []float64{-1.0, -37.0, 10.0, 17.0, 26.0, 37.0}, -0.026840857732557864)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []float64{-300.0, 21000.0, -630000.0, 9450000.0, 395580001.0, -1186740000.0, -1186740000.0, -1663750000.0, 725760000.0, 21000.0}, 0.01983864850045812)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []float64{-4.0, -10.0, -26.0, -37.0, -37.0, -37.0}, -0.6861901160663108)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []float64{0.0, 2.0, 0.0, 5.0, 1.0, 4.0, 0.0, 4.0}, 0.0)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []float64{-2.0, -6.0, -10.0, -17.0, -26.0, -630001.0, -36.0, -17.0}, -0.07597984836649915)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []float64{0.0, -7.0, -1.0, 0.0, 1.0, -7.0}, 0.0)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []float64{1.0, -2.0, 3.0, 5.0, -5.0, 7.0, -8.0, -37.0, -10.0, -8.0}, 0.6149260885213693)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []float64{7.0, -38.0, -10.0, -17.0, -26.0, -37.0}, 0.17322120708962152)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []float64{-9.0, 1.0, -2.0, 3.0, -4.0, -6.0, 7.0, 9.0, 9.0, -10.0, 4.0, -2.0}, 1.6859955136118994)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []float64{-9.0, 2.0, -2.0, 3.0, -4.0, 8.0, -2.0, 9.0, -10.0, -2.0}, -5.824338779714899)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []float64{-300.0, -300.0, 21000.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -630000.0, 1935360000.0}, 0.5111908875721658)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []float64{2.0, -36.0, 0.0, 1.0}, 0.055560319774366596)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []float64{7.0, -38.0, -10.0, -18.0, -26.0, -37.0}, 0.17310251018018388)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []float64{-2.0, -6.0, 395580001.0, -7.0, -26.0, -630001.0}, -7.109715980786148e-05)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []float64{-300.0, 21000.0, 11.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0}, 0.013330556586028818)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []float64{0.0, -3.0, -2.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []float64{0.0, 0.0, -629999.0, -1.0}, 0.0)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []float64{0.0, -17.0, 0.0, 0.0, 0.0, -8.0, 0.0, -10.0, -7.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []float64{-1.0, -8.0, 0.0, 3.0, 1.0, 0.0, -17.0, 0.0, 5.0, 3.0}, -0.12572224592914105)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []float64{-300.0, 21000.0, -630000.0, 9450001.0, 725760000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -629999.0, -630000.0, -630000.0}, 0.017757856510155882)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
	check(t, 700, []float64{-2.0, -17.0, -10.0, -26.0, -37.0, -10.0}, -0.12430050707635083)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 701, []float64{-2.0, -5.0, -9.0, -18.0, -17.0, -26.0, -37.0, -17.0}, -0.5476282757434161)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []float64{0.0, 2.0, 0.0, 18.0, 0.0, 3.0, 4.0, 0.0, 5.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []float64{7.0, -28.0, -38.0, -10.0, -17.0, -37.0, 7.0, -10.0}, 0.19469058548216595)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, -1.0, -7.0}, 0.9852745702201557)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []float64{-300.0, -2.0, -5.0, -10.0, -17.0, -27.0, -17.0, -37.0}, -1.3620443118103527)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []float64{1.0, -2.0, 3.0, -2.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0, 1.0}, 0.5296244791342065)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []float64{0.0, 2.0, -1.0, 3.0, 1.0, 0.0, 1.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []float64{9.0, -6.0, 395580000.0, 0.0, -78840000.0, 3.0, 2.0, 7.0, -78840000.0, 8.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0, 9.0, -1.0, -10.0, 2.0}, 1.2321504478116667)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []float64{0.0, -8.0, 2.0, 0.0, 3.0, 1.0, 0.0, 0.0, 5.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []float64{0.0, -1186740000.0, 0.0, 0.0, 0.0, 0.0, -10.0, 4.0}, 0.0)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []float64{1.0, -629999.0, -630002.0, 1935360000.0, 37.0, -7.0, -4.0, -6.0, 7.0, -4.0, -8.0, 26.0, 9.0, -10.0, 17.0, 9.0}, 1.5873041068319156e-06)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []float64{9.0, -6.0, 395580000.0, 0.0, 3.0, 2.0, -78840000.0, 8.0, -10.0, 5.0, -1.0, 2.0, 3.0, 9.0, -1.0, 3.0}, 1.4966571670694773)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []float64{-1.0, -37.0, 10.0, 26.0, 37.0, 26.0}, -0.026845343278695387)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []float64{-300.0, 21000.0, -630001.0, 9450000.0, -78840000.0, -8.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0}, 1.2301861919400896)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []float64{-2.0, -10.0, -11.0, -7.0, -26.0, -630001.0}, -0.0732092512857687)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []float64{0.0, -4.0, 0.0, -26.0}, 0.0)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []float64{-300.0, 21000.0, -630001.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, -5.0, 725760000.0, 9450000.0, -630000.0, -1663750000.0}, 0.1649156597044857)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []float64{0.0, -4.0, 0.0, 0.0, 0.0, 0.0, -10.0, 4.0}, 0.0)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []float64{-26.0, -630000.0, 1.0, -36.0, 0.0, -36.0}, -4.126984126984127e-05)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []float64{0.0, 0.0, 0.0, 0.0, -1.0, 0.0, 0.0, -3.0, 0.0, -629999.0, 0.0, -10.0, -3.0, -3.0}, 0.0)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []float64{1.0, -26.0, 3.0, -4.0, -6.0, 8.0, -9.0, 9.0, -10.0, 3.0}, 0.038624318016297655)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 723, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -78840000.0, -630000.0}, 0.17511675436215196)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 725, []float64{-2.0, 3.0, 4.0, -4.0, -6.0, 7.0, -3.0, -2.0, -10.0, -300.0, 3.0, 4.0, -6.0, -6.0}, -0.6012333807541949)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []float64{0.0, 3.0, 0.0, 3.0, 1.0, 1.0, 4.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []float64{-9.0, 2.0, -2.0, 3.0, -4.0, -6.0, 8.0, -9.0, 9.0, -10.0, 3.0, -2.0, -6.0, 2.0}, 3.277975540011685)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []float64{-300.0, 21000.0, -630001.0, 9450000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, 7.0, -630000.0}, 0.01982829578525461)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []float64{9.0, -7.0, 3.0, -1.0, 10.0, 8.0, -1186740000.0, -10.0, 6.0, 5.0, -26.0, 6.0}, 0.04407286025315969)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []float64{-2.0, -17.0, -5.0, -10.0, 3.0, 10.0, -26.0, -37.0}, -0.12088749159416111)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []float64{-2.0, -6.0, -9.0, -8.0, -25.0, -630002.0}, -0.07596281542152894)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []float64{-9.0, 1.0, -2.0, 20999.0, 3.0, -4.0, -6.0, 7.0, -300.0, -9.0, 9.0, -10.0, 3.0, -2.0}, 2.1944574505725276)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []float64{2.0, -1.0, 0.0, 3.0, -36.0, 0.0, -17.0, 0.0, 5.0, 3.0}, 1.6937054595062613)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []float64{10.0, 17.0, 26.0, -6.0, 0.0, 26.0}, -0.9865105827024968)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []float64{0.0, -26.0, 3.0, -4.0, -6.0, 8.0, -9.0, 9.0, -10.0, -36.0}, 0.0)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []float64{-2.0, -10.0, -11.0, -7.0, 37.0, -630001.0}, -0.07319097152158965)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, -301.0, 1935360000.0, -1663750000.0, 725760000.0, 9449999.0, -1.0, -630000.0, 1935360000.0}, 0.054414323687951405)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []float64{-9.0, 1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -9.0, 10.0, -10.0, 3.0, -2.0, -2.0, -2.0}, -0.8607918018813911)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []float64{395580000.0, 5.0, 10.0, 4.0, 26.0, 37.0}, -25.598287577657278)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []float64{-2.0, 3.0, -5.0, -10.0, 3.0, 10.0, -26.0, -37.0}, -0.9373665265264222)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []float64{0.0, 0.0, 0.0, 0.0, -630000.0, 7.0, 0.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []float64{0.0, 20999.0, 2.0, 0.0, 3.0, 1.0, 0.0, 1.0, 5.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, 1935360000.0, -629999.0, 725760000.0, 9449999.0, -630000.0, 1935360000.0}, 0.046119826329506536)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []float64{-300.0, 21000.0, -630000.0, 9450000.0, 395580001.0, -1186740000.0, -1186740000.0, 725760000.0, 21000.0, -1186740000.0}, 0.019838493883665848)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []float64{1.0, -26.0, 3.0, -3.0, -6.0, 8.0, -9.0, 9.0, -10.0, 3.0}, 0.038626552679216705)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []float64{-300.0, 1935360000.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -78840000.0, -630000.0, -630000.0}, 1.5500992063492063e-07)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []float64{-1186740000.0, 9.0, -7.0, 2.0, 8.0, -4.0, -10.0, 7.0, 5.0, 6.0, -4.0, 9.0}, 5.50069485772542)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []float64{-1663750000.0, 10.0, 10.0, -1663750001.0, 26.0, -1663750001.0, -1.0, -1663750001.0, -1.0, 26.0}, 7999.418311588737)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []float64{9.0, -9.0, 3.0, 2.0, 8.0, -3.0, -4.0, -10.0, 6.0, 5.0, -8.0, -1.0}, 0.9682060346206943)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 750, []float64{-300.0, 37.0, 21000.0, -630000.0, 9450000.0, 20999.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -78840000.0, -630000.0, -630000.0, 9450000.0}, 0.08951488136759193)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []float64{-2.0, 9450000.0, -300.0, -17.0, -38.0, -26.0, -37.0, -2.0}, 2.1164021164021165e-07)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []float64{9.0, -7.0, 3.0, -28.0, 2.0, 8.0, -4.0, -10.0, 6.0, -1.0, -7.0, 8.0}, 1.3491521868990093)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 753, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360001.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0}, 0.17512674794361302)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []float64{1935360000.0, -3.0, 0.0, 1.0}, -1246.1993868845923)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []float64{-300.0, 21000.0, -630001.0, -78840000.0, -36.0, -1186740000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, 725760000.0, -630000.0, -36.0, -630001.0}, -0.024743338247187885)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []float64{-300.0, 21000.0, -630001.0, 9450000.0, 395580000.0, -1186740000.0, 1935360001.0, 725760000.0, 7.0, -630000.0}, 0.019828295785251346)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []float64{-4.0, -10.0, -26.0, -37.0, -37.0, -4.0}, -8.216172041073781)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []float64{0.0, 2.0, 0.0, 3.0, 1.0, 0.0, 1.0, -10.0}, 0.0)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []float64{-8.0, 4.0, -6.0, 3.0, 2.0, 8.0, -4.0, 725760000.0, -10.0, 6.0, 5.0, -1.0, 2.0, 17.0}, 0.072633106858851)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -4.0, -10.0, 6.0, -1.0, 2.0}, -1.0891710979023648)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []float64{-300.0, -36.0, -78840000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, 9450000.0, 725760000.0, -630000.0}, -0.1872922279506641)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []float64{-1.0, -6.0, -10.0, -6.0, -26.0, -38.0}, -0.6328944969665826)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []float64{1.0, -629999.0, -630002.0, 1935360000.0, 37.0, -7.0, -4.0, -5.0, -6.0, 7.0, -4.0, -8.0, 26.0, 37.0, -10.0, 17.0, 9.0, 17.0}, 1.5873041068319156e-06)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -300.0, 1935360000.0}, 0.04632750551536969)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []float64{9.0, -9.0, 3.0, 2.0, 8.0, -3.0, -10.0, 6.0, 8.0, 5.0, -8.0, -1.0}, 1.2897721049937054)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []float64{1.0, -2.0, -4.0, -6.0, 7.0, -9.0, 9.0, -10.0, 3.0, 1.0}, 0.284793998288177)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []float64{-6.0, 5.0, 10.0, 18.0, 26.0, 37.0}, 0.4060709589864673)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []float64{1.0, -2.0, 3.0, 10.0, -6.0, -78840000.0, 27.0, 10.0, 5.0, -8.0, 10.0, -10.0}, 0.026073630063962246)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []float64{-2.0, -6.0, 9450000.0, -11.0, -17.0, -38.0, 17.0, -26.0, -37.0, 9450000.0}, -0.00045972635545630944)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []float64{-300.0, 21000.0, 9450000.0, -78840000.0, -300.0, -1186740000.0, -1663750000.0, 725760000.0, 3.0, -300.0}, 0.004707047938731113)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 772, []float64{-1.0, -7.0, -10.0, -6.0, 9450001.0, -38.0}, -0.017472329725862042)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []float64{-630002.0, -2.0, -6.0, -7.0, 4.0, -38.0}, -6.95536417941631)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []float64{1.0, -2.0, 4.0, 5.0, -6.0, 7.0, 5.0, -8.0, 8.0, -10.0}, 1.0947989580289412)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []float64{0.0, 2.0, 0.0, 3.0, -630000.0, 0.0, 1.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []float64{1.0, -26.0, 3.0, -3.0, -6.0, 8.0, -9.0, 9.0, -10.0, -26.0}, 0.03862655267900155)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []float64{1.0, -36.0, -4.0, 1.0}, 0.027693156184240737)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []float64{1.0, -26.0, 3.0, -3.0, -6.0, -9.0, 9.0, -25.0}, 0.0386264981474496)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, -300.0, 725760000.0, -78840000.0, -630000.0, -1663750000.0}, 0.27968289872402)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []float64{-2.0, -6.0, -7.0, -7.0, -26.0, -38.0}, -0.572816387392289)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []float64{1.0, -2.0, 3.0, -2.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0, -5.0}, 0.528430068285677)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []float64{-11.0, -27.0, -2.0, -6.0, -10.0, -7.0, -26.0, -37.0}, -0.41405613905500993)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []float64{0.0, 5.0, 10.0, 395580001.0, 26.0, 10.0}, 0.0)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []float64{-2.0, -10.0, -17.0, -26.0, -37.0, -2.0}, -0.3595685016745704)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []float64{-26.0, -630000.0, -36.0, -36.0, 0.0, -36.0}, -4.126984126984127e-05)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []float64{-8.0, 4.0, -6.0, 3.0, 2.0, 8.0, -4.0, 4.0, 725760000.0, -10.0, 6.0, 5.0, -1.0, 2.0, 3.0, 6.0}, 0.10066824758459561)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []float64{2.0, 5.0, 17.0, -36.0, 26.0, 37.0, 4.0, -36.0}, 1.1966189121341424)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []float64{1.0, -2.0, 3.0, -2.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0, -5.0, 9.0}, 0.5760727473821936)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []float64{-300.0, 21000.0, 11.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 9450000.0, -630000.0}, -0.020248698321712253)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []float64{-300.0, 21000.0, -630001.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 725760000.0, 7.0, -1186740000.0, 725760000.0}, 0.08828672705617913)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []float64{1.0, -2.0, 3.0, 5.0, -6.0, 5.0, -1663750000.0, 3.0, 9.0, -10.0}, 0.028778002614626045)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []float64{-3.0, -2.0, 3.0, 3.0, -6.0, -3.0, 5.0, -6.0, 37.0, 3.0, -630001.0, -38.0, 9.0, -10.0, 3.0, -10.0, 9.0, 3.0}, 5.466421282858954)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []float64{-3.0, -2.0, 3.0, 3.0, -6.0, -3.0, 5.0, -6.0, 37.0, 3.0, -630001.0, -38.0, 9.0, -10.0, 3.0, -1186740000.0, 9.0, 3.0}, -0.2707561988612704)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 795, []float64{3.0, -2.0, 3.0, -4.0, 8.0, -6.0, 7.0, -8.0, 9.0, -10.0, 3.0, 3.0}, -2.774667440266925)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []float64{-300.0, 21000.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -630000.0, 1935360000.0, 725760000.0}, -0.023389517514874395)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []float64{-2.0, -6.0, 9450000.0, -10.0, -17.0, -38.0, -26.0, -37.0, -37.0, -37.0}, -0.0004597263554724855)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []float64{-300.0, 21000.0, -78840000.0, -36.0, -28.0, -1663750000.0, -630001.0, 9450000.0, 725760000.0, -630000.0}, -0.3596488799279956)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []float64{-300.0, 21000.0, -630000.0, 9450000.0, 395580001.0, -1186740000.0, -1663750000.0, 21000.0}, 0.01984010729769771)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 800, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 6.0, -9.0, 9.0, -10.0, 3.0}, 0.4903431583404371)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []float64{6.0, 1.0, -26.0, 3.0, -4.0, -6.0, 7.0, -9.0, 9.0, 0.0, -10.0, 3.0}, 0.5001319600229306)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630001.0}, 0.17512674723236038)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []float64{-2.0, -8.0, -3.0, 5.0, -6.0, 7.0, -8.0, 9.0, -10.0, 3.0}, -0.3233568373404774)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []float64{-300.0, 21000.0, -25.0, -630000.0, -78840000.0, 395580000.0, 1935360000.0, -1663750000.0, 1935360000.0, 725760000.0, 9449999.0, -1.0, -630000.0, 1935360000.0}, 0.014532419809666536)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 805, []float64{-1.0, 10.0, 17.0, 26.0, 17.0, 9.0, 0.0, 17.0}, 0.08576078989475899)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []float64{-1.0, -37.0, 10.0, 26.0, -36.0, 26.0}, -0.026846354557993533)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []float64{0.0, 20999.0, 2.0, 0.0, 3.0, 1.0, 0.0, 1.0, 5.0, 8.0, 1.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -10.0, 6.0, 5.0, 0.0, 2.0, 3.0, 9.0}, -1.199795360080766)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []float64{-301.0, -6.0, 9450000.0, -10.0, -17.0, -38.0, -26.0, -37.0}, -0.00564342702045441)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []float64{-300.0, 20999.0, -630000.0, 9450001.0, 725760000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -630000.0, 725760000.0}, 0.01775859623879309)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []float64{0.0, 2.0, 0.0, 3.0, 1.0, 4.0, 5.0, 1.0}, 0.0)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []float64{-2.0, -7.0, 395580001.0, -7.0, -26.0, -630001.0}, -7.109578689828798e-05)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []float64{-1.0, -8.0, 0.0, 3.0, 1.0, 0.0, -17.0, 0.0, 5.0, 21000.0}, -0.12574320334333725)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 816, []float64{-9.0, 1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -9.0, 9.0, 3.0, 6.0, -6.0}, 1.5790149899979111)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 818, []float64{3.0, -2.0, 3.0, -4.0, 8.0, -630000.0, 7.0, -8.0, 9.0, -10.0, 3.0, 3.0}, 0.08532465432943195)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []float64{1.0, -2.0, 3.0, -4.0, -6.0, 7.0, -8.0, 9.0, -26.0, 3.0}, 0.4878638590461901)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []float64{9.0, -7.0, 3.0, 725760000.0, -28.0, 2.0, 8.0, -6.0, -4.0, -10.0, 6.0, -1.0, -7.0, 8.0}, -0.0023160288077218798)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []float64{0.0, -1663750001.0, 0.0, 3.0, 1.0, 4.0, 0.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 823, []float64{1.0, -630002.0, 1935360000.0, 3.0, -7.0, -4.0, -6.0, 7.0, -1.0, -4.0, -8.0, -1663750000.0, -1186740000.0, 9.0, -10.0, -3.0, 9.0, -6.0}, 1.5951126848920865e-06)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []float64{-2.0, 3.0, -2.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0, 1.0, -8.0}, -1.3518857267269035)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -38.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9449999.0, -630000.0, 1935360000.0}, 0.02795541264279196)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []float64{-300.0, 21000.0, -630000.0, -78840000.0, 395580000.0, -1186740000.0, -1186740000.0, -1663750000.0, 725760000.0, -1186740000.0}, -0.023394576784270666)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []float64{-3.0, -2.0, 3.0, 1935360001.0, 9449999.0, -3.0, 5.0, -6.0, 37.0, 3.0, -630001.0, -630000.0, -8.0, 9.0, -10.0, 3.0, -10.0, 9.0}, 0.0011576141609444814)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []float64{-300.0, -78840001.0, 21000.0, -630001.0, -78840000.0, -36.0, -1186740000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, -630000.0}, -3.8051749897872276e-06)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []float64{-300.0, 21000.0, -630000.0, 7.0, 9450000.0, -78840000.0, -18.0, 395580000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -300.0, 1935360000.0}, 0.2885264262869936)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []float64{-1.0, 10.0, 17.0, 26.0, 17.0, 9.0, 0.0, 18.0}, 0.08576078737779089)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []float64{-5.0, -10.0, -27.0, -18.0, -7.0, -10.0}, -1.0289539621780273)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []float64{-300.0, 37.0, 21000.0, -630000.0, 9449999.0, 20999.0, -17.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -78840000.0, -630000.0, -630000.0, 9450000.0}, 0.08697724312815283)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []float64{0.0, 1.0, 0.0, -26.0}, 0.0)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []float64{2.0, 5.0, 10.0, 37.0}, -0.3401588100263433)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []float64{7.0, -17.0, -10.0, -18.0, -26.0, 7.0}, 0.3104069341444258)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []float64{-4.0, -10.0, -26.0, -37.0, 26.0, -4.0}, -0.4625856544977601)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []float64{0.0, 1935360001.0, 0.0, 3.0, 1.0, 0.0, 1.0, 5.0}, 0.0)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []float64{-1186740000.0, 9.0, -7.0, 2.0, 8.0, -4.0, 395580001.0, 7.0, 5.0, 6.0, -4.0, 9.0}, 1.2009369325178294)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []float64{9.0, -7.0, 3.0, 3.0, 8.0, -4.0, -10.0, 6.0, 5.0, -1.0}, 5.72930071120743)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []float64{-27.0, 21000.0, -630000.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 1.0, -1663750000.0, 725760000.0, 1.0, -630000.0}, 0.0013495147545765963)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -78840001.0, 6.0, 5.0, -1.0, 2.0, 3.0, 9.0}, 0.04065958880895577)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []float64{9.0, -6.0, 3.0, 2.0, 8.0, -9.0, -4.0, -10.0, 6.0, 5.0, -1.0, 3.0}, -1.4101622960054958)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []float64{-2.0, 3.0, -3.0, 5.0, -5.0, 7.0, -8.0, 9.0, -10.0, 3.0}, 2.4148624415671787)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []float64{-17.0, -301.0, -10.0, 3.0, -26.0, -37.0}, -0.05658740845980001)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []float64{1.0, -2.0, 3.0, -6.0, 6.0, -9.0, 9.0, -10.0}, 0.5506333651962809)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []float64{-300.0, 21000.0, -630001.0, 9450000.0, 395580000.0, -1186740000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -1186740000.0, -1186740000.0}, 0.019840081198517573)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []float64{1.0, -2.0, 3.0, 5.0, -5.0, 5.0, -1663750000.0, 3.0, 9.0, -10.0}, 0.028778006063813304)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []float64{-300.0, 21000.0, -78840000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, 9450000.0, 725760000.0, -630000.0, 21000.0, -630000.0}, 0.2244002446010971)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []float64{1.0, -26.0, 3.0, -3.0, -6.0, 8.0, -9.0, 9.0, -10.0, -26.0, -3.0, -26.0}, 0.038626552679000406)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
	check(t, 850, []float64{-2.0, 3.0, -2.0, -4.0, -6.0, 7.0, -8.0, 9.0, -10.0, -3.0, 1.0, -8.0, -6.0, -6.0}, -1.2877892085026725)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []float64{725759999.0, -300.0, 21000.0, -630001.0, 9450000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -1186740000.0}, 0.9350477126807893)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []float64{1.0, -630002.0, 1935360000.0, 3.0, -7.0, -630002.0, -4.0, -6.0, 7.0, -4.0, -8.0, -1663750000.0, -1186740000.0, 9.0, -18.0, 8.0, -3.0, 9.0}, 1.5951126848920865e-06)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []float64{-300.0, 21000.0, 0.0, -630001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, -7.0, 725760000.0, -630000.0, 1935360000.0, 725760000.0}, 0.014533619126281329)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []float64{-300.0, -78840001.0, 21000.0, -630001.0, -78840000.0, -36.0, -1186740000.0, -36.0, 1935360000.0, -1663750000.0, -630001.0, -630000.0, -300.0, 1935360000.0}, -3.8051749897872276e-06)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []float64{9.0, -7.0, 3.0, 2.0, 8.0, -4.0, -10.0, -10.0, 6.0, -1.0, -7.0, 9.0}, 1.2608224780549024)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []float64{-1.0, -10.0, -38.0, -6.0, -26.0, -38.0}, -1.1472598517110633)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []float64{-2.0, 27.0, -6.0, -10.0, -7.0, -26.0, -38.0, -26.0}, 0.07551172792881743)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []float64{1.0, -629999.0, -630002.0, 1935360001.0, 37.0, -7.0, -4.0, -6.0, 7.0, -4.0, -8.0, 26.0, 9.0, -10.0, 17.0, 9.0}, 1.5873041068319156e-06)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 859, []float64{1.0, -26.0, 3.0, -9.0, 9.0, -25.0}, 0.03861433955543684)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []float64{0.0, 17.0, 0.0, 7.0}, 0.0)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []float64{1.0, -27.0, 3.0, -4.0, -6.0, 8.0, -9.0, 9.0, -10.0, 3.0}, 0.037182631144272914)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []float64{-8.0, -6.0, 3.0, 2.0, 8.0, -4.0, 725760000.0, -10.0, 5.0, -1.0, 5.0, 3.0}, -0.04688831175641853)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 864, []float64{7.0, -38.0, -10.0, -17.0, -26.0, 4.0, -37.0, -17.0}, 0.17334323068788443)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []float64{1.0, -11.0, -2.0, 3.0, 5.0, -6.0, 7.0, 5.0, -1663750000.0, 9.0, -10.0, -11.0}, 0.061062995145162315)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []float64{1.0, -2.0, 3.0, 5.0, 18.0, 7.0, -8.0, -37.0, -10.0, -8.0}, 0.8171877731007549)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 868, []float64{-9.0, 3.0, 5.0, -6.0, -8.0, 9.0, -10.0, -8.0, -8.0, 3.0}, 3.6142297195700164)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []float64{9.0, 4.0, -6.0, 3.0, 2.0, 8.0, -4.0, 725760000.0, -9.0, 6.0, 5.0, -1.0, 2.0, 3.0}, -0.07382122525023274)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []float64{-300.0, 21000.0, -299.0, -630001.0, -78840000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, -630000.0, -1663750000.0, -78840000.0}, 0.014588391041906148)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []float64{-1.0, 5.0, 10.0, 21000.0, 17.0, 37.0}, 0.03391102612359204)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []float64{0.0, 26.0, 0.0, 3.0, -9.0, 0.0, 5.0, -9.0}, 0.0)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []float64{-300.0, 21000.0, -630000.0, 9450001.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, -1663750000.0, 725760000.0, 9450000.0, -630000.0, -1186740000.0, 725760000.0}, 0.17500334944828996)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []float64{-630001.0, -2.0, 3.0, 5.0, -6.0, 7.0, 5.0, -8.0, 8.0, -10.0}, -3.3100287796826193)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []float64{-1.0, -37.0, 17.0, 26.0, 37.0, 10.0}, -0.02671211415775957)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []float64{0.0, 0.0, 0.0, 0.0, -630000.0, 1.0, 0.0, 1.0, 0.0, -630000.0}, 0.0)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 878, []float64{-300.0, 21000.0, -630000.0, 9450000.0, -78840000.0, 395580000.0, -1186740000.0, -1186740000.0, -1663750000.0, -1663750001.0, 725760000.0, 21000.0}, -0.960250738834117)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []float64{-2.0, -6.0, -10.0, 9.0, -26.0, -10.0, -10.0, -10.0}, -1.6479182782711335)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []float64{-300.0, 21000.0, 27.0, -78840000.0, 395580000.0, -1186740000.0, 1935360000.0, 1.0, -1663750000.0, 725760000.0, 1.0, -630000.0}, -0.020248651835651044)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []float64{-16.0, -17.0, -301.0, -10.0, 3.0, -26.0, -37.0, 3.0}, 12.999172263619007)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []float64{-17.0, -10.0, 21000.0, 3.0, -10.0, -26.0, -37.0, -10.0}, -0.028215096045552092)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []float64{1.0, -2.0, 3.0, -3.0, -6.0, 7.0, -8.0, -2.0, -10.0, 3.0}, 0.5101023787927617)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []float64{-630001.0, -2.0, 3.0, 5.0, -6.0, 8.0, 5.0, -8.0, 8.0, -10.0}, -3.3102687601196803)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []float64{7.0, -28.0, -38.0, -27.0, -17.0, -37.0, 7.0, -10.0}, 0.1919905686824449)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
}
