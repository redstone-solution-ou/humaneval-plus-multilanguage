package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

// check compares the result with expected, which is a decimal integer.
func check(t *testing.T, c int, operators []string, operands []int, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 10)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := DoAlgebra(append([]string(nil), operators...), append([]int(nil), operands...))
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: DoAlgebra(%q, %v) = %v, expected %v", c, operators, operands, got, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{"**", "*", "+"}, []int{2, 3, 4, 5}, "37")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"+", "*", "-"}, []int{2, 3, 4, 5}, "9")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"//", "*"}, []int{7, 3, 4}, "8")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"+", "-", "*", "//"}, []int{5, 2, 3, 4, 7}, "6")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"**", "-", "//"}, []int{9, 2, 5, 3}, "80")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"*", "-", "*", "//"}, []int{3, 6, 2, 4, 2}, "14")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"-", "//", "+", "*"}, []int{10, 2, 4, 3, 6}, "28")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"+", "-", "*", "**"}, []int{2, 3, 4, 5, 2}, "-95")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"*", "+", "-"}, []int{1, 2, 3, 4}, "1")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"-", "+", "*", "**"}, []int{5, 4, 3, 2, 1}, "7")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"*", "//", "-"}, []int{10, 5, 3, 2}, "14")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"**", "+", "-"}, []int{3, 2, 1, 4}, "6")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"*", "+", "//"}, []int{2, 5, 3, 8}, "10")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"-", "+", "*", "**"}, []int{5, 3, 3, 2, 1}, "8")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"*", "-", "*"}, []int{10, 5, 3, 2}, "44")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"-", "//", "-"}, []int{10, 5, 3, 2}, "7")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"*", "*", "-"}, []int{10, 5, 3, 2}, "148")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"-", "+", "*", "**"}, []int{5, 3, 3, 2, 2}, "14")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"*", "*", "-"}, []int{9, 10, 3, 2}, "268")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"*", "-", "*", "//"}, []int{2, 6, 2, 4, 2}, "8")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"+", "-", "*", "*"}, []int{2, 3, 4, 5, 2}, "-35")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"*", "+", "//"}, []int{2, 3, 8, 5}, "7")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"-", "//", "+", "*"}, []int{9, 2, 4, 3, 6}, "27")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"*", "+", "//"}, []int{2, 5, 4, 8}, "10")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"*", "-", "**"}, []int{10, 5, 3, 2}, "41")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"-", "+", "*", "**"}, []int{5, 3, 2, 2, 2}, "10")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"-", "//", "+"}, []int{10, 2, 4, 3}, "13")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"*", "//", "//"}, []int{2, 5, 8, 5}, "0")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"-", "//", "-"}, []int{10, 2, 3, 2}, "8")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{"*", "//"}, []int{2, 5, 5}, "2")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{"-", "+", "**", "**"}, []int{5, 3, 3, 2, 2}, "83")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{"**", "**", "//"}, []int{9, 2, 5, 3}, "1144561273430837494885949696427")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{"*", "-", "*", "//"}, []int{2, 6, 2, 3, 2}, "9")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"*", "//", "+"}, []int{2, 5, 8, 5}, "6")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"-", "+", "*", "**"}, []int{5, 4, 3, 2, 2}, "13")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"//", "//", "+"}, []int{2, 4, 3, 4}, "4")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"+", "//", "//"}, []int{2, 5, 4, 8}, "2")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"**", "//", "//"}, []int{2, 5, 4, 8}, "1")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"**", "+", "//"}, []int{2, 5, 4, 8}, "32")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"*", "//", "//"}, []int{2, 3, 8, 5}, "0")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"-", "//", "+", "*", "*"}, []int{10, 2, 4, 2, 6, 2}, "34")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"*", "-", "*", "*"}, []int{10, 5, 3, 2, 5}, "20")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"**", "+", "-"}, []int{3, 2, 0, 4}, "5")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"-", "+", "*", "**"}, []int{5, 5, 3, 2, 2}, "12")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"-", "//", "+", "*", "*"}, []int{10, 2, 4, 2, 5, 2}, "30")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{"**", "**", "//"}, []int{9, 2, 5, 4}, "858420955073128121164462272320")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"-", "-", "+", "*", "*"}, []int{10, 2, 4, 2, 5, 2}, "24")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"*", "*", "-"}, []int{10, 4, 3, 2}, "118")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"-", "+", "*", "**"}, []int{8, 4, 2, 2, 2}, "12")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"+", "//", "*", "**"}, []int{2, 3, 4, 5, 2}, "2")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"//", "+", "//"}, []int{2, 4, 3, 4}, "0")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"-", "+", "-", "**"}, []int{5, 4, 3, 2, 1}, "2")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"-", "+", "**", "**"}, []int{5, 5, 3, 2, 2}, "81")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{"-", "+", "**"}, []int{5, 3, 3, 2}, "11")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"+", "-", "*", "**"}, []int{8, 3, 4, 5, 2}, "-89")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"+", "//", "*", "**"}, []int{2, 3, 3, 5, 2}, "27")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"-", "+", "-", "**", "**"}, []int{5, 4, 3, 2, 1, 5}, "2")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"-", "//", "+", "*", "*"}, []int{10, 2, 4, 3, 5, 2}, "40")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"-", "+", "*", "**", "*"}, []int{5, 3, 2, 2, 2, 2}, "18")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"**", "**", "//"}, []int{9, 2, 6, 4}, "2947546144434645792880218215353129666419552898068960277274240")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"//", "+", "//"}, []int{1, 4, 3, 4}, "0")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"+", "-", "*", "**", "+"}, []int{2, 2, 3, 4, 5, 2}, "-3066")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"*", "*", "-"}, []int{10, 5, 10, 2}, "498")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"-", "//", "-"}, []int{2, 3, 6, 2}, "0")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"-", "+", "**", "**"}, []int{5, 3, 3, 2, 1}, "11")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"+", "+", "//"}, []int{6, 4, 3, 8}, "10")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"//", "+", "//"}, []int{8, 4, 3, 4}, "2")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"**", "//"}, []int{9, 5, 4}, "14762")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"**", "+", "-"}, []int{4, 2, 0, 4}, "12")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"*", "-", "**"}, []int{10, 5, 2, 6}, "-14")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"-", "+", "**"}, []int{10, 3, 3, 2}, "16")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"**", "+", "//"}, []int{8, 5, 4, 8}, "32768")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"**", "+", "-"}, []int{2, 2, 2, 4}, "2")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"*", "**", "//", "-"}, []int{10, 5, 3, 3, 2}, "414")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"-", "//", "+", "//", "*", "*"}, []int{10, 2, 4, 3, 5, 2, 4}, "10")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"**", "+", "-"}, []int{0, 2, 1, 4}, "-3")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{"-", "//", "-"}, []int{1, 5, 3, 2}, "-2")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"//", "-"}, []int{1, 5, 3}, "-3")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{"-", "-", "//"}, []int{1, 5, 3, 2}, "-5")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{"//", "+", "*", "**"}, []int{5, 3, 3, 2, 2}, "13")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"**", "+", "-"}, []int{2, 8, 2, 4}, "254")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"*", "//", "+"}, []int{2, 5, 8, 6}, "7")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"-", "+", "**"}, []int{5, 3, 2, 3}, "10")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{"*", "-"}, []int{10, 5, 2}, "48")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"-", "+", "*", "**", "*"}, []int{5, 3, 2, 2, 2, 4}, "34")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"**", "+", "-"}, []int{3, 2, 0, 5}, "4")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"*", "*"}, []int{9, 10, 3}, "270")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"//", "+"}, []int{4, 3, 4}, "5")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"-", "+", "*", "**"}, []int{8, 4, 2, 1, 2}, "6")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"*", "-", "*", "*", "-"}, []int{10, 5, 3, 2, 5, 3}, "17")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"*", "//"}, []int{2, 3, 8}, "0")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"**", "//", "//"}, []int{5, 4, 8, 4}, "19")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"+", "-", "*", "//"}, []int{3, 2, 3, 4, 7}, "4")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"*", "-", "-", "*"}, []int{10, 5, 3, 2, 5}, "37")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"-", "+", "-", "**", "**", "+"}, []int{5, 4, 3, 2, 1, 5, 2}, "4")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"*", "*", "-", "*"}, []int{10, 10, 5, 10, 2}, "480")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"//", "+", "//", "//"}, []int{8, 4, 3, 4, 4}, "2")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"-", "+", "**", "**"}, []int{5, 3, 10, 2, 1}, "102")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{"**", "+", "-"}, []int{3, 1, 1, 4}, "0")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{"**", "+", "-", "+"}, []int{2, 2, 2, 4, 2}, "4")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"*", "+", "-"}, []int{10, 4, 3, 2}, "41")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"*", "+", "//"}, []int{2, 3, 8, 3}, "8")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"+", "-", "*", "*"}, []int{2, 3, 4, 5, 10}, "-195")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"+", "-", "*", "//"}, []int{10, 5, 2, 3, 9}, "15")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"*", "**", "-", "//"}, []int{5, 2, 7, 10, 3}, "637")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 4, 5, 6, 7}, "50")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 5, 2, 7, 1}, "-636")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"*", "*", "-", "**", "//", "+"}, []int{2, 4, 5, 2, 10, 3, 8}, "-293")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"//", "**", "-", "+"}, []int{7, 5, 3, 9, 2}, "-7")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"*", "+", "//", "-", "**"}, []int{9, 3, 8, 2, 10, 7}, "-9999969")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"**", "//", "-", "*", "+"}, []int{3, 4, 5, 6, 7, 8}, "-18")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 2, 4, 3, 8}, "15")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 3, 10, 2, 4}, "-189")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 3, 8, 2, 4}, "-117")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 6, 2, 7, 2}, "-763")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"//", "**", "-", "+"}, []int{7, 5, 3, 9, 9}, "0")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"//", "-", "*", "**", "+"}, []int{10, 2, 6, 2, 7, 2}, "-761")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{"//", "-", "*", "**", "+"}, []int{10, 6, 2, 7, 2, 6}, "-91")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"//", "-", "**", "+"}, []int{10, 6, 2, 7, 2}, "-125")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"//", "-", "**", "+"}, []int{10, 6, 2, 6, 2}, "-61")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{"*", "+", "//", "-", "**"}, []int{9, 3, 8, 2, 10, 2}, "-69")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"**", "//", "-", "*", "+"}, []int{3, 4, 3, 6, 7, 8}, "-7")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"-", "//", "*", "**", "+"}, []int{9, 8, 3, 8, 2, 4}, "-115")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 1, 4, 3, 8}, "15")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{"//", "-", "*", "**"}, []int{10, 3, 2, 7, 2}, "-95")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"//", "**", "-", "+"}, []int{4, 5, 3, 9, 9}, "0")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"*", "+", "//", "-", "**"}, []int{9, 3, 8, 2, 10, 6}, "-999969")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"//", "-", "*", "//"}, []int{10, 3, 2, 7, 2}, "-4")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"*", "+", "//", "-", "**"}, []int{2, 3, 8, 2, 10, 2}, "-90")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"//", "**", "-", "+"}, []int{7, 5, 9, 3, 9}, "6")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{"-", "//", "+", "**", "+"}, []int{7, 8, 3, 8, 2, 4}, "73")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 1, 4, 6, 8}, "15")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 2, 5, 6, 7}, "50")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 2, 4, 3, 7}, "15")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"*", "+", "//", "-", "**", "*"}, []int{9, 3, 8, 2, 10, 6, 9}, "-8999969")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{"//", "**", "-", "+", "+"}, []int{7, 5, 4, 9, 3, 9}, "3")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"//", "-", "*", "**", "+"}, []int{10, 6, 2, 2, 6, 10}, "-117")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 2, 5, 6, 6}, "44")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"*", "+", "//", "-", "**"}, []int{9, 3, 8, 1, 10, 6}, "-999965")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"//", "-", "*", "**", "+"}, []int{10, 2, 6, 2, 5, 2}, "-185")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"//", "**", "-", "+"}, []int{2, 5, 9, 3, 9}, "6")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"-", "//", "+", "**", "-"}, []int{7, 8, 3, 8, 2, 4}, "65")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{"-", "**", "*", "**", "+"}, []int{9, 8, 3, 8, 2, 4}, "-32755")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"+", "-", "*", "**", "-"}, []int{10, 5, 1, 4, 3, 8}, "-57")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 8, 10, 2, 4}, "-89")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"//", "-", "**", "//"}, []int{10, 3, 2, 7, 2}, "-61")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"+", "-", "//", "*", "**"}, []int{3, 5, 1, 4, 6, 8}, "8")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{"-", "//", "*", "**", "**"}, []int{7, 8, 3, 8, 2, 4}, "-562949953421305")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"**", "//", "-", "**", "+"}, []int{3, 4, 3, 6, 7, 8}, "-279901")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"*", "+", "//", "-", "**"}, []int{9, 3, 8, 6, 10, 7}, "-9999972")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"**", "-", "//", "*", "*"}, []int{2, 3, 8, 5, 6, 6}, "-28")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{"**", "-", "+"}, []int{7, 9, 3, 9}, "40353613")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"**", "**", "-", "+", "+"}, []int{7, 5, 4, 9, 3, 9}, "1535589058228964592278097181151415909200385800452495618150720642558740272322299488400821914700875797183165562794910089618874549353298389638535468977632311792677723234363039812929990798224753440087824188191010805346435998749996092640979530974424855611373502186548925391038652857840156250967512563069982941255640478823554939640561443613796856865588141056286824186637033949488464663290280364476539987909480558828315138852768523111975503843351865420654483184799794043499337516602578703543161331291559200663108824166410988611631420810")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 5, 5, 6, 8}, "55")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"-", "*", "+"}, []int{5, 9, 3, 9}, "-13")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"**", "-", "//", "+", "**"}, []int{2, 3, 4, 5, 6, 7}, "279944")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 1, 5, 6, 6}, "44")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"-", "//", "*", "**", "+"}, []int{8, 8, 10, 1, 2, 4}, "12")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"//", "**", "-", "+"}, []int{10, 7, 3, 9, 9}, "0")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 1, 9, 6, 6}, "44")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{"*", "-", "**", "//"}, []int{10, 3, 2, 7, 2}, "-34")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"**", "-", "+"}, []int{7, 4, 3, 9}, "2407")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{"//", "-", "*", "**", "+"}, []int{10, 5, 6, 2, 7, 2}, "-764")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"//", "**", "-", "+", "+"}, []int{7, 5, 4, 9, 3, 3}, "-3")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"//", "-", "+", "//"}, []int{10, 3, 2, 7, 2}, "4")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"-", "//", "*", "**", "+"}, []int{8, 7, 10, 1, 2, 4}, "12")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"+", "-", "//", "-", "**"}, []int{3, 5, 1, 4, 6, 8}, "-1679608")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"//", "**", "-", "+"}, []int{7, 4, 9, 3, 9}, "6")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"-", "+", "*", "**", "+"}, []int{7, 8, 3, 8, 2, 4}, "195")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"+", "-", "//", "-", "**"}, []int{3, 5, 1, 4, 6, 2}, "-28")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"**", "-", "*", "//", "+", "*"}, []int{2, 3, 1, 5, 6, 6, 6}, "44")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"//", "**", "-", "+", "+"}, []int{7, 5, 4, 10, 3, 9}, "2")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"-", "-", "*", "**", "+"}, []int{7, 8, 8, 10, 2, 4}, "-797")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{"**", "-", "//", "+", "**"}, []int{2, 9, 4, 5, 6, 7}, "280448")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"+", "-", "//", "-", "**"}, []int{3, 5, 1, 4, 6, 5}, "-7768")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"**", "-", "+"}, []int{7, 2, 9, 3}, "43")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"**", "-", "+"}, []int{7, 9, 10, 9}, "40353606")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{"**", "//", "-", "*", "+"}, []int{3, 4, 2, 6, 7, 8}, "6")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 3, 5, 6, 5}, "38")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"+", "-", "//", "*"}, []int{10, 2, 4, 3, 8}, "4")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"//", "-", "**", "**", "+"}, []int{10, 6, 2, 7, 2, 6}, "-562949953421305")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 8, 9, 2, 4}, "-70")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []string{"-", "-", "*", "**", "+"}, []int{10, 6, 2, 2, 6, 10}, "-114")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"**", "-", "+"}, []int{7, 2, 3, 3}, "49")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []string{"**", "-", "+"}, []int{7, 2, 3, 9}, "55")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []string{"-", "//", "*", "**", "+"}, []int{7, 9, 8, 10, 2, 4}, "-89")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 3, 7, 8, 4}, "-11529591")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []string{"+", "-", "//", "-", "**"}, []int{3, 1, 1, 4, 6, 8}, "-1679612")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []string{"+", "-", "//", "-", "**"}, []int{6, 3, 1, 4, 6, 8}, "-1679607")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []string{"*", "**", "-", "//"}, []int{5, 2, 7, 10, 1}, "630")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []string{"*", "**", "-", "*"}, []int{3, 2, 7, 10, 3}, "354")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []string{"-", "//", "*", "*", "+"}, []int{7, 8, 3, 8, 2, 4}, "-21")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"*", "**", "-", "//"}, []int{3, 2, 7, 10, 3}, "381")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"*", "+", "//", "-", "**", "-"}, []int{9, 3, 8, 2, 10, 6, 10}, "-999979")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 4, 4, 6, 7}, "49")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []string{"-", "//", "*", "**", "+", "+"}, []int{7, 8, 8, 9, 2, 4, 2}, "-68")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 2, 7, 8, 4}, "-23059193")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []string{"//", "-", "*", "**", "+"}, []int{10, 6, 6, 7, 2, 6}, "-287")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []string{"//", "+", "*", "//"}, []int{10, 3, 2, 7, 2}, "10")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []string{"*", "*", "-", "**", "//", "+"}, []int{2, 4, 5, 2, 10, 3, 10}, "-291")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 4, 5, 6, 1}, "14")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []string{"+", "-", "*", "+", "*"}, []int{2, 3, 1, 5, 6, 6}, "36")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []string{"-", "//", "+", "**", "+"}, []int{7, 4, 8, 3, 2, 4}, "20")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []string{"//", "**", "-", "+"}, []int{7, 5, 9, 3, 7}, "4")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"**", "-", "**", "//"}, []int{10, 3, 2, 7, 2}, "936")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []string{"*", "+", "//", "-", "**"}, []int{9, 3, 7, 2, 10, 7}, "-9999970")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []string{"**", "-", "//", "+", "*"}, []int{9, 3, 3, 5, 6, 5}, "759")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []string{"*", "**", "-", "//", "*"}, []int{5, 2, 7, 10, 1, 5}, "590")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []string{"//", "**", "-", "+", "+"}, []int{4, 10, 3, 10, 9, 9}, "8")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []string{"//", "-", "*", "**", "+"}, []int{10, 6, 2, 6, 2, 6}, "-65")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []string{"*", "+", "//", "-", "*"}, []int{9, 3, 8, 2, 10, 6}, "-29")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []string{"*", "+", "//", "-", "*"}, []int{10, 3, 8, 2, 10, 6}, "-26")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []string{"//", "-", "*", "**", "+"}, []int{10, 5, 2, 6, 2, 6}, "-64")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []string{"**", "-", "+", "+"}, []int{7, 2, 6, 3, 3}, "49")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []string{"**", "-", "*", "//", "+", "*"}, []int{2, 3, 1, 5, 1, 6, 6}, "39")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []string{"//", "-", "*", "**", "-"}, []int{10, 6, 2, 6, 2, 6}, "-77")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []string{"*", "-", "**", "//"}, []int{10, 3, 2, 2, 7}, "30")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []string{"+", "-", "//", "*"}, []int{10, 2, 4, 3, 7}, "5")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"**", "//", "-", "*", "+"}, []int{4, 9, 5, 6, 7, 8}, "52394")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []string{"-", "**", "//", "*", "**", "+"}, []int{9, 8, 8, 10, 2, 4, 2}, "-26843525")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []string{"**", "-", "+"}, []int{7, 2, 9, 2}, "42")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []string{"*", "+", "//", "-", "**"}, []int{9, 4, 8, 2, 10, 7}, "-9999960")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []string{"//", "-", "**", "**", "+"}, []int{10, 6, 6, 7, 2, 6}, "-134713546244127343440523266742756048889")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []string{"-", "*", "+"}, []int{4, 9, 3, 9}, "-14")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []string{"+", "-", "*", "**"}, []int{3, 0, 4, 6, 8}, "-6718461")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []string{"//", "-", "**", "**", "+"}, []int{10, 5, 2, 6, 2, 6}, "-68719476728")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []string{"//", "-", "**", "-", "**", "+"}, []int{10, 5, 2, 6, 2, 6, 2}, "-124")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []string{"**", "-", "//", "**", "*"}, []int{2, 3, 3, 5, 6, 5}, "8")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []string{"+", "-", "*", "**", "-", "*"}, []int{10, 5, 1, 4, 3, 8, 1}, "-57")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 2, 1, 6, 6}, "42")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []string{"*", "+", "**", "-", "**"}, []int{9, 3, 8, 1, 10, 6}, "-999965")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []string{"-", "-", "*", "**", "+"}, []int{7, 8, 8, 10, 2, 3}, "-798")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 1, 4, 6, 4}, "15")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []string{"+", "-", "//", "*"}, []int{10, 2, 4, 3, 6}, "6")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []string{"+", "-", "//", "**", "**"}, []int{10, 5, 1, 4, 6, 4}, "15")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []string{"//", "**", "-", "+"}, []int{7, 4, 8, 3, 9}, "6")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []string{"+", "-", "//", "-", "**"}, []int{6, 3, 6, 4, 6, 8}, "-1679608")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []string{"**", "-", "*", "//", "+", "*"}, []int{9, 8, 1, 5, 1, 6, 6}, "43046752")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []string{"-", "//", "*", "**", "+"}, []int{7, 9, 8, 5, 2, 4}, "-14")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []string{"//", "-", "*", "**", "+"}, []int{10, 6, 2, 6, 6, 6}, "-93305")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []string{"**", "-", "//", "+", "*"}, []int{9, 3, 4, 5, 6, 5}, "759")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []string{"**", "-", "//", "+", "*", "//"}, []int{4, 9, 3, 3, 5, 6, 5}, "262149")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []string{"-", "*", "//", "+", "*", "+"}, []int{2, 3, 1, 5, 1, 6, 6}, "14")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []string{"//", "-", "**", "**", "+"}, []int{10, 5, 2, 6, 5, 6}, "-6445346696680782825416437566319089761637456833974531730775458184543286320283182271444696724454069038956845710516853679227391906314472525473605972032157139977579072274536639042609188424239239011508754703739045777656878358529704649968917973772632631547265108988673564340565414669050754107189934461209359173088009071057292182048207055511944321957631107582320769550273817437365425803616634744589768847406628195780833926069430597165954369780522749285621845574781238594256186903953861153303176896441658392575817676370529865789050949704491623251289858656430590799403111474069343311174729961703149302039829967343109506430902163853126226846299671207209843652715121060627707645328639969804594146255823707056928018553927401598448910817392258793829504109367951024355751777080090056862622346984774560976587957623743128115238602925503404340670688575287144521945780599246393041899381575385263083503362455788956808838972800128620297652599730863633054050090438583180834251017752933687059429621385942712776463461594548300808143636567774713596681273497730387423509577668208089024251510674662122432632162869668108587058231036051993177423888135796654318656178668928424648058848051792220086073932556880870287189856073831047955963229398581324101323231362238407743525921216178639759630863960474226981963192351867081978762519381048511502895225154417828433592413836524655836904676713984307823406569179981579147603605719854256521058621172913948212219490172881402521647067562490605538691785584359655383060639443319770538511630392607795855994239188562237591045172170524539916695587989171729234704669970852272933351060812646600238269804791572041061062461501928875344312783778465424827106948266395029882306697236807403393332813731759903371014973752286918973141942533857198916273437430179121966082098941430795643158448995160865252058185826864343164378893117772507107917168573251826491158682856722917102178012299493421142371212159974260697253467269858681739347420919886568774232587558428240114023772479534302834747399213924450634124374545524650721640211344540206968297272857957795161297483376612398654165419198925254600296174534137660467989108971096878378794687024368407062086940073182226762346459197778455449068509159527946121272321674354542956701803601978142689835979192731607207241265008765090796874283616201190465057777089656747003063774051497042738027862183211104731128")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []string{"//", "-", "*", "*", "+"}, []int{10, 5, 6, 2, 7, 2}, "-80")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []string{"**", "-", "//", "-", "+", "*"}, []int{9, 3, 4, 5, 6, 5, 6}, "753")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []string{"//", "**", "-", "+"}, []int{7, 5, 2, 9, 2}, "-7")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"*", "+", "//", "-", "**"}, []int{9, 4, 9, 2, 10, 7}, "-9999960")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []string{"//", "*", "**", "+", "**"}, []int{7, 8, 3, 10, 2, 4}, "16")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []string{"-", "-", "*", "**", "+"}, []int{8, 8, 8, 10, 2, 3}, "-797")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []string{"+", "-", "*", "**", "*", "-"}, []int{10, 5, 1, 4, 3, 8, 3}, "-500")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []string{"**", "-", "+", "+"}, []int{7, 5, 9, 3, 9}, "16810")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []string{"**", "-", "//", "**", "//"}, []int{2, 3, 3, 5, 6, 5}, "8")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []string{"**", "-", "*", "+"}, []int{4, 3, 6, 7, 8}, "30")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []string{"+", "//", "*", "**"}, []int{10, 5, 3, 4, 3}, "74")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 4, 4, 7, 7}, "56")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []string{"*", "+", "//", "-", "*"}, []int{9, 10, 8, 2, 10, 6}, "34")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []string{"//", "-", "**", "//"}, []int{10, 3, 2, 7, 3}, "-39")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"**", "//", "*", "**", "+"}, []int{7, 9, 8, 10, 2, 4}, "504420004")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []string{"**", "-", "//", "**", "//"}, []int{2, 2, 3, 5, 6, 5}, "4")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []string{"-", "//", "+", "**", "-"}, []int{7, 8, 3, 8, 3, 4}, "513")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []string{"-", "**", "*", "**", "*"}, []int{9, 8, 3, 8, 2, 4}, "-131063")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"+", "-", "//", "-", "**"}, []int{6, 3, 0, 4, 6, 8}, "-1679607")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"-", "//", "*", "//", "+"}, []int{7, 8, 3, 8, 2, 4}, "3")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"//", "**", "-", "+"}, []int{2, 5, 10, 3, 9}, "6")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"**", "-", "*", "+"}, []int{4, 3, 6, 7, 5}, "27")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []string{"*", "+", "//", "-", "*"}, []int{9, 10, 10, 2, 10, 6}, "35")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []string{"*", "*", "-", "**", "//", "+", "//"}, []int{9, 2, 4, 5, 2, 10, 3, 10}, "70")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []string{"//", "-", "*", "**", "+", "+"}, []int{10, 6, 9, 2, 2, 6, 10}, "-19")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []string{"*", "+", "//", "-", "*", "//"}, []int{9, 10, 10, 2, 10, 2, 9}, "93")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []string{"//", "-", "*", "+", "+"}, []int{10, 5, 6, 2, 7, 2}, "-1")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []string{"**", "-", "//", "+", "*"}, []int{2, 3, 1, 1, 5, 6}, "37")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 8, 10, 2, 0}, "-93")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []string{"**", "-", "//", "+", "**"}, []int{2, 3, 4, 5, 0, 7}, "8")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []string{"-", "//", "+", "**", "-"}, []int{7, 8, 3, 9, 2, 4}, "82")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []string{"**", "**", "-", "+", "+"}, []int{7, 3, 4, 9, 3, 9}, "283753509180010707824461062763116716606126555757084586223347181136010")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []string{"**", "-", "//", "*", "*"}, []int{2, 3, 8, 4, 6, 6}, "-64")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []string{"//", "-", "**", "+"}, []int{10, 6, 2, 2, 6}, "3")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []string{"-", "//", "+", "**", "*"}, []int{7, 8, 3, 8, 2, 4}, "261")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []string{"-", "//", "*", "**", "+"}, []int{7, 8, 3, 8, 7, 4}, "-4194293")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []string{"+"}, []int{5, 10}, "15")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"+", "*", "-"}, []int{0, 0, 0, 0}, "0")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 3, 5, 2, 7, 1, 3}, "-636")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 7, 5, 7, 1}, "-546871")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 3, 5, 2, 4, 1, 3}, "-76")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []string{"+", "-", "*", "//"}, []int{1, 5, 2, 3, 9}, "6")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []string{"*", "-", "**", "//", "+", "//"}, []int{2, 4, 5, 2, 10, 3, 8}, "6")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []string{"//", "-", "*", "*", "+"}, []int{10, 3, 5, 2, 7, 1}, "-66")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []string{"**", "*", "*", "-", "//", "+"}, []int{2, 4, 5, 2, 10, 3, 8}, "165")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []string{"//", "-", "*", "*"}, []int{10, 3, 5, 2, 1}, "-7")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 4, 5, 2, 4, 1, 7}, "-77")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []string{"//", "**", "-", "+"}, []int{7, 5, 4, 9, 2}, "-7")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []string{"//", "**", "-", "+"}, []int{7, 4, 4, 9, 2}, "-7")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []string{"**", "*", "*", "-", "//", "//"}, []int{2, 4, 5, 2, 10, 3, 8}, "160")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []string{"*", "**", "-", "//"}, []int{5, 1, 7, 10, 2}, "0")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 1, 4, 3, 7}, "15")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []string{"//", "**", "-", "+"}, []int{1, 5, 4, 9, 2}, "-7")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []string{"//", "-", "*", "*"}, []int{8, 3, 5, 8, 1}, "-38")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"*", "**", "+"}, []int{2, 7, 10, 3}, "564950501")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []string{"*", "*", "-", "**", "//", "+"}, []int{2, 4, 5, 2, 10, 7, 8}, "-98")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []string{"*", "**", "-", "*", "//"}, []int{11, 5, 2, 7, 10, 3}, "252")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []string{"*", "**", "-", "*", "//", "//"}, []int{11, 5, 2, 6, 7, 10, 3}, "274")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []string{"//", "-", "*", "**", "+", "+"}, []int{10, 3, 7, 5, 7, 9, 1}, "-546862")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []string{"+", "-", "*", "//"}, []int{1, 5, 3, 3, 9}, "5")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []string{"+", "-", "//", "*", "**"}, []int{3, 5, 1, 4, 3, 7}, "8")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 4, 3, 8, 4}, "-4081")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []string{"//", "**", "-", "-"}, []int{1, 5, 4, 9, 2}, "-11")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []string{"*", "**", "-", "*", "//"}, []int{11, 5, 2, 6, 7, 10}, "271")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []string{"//", "+", "**", "+"}, []int{7, 5, 4, 9, 2}, "262147")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []string{"+", "-", "//", "*", "**", "-"}, []int{10, 5, 4, 3, 4, 3, 8}, "-57")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 5, 7, 1, 1}, "-31")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []string{"*", "**", "-", "//"}, []int{2, 1, 7, 10, 2}, "-3")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []string{"//", "+", "-", "+"}, []int{7, 4, 4, 9, 2}, "-2")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []string{"//", "-", "**", "*", "*"}, []int{10, 3, 5, 2, 1, 1}, "-22")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"+", "-", "//", "*", "**"}, []int{3, 4, 1, 4, 3, 7}, "7")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 2, 3, 11, 8}, "15")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []string{"+", "-", "//", "*", "**"}, []int{7, 5, 1, 4, 3, 7}, "12")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []string{"*", "**", "//", "//"}, []int{2, 1, 7, 10, 11}, "0")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []string{"*", "-", "**", "//", "+", "//"}, []int{2, 4, 5, 2, 10, 7, 8}, "6")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []string{"//", "-", "*", "*", "*"}, []int{8, 6, 3, 5, 8, 1}, "-119")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"+", "-", "//", "*", "**"}, []int{8, 5, 1, 4, 3, 7}, "13")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []string{"-", "//", "//", "**", "+"}, []int{7, 8, 3, 10, 2, 4}, "11")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []string{"*", "**", "-", "**", "//", "//"}, []int{11, 5, 2, 6, 7, 10, 3}, "-9056")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []string{"//", "-", "**", "*", "*"}, []int{10, 3, 1, 5, 2, 1}, "1")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []string{"+", "-", "*", "//"}, []int{7, 5, 3, 3, 9}, "11")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []string{"//", "**", "-", "-"}, []int{1, 8, 4, 9, 2}, "-11")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []string{"//", "-", "*", "*", "*"}, []int{8, 10, 3, 5, 8, 1}, "-120")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []string{"//", "**", "-", "-"}, []int{7, 4, 4, 9, 2}, "-11")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 3, 5, 2, 6, 1, 3}, "-316")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 3, 5, 2, 4, 1, 5}, "-76")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"**", "*", "*", "-", "//", "-"}, []int{2, 4, 5, 2, 10, 3, 8}, "149")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []string{"//", "-", "**", "*", "*", "**"}, []int{10, 9, 3, 5, 2, 1, 1}, "-485")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []string{"**", "*", "*", "-", "//", "//"}, []int{2, 4, 2, 10, 3, 8, 4}, "320")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"//", "**", "-", "-"}, []int{7, 4, 7, 9, 2}, "-11")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []string{"*", "**", "-", "**", "//", "//", "-"}, []int{11, 5, 2, 6, 7, 10, 3, 10}, "-9066")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []string{"+", "-", "*", "//"}, []int{1, 5, 2, 3, 3}, "4")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []string{"+", "-", "//", "*", "**"}, []int{7, 5, 1, 4, 2, 7}, "12")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []string{"//", "-", "*", "*", "*", "//"}, []int{8, 4, 6, 3, 5, 8, 1}, "-718")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []string{"//", "-", "*", "//", "+", "**"}, []int{10, 3, 5, 2, 7, 1, 3}, "3")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []string{"//", "*", "*", "**", "+", "**"}, []int{10, 3, 5, 2, 4, 1, 3}, "241")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []string{"+", "-", "**", "*", "//"}, []int{10, 5, 2, 3, 9, 10}, "8")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []string{"//", "-", "*", "*", "*", "//"}, []int{8, 4, 10, 3, 5, 8, 1}, "-1198")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []string{"//", "**", "-", "+"}, []int{7, 4, 3, 9, 2}, "-7")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []string{"//", "-", "*", "**", "//", "**"}, []int{10, 3, 5, 2, 7, 1, 3}, "-637")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []string{"//", "+", "**", "+", "//"}, []int{7, 5, 4, 9, 2, 9}, "262145")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []string{"//", "*", "*", "**", "+", "*"}, []int{10, 3, 5, 2, 4, 1, 3}, "243")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []string{"+", "-", "*", "+"}, []int{1, 5, 2, 3, 9}, "9")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 4, 5, 2, 4, 1, 8}, "-77")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []string{"*", "**", "-", "*"}, []int{5, 1, 7, 10, 2}, "-15")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []string{"+", "-", "*", "//", "-"}, []int{10, 11, 2, 3, 9, 3}, "18")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []string{"*", "-", "**", "//", "//"}, []int{11, 5, 2, 6, 7, 3}, "52")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []string{"-", "//", "*", "+"}, []int{7, 8, 3, 10, 4}, "-9")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"*", "**", "-", "//"}, []int{5, 1, 7, 10, 3}, "2")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []string{"//", "+", "-", "+"}, []int{7, 5, 4, 9, 2}, "-2")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []string{"*", "**", "-", "**", "+", "//", "-"}, []int{11, 5, 2, 6, 7, 10, 3, 10}, "-279668")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []string{"**", "**", "-", "*"}, []int{4, 1, 7, 10, 2}, "-16")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []string{"**", "//", "-", "*", "*", "+"}, []int{10, 3, 5, 2, 7, 1, 7}, "193")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []string{"//", "-", "*", "*", "*", "//"}, []int{8, 10, 3, 5, 8, 1, 1}, "-120")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []string{"+", "-", "//", "**", "**"}, []int{3, 5, 1, 4, 3, 7}, "8")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []string{"*", "**", "-", "**", "+", "//", "-"}, []int{11, 5, 2, 4, 7, 10, 3, 10}, "-16116")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []string{"*", "*", "-", "**", "//", "+"}, []int{2, 4, 5, 8, 2, 10, 7}, "41")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []string{"*", "*", "-", "**", "//", "+", "+"}, []int{2, 4, 5, 5, 8, 2, 10, 7}, "-195255")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []string{"*", "*", "*", "**", "+", "**"}, []int{10, 3, 5, 2, 4, 1, 3}, "2401")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []string{"+", "-", "//", "*", "**"}, []int{10, 4, 1, 4, 3, 7}, "14")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []string{"*", "**", "-", "**", "//", "-"}, []int{11, 5, 2, 4, 7, 3, 10}, "-5196")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"//", "**", "*", "**", "+", "**"}, []int{10, 4, 5, 2, 4, 1, 8}, "1")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 2, 4, 4, 8}, "15")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []string{"**", "*", "-", "*", "+"}, []int{3, 4, 5, 6, 7, 8}, "371")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []string{"+", "-", "*", "//", "-"}, []int{10, 11, 2, 3, 3, 3}, "16")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"*", "**", "-", "//"}, []int{2, 4, 7, 10, 2}, "32763")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []string{"+", "-", "*", "//"}, []int{7, 5, 3, 3, 3}, "9")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []string{"+", "-", "//", "*", "**"}, []int{9, 4, 1, 4, 3, 7}, "13")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []string{"//", "-", "*", "**"}, []int{8, 3, 5, 8, 1}, "-38")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"+", "-", "//", "*", "**"}, []int{7, 5, 2, 4, 3, 7}, "12")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []string{"-", "*", "//", "//"}, []int{7, 5, 3, 3, 9}, "7")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []string{"*", "*", "-", "//", "*", "*"}, []int{2, 4, 5, 2, 10, 3, 8}, "40")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []string{"//", "-", "*", "**", "+", "**"}, []int{11, 3, 5, 2, 4, 1, 3}, "-76")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []string{"//", "-", "*", "**", "+"}, []int{9, 3, 5, 7, 1, 1}, "-31")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []string{"+", "-", "*", "+"}, []int{1, 5, 2, 4, 9}, "7")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []string{"//", "-", "**", "*", "*", "**"}, []int{10, 9, 3, 10, 2, 1, 1}, "-118097")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []string{"+", "-", "**", "*", "**"}, []int{10, 5, 1, 4, 3, 8}, "-6546")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []string{"*", "**", "-", "**", "//", "//", "-"}, []int{11, 5, 2, 6, 7, 10, 10, 10}, "-2534")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []string{"*", "*", "-", "**", "//", "+"}, []int{2, 4, 5, 8, 3, 10, 7}, "-4")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []string{"*", "//", "-", "*", "*", "+"}, []int{10, 3, 5, 2, 7, 1, 7}, "-1")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []string{"//", "*", "*", "**", "+", "**"}, []int{4, 3, 5, 2, 4, 1, 3}, "81")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []string{"//", "-", "*", "**", "+", "+"}, []int{10, 3, 7, 5, 5, 9, 1}, "-21862")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []string{"*", "**", "-", "//"}, []int{5, 6, 7, 10, 3}, "1399677")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []string{"+", "-", "//", "-", "**"}, []int{8, 5, 1, 4, 3, 7}, "-2174")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 5, 7, 6, 1}, "-588241")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []string{"//", "**", "-", "+"}, []int{1, 5, 4, 6, 2}, "-4")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []string{"*", "-", "**", "//"}, []int{5, 2, 6, 7, 3}, "-93302")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []string{"+", "-", "//", "*", "**"}, []int{10, 4, 8, 4, 3, 7}, "-4360")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []string{"**", "*", "*", "-", "//", "//"}, []int{2, 4, 5, 2, 10, 3, 9}, "160")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []string{"+", "-", "*", "//", "-", "-"}, []int{10, 11, 2, 2, 3, 3, 3}, "14")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []string{"**", "-", "//", "+", "*"}, []int{3, 3, 4, 5, 6, 7}, "69")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []string{"+", "-", "//", "*", "**"}, []int{4, 4, 1, 4, 3, 7}, "8")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []string{"**", "*", "*", "-", "//", "-"}, []int{2, 2, 5, 2, 10, 3, 8}, "29")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []string{"//", "**", "-", "-"}, []int{7, 5, 4, 9, 2}, "-11")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []string{"//", "-", "**", "**", "+"}, []int{10, 3, 5, 2, 7, 1}, "-293873587705571876992184134305561419454666389193021880377187926569604314863681793212890621")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []string{"-", "//", "*", "+"}, []int{6, 8, 3, 10, 4}, "-10")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []string{"//", "**", "-", "-", "//"}, []int{7, 4, 4, 9, 2, 9}, "-9")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []string{"*", "**", "*", "-", "**", "//", "//", "-"}, []int{11, 5, 2, 6, 7, 10, 3, 8, 10}, "-11768162")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []string{"//", "**", "-", "+"}, []int{1, 5, 11, 6, 2}, "-4")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []string{"//", "**", "*", "*"}, []int{10, 3, 5, 2, 1}, "0")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []string{"//", "-", "*", "**", "+", "**"}, []int{8, 3, 5, 2, 7, 1, 3}, "-637")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []string{"//", "-", "*", "*"}, []int{10, 1, 5, 2, 1}, "0")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{"//", "-", "*", "//", "+", "**"}, []int{10, 3, 5, 1, 7, 1, 3}, "4")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []string{"//", "**", "*", "*"}, []int{10, 3, 5, 6, 1}, "0")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []string{"+", "-", "//", "*", "**"}, []int{7, 5, 5, 4, 3, 7}, "-2175")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []string{"**", "*", "*", "//", "//", "//"}, []int{8, 4, 5, 2, 10, 4, 3}, "341")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []string{"*", "**", "-", "**", "//", "**", "-"}, []int{11, 5, 2, 6, 7, 10, 3, 10}, "-14")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []string{"//", "**", "*", "**", "+", "**"}, []int{10, 4, 1, 2, 4, 1, 8}, "33")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []string{"//", "**", "*", "**", "+", "**"}, []int{11, 4, 1, 2, 4, 1, 8}, "33")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []string{"*", "-", "*", "+", "*"}, []int{3, 4, 6, 6, 1, 8}, "-16")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []string{"+", "-", "*", "*"}, []int{1, 5, 2, 3, 3}, "-12")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []string{"+", "-", "//", "**", "**"}, []int{1, 4, 3, 7, 5, 5}, "5")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []string{"-", "//", "//", "**", "+"}, []int{7, 9, 3, 10, 2, 4}, "11")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []string{"+", "-", "//", "*", "-"}, []int{10, 5, 4, 3, 8, 4}, "3")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []string{"+", "-", "**", "+"}, []int{1, 5, 2, 4, 9}, "-1")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []string{"//", "-", "*", "//", "+", "**"}, []int{10, 3, 5, 1, 5, 1, 3}, "3")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []string{"*", "**", "-", "//"}, []int{8, 1, 7, 10, 2}, "3")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []string{"+", "-", "//", "*", "-"}, []int{10, 5, 4, 3, 9, 4}, "2")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []string{"**", "-", "//", "+", "*"}, []int{1, 3, 4, 5, 6, 7}, "43")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []string{"+", "-", "//", "*", "**"}, []int{10, 5, 11, 4, 4, 8}, "-131057")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []string{"//", "*", "*", "**", "+", "**", "+"}, []int{10, 3, 5, 2, 4, 1, 3, 5}, "246")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"*", "**", "-", "//"}, []int{5, 1, 7, 10, 1}, "-5")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"//", "-", "**", "-", "*", "*", "**"}, []int{10, 9, 3, 5, 2, 1, 1, 10}, "-244")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []string{"*", "**", "-", "*", "//"}, []int{11, 5, 2, 6, 7, 11}, "272")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []string{"*", "*", "*", "**", "+", "**"}, []int{11, 3, 5, 2, 4, 1, 3}, "2641")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []string{"//", "-", "**", "**", "*", "**"}, []int{10, 9, 3, 5, 2, 1, 1}, "-847288609442")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 5, 6, 6, 1}, "-233276")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []string{"//", "-", "*", "**", "*"}, []int{9, 3, 5, 7, 1, 1}, "-32")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []string{"**", "-", "//", "+", "*"}, []int{2, 4, 4, 5, 6, 7}, "58")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []string{"*", "**", "//"}, []int{1, 7, 10, 2}, "141237624")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []string{"//", "-", "*", "**", "+", "**"}, []int{10, 5, 2, 4, 1, 5, 3}, "119")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []string{"//", "+", "-", "*"}, []int{7, 5, 4, 9, 2}, "-13")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []string{"-", "*", "//", "//"}, []int{6, 5, 3, 3, 9}, "6")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []string{"//", "-", "**", "*", "-", "**"}, []int{10, 9, 3, 5, 2, 1, 1}, "-486")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []string{"*", "**", "-", "**", "+", "//", "-"}, []int{11, 5, 6, 6, 7, 10, 3, 10}, "-108068")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []string{"*", "**", "-", "//"}, []int{5, 1, 7, 10, 7}, "4")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []string{"*", "-", "*", "+", "-"}, []int{3, 4, 6, 6, 1, 8}, "-31")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{"**", "**", "-", "//"}, []int{5, 1, 7, 10, 3}, "2")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"//", "-", "*", "**", "+", "**"}, []int{5, 3, 5, 2, 6, 1, 3}, "-318")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []string{"//", "*", "*", "**", "+", "**"}, []int{4, 3, 5, 3, 4, 1, 3}, "406")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []string{"-", "*", "-", "*", "+"}, []int{3, 4, 5, 6, 7, 8}, "-51")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []string{"+", "-", "*", "//"}, []int{10, 5, 3, 3, 9}, "14")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []string{"-", "//", "+"}, []int{8, 3, 10, 4}, "12")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []string{"*", "**", "//", "*"}, []int{2, 1, 7, 10, 11}, "0")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []string{"//", "-", "*", "**", "+"}, []int{10, 3, 5, 6, 6, 3}, "-233274")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []string{"+", "-", "+", "-"}, []int{1, 5, 2, 4, 9}, "-1")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []string{"//", "-", "**", "*", "*", "**"}, []int{10, 9, 3, 2, 1, 1, 10}, "-8")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []string{"//", "-", "**", "*", "*", "*"}, []int{10, 3, 5, 2, 1, 1, 5}, "-122")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
}
