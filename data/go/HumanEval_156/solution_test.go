package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, number int, expected string) {
	t.Helper()
	result := IntToMiniRoman(number)
	if result != expected {
		t.Fatalf("case %d: IntToMiniRoman(%d) = %q, expected %q", c, number, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 19, "xix")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 152, "clii")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 251, "ccli")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 426, "cdxxvi")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 500, "d")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 1, "i")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 4, "iv")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 43, "xliii")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 90, "xc")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 94, "xciv")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 532, "dxxxii")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 900, "cm")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 994, "cmxciv")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 1000, "m")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 111, "cxi")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 888, "dccclxxxviii")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 2, "ii")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 10, "x")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 39, "xxxix")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 100, "c")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 399, "cccxcix")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 871, "dccclxxi")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 3, "iii")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 5, "v")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 37, "xxxvii")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 870, "dccclxx")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 38, "xxxviii")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 889, "dccclxxxix")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 400, "cd")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 872, "dccclxxii")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 110, "cx")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 6, "vi")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 8, "viii")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 7, "vii")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 101, "ci")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 109, "cix")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 40, "xl")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 36, "xxxvi")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 41, "xli")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 35, "xxxv")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 102, "cii")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 34, "xxxiv")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 112, "cxii")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 113, "cxiii")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 114, "cxiv")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 9, "ix")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 873, "dccclxxiii")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 874, "dccclxxiv")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 33, "xxxiii")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 891, "dcccxci")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 103, "ciii")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 42, "xlii")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 108, "cviii")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 868, "dccclxviii")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 11, "xi")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 869, "dccclxix")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 99, "xcix")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 22, "xxii")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 51, "li")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 887, "dccclxxxvii")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 52, "lii")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 890, "dcccxc")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 63, "lxiii")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 12, "xii")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 62, "lxii")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 55, "lv")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 54, "liv")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 14, "xiv")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 21, "xxi")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 45, "xlv")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 107, "cvii")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 13, "xiii")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 20, "xx")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 398, "cccxcviii")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 106, "cvi")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 98, "xcviii")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 53, "liii")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 23, "xxiii")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 115, "cxv")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 105, "cv")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 44, "xliv")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 56, "lvi")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 32, "xxxii")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 104, "civ")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 97, "xcvii")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 57, "lvii")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 892, "dcccxcii")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 31, "xxxi")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 397, "cccxcvii")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 886, "dccclxxxvi")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 875, "dccclxxv")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 64, "lxiv")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 30, "xxx")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 26, "xxvi")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 50, "l")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 96, "xcvi")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 91, "xci")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 46, "xlvi")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 867, "dccclxvii")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 885, "dccclxxxv")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 866, "dccclxvi")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 18, "xviii")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 89, "lxxxix")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 88, "lxxxviii")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 883, "dccclxxxiii")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 15, "xv")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 884, "dccclxxxiv")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 29, "xxix")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 276, "cclxxvi")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 388, "ccclxxxviii")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 877, "dccclxxvii")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 935, "cmxxxv")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 999, "cmxcix")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 864, "dccclxiv")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 923, "cmxxiii")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 603, "dciii")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 843, "dcccxliii")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 936, "cmxxxvi")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 934, "cmxxxiv")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 865, "dccclxv")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 878, "dccclxxviii")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 937, "cmxxxvii")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 389, "ccclxxxix")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 933, "cmxxxiii")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 876, "dccclxxvi")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 95, "xcv")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 932, "cmxxxii")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 998, "cmxcviii")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 924, "cmxxiv")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 997, "cmxcvii")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 938, "cmxxxviii")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 386, "ccclxxxvi")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 925, "cmxxv")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 385, "ccclxxxv")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 922, "cmxxii")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 387, "ccclxxxvii")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 602, "dcii")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 842, "dcccxlii")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 921, "cmxxi")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 275, "cclxxv")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 863, "dccclxiii")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 840, "dcccxl")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 277, "cclxxvii")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 931, "cmxxxi")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 930, "cmxxx")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, 844, "dcccxliv")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, 274, "cclxxiv")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, 927, "cmxxvii")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, 384, "ccclxxxiv")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, 928, "cmxxviii")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, 845, "dcccxlv")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, 841, "dcccxli")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, 27, "xxvii")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, 996, "cmxcvi")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, 926, "cmxxvi")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, 28, "xxviii")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, 604, "dciv")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, 279, "cclxxix")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, 601, "dci")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, 278, "cclxxviii")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, 273, "cclxxiii")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, 929, "cmxxix")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, 272, "cclxxii")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, 280, "cclxxx")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, 281, "cclxxxi")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, 600, "dc")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, 271, "cclxxi")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, 605, "dcv")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, 93, "xciii")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, 879, "dccclxxix")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, 24, "xxiv")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, 995, "cmxcv")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, 383, "ccclxxxiii")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, 25, "xxv")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, 839, "dcccxxxix")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, 382, "ccclxxxii")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, 606, "dcvi")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, 390, "cccxc")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, 599, "dxcix")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, 598, "dxcviii")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, 939, "cmxxxix")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, 48, "xlviii")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, 391, "cccxci")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, 78, "lxxviii")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, 392, "cccxcii")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, 992, "cmxcii")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, 79, "lxxix")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, 76, "lxxvi")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, 71, "lxxi")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, 862, "dccclxii")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, 77, "lxxvii")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, 861, "dccclxi")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, 75, "lxxv")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, 80, "lxxx")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, 993, "cmxciii")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, 70, "lxx")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, 72, "lxxii")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, 61, "lxi")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, 282, "cclxxxii")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, 81, "lxxxi")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, 69, "lxix")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, 73, "lxxiii")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, 859, "dccclix")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, 74, "lxxiv")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, 846, "dcccxlvi")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, 393, "cccxciii")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, 860, "dccclx")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, 920, "cmxx")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, 847, "dcccxlvii")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, 858, "dccclviii")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, 49, "xlix")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, 82, "lxxxii")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
}
