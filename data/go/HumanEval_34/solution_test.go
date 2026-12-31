package solution

import (
	"math"
	"testing"
	"cmp"
)

var _ = math.Copysign

func equalValue[T cmp.Ordered](got, want T) bool {
	if cmp.Compare(got, want) == 0 {
		return true
	}
	g, ok := any(got).(float64)
	if !ok {
		return false
	}
	w := any(want).(float64)
	if math.IsInf(g, 0) || math.IsInf(w, 0) {
		return false
	}
	return math.Abs(g-w) <= 1e-06+1e-7*math.Abs(w)
}

func check[T cmp.Ordered](t *testing.T, c int, l []T, want []T) {
	t.Helper()
	got := Unique(l)
	if len(got) != len(want) {
		t.Fatalf("case %d: got %#v, want %#v", c, got, want)
	}
	for i := range want {
		if !equalValue(got[i], want[i]) {
			t.Fatalf("case %d: got %#v, want %#v", c, got, want)
		}
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{5, 3, 5, 2, 3, 3, 9, 0, 123}, []int{0, 2, 3, 5, 9, 123})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{1, 1, 1, 1}, []int{1})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{2, 1, 2, 1}, []int{1, 2})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{0, 0, 0, 0}, []int{0})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{-1, 5, -1, 3, 5, 2, 5}, []int{-1, 2, 3, 5})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"a", "b", "b", "c", "d", "d"}, []string{"a", "b", "c", "d"})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []float64{1.1, 2.2, 3.3, 4.4, 4.4}, []float64{1.1, 2.2, 3.3, 4.4})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{1, 0, 0, 1}, []int{0, 1})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{}, []int{})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{2, 2, 2, 2, 2, 2}, []int{2})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"apple", "banana", "orange"}, []string{"apple", "banana", "orange"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{1}, []int{1})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{2, 1, 2, 1, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"apple", "banana", "d", "orange"}, []string{"apple", "banana", "d", "orange"})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"apple", "banana", "lQd", "orange"}, []string{"apple", "banana", "lQd", "orange"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"apple", "banana", "olQdrange"}, []string{"apple", "banana", "olQdrange"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{0, 1, 0, 0, 1, 0}, []int{0, 1})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"apple", "d", "orange"}, []string{"apple", "d", "orange"})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{2, 1, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{0, 0, 0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{2, 2, 5, 2, 2, 2}, []int{2, 5})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{1, 1, 1}, []int{1})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{2, 1, 1, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []float64{3.0219968583931567, 1.1, 2.2, 4.4, 4.4}, []float64{1.1, 2.2, 3.0219968583931567, 4.4})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{2, 2, 5, 2, 2, 2, 2, 2}, []int{2, 5})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{2, 1, 2, 1, 1, 3, 1}, []int{1, 2, 3})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{-1, 1}, []int{-1, 1})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []float64{1.1, 2.2, 3.3, 4.4, 4.4, 2.2}, []float64{1.1, 2.2, 3.3, 4.4})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []float64{1.1, 3.187467502157803, 3.3, 4.4, 4.4}, []float64{1.1, 3.187467502157803, 3.3, 4.4})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{1, 2, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []float64{1.1, 2.2, 3.3, 4.4, 4.4, 2.2, 1.1}, []float64{1.1, 2.2, 3.3, 4.4})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{2, 1, 2, 1, 1, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []float64{1.1, 2.2, 3.3, 4.4, 4.4, 4.4}, []float64{1.1, 2.2, 3.3, 4.4})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"apple", "d", "orange", "d"}, []string{"apple", "d", "orange"})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{2, 1, 2, 1, 1, 1, 2, 1}, []int{1, 2})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"apple", "banana", "lQd", "oralQdnge"}, []string{"apple", "banana", "lQd", "oralQdnge"})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"apple", "banana", "lQd", "llQd", "orange"}, []string{"apple", "banana", "lQd", "llQd", "orange"})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{2, 1, 1, 1, 2, 1}, []int{1, 2})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{1, 0, 0, 1, 0}, []int{0, 1})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []float64{3.0219968583931567, 1.1, 2.2, 2.2, 4.4, 4.4, 3.0219968583931567, 2.2}, []float64{1.1, 2.2, 3.0219968583931567, 4.4})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"alQd", "dapple", "banana", "oralQdnge"}, []string{"alQd", "banana", "dapple", "oralQdnge"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{1, 1, 0, 0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{2, 1, 1, 2, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{3, 1, 1, 1}, []int{1, 3})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"apple", "banana", "orange", "banana"}, []string{"apple", "banana", "orange"})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{1, 1, 1, 2, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{1, 0, 1, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []float64{3.0219968583931567, 1.1, 2.2, 4.4}, []float64{1.1, 2.2, 3.0219968583931567, 4.4})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{2, 1, 1, 1, 1, 2, 1}, []int{1, 2})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []float64{3.4145447979043606, 1.5142493540603779, 1.1, 2.2, 2.2, 4.4, 4.4, 3.0219968583931567, 2.2}, []float64{1.1, 1.5142493540603779, 2.2, 3.0219968583931567, 3.4145447979043606, 4.4})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{2, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{2, 1, 1, 1, 0, 2, 1, 1}, []int{0, 1, 2})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"alQd", "dapple", "banana", "aQd", "oralQdnge"}, []string{"aQd", "alQd", "banana", "dapple", "oralQdnge"})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{2, 1, 1, 1, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"a", "b", "b", "c", "dd", "d"}, []string{"a", "b", "c", "d", "dd"})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []float64{3.0219968583931567, 1.1, 4.4, 4.4, 1.1}, []float64{1.1, 3.0219968583931567, 4.4})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"apple", "nbanana", "lQd", "oralQdnge"}, []string{"apple", "lQd", "nbanana", "oralQdnge"})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"a", "banana", "b", "b", "c", "dd", "d"}, []string{"a", "b", "banana", "c", "d", "dd"})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"apple", "banana", "lQd", "oralQdnge", "oralQdnge"}, []string{"apple", "banana", "lQd", "oralQdnge"})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{0, 1, 0, 0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"apple", "banana", "orangce", "banana"}, []string{"apple", "banana", "orangce"})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{2, 1, 1, 2, 1, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"orappleange", "apple", "banana", "lQd", "llQd", "orange", "banana", "banana"}, []string{"apple", "banana", "lQd", "llQd", "orange", "orappleange"})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []float64{1.1, 2.2, 1.5142493540603779, 4.4, 2.2, 1.1}, []float64{1.1, 1.5142493540603779, 2.2, 4.4})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []float64{1.1, 2.2, 3.3, 4.4, 4.4, 1.1}, []float64{1.1, 2.2, 3.3, 4.4})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"adapplelQd", "dapple", "dapple", "banana", "aQd", "oralQdnge"}, []string{"aQd", "adapplelQd", "banana", "dapple", "oralQdnge"})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{-1, 1, 2, 1, 1}, []int{-1, 1, 2})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{1, 0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{0, 0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{3, 1, 2, 1, 1, 3, 2}, []int{1, 2, 3})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{0, 0, 1, 0, 0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"banana", "olQdrange"}, []string{"banana", "olQdrange"})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"apple", "banana", "banaorangcena", "d", "orange"}, []string{"apple", "banana", "banaorangcena", "d", "orange"})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []float64{1.1, 2.2, 4.4, 4.4, 4.4}, []float64{1.1, 2.2, 4.4})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{2, -1, 5, 2, 2, 2, 2}, []int{-1, 2, 5})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{3, 1, 1}, []int{1, 3})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{"orappleange", "apple", "banana", "lQd", "llQd", "orange", "banaorangcena", "banana", "banana"}, []string{"apple", "banana", "banaorangcena", "lQd", "llQd", "orange", "orappleange"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"apple", "orange"}, []string{"apple", "orange"})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []float64{3.0219968583931567, 1.1, 2.2, 4.4, 4.4, 3.0219968583931567, 2.2}, []float64{1.1, 2.2, 3.0219968583931567, 4.4})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{"apple", "d", "orange", "appple", "d"}, []string{"apple", "appple", "d", "orange"})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{2, 1, 2, 1, 1}, []int{1, 2})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{1, 1, 0, 1, 1, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{2, 5, 2, 2, 2}, []int{2, 5})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{2, 2, 2, 2, 2}, []int{2})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"orappleange", "apple", "banana", "lQd", "llQd", "orange", "banana"}, []string{"apple", "banana", "lQd", "llQd", "orange", "orappleange"})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{0, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{0, 0, 1, 0, 0, 1, 1, 1, 1}, []int{0, 1})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"adapplelQd", "dapple", "davcvAoc", "banana", "aQd", "oralQdnge"}, []string{"aQd", "adapplelQd", "banana", "dapple", "davcvAoc", "oralQdnge"})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{-2, -5, 5, 0, -84, 2, -19}, []int{-84, -19, -5, -2, 0, 2, 5})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{2, 1, 2, 1, 1, -19, 1, 2, 1}, []int{-19, 1, 2})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"apple", "banana", "alpple", "lQd", "oralQdngee"}, []string{"alpple", "apple", "banana", "lQd", "oralQdngee"})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"banana", "orangce", "banana", "banana", "banana"}, []string{"banana", "orangce"})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"apple", "orange", "orange"}, []string{"apple", "orange"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"apple", "banana", "banaorangcena", "d"}, []string{"apple", "banana", "banaorangcena", "d"})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0}, []float64{-1.0, 0.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h"}, []string{"a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 101, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 106, []string{"e", "h", "", "e", "b", "pExeV", "j"}, []string{"", "b", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 111, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -4}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 9}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -1}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 118, []int{-1, -2, -3, -3, -4, -4, -5, -4, -6, -1, -2}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 120, []string{"e", "h", "", "e", "b", "pExeV", "j", "e"}, []string{"", "b", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{-1, -2, -3, -4, -4, -4, -5, -6, -2}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 124, []float64{1.0, -2.0, 0.0, 1.0, -1.0, 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -2.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 127, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.9, 123.0})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 130, []string{"a", "b", "b", "h", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g"}, []string{"a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 7}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, 7}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 9, 10, 5, 7, 2, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 136, []int{1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 7}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 138, []string{"e", "jc", "h", "", "e", "b", "pExeV", "j"}, []string{"", "b", "e", "h", "j", "jc", "pExeV"})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, -6, 9, 9, 9, 10, 7}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 9}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []float64{1.0, 1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 143, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0}, []float64{-1.0, 0.0, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 148, []string{"e", "ECshjYINy", "h", "", "e", "b", "pExeV", "e"}, []string{"", "ECshjYINy", "b", "e", "h", "pExeV"})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []float64{3.0, 2.1, 5.0, 3.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0}, []float64{-1.0, 0.0, 1.0, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
	check(t, 150, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 7}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []float64{1.0, -2.0, 0.0, 1.0, -1.0, 6.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -2.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 153, []string{"h", "h", "", "e", "b", "pExeV", "j", "e"}, []string{"", "b", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []float64{1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 56.54080059170911, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 56.54080059170911, 10000000000.0})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 157, []int{1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 8, 8, 9, 9, 10}, []int{1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 159, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, -4, 8, 8, 9, 0, 9, 10}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 161, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 1}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{-1, -2, 10, -3, -4, -4, -4, -5, -6, -4, -6}, []int{-6, -5, -4, -3, -2, -1, 10})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []float64{1.0, -1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{1, 2, 2, 3, 4, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "g", "g", "g"}, []string{"", "a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"e", "ECshjYINy", "h", "", "e", "b", "pExeV"}, []string{"", "ECshjYINy", "b", "e", "h", "pExeV"})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{-1, -2, -3, -3, -4, -4, -5}, []int{-5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []float64{1.2, 3.0, 2.1, 3.0, 5.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 2.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -1, -3, -2}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{-1, -2, 7, 10, -3, -4, -4, -4, -5, -6, -4, -6}, []int{-6, -5, -4, -3, -2, -1, 7, 10})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"e", "", "e", "b", "pExeV"}, []string{"", "b", "e", "pExeV"})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{-1, -2, -3, -3, -3, -4, -4, -5}, []int{-5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 175, []float64{1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 177, []int{1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 6, 8, 8, 9, 9, 9, 10, 9}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 182, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 56.54080059170911, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 56.54080059170911, 10000000000.0})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"e", "h", "", "b", "pExeV", "j"}, []string{"", "b", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []float64{1.0, -1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 186, []int{1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 8, -4, 8, 8, 9, 3, 9, 9, 10, 9}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 188, []int{1, 2, 2, 3, 4, 4, 5, 6, 9, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 56.54080059170911, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1.0, 56.54080059170911, 10000000000.0})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 191, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []float64{79.99554601308219, 1.0, 67.273871303927, -37.870125015714585, 42.7293925790639}, []float64{-37.870125015714585, 1.0, 42.7293925790639, 67.273871303927, 79.99554601308219})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{-1, -2, -3, -3, -4, -4, -4, -5, -3, -6}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 195, []int{2, 2, 3, 4, 6, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10}, []int{2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []float64{1.0, 1.0, 0.0, 1.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 199, []int{1, 2, 1, 3, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
	check(t, 200, []int{-1, -2, 7, -3, -4, -4, -4, -5, -6, -4, -6}, []int{-6, -5, -4, -3, -2, -1, 7})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3, 2}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 205, []float64{1.0, -1.0, 1.0, 0.0, -1.0, 0.0, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 207, []string{"e", "jc", "h", "", "e", "b", "j"}, []string{"", "b", "e", "h", "j", "jc"})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 210, []int{1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{1, 2, 1, 1, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 213, []int{2, 2, 3, 4, 6, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9}, []int{2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []float64{1.0, 1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1e-05}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 216, []int{1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 9}, []int{1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 7, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"e", "h", "", "e", "pExeV", "j", "e", "pExeV"}, []string{"", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 222, []float64{1.0, 2.0, -5.0, 1.0, 0.0, -1.0, 0.0, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0}, []float64{-10000000000.0, -5.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 2.0, 10000000000.0})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 224, []int{1, 9, 2, 2, 3, 4, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 4}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 226, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, -8.994991491430363e-11, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, -8.994991491430363e-11, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, -4, 8, 9, 0, 9, 10}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 229, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 1.0, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{7, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 233, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 5.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []float64{1.0, -1.0, 1.0, 0.0, -1.0, 0.3, -8.994991491430363e-11, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, -1e-10, -8.994991491430363e-11, 0.0, 1e-10, 1e-05, 0.3, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []float64{1.0, -1.0, 1.0, 0.0, -1.0, 0.3, -8.994991491430363e-11, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -37.870125015714585, -0.3091755696233933, 1.0, -1.0}, []float64{-10000000000.0, -37.870125015714585, -1.0, -0.3091755696233933, -1e-10, -8.994991491430363e-11, 0.0, 1e-10, 1e-05, 0.3, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{7, 1, 2, 2, 3, 4, 5, 6, 7, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{-1, -2, 10, -3, -4, -4, -4, -5, -6, -4, -6, -4}, []int{-6, -5, -4, -3, -2, -1, 10})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 240, []int{1, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 6, 8, 8, 9, 9, 9, 10}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 242, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 4.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 1.0, 0.1, 0.3, 123.0, 3.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 4.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 8, -5, 8, 8, 9, 9, 9, 10, 9}, []int{-5, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{-1, -2, -3, -3, -4, -4, -4, -5, -3}, []int{-5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 247, []int{2, 1, 2, 2, 3, 4, 4, 4, 5, 6, 2, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 9}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 249, []int{1, 2, 2, 3, 4, 4, 5, 0, 6, 7, 7, 7, 10, 8, -4, 8, 8, 9, 9, 9, 10, 9}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
	check(t, 251, []float64{3.0, 2.1, 5.0, 3.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 3.0}, []float64{-1.0, 0.0, 1.0, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 253, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 42.7293925790639, 1.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 42.7293925790639, 10000000000.0})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 257, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, -4, 8, 8, 9, 1, 9, 10}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"", "e", "b", "pExeV"}, []string{"", "b", "e", "pExeV"})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 260, []float64{1.0, 1.0, 0.0, 1.0, 1.0, -1.0, 0.0, 0.0, 0.3288249897444142, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10, 1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 0.3288249897444142, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 262, []string{"e", "h", "", "e", "b", "j", "e"}, []string{"", "b", "e", "h", "j"})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 264, []int{-1, -2, -3, -4, -5, -4, -5, -3, -6}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"e", "h", "", "ff", "b", "pExeV", "j"}, []string{"", "b", "e", "ff", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 267, []float64{1.0, 2.0, -5.0, 1.0, 0.0, -1.0, 0.0, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0, 10000000000.0}, []float64{-10000000000.0, -5.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1.0, 2.0, 10000000000.0})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 269, []string{"", "jc", "h", "", "b", "pExeV", "j"}, []string{"", "b", "h", "j", "jc", "pExeV"})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 3.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []float64{79.99554601308219, 1.0, 67.273871303927, 42.7293925790639}, []float64{1.0, 42.7293925790639, 67.273871303927, 79.99554601308219})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{7, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 274, []string{"", "h", "", "b", "pExeV", "j"}, []string{"", "b", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 278, []int{1, 2, 1, 2, 1, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 4.0, -6.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 1.0, 0.1, 0.3, 123.0, 3.0}, []float64{-6.0, -1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 4.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 282, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 6.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 6.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 285, []int{1, 2, 3, 4, 4, 6, 7, 7, 7, 8, -4, 6, 8, 8, 9, 9, 9, 10}, []int{-4, 1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []float64{1.0, 1.0, 0.0, 0.3, 1.0, 1.0, -1.0, 0.0, 0.17546866697957042, 0.3288249897444142, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10, 1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 0.17546866697957042, 0.3, 0.3288249897444142, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-10, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0, 10000000000.0, 1e-10}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{1, 2, 1, 2, 1, 3, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 291, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-10, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0, 10000000000.0, 1e-10, 1e-10}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []float64{1.2, 3.0, 2.1, -5.0, 5.0, 1.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0}, []float64{-5.0, -1.0, 0.0, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 297, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 3.0, 3.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 56.54080059170911, 1.2, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1.0, 1.2, 56.54080059170911, 10000000000.0})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{-1, -2, -3, -3, -4, -4, -5, -3}, []int{-5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
	check(t, 300, []float64{1.0, 2.0, -5.0, 1.0, 0.0, 0.0, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0, 10000000000.0}, []float64{-10000000000.0, -5.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1.0, 2.0, 10000000000.0})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 302, []float64{-66.10046531531907, 0.1, 3.0, 0.1, -71.3414441891051, -90.7188481644048}, []float64{-90.7188481644048, -71.3414441891051, -66.10046531531907, 0.1, 3.0})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 304, []int{1, 2, 0, 1, 2, 0, 1, 2, 1, 2, 3, 4, 4, 3, 4, 3, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 306, []string{"a", "b", "b", "h", "c", "c", "c", "d", "d", "d", "e", "", "e", "e", "f", "f", "f", "g", "g", "g", "e"}, []string{"", "a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{1, 2, 1, 2, 1, 5, 3, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []float64{1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 56.54080059170911, 9278210287.241545, -10000000000.0, 1e-10, -1e-10, -1.0, 0.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 56.54080059170911, 9278210287.241545})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{1, 2, 2, 3, 4, 4, 5, 6, -1, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 311, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 313, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, -12314420669.112356, 1e-10, -1e-10}, []float64{-12314420669.112356, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"e", "ECshjYINy", "h", "", "e", "b", "pExeV", "dddddd", "e", "e"}, []string{"", "ECshjYINy", "b", "dddddd", "e", "h", "pExeV"})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, -1, 9, 10, 7}, []int{-1, 1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 3, 1, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []float64{1.0, 1.0, 0.0, 1.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10, 10000000000.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 319, []float64{1.0, 1.0, 0.0, 1.0, 1.0, -1.0, 0.0, 0.0, 0.3288249897444142, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10, 1.0, 1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 0.3288249897444142, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"a", "b", "b", "h", "c", "ab", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g"}, []string{"a", "ab", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 323, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 4}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{-1, -2, 10, -3, -4, -4, -1, -5, -6, -4, -6, -4}, []int{-6, -5, -4, -3, -2, -1, 10})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 327, []int{-2, -2, -3, -3, -4, -4, -5, -3}, []int{-5, -4, -3, -2})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 329, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 8, 8, 9, 9, 10}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, -3.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0}, []float64{-3.0, -1.0, 0.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{1, 2, 1, 2, 1, 1, 2, 1, 2, 3, 3, 4, 3, 4, 2, 4, 3, 4, 2}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{1, 2, 1, 1, 1, 2, 2, 2, 3, 4, 3, 4, 3, 4, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"t", "e", "ECshjYINy", "h", "", "e", "b", "pExeV", "dddddd", "e", "e"}, []string{"", "ECshjYINy", "b", "dddddd", "e", "h", "pExeV", "t"})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 335, []int{1, 2, 1, 2, 1, 3, 1, 2, 1, 2, 2, 4, 3, 4, 5, 3, 4, 2}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, -12314420669.112356, 10000000000.0, -1e-10}, []float64{-12314420669.112356, -1.0, -1e-10, 0.0, 1e-05, 1.0, 2.1, 10000000000.0})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{-1, -2, -3, -3, -4, -4, -5, -6, -1}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{-2, -2, -3, -3, -4, -4, -5, -3, -3}, []int{-5, -4, -3, -2})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 340, []float64{1.0, 1.0, 0.0, 0.3, 1.0, 1.0, -1.0, 0.0, 0.17546866697957042, 0.3288249897444142, -1.2893213949526219, 1e-05, -10000000000.0, -1e-10, 1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 0.17546866697957042, 0.3, 0.3288249897444142, 1.0})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 342, []int{-1, -2, -3, -3, -4, -4, -5, -6, -1, -1}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, -66.10046531531907, 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, -66.10046531531907, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -66.10046531531907, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 345, []int{-1, -2, -3, -4, -5, -4, -5, -7, -3, -6}, []int{-7, -6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []float64{1.2, 3.0, 2.9580363044770213, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 1.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.0, 1.2, 2.0, 2.1, 2.9580363044770213, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 3, 4, 3, 4, 2, 4, 3, 4, 2}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 350, []int{-2, -3, -3, -4, -4, -5}, []int{-5, -4, -3, -2})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []float64{-66.10046531531907, 0.1, 42.7293925790639, 3.0, 0.1, -72.21907533088742, -90.7188481644048}, []float64{-90.7188481644048, -72.21907533088742, -66.10046531531907, 0.1, 3.0, 42.7293925790639})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"e", "h", "", "pExeV", "j", "e"}, []string{"", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 354, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-10, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0, 10000000000.0, 1e-10, 1e-10, 1.0}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{1, 2, 2, 3, 4, 5, 7}, []int{1, 2, 3, 4, 5, 7})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 357, []string{"a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "bdddddd", "e", "", "e", "", "f", "f", "f", "g", "g", "g"}, []string{"", "a", "b", "bdddddd", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 360, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 10}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 362, []int{1, 2, 3, 4, 4, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{1, 2, 3, 4, 4, 4, 5, 6, 7, 1}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 370, []string{"h", "h", "", "e", "b", "b", "pExeV", "j", "e"}, []string{"", "b", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 372, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, -10000000000.0, 1e-10, -1e-10, -1.0}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{-1, -2, 7, -3, -4, -4, -4, -5, -6, -4, -6, -4}, []int{-6, -5, -4, -3, -2, -1, 7})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 375, []float64{1.0, 1.0, 0.0, 1.0, -1.0, 0.0, -1.2893213949526219, 1e-05, -10000000000.0, -1e-10, 1.0, 1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 1.0})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []float64{-58.88949054355421, 79.99554601308219, 1.0, 67.273871303927, 42.7293925790639}, []float64{-58.88949054355421, 1.0, 42.7293925790639, 67.273871303927, 79.99554601308219})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 379, []int{1, 2, 2, 3, 4, 0, 4, 5, 6, 7, 6}, []int{0, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 382, []string{"e", "ECshjYINy", "egddddd", "h", "", "e", "b", "pExeV", "dddddd", "e", "e"}, []string{"", "ECshjYINy", "b", "dddddd", "e", "egddddd", "h", "pExeV"})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 385, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []float64{1.0, 2.0, -5.0, 1.0, 0.0, 1.9483835605403843, 0.0, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0, 10000000000.0, -1.0}, []float64{-10000000000.0, -5.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1.0, 1.9483835605403843, 2.0, 10000000000.0})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 388, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10, -1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 390, []int{1, 2, 1, 2, 1, 5, -61, 3, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2}, []int{-61, 1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{1, 2, 1, 1, 1, 2, 2, 2, 3, 3, 4, 3, 4, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{1, 2, 1, 1, 1, 2, 2, 2, 3, 4, 3, 4, 3, 4, 1, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8, 4}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 3.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 5.0, 5.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 1}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 399, []float64{-66.10046531531907, 42.7293925790639, 3.0, 0.1, -72.21907533088742, -46.81086533024782, -90.7188481644048}, []float64{-90.7188481644048, -72.21907533088742, -66.10046531531907, -46.81086533024782, 0.1, 3.0, 42.7293925790639})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
	check(t, 402, []int{1, 2, 1, 2, 1, 1, 2, 1, -6, 3, 3, 4, 3, 4, 3, 4}, []int{-6, 1, 2, 3, 4})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 404, []float64{1.0, 2.0, -5.0, 1.0, 0.0, 0.0, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0, 10000000000.0, 1.0}, []float64{-10000000000.0, -5.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1.0, 2.0, 10000000000.0})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{1, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 10, 9}, []int{1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{"e", "ECshjYINy", "h", "", "e", "b", "pExeV", "dddddd", "e", "e", "e"}, []string{"", "ECshjYINy", "b", "dddddd", "e", "h", "pExeV"})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{1, 2, 2, 3, 5, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 411, []string{"a", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "NECshjYINy", "g", "h"}, []string{"NECshjYINy", "a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []float64{-37.870125015714585, 1.0, 67.273871303927, 42.7293925790639}, []float64{-37.870125015714585, 1.0, 42.7293925790639, 67.273871303927})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 415, []int{1, 2, 2, 3, 4, 4, 5, 0, 6, -4, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 9}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{-6, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 8, -4, 8, 9, 0, 9, 10}, []int{-6, -4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-10, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0, -4.0, 10000000000.0, 1e-10, 0.006947841568300186, 1e-10, 1.0}, []float64{-10000000000.0, -4.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 0.006947841568300186, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []float64{1.2, 3.0, 2.1, 3.0, 5.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 2.0, 9.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 421, []int{-1, -2, -3, -3, -4, -7, -4, -5, -6, -1, -3, -2}, []int{-7, -6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 423, []int{-2, -2, -3, -3, -4, -4, -3}, []int{-4, -3, -2})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []float64{1.0}, []float64{1.0})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"h", "h", "gddddd", "e", "b", "pExeV", "j", "e"}, []string{"b", "e", "gddddd", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"", "jc", "h", "", "b", "hdd", "j"}, []string{"", "b", "h", "hdd", "j", "jc"})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 428, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 0.0, 123.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0}, []float64{0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.9, 123.0})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{1, 2, 2, 3, 4, 4, 4, 7, 7, 7, 8, 8, 8, 8, 9, 9, 10}, []int{1, 2, 3, 4, 7, 8, 9, 10})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 432, []float64{-1.0, 0.0, 0.0, 1.0, -1.0, 1e-05, 1.0, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 434, []string{"a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "jc", "g", "g", "g"}, []string{"", "a", "b", "c", "d", "e", "f", "g", "h", "jc"})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{-1, -2, -3, -4, -5, -4, -5, -3, -6, -2}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{3, 7, 1, 2, 2, 3, 4, 5, 7, 7}, []int{1, 2, 3, 4, 5, 7})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []float64{1.0, 1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 87.01359618153987, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 87.01359618153987, 10000000000.0})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{-1, -1, -3, -3, -5, -4, -5, -3, -1}, []int{-5, -4, -3, -1})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []float64{1.0, 1.0, 0.0, 1.3535014664074156e-05, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 10000000000.0, -10000000000.0, -1e-10, 0.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 1.3535014664074156e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []float64{1.0, -2.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0}, []float64{-10000000000.0, -2.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{"h", "h", "", "e", "b", "ejc", "b", "pExeV", "j", "e"}, []string{"", "b", "e", "ejc", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"e", "ECshjYINy", "tt", "", "e", "b", "pExeV", "e"}, []string{"", "ECshjYINy", "b", "e", "pExeV", "tt"})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 444, []int{-1, -2, 7, -3, -4, -4, -4, -1, -4, -6, -4}, []int{-6, -4, -3, -2, -1, 7})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{-1, -2, -6, -3, -3, -4, -4, -5, -3, -6, -1, -1}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 447, []string{"b", "b", "h", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "ggNEEeejce", "g", "g", "g"}, []string{"b", "c", "d", "e", "f", "g", "ggNEEeejce", "h"})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{-2, -3, -4, -4, -5}, []int{-5, -4, -3, -2})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{-1, -2, 10, -3, -4, -4, -4, -5, -6, -4, 123, -6}, []int{-6, -5, -4, -3, -2, -1, 10, 123})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
	check(t, 451, []string{"a", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "jc", "g", "g", "VGObmuVg"}, []string{"", "VGObmuVg", "a", "b", "c", "d", "e", "f", "g", "h", "jc"})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 453, []int{1, 2, 3, 4, 4, 5, 6, -1, 7, 7, 8, 8, 8, 6, 9, 9, 10, 5, 7, 2, 8}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{-1, -2, -3, -3, -4, -7, -4, -5, -6, -3, -1, -3, -2, -4}, []int{-7, -6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []string{"a", "f", "b", "b", "h", "c", "c", "c", "d", "d", "b", "d", "e", "fff", "e", "", "e", "", "f", "f", "f", "g", "g", "g"}, []string{"", "a", "b", "c", "d", "e", "f", "fff", "g", "h"})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{1, 2, 2, 3, 4, 4, 5, 0, 6, -4, 7, 7, 8, -4, 8, 8, 9, 9, 9, 10, 9, 9}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 458, []string{"e", "jc", "h", "", "e", "b", "j", "e"}, []string{"", "b", "e", "h", "j", "jc"})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{1, 2, 3, 8, 4, 4, 5, 6, 7, 7, 7, 8, -4, 6, 8, 8, 9, 9, 9, 10, 9}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []float64{1.0, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1.054925686181878e-10, -1.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1.054925686181878e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 463, []int{2, 1, 2, 2, 4, 4, 4, 5, 6, 2, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9, 9}, []int{1, 2, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{-1, -2, -3, -3, -4, -4, -4, -5, -1, -3, -2}, []int{-5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 466, []float64{1.0, -1.0, 0.0, 0.0, 1.0, 0.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, -8.994991491430363e-11, 10000000000.0, -10000000000.0, 87.01359618153987, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, -8.994991491430363e-11, 0.0, 1e-10, 1e-05, 1.0, 87.01359618153987, 10000000000.0})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 471, []float64{1.0, 1.0, 0.0, 1.0, -3.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, 1e-10, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0, 10000000000.0, 1e-10, 9.63281881608511e-11, 1.0}, []float64{-10000000000.0, -3.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 9.63281881608511e-11, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 473, []float64{1.0, -1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{2, 2, 3, 4, 6, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 10}, []int{2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{-1, -2, -3, -3, -4, -4, -4, -5, -1, -2, -3}, []int{-5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []float64{-66.10046531531907, 0.1, 42.7293925790639, 3.0, 0.1, -72.21907533088742, -90.7188481644048, -66.10046531531907}, []float64{-90.7188481644048, -72.21907533088742, -66.10046531531907, 0.1, 3.0, 42.7293925790639})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{1, 2, 1, 1, 1, 2, 2, 2, 1, 3, 4, 3, 4, 3, 4, 1, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []float64{1.0, -1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 1e-05, -1e-10, 10000000000.0, -10000000000.0, 1e-10, -0.3091755696233933, 1.0, -1.0, 1e-10}, []float64{-10000000000.0, -1.0, -0.3091755696233933, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 482, []string{"nECshxpEddddddxdeVjYINy", "h", "", "e", "b", "pExeV", "j", "e"}, []string{"", "b", "e", "h", "j", "nECshxpEddddddxdeVjYINy", "pExeV"})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 486, []float64{1.0, -0.13236501764490655, -1.0, 0.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 1e-05, 2.1, 10000000000.0, -12314420669.112356, 1e-10, -1e-10}, []float64{-12314420669.112356, -1.0, -0.13236501764490655, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 2.1, 10000000000.0})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []float64{1.0, -1.0, 0.0, 9.0, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, -8.994991491430363e-11, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, -8.994991491430363e-11, 0.0, 1e-10, 1e-05, 1.0, 9.0, 10000000000.0})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 489, []string{"e", "jc", "", "e", "b", "j"}, []string{"", "b", "e", "j", "jc"})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []float64{1.0, -2.0, -8932278951.378878, 1.0, -1.0, 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.956617, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.956617, -10000000000.0, -8932278951.378878, -2.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []float64{1.0, -1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 10000000000.0, -10000000000.0, 0.0, 1e-10, -0.3091755696233933, 1.0, 1e-10}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{1, 2, 1, 2, 9, 1, 2, 1, -6, 3, 3, 4, 3, 3, 4, 3}, []int{-6, 1, 2, 3, 4, 9})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{7, 1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 2, 7, 2}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 495, []float64{1.0, -8932278951.378878, 1.0, -1.0, 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.956617, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.956617, -10000000000.0, -8932278951.378878, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{-1, -2, -6, 10, -3, -4, -4, -5, -6, 8}, []int{-6, -5, -4, -3, -2, -1, 8, 10})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []float64{1.0, -8932278951.378878, 1.0, -1.0, 6.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.956617, -10000000000.0, -46.81086533024782, 1e-10, -1e-10}, []float64{-10000000000.956617, -10000000000.0, -8932278951.378878, -46.81086533024782, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 6.0, 10000000000.0})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []float64{1.0, 67.273871303927, 42.7293925790639}, []float64{1.0, 42.7293925790639, 67.273871303927})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{1, 2, 2, 3, 4, 4, 4, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, -1, 10, 9, 10, 7}, []int{-1, 1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
	check(t, 501, []int{1, 2, 2, 3, 4, 4, 5, 6, 9, 7, 7, 7, 8, -4, 8, 8, 9, 9, 10}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{-1, -2, -3, 0, -3, -4, -4, -4, -5, -1, -3, -2}, []int{-5, -4, -3, -2, -1, 0})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []string{"e", "h", "", "e", "b", "pExeV", "j", "e", "j"}, []string{"", "b", "e", "h", "j", "pExeV"})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 3.0}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 506, []string{"a", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "NECshjYINy", "g", "h"}, []string{"NECshjYINy", "a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 508, []int{-1, -2, 10, -3, -4, -4, 8, -1, -5, -6, -4, -6, -4}, []int{-6, -5, -4, -3, -2, -1, 8, 10})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{1, 2, 2, 3, -4, 4, 5, 6, 7, 7, -4, 8, 9, 0, 9, 10}, []int{-4, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []float64{1.2, 3.0, 2.1, 3.0, 5.0, 123.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 2.0, 9.0, 2.1}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 512, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 7}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 516, []string{"ECshjYINy", "hh", "", "e", "b", "pExeV", "e", "e"}, []string{"", "ECshjYINy", "b", "e", "hh", "pExeV"})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []float64{1.0, -1.0, 1.0, 0.0, 1.0, -1.0, 0.0, 1e-05, 10000000000.0, -10000000000.0, 0.0, 1e-10, -0.3091755696233933, 1.0, 1e-10, 0.0}, []float64{-10000000000.0, -1.0, -0.3091755696233933, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{-1, -2, 7, 10, -3, -4, -4, -4, -5, -6, -6, -3}, []int{-6, -5, -4, -3, -2, -1, 7, 10})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 520, []string{"a", "b", "b", "h", "c", "a", "c", "d", "d", "b", "d", "e", "", "e", "f", "f", "f", "g", "g", "g"}, []string{"", "a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{7, 2, 2, 3, 4, 5, 6, 7}, []int{2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []string{"e", "kVdECshjyYINygDDtKkp", "ECshjYINy", "h", "", "e", "b", "pExeV"}, []string{"", "ECshjYINy", "b", "e", "h", "kVdECshjyYINygDDtKkp", "pExeV"})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{1, 2, 1, 1, 1, 2, 2, 2, 3, 3, 4, 3, 4, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{-1, -2, -6, -3, -3, -1, -4, -4, -5, -3, -6, -1, -1}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 527, []int{1, 2, 2, 4, 4, 4, 5, 6, 7}, []int{1, 2, 4, 5, 6, 7})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []float64{1.0, 1.0, 0.0, 1.3535014664074156e-05, 1.0, -1.0, 0.0, 0.0, -1.2893213949526219, 1e-05, -10000000000.0, -1e-10, 0.0}, []float64{-10000000000.0, -1.2893213949526219, -1.0, -1e-10, 0.0, 1e-05, 1.3535014664074156e-05, 1.0})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{2, 1, 1, 1, 2, 1, 2, 2, 4, 3, 4, 3, 5, 3, 4, 2}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{1, 2, 1, 2, 9, 1, 2, -1, -6, 3, 3, 4, 3, 3, 4, 3}, []int{-6, -1, 1, 2, 3, 4, 9})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{1, 1, 2, 3, 4, 5}, []int{1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{1}, []int{1})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{5, 5, 5, 5, 5, 5}, []int{5})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 535, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{1, 2, 2, 3, 4, 3, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -2, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []string{"a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h"}, []string{"a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []string{"a", "b", "b", "c", "c", "c", "d", "d", "d", "gg", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h"}, []string{"a", "b", "c", "d", "e", "f", "g", "gg", "h"})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{1, 9, 3, 4, 4, 4, 5, 6, 7}, []int{1, 3, 4, 5, 6, 7, 9})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, -1, 8, 8, 9, 9, 9, 10, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 549, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
	check(t, 550, []int{64, 8, -57, 66, 4, 9, 98, 28}, []int{-57, 4, 8, 9, 28, 64, 66, 98})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{-1, -2, -3, -3, -4, -4, -4, -5, 4, -6, -3}, []int{-6, -5, -4, -3, -2, -1, 4})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []float64{9.9, 1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 9.9, 10000000000.0})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{1, 2, -4, 2, 3, 4, 3, 4, 5, 6, 7}, []int{-4, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 557, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{1, 2, 2, 2, 4, 3, 4, 5, 6, 7}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, -1, 8, 8, 9, 9, 9, 10, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{-1, -2, -3, 65, -4, -4, -4, -5, 4, -6, -3}, []int{-6, -5, -4, -3, -2, -1, 4, 65})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -2, 0, -3, -1}, []int{-6, -5, -4, -3, -2, -1, 0})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 28, 4, 0, 3, 4, 3, 4, 2, 2}, []int{0, 1, 2, 3, 4, 28})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{1, 98, 2, 2, 3, 4, 4, 4, -3, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10}, []int{-3, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{1, 98, 2, 2, 3, 4, 4, 4, -3, 5, 6, 7, 7, 7, 5, 8, 8, 9, 9, 9, 9}, []int{-3, 1, 2, 3, 4, 5, 6, 7, 8, 9, 98})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 569, []int{-1, 9, -2, -3, -3, -4, -4, -5, -4, -5, -6}, []int{-6, -5, -4, -3, -2, -1, 9})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 571, []int{1, 2, 1, 2, 28, 1, 1, 2, 4, 3, 4, 4, 3, 4, 4}, []int{1, 2, 3, 4, 28})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 573, []int{-1, -2, -3, -3, -4, -4, -4, -6, -2, 0, -3, -1}, []int{-6, -4, -3, -2, -1, 0})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 576, []int{-1, -2, -3, -3, -4, -4, -4, -4, 4, -6, -3}, []int{-6, -4, -3, -2, -1, 4})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{1, 9, 123, 4, 4, 4, 5, 6, 7}, []int{1, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 582, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, -1.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{1, 2, 1, 2, 28, 1, 1, 2, 4, 3, 4, 4, 4, 3, 4, 4}, []int{1, 2, 3, 4, 28})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 586, []int{1, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{1, 9, 123, 2, 4, 4, 4, 5, 6, 7}, []int{1, 2, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 590, []int{-2, -3, -3, 65, -4, -4, -5, -6, -2}, []int{-6, -5, -4, -3, -2, 65})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1e-05, -10000000000.0, 1e-10, 0.6615193392842611, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 595, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, -6, 10}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 600, []string{"a", "b", "b", "c", "c", "c", "d", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "aa"}, []string{"a", "aa", "b", "c", "d", "e", "f", "g"})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{-4, 65, 0, -2, -3, -3, -4, -4, -4, -4, 4, -6, -3, -4}, []int{-6, -4, -3, -2, 0, 4, 65})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 605, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, -6, 10, 6, 1}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 607, []int{1, 0, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 4, 0, 3, 4, 3, 4, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 0.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 615, []int{1, 9, 123, 2, 4, 4, 5, 6, 7}, []int{1, 2, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 618, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2, 3}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, -4, 4, 0, 3, 4, 3, 4, 2, 4}, []int{-4, 0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 622, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 0, 3, 4, 3, 4, 2, 4, 2}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 625, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10, 1.0}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 627, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 4, 8, 8, 9, 9, 9, 10, 8, 6}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{-1, -2, -3, -3, -4, -4, -4, -5, 4, -6, 0}, []int{-6, -5, -4, -3, -2, -1, 0, 4})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{1, -2, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2}, []int{-2, 0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, -1, 8, 8, 9, 2, 9, 9, 1, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 1, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 633, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, -1.0, -10000000000.0, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 636, []int{1, 2, 2, 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, -2, 10}, []int{-2, 1, 2, 3, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{1, 2, 2, 3, -6, 9, 4, 5, 6, 7, 7, 7, -1, 8, 8, 9, 9, 9, 10, 8, 6, -1}, []int{-6, -1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 3, -4, 4, 0, 3, 4, 3, 4, 2, 4}, []int{-4, 0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 641, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, -6, 10, 4}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{1, 2, -4, 2, 3, 6, 4, 3, 1, 4, 5, 6, 7}, []int{-4, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 646, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, 3, 9, 9, 4}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 648, []int{1, 2, 2, 3, 4, 4, 4, 5, 5, 7, 7, 4, 7, 8, 8, 8, 9, 3, 9, 9, 4}, []int{1, 2, 3, 4, 5, 7, 8, 9})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 651, []int{1, 9, 123, 2, 4, 4, 4, 5, 6}, []int{1, 2, 4, 5, 6, 9, 123})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 654, []int{-1, -2, -3, -3, -4, -4, -5, -6, -3, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{1, 2, -4, 2, 3, 6, 4, 3, 1, 4, 5, 6, 7, 7}, []int{-4, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 4, 3, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{1, 2, 2, 3, 4, 4, 3, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, -6, 10, 4}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 659, []int{-1, 9, -2, -3, -3, -4, -4, -4, -5, -4, -5, -6}, []int{-6, -5, -4, -3, -2, -1, 9})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6, 2}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 663, []int{1, 2, 1, 2, 1, 2, 1, 2, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 665, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, -1, 8, 8, 9, 2, 9, 9, 3, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 3, 2}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{64, 8, -57, 66, 4, 9, 28}, []int{-57, 4, 8, 9, 28, 64, 66})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{64, 8, -57, 66, 4, -3, 28, 66}, []int{-57, -3, 4, 8, 28, 64, 66})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 670, []int{10, 1, 2, 2, 3, 4, 4, 4, 5, 7, 7, 7, 8, 8, 8, 9, 9, -6, 10, 6, 1}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{1, 98, 4, 2, 3, 4, 4, 4, 5, 6, 7, 7, 8, 8, 8, 9, 9, 9, 10, 9}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 672, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 2, 4, 3, 4, 2, 3, 1}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 676, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 4, 3, 4, 1}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 680, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 3}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, -4, 4, 0, 3, 4, 3, 4, 2, 4, 1}, []int{-4, 0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 683, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -2, 0, -1}, []int{-6, -5, -4, -3, -2, -1, 0})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 687, []int{1, 2, 2, 3, 1, 9, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{1, 9, 123, 4, 4, 5, 6, 7}, []int{1, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 690, []int{1, 2, 8, 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, -2, 10}, []int{-2, 1, 2, 3, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{1, -2, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4}, []int{-2, 0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []float64{9.9, -1.0, 0.0, 1.0, 0.0, 0.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 9.9, 10000000000.0})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 698, []string{"a", "b", "b", "c", "c", "c", "d", "d", "gg", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h"}, []string{"a", "b", "c", "d", "e", "f", "g", "gg", "h"})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 700, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 5}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 703, []int{-1, -2, -3, -3, -4, -4, -4, -5, -6, -3, -6}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{1, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, -4, 4, 3, 4}, []int{-4, 1, 2, 3, 4})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 708, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, -6, 10, 6, 1, 2}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 710, []float64{40.93744393654052, 0.1, 9.9, -60.38789960708315, -1.0}, []float64{-60.38789960708315, -1.0, 0.1, 9.9, 40.93744393654052})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{1, 9, 123, 2, 4, 7, 4, 4, 4, 5, 6, 7}, []int{1, 2, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 714, []int{1, 2, -4, 2, 3, 6, 4, 3, 1, 4, 5, 6, 7, 7, 3}, []int{-4, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, -6, 10, 6, 1, 9}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{-2, -3, -3, 65, -4, -4, -6, -2}, []int{-6, -4, -3, -2, 65})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 718, []int{1, -3, 2, 3, 4, 3, 4, 5, 6, 7}, []int{-3, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 720, []int{-1, -2, -3, -3, -4, -4, -5, -6, -3, -3, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 725, []int{-1, -2, -3, -4, -3, -4, -4, -4, -4, -5, -6, -2, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 727, []int{1, 2, 2, 3, 1, 9, 4, 4, 5, 6, 7, 7, 7, 8, 8, 9, 9, 9, 10, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{-1, -2, -3, -3, -2, -4, -4, -5, -6, -3, -3, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 732, []int{-2, -2, -3, -5, -3, -4, -4, -4, -5, -6, -2, -3}, []int{-6, -5, -4, -3, -2})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 735, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, -10000000000.0, 1e-10, 0.6615193392842611, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 9, 9, 10, 8, 6, 2, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 739, []int{1, 2, 1, 2, 1, 2, 1, 3, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, -4, 4, 0, 3, 4, 3, 4, 2, 9, 4}, []int{-4, 0, 1, 2, 3, 4, 9})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 743, []int{1, 98, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{1, 2, 2, 3, 4, 4, 3, 4, 5, 6, 7, 7, 4, 8, 7, 8, 8, 8, 9, 9, -6, 10, 4, -6}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 746, []int{1, 2, 8, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, -2, 10}, []int{-2, 1, 2, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{1, 2, -4, 2, 3, 6, 4, 3, 64, 1, 4, 5, 7, 6, 3}, []int{-4, 1, 2, 3, 4, 5, 6, 7, 64})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{1, 9, 123, 4, 4, 4, 5, 6, 7, 1}, []int{1, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
	check(t, 751, []int{64, 8, -57, 66, 4, 9, 98, 28, 98}, []int{-57, 4, 8, 9, 28, 64, 66, 98})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, -6, 10, 6, 1}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{-1, -2, -3, -3, -4, -3, -4, -4, -5, -6, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 757, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 0, 3, 4, 3, 4, 2, 4, 2, 2}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 762, []int{-4, 65, 0, -3, -3, -3, -4, -4, -4, -4, 4, -6, -3, -4}, []int{-6, -4, -3, 0, 4, 65})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{1, 2, 2, 3, 4, 4, -6, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 4}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 765, []int{-1, -2, -3, -3, -2, -4, -6, -6, -3, -3, -3}, []int{-6, -4, -3, -2, -1})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 767, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 1e-05, 2.1, 3.0, 9.9, 0.3, 123.0}, []float64{-1.0, 0.0, 1e-05, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 769, []int{0, -2, -3, -3, -4, -4, -4, -5, -6, -2, 0, -1}, []int{-6, -5, -4, -3, -2, -1, 0})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 2}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{1, 2, 8, -3, 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, -2, 10, 8}, []int{-3, -2, 1, 2, 3, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{2, 1, 2, 1, 98, 2, 1, 3, 2, 3, 4, 3, 4, 0, 3, 4, 3, 4, 2, 4, 2}, []int{0, 1, 2, 3, 4, 98})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 775, []int{1, 9, 123, 2, 4, 4, 5, 6, 7, 4}, []int{1, 2, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 776, []int{-1, -2, -3, -3, -4, -4, -4, -4, -5, -6, -3}, []int{-6, -5, -4, -3, -2, -1})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 778, []int{-1, -2, -3, 7, -3, -4, -4, 65, -5, -6, -2, 0, -3, -1, -1}, []int{-6, -5, -4, -3, -2, -1, 0, 7, 65})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 782, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 4, 0, 3, 4, 2, 3, 4, 2, 4}, []int{0, 1, 2, 3, 4})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 785, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 5}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 787, []int{-4, 65, -5, 0, -2, -3, -3, -4, -4, -4, -4, 4, -6, -3, -4}, []int{-6, -5, -4, -3, -2, 0, 4, 65})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 5, -4, 4, 0, 3, 4, 3, 4, 2, 4}, []int{-4, 0, 1, 2, 3, 4, 5})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{10, 1, 2, 2, 3, 4, 4, 4, 5, 7, 7, 7, 8, 8, 8, 9, 9, -6, 10, 6, 1, -6}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 791, []int{1, 2, 1, 2, 1, 2, 2, 1, 2, 3, 4, 3, 4, 4, 3, 4, 1}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []float64{1.2, 3.0, 2.1, -1.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0}, []float64{-1.0, 0.0, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 123.0})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 797, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 7, -1, 8, 8, 9, 2, 9, 9, 3, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []float64{1.0482573026378013, 3.0, 2.1, 5.0, 3.0, 5.0, 66.45989172921813, 2.0, 3.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 1e-05, 2.1, 3.0, 9.9, 0.3, 123.0}, []float64{-1.0, 0.0, 1e-05, 0.3, 1.0482573026378013, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 66.45989172921813, 123.0})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{-1, 65, -5, 0, -2, -3, -3, -4, -4, -4, -4, 4, -6, -3, -4}, []int{-6, -5, -4, -3, -2, -1, 0, 4, 65})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
	check(t, 801, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 4, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 803, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1e-05, -10000000000.0, 1e-10, 0.6615193392842611, -1e-10, 1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 805, []string{"a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h", "f"}, []string{"a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 5.0, 3.0, 9.0, 0.0, 123.0, -1.0, 2.1, 2.1, 3.0, 9.9, 0.1, 0.3, 123.0, 0.1}, []float64{-1.0, 0.0, 0.1, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 808, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 9, 9, -6, 10, 4}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 811, []int{-1, 9, -6, -2, -3, -3, -4, -4, -4, -5, -4, -5, -6}, []int{-6, -5, -4, -3, -2, -1, 9})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 813, []int{-1, -3, -3, -4, -4, -4, -5, -6, -3, -6}, []int{-6, -5, -4, -3, -1})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{1, 2, 2, 3, 4, 8, 3, 4, 5, 6, 7, 7, 4, 8, 7, 8, 8, 8, 9, 9, -6, 10, 4, -6}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 818, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, -1, 8, 8, 8, 9, 2, 9, 9, 1, 8, 6, 5}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 9, 10, 6, 2}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{1, 98, 2, 2, 3, 4, 4, 5, 6, 7, 7, 7, 8, -3, 8, 9, 9, 9, 10, 9}, []int{-3, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{1, 9, 3, 4, 4, 4, 5, 0, 6, 7}, []int{0, 1, 3, 4, 5, 6, 7, 9})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 8}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{1, 2, 8, 3, 4, 4, 4, 5, 7, 7, 4, 4, 7, 8, 8, 8, 9, 9, 9, -2, 10}, []int{-2, 1, 2, 3, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{1, 2, 0, 2, 0, 0, 1, 3, 2, 3, 4, 3, 4, 3, 4, 3, 10, 4, 2, 4}, []int{0, 1, 2, 3, 4, 10})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{1, 2, 2, 3, 4, 4, 3, 5, 6, 7, 7, 4, 8, 7, 8, 8, 8, 9, 9, -6, 10, 4, -6}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 827, []int{1, 2, 2, 3, 4, 4, 5, 6, 7, 2}, []int{1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6, 2, 1}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []string{"a", "b", "b", "c", "c", "c", "d", "d", "d", "e", "e", "f", "f", "f", "g", "g", "g", "h", "h", "f", "f"}, []string{"a", "b", "c", "d", "e", "f", "g", "h"})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 835, []int{1, 9, 123, 2, 4, 4, 5, 6, 7, 2}, []int{1, 2, 4, 5, 6, 7, 9, 123})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 837, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 7, 7, 6, 7, 8, 8, 8, 9, 9, 9, 10, 5, 9}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []float64{1.2, 3.0, 2.1, 5.0, 3.0, 5.0, 2.0, 3.0, 3.0, 9.0, 123.0, -1.0, 2.1, 1e-05, 2.1, 3.0, 9.9, 0.3, 123.0}, []float64{-1.0, 1e-05, 0.3, 1.2, 2.0, 2.1, 3.0, 5.0, 9.0, 9.9, 123.0})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{1, 2, 8, -3, 3, 4, 4, 4, 5, 7, 7, 4, 7, 8, 8, 8, 9, 9, 9, -2, 10, 8, 7}, []int{-3, -2, 1, 2, 3, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []float64{1.0, -1.0, 0.0, 1.0, -1.0, 0.0, 0.0, 1e-05, 1.0, 1e-05, -10000000000.0, 1e-10, 0.6615193392842611, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 0.6615193392842611, 1.0})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 842, []int{1, 2, 1, 2, 2, 1, 2, 3, 4, 3, -4, 4, 0, 4, 3, 4, 2, 9, 4, 3}, []int{-4, 0, 1, 2, 3, 4, 9})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 7, 7, -1, 8, 8, 9, 2, 9, 9, 3, 8, 6, 5}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 847, []int{1, 98, 2, 2, 3, 4, 4, 4, 5, 6, 7, 6, 7, 8, 8, 9, 9, 9, 10}, []int{1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 98})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{64, 8, -57, 66, 4, 9, 98, 28, 8}, []int{-57, 4, 8, 9, 28, 64, 66, 98})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 853, []int{4, 1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 1, 8, 6}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{1, 1, 2, 3, 7, 4, 4, 4, 5, 6, 7, 7, -1, 8, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{1, 2, 1, 2, 1, 2, 1, 2, 3, 4, 3, 4, 3, 4, 3, 4, 2, 4}, []int{1, 2, 3, 4})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 857, []float64{1.0, -1.0, 0.0, 1.0, 10000000000.0, -1.0, 0.0, -1.0, 1e-05, 1e-05, 10000000000.0, -10000000000.0, 1e-10, -1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 1.0, 10000000000.0})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 862, []int{0, -2, -3, -3, -4, -4, -4, -5, -6, -2, 0}, []int{-6, -5, -4, -3, -2, 0})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 864, []int{1, 2, 8, 4, 4, 4, 5, 7, 7, 4, 7, 8, 3, 8, 8, 9, 9, 9, -2, 10}, []int{-2, 1, 2, 3, 4, 5, 7, 8, 9, 10})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 873, []int{1, -3, 2, 3, 3, 4, 5, 6, 7}, []int{-3, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 881, []int{1, 2, 2, 3, 4, 4, -6, 4, 6, 7, 7, 7, 8, 8, 8, 9, 9, 9, 10, 4}, []int{-6, 1, 2, 3, 4, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{1, 9, 2, 2, 3, 4, 5, 4, 5, 6, 7, 7, -1, 8, 4, 8, 9, 2, 9, 9, 10, 8, 6, 2, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 885, []int{64, 7, -57, 66, 4, 9, 98, 28}, []int{-57, 4, 7, 9, 28, 64, 66, 98})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 888, []int{1, 9, 2, 3, 4, 5, 4, 5, 6, 7, 7, -1, 8, 4, 8, 9, 2, 9, 9, 8, 6, 2, 9}, []int{-1, 1, 2, 3, 4, 5, 6, 7, 8, 9})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{64, 8, -57, 66, 4, 8, 98, 28}, []int{-57, 4, 8, 28, 64, 66, 98})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 893, []float64{1.0, -1.0, 0.3, -1.0, 0.0, 1e-05, -10000000000.0, 1e-10, 0.6615193392842611, -1e-10, 1e-10}, []float64{-10000000000.0, -1.0, -1e-10, 0.0, 1e-10, 1e-05, 0.3, 0.6615193392842611, 1.0})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{1, 64, 9, 123, 4, 4, 5, 4, 6, 7}, []int{1, 4, 5, 6, 7, 9, 64, 123})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{1, 2, 0, 2, 0, 0, 1, 3, 2, 3, 4, 3, 4, 3, 3, 10, 4, 2, 4}, []int{0, 1, 2, 3, 4, 10})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 897, []int{1, 2, 2, 3, 4, 4, 4, 5, 6, 7, 7, 4, 7, 8, 8, 8, 9, 9, -6, 10, 8}, []int{-6, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{1, 2, 2, 3, -1, 4, 4, 5, 6, 7, 2}, []int{-1, 1, 2, 3, 4, 5, 6, 7})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
}
