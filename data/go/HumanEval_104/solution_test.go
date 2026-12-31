package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, x []int, expected []int) {
	t.Helper()
	result := UniqueDigits(x)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %v, expected %v", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []int{15, 33, 1422, 1}, []int{1, 15, 33})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []int{152, 323, 1422, 10}, []int{})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []int{12345, 2033, 111, 151}, []int{111, 151})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []int{135, 103, 31}, []int{31, 135})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []int{257, 369, 781, 409}, []int{})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []int{1357, 79, 8642, 246}, []int{79, 1357})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []int{321, 741, 951, 753}, []int{753, 951})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []int{2358, 159, 647, 380}, []int{159})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []int{111, 333, 555, 777}, []int{111, 333, 555, 777})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []int{2468, 13579, 86420, 97531}, []int{13579, 97531})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []int{123, 246, 369, 888}, []int{})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []int{951, 753, 246, 135}, []int{135, 753, 951})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []int{680, 925, 753, 413}, []int{753})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []int{246, 468, 802, 666, 999}, []int{999})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []int{321, 741, 951, 753, 321}, []int{753, 951})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []int{2358, 159, 647, 381}, []int{159})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []int{1357, 79, 8642, 246, 1357, 246}, []int{79, 1357, 1357})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []int{2358, 159, 647}, []int{159})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []int{369, 123, 246, 369}, []int{})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []int{13579, 468, 802, 666, 999}, []int{999, 13579})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []int{257, 369, 781, 409, 369}, []int{})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []int{2358, 159, 321, 381}, []int{159})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []int{951, 753, 246, 135, 753}, []int{135, 753, 753, 951})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []int{369, 781, 409}, []int{})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []int{2358, 320, 381}, []int{})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []int{2358, 159, 321, 381, 321, 321}, []int{159})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []int{1357, 79, 8642, 888, 246, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []int{2358, 159, 381, 2358}, []int{159})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []int{257, 246, 781, 409}, []int{})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []int{2468, 13579, 86420, 97531, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []int{2358, 2358, 159, 647, 380}, []int{159})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []int{320, 741, 951, 753}, []int{753, 951})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []int{369, 246, 369}, []int{})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []int{79, 245, 8642, 246, 1357, 246}, []int{79, 1357})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []int{257, 246, 781, 409, 246}, []int{})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []int{951, 753, 246, 680, 135, 753}, []int{135, 753, 753, 951})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []int{1357, 79, 8642, 246, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []int{1357, 79, 8642, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []int{246, 468, 802, 666, 999, 468, 802}, []int{999})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []int{680, 925, 753, 468, 413}, []int{753})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []int{646, 2358, 159, 647}, []int{159})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []int{1357, 79, 8642, 888, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []int{380, 741, 951, 753}, []int{753, 951})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []int{2356, 2357}, []int{})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []int{2468, 257, 86420, 888, 413, 13579}, []int{13579})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []int{321, 159, 13579, 647, 381}, []int{159, 13579})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []int{2358, 320, 381, 2358}, []int{})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []int{951, 753, 246, 680, 135, 752}, []int{135, 753, 951})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []int{13579, 802, 999}, []int{999, 13579})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []int{2358, 159}, []int{159})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []int{2358, 159, 321, 381, 321, 321, 321}, []int{159})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []int{111, 333, 778, 555}, []int{111, 333, 555})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []int{257, 257, 369, 781, 370}, []int{})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []int{2358, 159, 321, 2468, 381, 321, 321, 159}, []int{159, 159})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []int{13579, 86420, 97531, 97531, 97531}, []int{13579, 97531, 97531, 97531})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []int{646, 2358, 647, 646}, []int{})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []int{1357, 79, 8642, 666}, []int{79, 1357})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []int{951, 753, 246, 680, 135, 753, 951}, []int{135, 753, 753, 951, 951})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []int{1357, 246, 79, 8642, 888, 246, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []int{13579, 97531, 97531, 97531}, []int{13579, 97531, 97531, 97531})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []int{1357, 246, 79, 888, 246, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []int{2358, 2358, 159, 647, 2358}, []int{159})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []int{753, 246, 134}, []int{753})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []int{333, 555, 777}, []int{333, 555, 777})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []int{321, 159, 647, 322, 381}, []int{159})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []int{1357, 79, 8642, 246, 888, 246}, []int{79, 1357})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []int{257, 413, 781, 409, 246}, []int{})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []int{246, 369, 246, 888}, []int{})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []int{2357, 2358, 159, 647, 2358}, []int{159})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []int{245, 1357, 246, 79, 8642, 888, 246, 888}, []int{79, 1357})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []int{951, 753, 246, 680, 135, 999}, []int{135, 753, 951, 999})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []int{2358, 2359, 159, 647, 2358}, []int{159})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []int{321, 159, 8642, 647, 381}, []int{159})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []int{666, 369, 2468, 369, 246}, []int{})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []int{2358, 123, 2358, 159, 380}, []int{159})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []int{951, 753, 753, 246, 135, 753}, []int{135, 753, 753, 753, 951})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []int{1357, 8642, 246, 888, 888}, []int{1357})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []int{2358, 741, 159, 647, 2358}, []int{159})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []int{2358, 158}, []int{})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []int{753, 321, 741, 951, 753, 951}, []int{753, 753, 951, 951})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []int{123, 246, 369, 888, 246}, []int{})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []int{2358, 380, 381}, []int{})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []int{2358, 123, 2358, 159, 380, 2358}, []int{159})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []int{79, 8642, 246, 1357, 246}, []int{79, 1357})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []int{468, 111, 333, 778, 555}, []int{111, 333, 555})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []int{1357, 666}, []int{1357})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []int{2468, 159, 381, 2358}, []int{159})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []int{159, 2358, 159}, []int{159, 159})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []int{159, 381, 2358}, []int{159})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []int{2358, 320, 381, 381}, []int{})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []int{246, 369, 245, 888}, []int{})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []int{409, 781, 409}, []int{})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []int{158, 741, 753, 321}, []int{753})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []int{1357, 246, 888, 888}, []int{1357})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []int{680, 753, 468, 753, 413}, []int{753, 753})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []int{2468, 159, 2358}, []int{159})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []int{2358, 381, 2358}, []int{})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []int{409, 410, 781, 409}, []int{})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []int{410, 2358, 159, 647, 380}, []int{159})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []int{13579, 97531, 97531, 97531, 97531}, []int{13579, 97531, 97531, 97531, 97531})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []int{680, 753, 468, 753, 413, 753}, []int{753, 753, 753})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []int{13579, 86420, 97531, 97531, 2468}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []int{321, 741, 951, 753, 741, 741}, []int{753, 951})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []int{2468, 647, 86420, 97531, 97531}, []int{97531, 97531})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []int{15, 33, 55, 77, 99, 101, 121, 151, 181}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []int{246, 468, 1357, 2468, 13579, 24680, 135791, 246802}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 105}, []int{})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []int{123456789, 246813579, 111111111, 987654321}, []int{111111111})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []int{1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1010}, []int{1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []int{135, 975, 642, 431, 908, 674, 235, 357, 456}, []int{135, 357, 975})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []int{345, 678, 234, 901, 567, 123, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456}, []int{135, 357, 975})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456, 975}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []int{15, 33, 55, 77, 99, 121, 151, 181}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []int{38, 678, 234, 901, 567, 123, 456, 890}, []int{})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []int{12345, 24680, 13579, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []int{38, 678, 234, 901, 567, 444, 123, 456, 890}, []int{})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []int{1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []int{642, 135, 975, 642, 210, 431, 908, 674, 235, 357, 456}, []int{135, 357, 975})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []int{642, 135, 975, 642, 431, 674, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []int{642, 455, 135, 975, 642, 431, 674, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 181}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []int{642, 135, 975, 642, 431, 674, 235, 456, 674}, []int{135, 975})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []int{642, 455, 135, 975, 642, 431, 674, 6666, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []int{642, 455, 135, 975, 642, 431, 674, 235, 456, 642}, []int{135, 975})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []int{34, 55, 77, 99, 101, 121, 151, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []int{12345, 34, 24680, 13579, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []int{12345, 24680, 13579, 86420, 97531, 5555, 84063, 15792}, []int{5555, 13579, 97531})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []int{642, 135, 975, 642, 431, 235, 456, 674, 235}, []int{135, 975})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []int{642, 135, 641, 210, 431, 908, 674, 235, 357, 456}, []int{135, 357})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []int{12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []int{12345, 67890, 24680, 13579, 97531, 84063, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []int{12345, 67890, 24680, 13579, 86421, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []int{33, 55, 77, 99, 101, 121, 151, 181, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []int{642, 135, 975, 210, 431, 908, 674, 235, 357, 456, 642}, []int{135, 357, 975})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []int{12345, 67890, 13579, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []int{345, 678, 234, 901, 567, 123, 789, 456, 890, 890}, []int{})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4445, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []int{642, 135, 641, 210, 431, 674, 235, 641, 456}, []int{135})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []int{12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []int{12345, 33, 24680, 13579, 86420, 97531, 84063, 15792}, []int{33, 13579, 97531})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []int{12345, 67890, 24680, 13579, 86420, 97531, 15793, 84063, 15792, 67890}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []int{33, 55, 77, 99, 101, 121, 151, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []int{12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 13579}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []int{1111, 2221, 2222, 10000, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 105, 16}, []int{})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []int{67890, 24680, 67890, 13579, 86420, 84063, 15791, 67890}, []int{13579, 15791})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []int{12345, 67890, 435, 13579, 86420, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []int{642, 975, 642, 431, 674, 235, 456, 674}, []int{975})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []int{33, 55, 77, 99, 101, 121, 151, 181, 55}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []int{431, 67890, 24680, 13579, 97531, 84063, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 181, 77}, []int{15, 33, 55, 77, 77, 99, 151})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []int{1111, 2221, 2222, 10000, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1010, 1111}, []int{1111, 1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456, 908}, []int{135, 357, 777})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []int{642, 1357, 135, 975, 642, 431, 674, 6666, 235, 456}, []int{135, 975, 1357})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []int{12345, 67890, 246802, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []int{431, 67890, 24680, 13579, 97531, 84063, 67890, 24680, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []int{12345, 34, 24680, 13579, 86420, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []int{345, 678, 234, 901, 567, 123, 789, 456, 890, 674, 890}, []int{})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []int{642, 135, 975, 642, 431, 674, 235, 888, 674}, []int{135, 975})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []int{135, 975, 642, 431, 908, 77, 674, 235, 357, 456}, []int{77, 135, 357, 975})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456, 641}, []int{135, 357, 777})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []int{1111, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1010}, []int{1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []int{33, 55, 99, 101, 121, 151, 181, 55}, []int{33, 55, 55, 99, 151})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []int{12345, 546, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []int{642, 135, 975, 1010, 642, 431, 674, 235, 456, 674, 456}, []int{135, 975})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []int{1111, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1010, 8888, 4444, 2221}, []int{1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []int{120, 33, 55, 77, 99, 101, 121, 151, 181, 120, 55}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []int{12345, 24680, 13579, 97531, 77, 15792}, []int{77, 13579, 97531})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []int{1111, 2222, 3333, 7778, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []int{1111, 2222, 3333, 7778, 4444, 5555, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []int{431, 67890, 24680, 13579, 97531, 84063, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []int{12345, 67890, 24680, 13580, 86420, 97531, 84063, 15792, 67890}, []int{97531})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456, 975, 642}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []int{12345, 24680, 13579, 86420, 5555, 84063, 15792}, []int{5555, 13579})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []int{38, 15, 678, 234, 901, 567, 444, 123, 456, 890}, []int{15})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []int{345, 678, 234, 901, 901, 567, 123, 789, 456, 890, 674, 890}, []int{})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []int{642, 2221, 135, 975, 642, 431, 674, 235, 456, 642}, []int{135, 975})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []int{431, 67890, 24680, 13579, 84063, 67890}, []int{13579})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456, 908, 235}, []int{135, 357, 777})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []int{34, 55, 77, 99, 101, 121, 121, 151, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []int{120, 33, 55, 77, 99, 101, 121, 151, 181, 120, 55, 120}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []int{642, 135, 975, 210, 431, 641, 908, 674, 235, 357, 456, 642}, []int{135, 357, 975})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []int{1111, 2221, 2222, 10000, 4444, 5555, 6666, 5555, 7777, 1357, 9999, 2223, 1010, 1111}, []int{1111, 1111, 1357, 5555, 5555, 7777, 9999})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []int{1111, 210, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []int{84062, 12345, 67890, 435, 13579, 86420, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []int{12345, 24680, 13579, 86419, 97531, 84063, 15792, 13579}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []int{975, 642, 431, 674, 235, 456, 674}, []int{975})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []int{13578, 12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456, 975, 642, 431}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []int{12345, 67890, 12, 13579, 86420, 97531, 84063, 15792, 333, 67890, 86420}, []int{333, 13579, 97531})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []int{642, 135, 975, 210, 431, 641, 674, 235, 357, 456, 642}, []int{135, 357, 975})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []int{1111, 2222, 3333, 4444, 3013, 5555, 7777, 8888, 9999, 55, 77, 1010, 1111}, []int{55, 77, 1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []int{2, 4, 6, 8, 10, 14, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []int{642, 135, 642, 431, 674, 235, 456, 674}, []int{135})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []int{642, 135, 975, 642, 431, 674, 235, 974, 456}, []int{135, 975})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 777}, []int{111, 555, 777, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []int{642, 135, 642, 7778, 975, 210, 431, 1010, 674, 235, 357, 456, 642}, []int{135, 357, 975})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 666, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 777}, []int{111, 555, 777, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []int{1111, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1011}, []int{1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []int{546, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []int{15, 33, 120, 55, 77, 99, 101, 121, 151, 181, 181}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []int{12345, 67890, 246802, 435, 24680, 13579, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []int{777, 642, 1001, 135, 641, 210, 431, 908, 674, 235, 357, 456, 908}, []int{135, 357, 777})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []int{1111, 2222, 3333, 4444, 3013, 5554, 7777, 8888, 9999, 55, 77, 1010, 1111, 2222}, []int{55, 77, 1111, 1111, 3333, 7777, 9999})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []int{642, 135, 975, 642, 431, 674, 49, 456, 674}, []int{135, 975})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []int{642, 975, 1010, 642, 431, 674, 235, 456, 674, 456, 674, 456}, []int{975})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []int{345, 12345, 24680, 13579, 86420, 5555, 84063, 15792, 345}, []int{5555, 13579})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []int{431, 67890, 24680, 13579, 97531, 84063, 24680, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []int{642, 455, 135, 975, 642, 6, 674, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 999, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []int{888, 33, 55, 99, 101, 121, 151, 181, 55}, []int{33, 55, 55, 99, 151})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []int{34, 55, 77, 101, 121, 121, 181, 33, 181}, []int{33, 55, 77})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 641}, []int{135, 357, 777})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []int{67890, 67890, 13579, 86420, 84063, 15791, 67890}, []int{13579, 15791})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []int{642, 135, 975, 642, 674, 49, 456, 674, 642}, []int{135, 975})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []int{642, 135, 8888, 975, 642, 431, 674, 235, 888, 674}, []int{135, 975})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []int{135, 675, 642, 431, 674, 235, 456, 674}, []int{135})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []int{12346, 12345, 67890, 13579, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []int{67890, 642, 135, 975, 642, 674, 49, 456, 674, 642}, []int{135, 975})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []int{642, 135, 641, 210, 444, 430, 235, 641, 456, 431}, []int{135})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []int{345, 678, 234, 456, 901, 567, 123, 789, 456, 890, 674, 890, 890}, []int{})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []int{12345, 24680, 13579, 97531, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []int{975, 642, 431, 674, 235, 456, 674, 642}, []int{975})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []int{777, 642, 135, 641, 210, 431, 908, 235, 357, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []int{431, 67890, 24680, 13579, 13579, 97531, 84063, 67890, 24680}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []int{1111, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 1357, 9999, 2223, 1011, 8888}, []int{1111, 1357, 5555, 9999})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []int{123, 234, 345, 456, 567, 5554, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 5555, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 5555, 7777, 9999})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []int{642, 455, 135, 975, 431, 674, 235, 456, 642, 975}, []int{135, 975, 975})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 67890, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []int{1111, 2222, 3333, 4444, 555, 3013, 5555, 7777, 8888, 9999, 55, 77, 1010, 1111}, []int{55, 77, 555, 1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []int{15, 33, 55, 99, 101, 121, 181, 181}, []int{15, 33, 55, 99})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []int{16, 17, 27, 38, 49, 50, 61, 72, 83, 94, 105, 16}, []int{17})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456, 975, 431}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []int{120, 33, 55, 77, 99, 101, 121, 151, 120, 55, 120}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []int{12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 13579, 97531}, []int{13579, 13579, 97531, 97531})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456, 975, 431, 674}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []int{777, 642, 135, 641, 210, 908, 235, 357, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []int{345, 678, 234, 901, 567, 123, 789, 456, 890, 674}, []int{})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []int{12345, 34, 24680, 13579, 86420, 15792, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []int{2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1110, 1010, 1111}, []int{1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []int{12345, 67890, 24680, 13579, 86420, 97531, 15793, 84063, 6666, 67890}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []int{345, 346, 678, 234, 901, 567, 123, 789, 456, 890, 890}, []int{})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []int{642, 135, 642, 7778, 975, 210, 431, 674, 235, 357, 456, 642, 210}, []int{135, 357, 975})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []int{642, 135, 975, 49, 431, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []int{642, 135, 642, 7778, 975, 210, 431, 674, 235, 357, 456, 642, 234, 210}, []int{135, 357, 975})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []int{123, 234, 345, 456, 567, 5554, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 5555, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 5555, 7777, 9999})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792, 13579, 15792}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []int{431, 67890, 111, 24680, 13579, 13579, 84063, 67890, 24680}, []int{111, 13579, 13579})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []int{345, 678, 234, 901, 567, 123, 789, 890, 674}, []int{})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []int{16, 17, 123456789, 38, 49, 50, 61, 72, 83, 94, 105, 16}, []int{17})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []int{34, 183, 55, 77, 182, 123456789, 99, 101, 121, 121, 151, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []int{642, 455, 135, 975, 431, 674, 235, 456, 642, 975, 642}, []int{135, 975, 975})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 181, 181}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []int{16, 17, 27, 38, 49, 50, 61, 72, 83, 94, 16, 16}, []int{17})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []int{15, 33, 675, 55, 77, 101, 121, 151, 181}, []int{15, 33, 55, 77, 151})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []int{642, 135, 975, 15793, 642, 431, 674, 235, 456}, []int{135, 975, 15793})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []int{777, 642, 641, 210, 86419, 431, 908, 15792, 235, 357, 456, 641}, []int{357, 777})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []int{642, 455, 135, 975, 431, 674, 235, 642, 975, 674}, []int{135, 975, 975})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4445, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 5035, 6046, 7057, 8068, 9079, 2222}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []int{975, 642, 431, 235, 3013, 674, 642}, []int{975})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []int{642, 135, 642, 431, 674, 235, 456}, []int{135})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []int{642, 135, 975, 642, 431, 908, 674, 235, 357, 456, 431}, []int{135, 357, 975})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []int{642, 8888, 975, 642, 674, 235, 888, 674, 888}, []int{975})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []int{642, 135, 975, 642, 431, 97531, 674, 235, 456}, []int{135, 975, 97531})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []int{15, 33, 120, 55, 77, 99, 101, 121, 151, 181, 181, 120}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []int{33, 55, 77, 99, 1001, 121, 151, 181, 55}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []int{33, 55, 77, 99, 101, 121, 181, 55}, []int{33, 55, 55, 77, 99})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []int{642, 135, 975, 642, 431, 674, 135, 235, 888, 674}, []int{135, 135, 975})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []int{12345, 8888, 24680, 13579, 97531, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []int{642, 135, 642, 431, 235, 456, 674, 235}, []int{135})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []int{642, 135, 975, 15793, 642, 431, 674, 235, 456, 15793, 15793}, []int{135, 975, 15793, 15793, 15793})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []int{12345, 67890, 24680, 13578, 86421, 97531, 15792, 67890}, []int{97531})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []int{15, 33, 430, 55, 77, 99, 101, 121, 151, 181, 180, 180}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []int{120, 33, 55, 77, 99, 101, 121, 151, 54, 120, 55, 120, 120, 151}, []int{33, 55, 55, 77, 99, 151, 151})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []int{642, 455, 135, 975, 180, 642, 6, 674, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []int{12345, 67890, 1110, 13579, 86420, 97531, 15793, 84063, 15792, 67890}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []int{345, 678, 234, 901, 567, 123, 789, 456, 890, 674, 890, 901}, []int{})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []int{123, 234, 345, 456, 567, 679, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4445, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 5035, 6046, 7057, 8068, 9079, 2222}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []int{642, 135, 642, 7778, 975, 210, 431, 674, 235, 357, 456, 642, 210, 456}, []int{135, 357, 975})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []int{102, 34, 183, 55, 77, 182, 123456789, 99, 101, 121, 121, 151, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 183, 16}, []int{})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []int{33, 55, 99, 101, 121, 151, 181, 55, 181}, []int{33, 55, 55, 99, 151})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []int{12345, 24679, 86419, 97531, 84063, 15792, 13579, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []int{642, 135, 642, 7778, 975, 210, 431, 674, 235, 357, 209, 456, 642, 210}, []int{135, 357, 975})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []int{67890, 24680, 67890, 13580, 86420, 84063, 15791, 67890, 86420}, []int{15791})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []int{13578, 12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []int{120, 33, 55, 77, 99, 101, 121, 151, 120, 55, 120, 120}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []int{4444, 12345, 67890, 24680, 13579, 86420, 97531, 15793, 6666, 67890, 15793}, []int{13579, 15793, 15793, 97531})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []int{1111, 2221, 2222, 10000, 4444, 5555, 6666, 5555, 7777, 1357, 10000, 2223, 1010, 1111}, []int{1111, 1111, 1357, 5555, 5555, 7777})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []int{345, 12345, 24680, 13579, 12345, 86420, 5555, 84063, 15792, 345, 15792}, []int{5555, 13579})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []int{38, 678, 234, 901, 567, 123, 10, 890}, []int{})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []int{642, 135, 641, 210, 134, 431, 674, 235, 641, 456}, []int{135})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []int{1111, 2222, 3333, 4444, 5555, 6666, 8888, 9999, 1010}, []int{1111, 3333, 5555, 9999})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []int{975, 642, 431, 674, 456, 674, 674}, []int{975})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []int{13578, 12345, 67890, 435, 24680, 13579, 1001, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []int{1111, 2222, 3333, 7778, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111, 4444}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []int{345, 346, 678, 234, 657, 567, 123, 789, 456, 890, 890}, []int{})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []int{345, 678, 234, 901, 567, 123, 789, 457, 890, 674}, []int{})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []int{12345, 24680, 13579, 86420, 97531, 5555, 84063, 15792, 97531}, []int{5555, 13579, 97531, 97531})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []int{12345, 24680, 13579, 86419, 84063, 24679, 15792, 13579}, []int{13579, 13579})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []int{975, 642, 431, 235, 3013, 55, 674, 642}, []int{55, 975})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []int{84062, 12345, 67890, 435, 86420, 84063, 15792, 67890, 24680}, []int{})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []int{642, 135, 975, 642, 6, 674, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []int{642, 641, 210, 7057, 444, 430, 235, 641, 456, 431}, []int{})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []int{13579, 86420, 97531, 5555, 84063}, []int{5555, 13579, 97531})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []int{12345, 24680, 13579, 97531, 86420, 97531, 5555, 84063, 15792}, []int{5555, 13579, 97531, 97531})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []int{1111, 2221, 2222, 10000, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111, 10000}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []int{1111, 2222, 10000, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []int{135, 975, 642, 431, 908, 674, 235, 357, 456, 908}, []int{135, 357, 975})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []int{642, 135, 975, 642, 333, 674, 235, 888, 674}, []int{135, 333, 975})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []int{84062, 12345, 67890, 435, 13579, 86420, 97531, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []int{12345, 67890, 24680, 13579, 86421, 97531, 84063, 15792, 67890, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []int{135, 975, 642, 431, 908, 77, 674, 235, 357, 456, 642}, []int{77, 135, 357, 975})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []int{12345, 24680, 13579, 86420, 5555, 84063, 15792, 345}, []int{5555, 13579})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []int{642, 135, 975, 642, 674, 49, 456, 674, 642, 456}, []int{135, 975})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []int{1010, 135, 975, 431, 642, 431, 674, 235, 974, 456}, []int{135, 975})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 10}, []int{})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []int{642, 135, 181, 642, 431, 97531, 674, 235, 456, 642}, []int{135, 97531})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []int{12345, 67890, 435, 24680, 13579, 999, 97531, 84063, 15792, 67890, 24680}, []int{999, 13579, 97531})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []int{84062, 12345, 67890, 435, 13579, 97531, 84063, 15792, 67890, 24680, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []int{12345, 67890, 24680, 13579, 86421, 97531, 84063, 15792, 67890, 12345, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []int{678, 123456789, 901, 567, 123, 10, 890, 890}, []int{})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []int{642, 543, 135, 975, 642, 674, 49, 456, 674, 642, 456}, []int{135, 975})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []int{12345, 67890, 24680, 13579, 86421, 455, 84063, 15792, 67890}, []int{13579})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []int{543, 13579, 24680, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []int{15, 33, 55, 7057, 77, 99, 121, 151, 181}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []int{345, 678, 234, 456, 901, 567, 123, 789, 456, 431, 674, 890, 890, 123}, []int{})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []int{33, 55, 99, 101, 121, 151, 181, 55, 181, 101, 99}, []int{33, 55, 55, 99, 99, 151})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []int{345, 678, 234, 901, 567, 123, 789, 457, 890, 674, 674}, []int{})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []int{33, 55, 77, 99, 1001, 121, 151, 181, 55, 77}, []int{33, 55, 55, 77, 77, 99, 151})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []int{642, 135, 975, 642, 432, 431, 97531, 674, 235, 456}, []int{135, 975, 97531})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []int{12345, 67890, 13580, 246802, 97531, 84063, 67890}, []int{97531})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []int{642, 135, 135791, 642, 431, 908, 674, 975, 235, 357, 456, 975, 431, 908}, []int{135, 357, 975, 975, 135791})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []int{642, 135, 975, 210, 431, 641, 908, 674, 235, 357, 642}, []int{135, 357, 975})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []int{12345, 24679, 13579, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []int{38, 678, 234, 901, 567, 444, 123, 444, 890}, []int{})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []int{38, 678, 233, 901, 567, 444, 123, 444, 890}, []int{})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []int{642, 135, 642, 430, 235, 456, 674, 235}, []int{135})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []int{15, 33, 120, 55, 77, 99, 101, 121, 151, 181, 181, 120, 101}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []int{555, 67890, 24680, 13579, 321, 86420, 97531, 84063, 15792}, []int{555, 13579, 97531})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []int{642, 455, 135, 975, 431, 674, 235, 456, 642, 975, 642, 642}, []int{135, 975, 975})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []int{546, 67890, 435, 24680, 13579, 86420, 97531, 15793, 84063, 15792, 67890, 24680, 24680}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []int{546, 67890, 235, 24680, 13579, 86420, 97531, 15793, 84063, 15792, 67890, 24680, 24680}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 333, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []int{34, 183, 55, 77, 182, 123456789, 99, 101, 121, 121, 151, 181, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []int{777, 642, 135, 641, 210, 431, 908, 235, 357}, []int{135, 357, 777})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []int{16, 17, 27, 38, 49, 61, 72, 83, 94, 16, 16}, []int{17})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []int{123, 234, 345, 457, 567, 678, 789, 890, 901, 102, 213, 666, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 777}, []int{111, 555, 777, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []int{1111, 210, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111, 9999, 1111}, []int{1111, 1111, 1111, 3333, 5555, 7777, 9999, 9999})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []int{642, 135, 642, 431, 674, 235, 123, 456, 674}, []int{135})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []int{431, 67890, 24680, 13579, 13579, 97531, 84063, 67891, 67890, 24680}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []int{642, 135, 975, 15793, 642, 643, 431, 674, 235, 456, 15793, 15793}, []int{135, 975, 15793, 15793, 15793})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []int{642, 135, 975, 642, 908, 674, 235, 357, 456, 49, 975, 431}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []int{12345, 34, 24681, 13579, 86420, 15792, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []int{431, 67890, 1011, 24680, 13579, 97531, 84063, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []int{12345, 67890, 24680, 13579, 86421, 455, 84063, 15792, 67890, 24680}, []int{13579})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []int{642, 101, 135, 24680, 975, 642, 674, 49, 456, 674, 455, 642}, []int{135, 975})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []int{12345, 24680, 13579, 86420, 5555, 84063, 15792, 12345}, []int{5555, 13579})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []int{84062, 12345, 67890, 435, 13579, 86420, 15792, 67890, 24680}, []int{13579})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []int{1111, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1010, 8888, 4444, 456, 2221}, []int{1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 183, 16, 27, 83}, []int{})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []int{1111, 3333, 4444, 555, 3013, 5555, 7777, 8888, 55, 77, 1010, 1111}, []int{55, 77, 555, 1111, 1111, 3333, 5555, 7777})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []int{1112, 2222, 3333, 4444, 5555, 6666, 8888, 9999, 1010}, []int{3333, 5555, 9999})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []int{34, 55, 77, 99, 101, 121, 151, 181, 33, 181, 55}, []int{33, 55, 55, 77, 99, 151})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []int{135, 181, 642, 431, 97531, 674, 235, 456, 642}, []int{135, 97531})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []int{12345, 67890, 435, 13580, 86420, 15792, 67890, 24680}, []int{})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []int{642, 135, 642, 642, 430, 235, 456, 674, 235}, []int{135})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []int{34, 183, 55, 77, 123456790, 99, 101, 121, 121, 151, 181, 33, 181, 33}, []int{33, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []int{642, 135, 975, 675, 642, 431, 674, 235, 974, 456, 674}, []int{135, 975})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []int{12345, 24680, 9079, 13579, 86420, 84063, 15792, 345}, []int{13579})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []int{12345, 24680, 13579, 86419, 974, 84063, 12345, 15792, 13579}, []int{13579, 13579})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []int{13578, 12345, 67890, 456, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []int{642, 135, 15792, 975, 642, 431, 97531, 674, 235, 456}, []int{135, 975, 97531})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []int{12345, 67890, 1110, 13579, 86420, 97531, 15793, 84063, 15792, 67890, 13579}, []int{13579, 13579, 15793, 97531})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []int{67890, 13580, 67889, 13579, 86420, 84063, 15791, 67890}, []int{13579, 15791})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []int{12345, 67890, 12, 987654321, 13579, 86420, 97531, 84063, 15792, 333, 67890, 86420}, []int{333, 13579, 97531})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456, 907, 235}, []int{135, 357, 777})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []int{642, 641, 443, 210, 455, 7057, 444, 430, 235, 641, 456, 431}, []int{})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []int{345, 678, 234, 901, 567, 123, 789, 457, 890, 674, 673, 674, 674}, []int{})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []int{642, 1357, 135, 975, 642, 431, 674, 6666, 456}, []int{135, 975, 1357})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []int{642, 135, 135791, 642, 431, 908, 975, 235, 357, 456, 975, 431, 908}, []int{135, 357, 975, 975, 135791})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []int{12345, 8888, 546, 13579, 97531, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []int{642, 135, 975, 642, 6, 673, 235, 183}, []int{135, 975})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []int{135, 975, 642, 431, 908, 674, 235, 357, 456, 908, 908}, []int{135, 357, 975})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []int{67890, 642, 975, 135, 975, 642, 674, 49, 456, 674, 642, 49}, []int{135, 975, 975})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []int{642, 135, 975, 675, 642, 431, 235, 974, 456, 674}, []int{135, 975})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []int{12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []int{12345, 67890, 1110, 13579, 86420, 97531, 15793, 67890, 84063, 15792, 67890, 13579}, []int{13579, 13579, 15793, 97531})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []int{642, 135, 134, 975, 642, 431, 235, 975, 456, 674, 235, 642}, []int{135, 975, 975})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []int{12345, 24680, 13579, 86419, 974, 84063, 12345, 24681, 151, 15792, 13579}, []int{151, 13579, 13579})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []int{12345, 24680, 13579, 908, 86419, 97531, 84062, 84063, 15792, 13579, 13579}, []int{13579, 13579, 13579, 97531})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []int{12345, 67890, 24680, 13579, 86422, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []int{642, 455, 135, 975, 642, 431, 674, 6666, 456, 431}, []int{135, 975})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []int{1111, 14, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1011}, []int{1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []int{34, 55, 77, 99, 101, 121, 151, 181, 1112, 33, 55, 151}, []int{33, 55, 55, 77, 99, 151, 151})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []int{777, 642, 135, 641, 210, 431, 908, 235, 357, 456, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []int{15, 3013, 55, 77, 974, 101, 121, 151, 181, 181, 181}, []int{15, 55, 77, 151})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []int{12345, 67890, 24680, 86421, 97531, 84063, 15792, 67890, 24680}, []int{97531})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []int{642, 455, 135, 975, 431, 673, 235, 456, 642, 975, 642, 642}, []int{135, 975, 975})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []int{555, 67890, 24680, 13579, 320, 86420, 7057, 84063, 15792}, []int{555, 13579})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []int{1111, 6666, 2222, 3333, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []int{642, 1357, 135, 975, 642, 431, 674, 6666, 235, 456, 642}, []int{135, 975, 1357})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []int{12345, 67890, 24680, 13579, 86420, 97531, 15792, 67890, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []int{975, 642, 431, 235, 3013, 642}, []int{975})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []int{975, 642, 431, 3013, 642}, []int{975})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []int{345, 678, 234, 456, 901, 567, 123, 789, 456, 431, 674, 4, 890, 123}, []int{})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []int{777, 642, 135, 641, 210, 908, 235, 357}, []int{135, 357, 777})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []int{777, 135, 641, 210, 431, 908, 674, 235, 357, 456, 908, 235}, []int{135, 357, 777})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 182, 181, 77}, []int{15, 33, 55, 77, 77, 99, 151})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []int{84062, 12345, 67890, 435, 86420, 84063, 15792, 67890, 24680, 435}, []int{})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []int{12345, 24679, 86419, 97531, 84063, 13579, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 999, 432, 321, 210, 111, 222, 333, 445, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []int{12345, 97531, 67890, 435, 24680, 13579, 999, 97531, 84063, 15792, 67890, 24680}, []int{999, 13579, 97531, 97531})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []int{13578, 12345, 12344, 67890, 435, 24680, 13579, 1001, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []int{642, 135, 135791, 642, 431, 908, 975, 235, 357, 456, 975, 431}, []int{135, 357, 975, 975, 135791})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []int{101, 135, 975, 642, 431, 908, 674, 235, 357, 456, 431}, []int{135, 357, 975})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []int{12345, 67890, 246802, 24680, 13579, 183, 84063, 15792, 67890}, []int{13579})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []int{642, 135, 15793, 642, 431, 674, 235, 456}, []int{135, 15793})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []int{67890, 24680, 13579, 86421, 97531, 84063, 15792, 67890, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456, 641, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []int{13578, 12345, 86420, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 789, 24680, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []int{1010, 135, 975, 431, 642, 431, 235, 974, 456, 1010}, []int{135, 975})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []int{777, 642, 135, 641, 210, 431, 908, 674, 235, 357, 456, 907, 235, 235}, []int{135, 357, 777})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []int{1111, 2221, 2222, 3333, 4444, 5555, 6666, 7777, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 151}, []int{15, 33, 55, 77, 99, 151, 151})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []int{642, 543, 135, 975, 642, 674, 49, 456, 674, 643, 456, 135}, []int{135, 135, 975})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []int{543, 13579, 24680, 86420, 97531, 84063, 15792, 13579}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []int{15, 6, 33, 55, 77, 99, 101, 121, 151, 181, 151}, []int{15, 33, 55, 77, 99, 151, 151})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []int{34, 20, 77, 99, 101, 121, 151, 181, 33, 181, 55}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []int{975, 1010, 135, 975, 431, 642, 431, 235, 974, 456, 974, 1010}, []int{135, 975, 975})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []int{123, 234, 345, 456, 567, 679, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 332, 333, 444, 555, 666, 777, 888, 1111, 2222, 3333, 4445, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 5035, 6046, 7057, 8068, 9079, 2222, 321}, []int{111, 333, 555, 777, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 181, 120}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []int{345, 678, 234, 901, 567, 123, 789, 456, 890, 890, 234, 678}, []int{})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []int{642, 975, 642, 674, 49, 456, 674, 49}, []int{975})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []int{777, 135, 641, 210, 431, 908, 674, 235, 13580, 456, 908, 235}, []int{135, 777})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []int{777, 642, 134, 641, 210, 431, 908, 235, 357}, []int{357, 777})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []int{120, 33, 55, 77, 99, 101, 121, 151, 54, 8888, 120, 55, 120, 120, 151}, []int{33, 55, 55, 77, 99, 151, 151})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []int{642, 455, 135, 975, 180, 642, 179, 6, 674, 235, 456}, []int{135, 179, 975})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []int{12345, 24680, 67890, 24680, 13579, 86421, 97531, 246813579, 15792, 67890, 12345, 246813579}, []int{13579, 97531})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []int{642, 135, 134, 975, 642, 642, 431, 975, 456, 674, 235, 642}, []int{135, 975, 975})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []int{431, 67890, 24680, 13579, 97531, 13579, 84063, 67890, 24680}, []int{13579, 13579, 97531})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []int{642, 135, 642, 7778, 975, 210, 431, 674, 235, 357, 209, 456, 642, 86420}, []int{135, 357, 975})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []int{1111, 2221, 2222, 10000, 4444, 5555, 6666, 5555, 7777, 1357, 2223, 1010, 1111}, []int{1111, 1111, 1357, 5555, 5555, 7777})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []int{38, 15, 678, 234, 8888, 901, 567, 86419, 444, 123, 456, 890}, []int{15})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []int{67890, 13580, 13579, 84063, 15791, 67890}, []int{13579, 15791})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []int{135, 975, 642, 431, 642, 908, 77, 674, 235, 357, 456, 642}, []int{77, 135, 357, 975})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []int{642, 455, 135, 975, 431, 674, 235, 642, 975, 641, 642}, []int{135, 975, 975})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []int{642, 135, 975, 642, 333, 210, 431, 908, 674, 235, 357, 456}, []int{135, 333, 357, 975})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []int{431, 67890, 24680, 13579, 97531, 1010, 84063, 67890, 24680, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []int{38, 182, 678, 234, 901, 567, 444, 123, 444, 890, 901}, []int{})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []int{642, 455, 135, 975, 431, 674, 235, 642, 976, 674, 642}, []int{135, 975})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []int{642, 543, 135, 975, 642, 674, 49, 456, 674, 643, 456, 135, 456}, []int{135, 135, 975})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []int{642, 543, 135, 975, 642, 674, 346, 456, 54, 642}, []int{135, 975})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []int{678, 234, 456, 901, 567, 123, 789, 456, 431, 674, 890, 890, 123}, []int{})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []int{1111, 2221, 2223, 10000, 8888, 4444, 5555, 6666, 7777, 1357, 9999, 2223, 1011, 4444}, []int{1111, 1357, 5555, 7777, 9999})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 183}, []int{})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []int{345, 678, 234, 456, 901, 2468, 567, 123, 789, 974, 456, 431, 674, 890, 890, 123}, []int{})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 222, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []int{642, 543, 135, 975, 642, 674, 49, 456, 674, 643, 456, 135, 974, 642}, []int{135, 135, 975})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []int{1111, 5554, 2222, 3333, 4444, 555, 7777, 8888, 9999, 55, 77, 1010, 1111}, []int{55, 77, 555, 1111, 1111, 3333, 7777, 9999})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []int{135, 975, 642, 431, 77, 674, 235, 357, 456, 457, 456, 357}, []int{77, 135, 357, 357, 975})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []int{345, 678, 234, 901, 901, 567, 123, 789, 456, 890, 674, 890, 123}, []int{})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []int{642, 1357, 135, 50, 975, 642, 431, 674, 6666, 235, 456, 431, 674}, []int{135, 975, 1357})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []int{777, 642, 135, 641, 210, 431, 908, 457, 235, 357, 456, 641}, []int{135, 357, 777})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []int{1111, 5554, 2222, 3333, 4444, 555, 7777, 8888, 9999, 55, 77, 1010, 1111, 3333}, []int{55, 77, 555, 1111, 1111, 3333, 3333, 7777, 9999})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []int{642, 1356, 135, 975, 642, 431, 674, 6666, 235, 456, 456}, []int{135, 975})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []int{135, 642, 431, 674, 235, 456}, []int{135})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []int{101, 135, 24680, 975, 987654321, 674, 49, 674, 455, 642}, []int{135, 975})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []int{1111, 2221, 2222, 10000, 102, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 1111, 5555, 7777, 9999})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []int{642, 975, 1010, 642, 431, 674, 235, 456, 674, 456, 674, 456, 1010}, []int{975})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []int{777, 642, 135, 641, 210, 908, 235, 357, 8888, 641, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []int{12345, 67890, 435, 24680, 84062, 13579, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []int{12345, 34, 24680, 13579, 86420, 84063, 15792, 12345, 12345}, []int{13579})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []int{12345, 24680, 13579, 86419, 973, 84063, 12345, 12345, 24681, 151, 15792, 13579}, []int{151, 973, 13579, 13579})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []int{2, 4, 6, 8, 10, 14, 18, 20, 14}, []int{})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []int{72, 121, 642, 674, 49, 457, 674, 49}, []int{})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []int{12345, 24680, 9079, 13579, 86420, 15792, 345}, []int{13579})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []int{2, 4, 987654321, 8, 10, 14, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []int{123456789, 34, 55, 77, 99, 101, 121, 121, 151, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []int{13578, 12345, 67890, 435, 24680, 13579, 1001, 97531, 84063, 15792, 67890, 86420}, []int{13579, 97531})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []int{67890, 100, 12, 443}, []int{})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []int{642, 2221, 135, 975, 642, 431, 235, 456, 642, 642}, []int{135, 975})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []int{1111, 2221, 2222, 10000, 4444, 5555, 6666, 5555, 7777, 1357, 2223, 1010, 1111, 10001, 2223}, []int{1111, 1111, 1357, 5555, 5555, 7777})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []int{123, 234, 345, 456, 567, 5554, 789, 890, 901, 436, 102, 213, 324, 435, 546, 657, 768, 879, 5555, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 5555, 7777, 9999})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 321}, []int{333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []int{123, 234, 345, 456, 6046, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 333, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []int{642, 135, 642, 431, 674, 320, 456, 674, 431}, []int{135})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []int{642, 135, 975, 8, 210, 431, 641, 908, 674, 235, 357, 456, 642}, []int{135, 357, 975})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []int{12345, 8888, 546, 15792}, []int{})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []int{33, 55, 77, 99, 1001, 121, 151, 7777, 55, 151}, []int{33, 55, 55, 77, 99, 151, 151, 7777})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []int{642, 135, 975, 974, 675, 642, 431, 235, 5555, 974, 456, 674}, []int{135, 975, 5555})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []int{12345, 24680, 13579, 86419, 84063, 24679, 86420, 15792}, []int{13579})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 8888, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4445, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 5035, 6046, 7057, 8068, 9079, 2222, 345}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []int{642, 86421, 135, 4445, 975, 642, 431, 674, 235, 456, 642, 135}, []int{135, 135, 975})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []int{84062, 12345, 67890, 435, 13579, 86420, 97531, 15791, 67890, 24680}, []int{13579, 15791, 97531})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []int{12345, 24680, 67890, 24680, 13579, 86421, 97531, 246813579, 235, 15792, 67890, 12345, 246813579}, []int{13579, 97531})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []int{777, 642, 135, 641, 879, 210, 908, 674, 235, 357, 456, 641}, []int{135, 357, 777})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []int{38, 2468, 678, 234, 8888, 901, 567, 86419, 444, 123, 456, 890, 901}, []int{})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []int{642, 135, 975, 642, 431, 674, 235, 357, 456, 431, 674}, []int{135, 357, 975})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []int{33, 55, 77, 99, 1001, 121, 151, 181, 55, 77, 1001}, []int{33, 55, 55, 77, 77, 99, 151})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []int{12345, 67890, 24680, 13579, 86420, 15793, 84063, 6666, 67890}, []int{13579, 15793})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []int{209, 6666, 2222, 3333, 6666, 7777, 8888, 9999, 2223, 1010, 1111}, []int{1111, 3333, 7777, 9999})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []int{12345, 24680, 13579, 86420, 97531, 84063, 84063, 15793, 12345}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []int{431, 67890, 24680, 13579, 97531, 1010, 84063, 67890, 24680, 97531, 13579}, []int{13579, 13579, 97531, 97531})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []int{642, 135, 642, 431, 674, 235}, []int{135})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []int{1111, 2222, 3333, 7778, 4444, 5555, 6666, 7777, 8888, 9998, 9999, 2223, 1010, 1111}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []int{642, 135, 975, 1010, 431, 674, 235, 456}, []int{135, 975})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []int{12345, 24680, 67890, 24680, 13579, 86421, 246813579, 246813579, 15792, 67890, 12345, 246813579}, []int{13579})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []int{546, 67890, 435, 24680, 6666, 86420, 97531, 84063, 15792, 67890, 24680, 24680}, []int{97531})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []int{975, 431, 3013, 642}, []int{975})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []int{642, 1357, 135, 975, 431, 674, 6666, 235, 456, 642}, []int{135, 975, 1357})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []int{642, 135, 975, 642, 431, 674, 235, 888, 674, 235}, []int{135, 975})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []int{642, 455, 135, 975, 180, 642, 99, 179, 6, 674, 235, 456}, []int{99, 135, 179, 975})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []int{1111, 2221, 3332, 2222, 10000, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2223, 1010, 1111, 10000}, []int{1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []int{135, 975, 642, 431, 235, 974, 456, 674}, []int{135, 975})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []int{642, 455, 135, 975, 642, 431, 674, 6666, 456, 120, 431}, []int{135, 975})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []int{33, 234, 77, 99, 101, 121, 151, 181, 181, 101}, []int{33, 77, 99, 151})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []int{642, 135, 975, 642, 431, 674, 135, 235, 888, 430, 674}, []int{135, 135, 975})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []int{642, 641, 210, 7057, 444, 430, 235, 641, 457, 431}, []int{})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []int{642, 135, 975, 675, 642, 431, 674, 235, 974, 456, 675}, []int{135, 975})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []int{135, 975, 642, 431, 674, 235, 456, 674, 456, 456}, []int{135, 975})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []int{12345, 34, 24680, 86420, 97531, 84063, 15792, 12345}, []int{97531})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []int{642, 1001, 135, 641, 210, 431, 908, 674, 235, 357, 456, 908}, []int{135, 357})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []int{33, 234, 77, 99, 101, 121, 151, 181, 181, 101, 151}, []int{33, 77, 99, 151, 151})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []int{12345, 83, 246802, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4443, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 777, 324, 2012}, []int{111, 555, 777, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []int{445, 181, 642, 431, 97531, 674, 234, 642}, []int{97531})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []int{77, 455, 135, 975, 642, 431, 674, 235, 456, 642}, []int{77, 135, 975})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []int{1111, 2221, 2222, 3333, 4444, 5555, 6666, 7777, 9999, 2223, 1010, 1111, 7777}, []int{1111, 1111, 3333, 5555, 7777, 7777, 9999})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []int{1111, 324, 2222, 3333, 908, 4444, 5555, 6666, 7777, 8888, 9999, 1010}, []int{1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []int{975, 642, 432, 674, 235, 456, 674, 642}, []int{975})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []int{642, 135, 135791, 642, 431, 908, 975, 235, 357, 456, 975, 431, 975}, []int{135, 357, 975, 975, 975, 135791})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []int{12345, 34, 24680, 13579, 86420, 97531, 84063}, []int{13579, 97531})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []int{67890, 642, 135, 975, 642, 674, 49, 456, 674, 642, 674}, []int{135, 975})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []int{34, 55, 77, 99, 101, 121, 151, 181, 2012, 33, 55, 151}, []int{33, 55, 55, 77, 99, 151, 151})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []int{15, 33, 99, 101, 121, 181, 181}, []int{15, 33, 99})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []int{38, 2468, 678, 234, 8888, 901, 567, 86419, 444, 123, 456, 97531, 901, 234}, []int{97531})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []int{67890, 24680, 13580, 86421, 97531, 84063, 15792, 67890, 67890}, []int{97531})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []int{2, 4, 987654321, 8, 10, 14, 16, 18, 20, 16}, []int{})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []int{642, 135, 975, 642, 333, 674, 235, 887, 674}, []int{135, 333, 975})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []int{678, 12345, 67890, 12, 13579, 86420, 97532, 84063, 15792, 333, 67890, 86420}, []int{333, 13579})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []int{678, 345, 678, 234, 456, 901, 2468, 567, 123, 789, 974, 456, 431, 674, 890, 890, 123}, []int{})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []int{101, 135, 431, 975, 642, 431, 908, 674, 235, 357, 456, 431}, []int{135, 357, 975})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []int{12345, 24680, 9079, 86420, 84063, 24679, 15792, 345}, []int{})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []int{7058, 975, 67890, 24680, 13579, 320, 86420, 7057, 84063, 15792}, []int{975, 13579})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 777, 768, 546}, []int{111, 555, 777, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []int{34, 55, 77, 123456790, 99, 101, 121, 1357, 151, 181, 33, 181, 33}, []int{33, 33, 55, 77, 99, 151, 1357})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []int{12345, 24680, 86420, 97531, 5555, 84063, 15792, 97531, 15792}, []int{5555, 97531, 97531})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []int{642, 135, 134, 975, 642, 431, 235, 975, 456, 674, 235, 642, 456}, []int{135, 975, 975})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []int{12345, 24679, 86419, 97531, 5554, 84063, 15792, 13579, 50, 97531}, []int{13579, 97531, 97531})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []int{642, 135, 642, 642, 430, 235, 456, 674, 235, 235}, []int{135})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []int{1111, 2222, 3333, 7778, 4444, 5555, 7777, 8888, 9999, 2223, 1010, 1112}, []int{1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []int{642, 135, 975, 642, 431, 908, 674, 909, 235, 357, 456, 431}, []int{135, 357, 975})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []int{1111, 2221, 12, 2222, 10000, 4444, 5555, 6666, 5555, 7777, 1357, 10000, 2223, 1010, 1111}, []int{1111, 1111, 1357, 5555, 5555, 7777})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []int{642, 1357, 135, 975, 431, 674, 6666, 675, 235, 456, 642}, []int{135, 975, 1357})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []int{1112, 13578, 12345, 12344, 67890, 435, 24680, 13579, 1001, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []int{67890, 24680, 67890, 13579, 86420, 84063, 15791, 67890, 24680}, []int{13579, 15791})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []int{777, 642, 135, 641, 908, 235, 357, 456}, []int{135, 357, 777})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []int{642, 135, 975, 8, 210, 430, 641, 908, 674, 235, 357, 456, 642, 674}, []int{135, 357, 975})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []int{12345, 24680, 13579, 86420, 674, 97531, 5555, 84063, 15792, 97531}, []int{5555, 13579, 97531, 97531})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []int{135, 642, 431, 674, 320, 456, 674, 431}, []int{135})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []int{123, 234, 345, 456, 567, 5554, 789, 890, 901, 436, 102, 213, 324, 435, 546, 657, 768, 879, 5555, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 333, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 8889, 7057, 8068, 9079}, []int{111, 333, 333, 555, 777, 999, 1111, 3333, 5555, 5555, 7777, 9999})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []int{12345, 67890, 24679, 13579, 86420, 97531, 15793, 84063, 6666, 67890}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []int{642, 135, 975, 675, 642, 431, 235, 974, 456, 674, 456}, []int{135, 975})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []int{777, 642, 135, 640, 210, 431, 908, 235, 357, 456, 455}, []int{135, 357, 777})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []int{12345, 24680, 13579, 86420, 97531, 5555, 15, 84063}, []int{15, 5555, 13579, 97531})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []int{13578, 12345, 67890, 456, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []int{975, 642, 431, 235, 674, 642}, []int{975})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []int{13578, 12345, 86420, 67890, 435, 24680, 13579, 86421, 97531, 84063, 15792, 15792, 789, 24680, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []int{777, 642, 135, 49, 879, 210, 908, 674, 235, 357, 456, 641}, []int{135, 357, 777})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []int{34, 183, 55, 77, 123456789, 99, 101, 121, 121, 151, 181, 181, 33, 181}, []int{33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []int{12345, 67890, 24680, 13578, 86421, 97531, 15792, 67890, 12345}, []int{97531})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []int{15, 33, 213, 55, 77, 121, 99, 101, 121, 151, 181, 181, 120}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []int{12345, 67890, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680, 67890, 86420}, []int{13579, 97531})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []int{642, 135, 975, 642, 431, 674, 235, 456, 674, 235}, []int{135, 975})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []int{123, 234, 345, 457, 567, 678, 789, 890, 901, 102, 213, 666, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6045, 7057, 8068, 9079, 777}, []int{111, 555, 777, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []int{345, 346, 678, 234, 657, 567, 123, 789, 456, 890, 890, 234}, []int{})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []int{67890, 9999, 67890, 13579, 86420, 84063, 15791, 67890}, []int{9999, 13579, 15791})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []int{345, 974, 12345, 24680, 13579, 12345, 86420, 5555, 84063, 15792, 345, 15792}, []int{5555, 13579})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []int{12345, 24680, 13579, 86420, 97531, 5555, 15, 879}, []int{15, 5555, 13579, 97531})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []int{642, 135, 431, 642, 7778, 975, 210, 431, 674, 357, 209, 456, 642, 210}, []int{135, 357, 975})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []int{642, 135, 975, 642, 908, 987654321, 674, 235, 357, 456, 49, 975, 431}, []int{135, 357, 975, 975})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []int{12345, 67890, 246802, 24680, 13579, 183, 84063, 443, 15792, 67890}, []int{13579})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []int{642, 431, 235, 3013, 641, 642}, []int{})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []int{67890, 435, 86420, 15792, 67890, 24680, 86420}, []int{})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []int{12345, 67890, 13579, 86420, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []int{642, 3332, 975, 641, 431, 674, 235, 456}, []int{975})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []int{642, 135, 642, 431, 235, 456, 674, 235, 642}, []int{135})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []int{642, 135, 2012, 642, 431, 674, 235}, []int{135})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []int{12345, 24679, 86419, 97531, 84063, 15792, 13579, 97531, 97531}, []int{13579, 97531, 97531, 97531})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 333, 876, 765, 654, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 210}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []int{777, 642, 135, 641, 210, 908, 4024, 456}, []int{135, 777})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []int{209, 12345, 67890, 435, 13579, 86420, 15792, 67890, 24680}, []int{13579})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []int{67890, 642, 135, 3332, 642, 674, 49, 456, 674, 642, 674}, []int{135})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []int{13578, 12345, 67889, 435, 24680, 13579, 86420, 97531, 84063, 15792, 67890, 24680}, []int{13579, 97531})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []int{16, 27, 38, 987654321, 49, 50, 61, 72, 83, 94, 183, 16, 27, 83}, []int{})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []int{24680, 12345, 67890, 1110, 13579, 86420, 97531, 15793, 84063, 15792, 67890}, []int{13579, 15793, 97531})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []int{777, 642, 135, 641, 210, 908, 235, 357, 8888, 641, 456, 135}, []int{135, 135, 357, 777})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []int{642, 135, 975, 642, 432, 431, 97531, 83, 235, 456, 642}, []int{135, 975, 97531})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []int{12345, 34, 24680, 13579, 77, 86420, 97531, 84063, 15792, 12345}, []int{77, 13579, 97531})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []int{38, 15, 678, 84063, 234, 901, 567, 444, 123, 456, 890}, []int{15})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []int{33, 55, 99, 101, 121, 151, 181, 55, 181, 55}, []int{33, 55, 55, 55, 99, 151})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []int{1111, 2221, 2222, 10000, 2223, 4444, 5555, 6666, 5555, 7777, 1357, 2223, 1010, 1111}, []int{1111, 1111, 1357, 5555, 5555, 7777})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []int{642, 1001, 135, 641, 210, 431, 908, 674, 235, 357, 456, 908, 357}, []int{135, 357, 357})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []int{}, []int{})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []int{10}, []int{})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []int{10, 20, 200}, []int{})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []int{11111, 33333, 55555}, []int{11111, 33333, 55555})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []int{24680, 13579, 86420}, []int{13579})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []int{13576, 86431, 24680}, []int{})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 15792, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 105, 27}, []int{})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []int{345, 678, 234, 901, 123, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []int{345, 678, 234, 901, 181, 123, 456, 890, 345}, []int{})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []int{345, 678, 234, 5035, 901, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []int{2, 4, 6, 8, 10, 14, 18, 20}, []int{})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []int{246, 768, 1357, 2467, 2468, 13579, 24680, 135791, 246802, 246}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []int{16, 27, 38, 49, 50, 61, 72, 83, 72, 105, 27}, []int{})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []int{345, 678, 233, 5035, 901, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []int{2, 789, 678, 233, 5035, 901, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []int{246, 468, 1357, 2467, 2468, 13579, 24680, 2222, 246802}, []int{1357, 13579})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []int{345, 678, 234, 901, 181, 123, 345, 123}, []int{})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 222, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 674, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2012}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 20}, []int{})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []int{345, 678, 234, 901, 181, 123, 455, 10, 345}, []int{})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 20, 20, 4}, []int{})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []int{15, 33, 55, 77, 101, 2, 121, 151, 181}, []int{15, 33, 55, 77, 151})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []int{2, 6046, 4, 8, 10, 14, 16, 61}, []int{})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []int{345, 678, 234, 181, 123, 456, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 6}, []int{})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []int{16, 27, 38, 49, 50, 61, 72, 83, 105}, []int{})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []int{2, 4, 6, 8, 10, 14, 18, 20, 20, 20, 4}, []int{})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []int{16, 27, 38, 16, 49, 50, 61, 8068, 72, 83, 105}, []int{})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []int{246, 768, 1357, 2467, 2468, 13579, 24680, 135791, 246802, 246, 24680}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []int{345, 678, 233, 5035, 901, 789, 456, 890, 901}, []int{})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []int{2, 4, 6, 10, 14, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []int{345, 678, 234, 901, 181, 123, 890, 345}, []int{})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []int{16, 28, 38, 49, 50, 61, 72, 83, 72, 105, 27}, []int{})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []int{345, 678, 777, 233, 5035, 901, 789, 456, 890, 901}, []int{777})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 542, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []int{345, 234, 181, 123, 456, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []int{4, 6, 10, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []int{246, 468, 1357, 2467, 2468, 13579, 24680, 2222, 246802, 2467}, []int{1357, 13579})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []int{2, 4, 6, 10, 14, 16, 20}, []int{})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []int{246, 1357, 2468, 13579, 24680, 135791, 246802}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []int{345, 678, 234, 901, 6666, 567, 123, 999, 456, 890}, []int{999})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []int{234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 325, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []int{16, 27, 38, 49, 50, 61, 72, 71, 83, 105}, []int{71})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []int{345, 678, 234, 901, 181, 123, 455, 10, 345, 123}, []int{})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []int{123456789, 111111112, 246813579, 111111111, 987654321}, []int{111111111})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []int{2, 4, 6, 10, 14, 24681, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []int{345, 678, 234, 181, 123, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []int{246, 469, 2468, 13579, 24680, 135791, 246802}, []int{13579, 135791})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []int{678, 234, 901, 181, 123, 456, 345}, []int{})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []int{135, 975, 975, 642, 431, 908, 674, 235, 357, 456, 975}, []int{135, 357, 975, 975, 975})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []int{135, 975, 975, 642, 430, 908, 674, 235, 357, 456, 975}, []int{135, 357, 975, 975, 975})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []int{16, 27, 38, 49, 50, 61, 72, 83, 94, 105, 72}, []int{})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []int{345, 678, 233, 5035, 789, 456, 890, 901}, []int{})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []int{4, 10, 6, 10, 18, 20, 10}, []int{})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 84063, 15792, 67890}, []int{13579, 97531})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []int{345, 678, 234, 181, 123, 456, 233, 890, 345, 678, 181, 345}, []int{})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []int{345, 678, 777, 233, 5035, 901, 789, 456, 890, 901, 901}, []int{777})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []int{2, 4, 6, 8, 10, 14, 765, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 123}, []int{111, 333, 555, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 84063, 15792, 12345, 67890, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []int{234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 325, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456, 210}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []int{345, 234, 181, 123, 8888, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []int{12345, 67890, 105, 2222, 13579, 86420, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []int{345, 678, 234, 5035, 901, 789, 456, 890, 456}, []int{})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []int{16, 27, 38, 49, 50, 61, 72, 83, 72, 105, 27, 27}, []int{})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []int{12345, 67890, 105, 2222, 13579, 86420, 567, 84063, 15792, 12345}, []int{13579})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 18, 2}, []int{})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []int{246, 469, 2468, 13579, 24680, 246802}, []int{13579})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []int{2, 789, 678, 233, 5035, 901, 789, 890, 5035}, []int{})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []int{678, 901, 344, 181, 123, 456, 9999, 345}, []int{9999})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []int{345, 234, 181, 123, 456, 890, 345, 456, 181}, []int{})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 542, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222, 9999}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999, 9999})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []int{2, 6046, 4, 8, 10, 13, 16, 3, 61}, []int{3, 13})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []int{67890, 24680, 13579, 18, 86420, 97531, 84063, 15792, 84063, 15792, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []int{2, 4, 6, 8, 10, 14, 765, 16, 18, 20, 14}, []int{})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []int{2, 6046, 4, 1357, 10, 14, 16, 61}, []int{1357})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2223}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []int{16, 99, 27, 104, 38, 49, 50, 61, 72, 83, 72, 105, 27, 27}, []int{99})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []int{2, 4, 14, 6, 8, 14, 16, 18, 5, 20, 10, 2}, []int{5})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []int{246, 468, 1357, 2467, 2468, 13579, 24680, 246, 2222, 246802}, []int{1357, 13579})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []int{16, 27, 38, 38, 16, 49, 50, 61, 8068, 72, 83, 105}, []int{})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []int{2, 6046, 4, 8, 10, 14, 16, 10, 61}, []int{})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []int{12345, 67890, 105, 2222, 13579, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 123}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []int{2, 4, 6, 10, 18, 20}, []int{})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []int{135, 975, 975, 642, 431, 908, 674, 235, 357, 456, 975, 135}, []int{135, 135, 357, 975, 975, 975})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []int{246, 468, 1357, 2468, 13579, 135791, 246802}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 121}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []int{135, 975, 642, 431, 908, 674, 235, 357, 456, 975, 135}, []int{135, 135, 357, 975, 975})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []int{345, 678, 234, 567, 181, 123, 345, 123}, []int{})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []int{123, 233, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 656, 8068, 9079, 1001}, []int{111, 333, 555, 999, 1111, 3333, 5555, 9999})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []int{246, 768, 1357, 2467, 2468, 13579, 24680, 135791, 246802, 246, 2467}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []int{123, 320, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 321, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 431, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []int{345, 678, 234, 901, 181, 123, 455, 10, 123, 123}, []int{})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []int{16, 27, 38, 49, 61, 72, 83, 94, 105}, []int{})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []int{10, 2, 6046, 4, 8, 10, 13, 16, 5, 3, 61}, []int{3, 5, 13})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []int{4, 10, 6, 10, 18, 10}, []int{})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []int{2, 4, 6, 10, 768, 20}, []int{})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []int{345, 678, 5035, 901, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 5, 20}, []int{5})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []int{2, 4, 6, 8, 7777, 14, 16, 20, 5, 20}, []int{5, 7777})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 101, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 6046}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []int{123, 320, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 434, 546, 657, 768, 879, 321, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 431, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []int{345, 678, 777, 233, 5035, 901, 789, 456, 890, 111111112, 901}, []int{777})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []int{16, 27, 16, 38, 49, 51, 61, 72, 71, 83, 642}, []int{51, 71})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []int{344, 234, 181, 123, 8888, 890, 345, 890, 8888}, []int{})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []int{16, 27, 37, 38, 49, 50, 61, 72, 83, 94, 105, 72}, []int{37})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []int{345, 677, 234, 901, 181, 123, 890, 345}, []int{})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []int{246, 55, 1357, 2468, 13579, 24680, 135791, 246802}, []int{55, 1357, 13579, 135791})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []int{345, 677, 234, 901, 181, 123, 890, 345, 677, 181}, []int{})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []int{16, 27, 50, 5, 49, 72, 50, 61, 72, 83, 94, 105, 27}, []int{5})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []int{345, 678, 5035, 901, 789, 456}, []int{})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []int{246, 469, 2468, 13579, 24680, 135791, 246802, 469}, []int{13579, 135791})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []int{345, 678, 181, 123, 456, 233, 890, 345, 678, 181, 345, 181}, []int{})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []int{123, 320, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 434, 546, 657, 768, 879, 321, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 431, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []int{135, 345, 678, 233, 5035, 901, 789, 456, 890, 901}, []int{135})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []int{16, 27, 246813579, 38, 49, 50, 61, 72, 83, 94, 105, 72}, []int{})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []int{2, 4, 14, 6, 8, 14, 16, 18, 5, 20, 10, 2, 2}, []int{5})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []int{12345, 67890, 24680, 13579, 24681, 86419, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 18, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []int{246, 469, 2468, 13579, 24680, 246802, 469, 13579}, []int{13579, 13579})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []int{246, 468, 1357, 2467, 2468, 13579, 24680, 246, 246802}, []int{1357, 13579})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 876, 901}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []int{123, 320, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 434, 546, 657, 768, 879, 321, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 455, 37, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 431, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{37, 111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []int{678, 901, 344, 181, 123, 456, 9999, 182, 345}, []int{9999})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []int{2468, 468, 1357, 2468, 13579, 135791, 246802}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []int{16, 27, 38, 49, 50, 72, 83, 105}, []int{})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []int{246, 468, 1357, 2468, 13579, 24680, 246802, 246802}, []int{1357, 13579})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []int{16, 33, 55, 77, 101, 2, 121, 151, 181}, []int{33, 55, 77, 151})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []int{345, 234, 181, 123, 456, 890, 345, 456, 181, 345}, []int{})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []int{67890, 24680, 13579, 18, 86420, 97531, 84063, 15792, 84063, 1001, 15792, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []int{678, 234, 901, 181, 123, 13579, 456, 345, 13579}, []int{13579, 13579})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []int{2, 4, 6, 8, 7777, 14, 16, 5, 20}, []int{5, 7777})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 121, 101}, []int{15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []int{2, 4, 10, 6, 8, 7777, 14, 16, 20, 5, 20}, []int{5, 7777})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 1001, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []int{345, 900, 678, 777, 233, 5035, 901, 789, 456, 890, 901}, []int{777})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []int{16, 27, 38, 49, 61, 72, 71, 83, 105}, []int{71})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 18, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 789, 6046, 7057, 455, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []int{345, 677, 234, 901, 181, 890, 346, 677, 181}, []int{})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []int{16, 27, 37, 38, 49, 50, 61, 72, 83, 94, 105, 73}, []int{37, 73})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 975, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 777, 975, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []int{2, 4, 6, 10, 768}, []int{})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432, 901}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []int{16, 27, 38, 49, 50, 72, 37, 83, 105}, []int{37})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []int{2, 4, 6, 8, 10, 14, 16, 18, 20, 2}, []int{})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []int{345, 234, 181, 123, 456, 890, 344, 345, 456, 181, 345}, []int{})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []int{246, 468, 1357, 2467, 2468, 13579, 24680, 83, 246, 2222, 246802, 13579}, []int{1357, 13579, 13579})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []int{4, 6, 14, 24681, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []int{15, 33, 55, 77, 99, 101, 121, 151, 181, 121, 101, 15}, []int{15, 15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []int{345, 677, 777, 233, 5035, 901, 789, 456, 890, 901}, []int{777})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []int{345, 234, 123, 84063, 456, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 1001, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 555, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 3332, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 246802, 8068, 9079, 324}, []int{111, 333, 555, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2223, 7777}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 7777, 9999})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []int{345, 234, 181, 123, 456, 890, 345, 94, 456, 181, 345}, []int{})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 8888, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []int{4, 6, 10, 17, 18, 20}, []int{17})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []int{10, 6, 6, 10, 18, 10}, []int{})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []int{4, 6, 654, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []int{2, 4, 14, 17, 6, 8, 14, 16, 18, 5, 20, 10, 2, 2}, []int{5, 17})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []int{2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 6}, []int{})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []int{135, 975, 975, 642, 430, 908, 235, 357, 456, 3, 975}, []int{3, 135, 357, 975, 975, 975})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []int{345, 233, 5035, 901, 789, 456, 890, 901}, []int{})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []int{345, 678, 234, 901, 6666, 567, 123, 999, 568, 456, 890}, []int{999})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []int{2, 4, 6, 8, 10, 14, 18, 20, 5, 20}, []int{5})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []int{2, 4, 666, 8, 10, 14, 2467, 16, 18, 20, 14, 2, 2}, []int{})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []int{16, 28, 38, 49, 50, 434, 61, 72, 71, 83, 72, 105, 27}, []int{71})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 876}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []int{135, 975, 975, 642, 430, 908, 642, 674, 235, 357, 456, 642, 975, 135}, []int{135, 135, 357, 975, 975, 975})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []int{2, 8888, 6046, 4, 1357, 10, 14, 16, 61}, []int{1357})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []int{2, 6, 8, 10, 14, 18, 20}, []int{})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []int{2, 4, 8, 10, 14, 16, 18, 20, 5, 20}, []int{5})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []int{12345, 67890, 105, 2222, 13579, 86420, 567, 84063, 12345}, []int{13579})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []int{16, 27, 38, 16, 49, 50, 61, 987654321, 72, 83, 105}, []int{})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []int{2, 4, 14, 1111, 8, 14, 16, 18, 5, 20, 10, 2, 2}, []int{5, 1111})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []int{2, 8888, 6046, 4, 1357, 10, 14, 16, 61, 6046}, []int{1357})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []int{2, 4, 6, 8888, 8, 10, 14, 16, 18, 20, 5, 20}, []int{5})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []int{2, 6046, 5, 8, 10, 13, 16, 3, 62, 16, 62}, []int{3, 5, 13})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []int{345, 678, 234, 901, 181, 123, 455, 11, 122, 345}, []int{11})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []int{12345, 2222, 105, 2222, 13579, 97531, 84063, 15792, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []int{15, 33, 55, 77, 51, 99, 101, 121, 151, 181, 121, 101, 15}, []int{15, 15, 33, 51, 55, 77, 99, 151})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []int{2, 4, 6, 677, 10, 14, 16, 18, 20, 20}, []int{})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []int{12345, 67890, 24680, 13579, 86420, 97531, 84063, 6}, []int{13579, 97531})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []int{345, 678, 234, 901, 181, 345, 123}, []int{})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []int{123, 234, 346, 456, 567, 678, 789, 890, 8887, 901, 102, 213, 324, 435, 546, 657, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 545, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []int{345, 234, 321, 181, 123, 456, 890, 345, 456, 181, 345, 181}, []int{})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []int{345, 678, 5035, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []int{15, 33, 55, 101, 180, 2, 121, 151, 181}, []int{15, 33, 55, 151})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []int{123, 234, 345, 456, 567, 678, 789, 357, 901, 1001, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456, 987}, []int{111, 333, 357, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 890, 6666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []int{2, 6047, 4, 7, 8, 10, 13, 16, 3, 61}, []int{3, 7, 13})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []int{6046, 4, 1357, 10, 14, 61}, []int{1357})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []int{975, 975, 642, 431, 908, 674, 235, 357, 8889, 456, 975}, []int{357, 975, 975, 975})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []int{678, 181, 123, 456, 233, 890, 345, 678, 181, 345, 181}, []int{})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []int{4, 10, 6, 10, 555, 18, 10}, []int{555})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []int{345, 234, 181, 123, 456, 890, 345, 456, 181, 345, 456}, []int{})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []int{2, 4, 6, 8, 10, 12, 7, 14, 16, 18, 20}, []int{7})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []int{2, 789, 678, 233, 5035, 901, 788, 456, 890, 901}, []int{})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []int{2, 4, 6, 8, 7777, 4, 14, 16, 5, 20}, []int{5, 7777})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []int{27, 38, 49, 61, 71, 71, 83, 122}, []int{71, 71})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []int{234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 325, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456}, []int{111, 333, 555, 777, 999, 1111, 5555, 7777, 9999})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 6045, 321, 210, 111, 222, 333, 444, 555, 666, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []int{234, 345, 456, 567, 677, 789, 890, 901, 102, 213, 325, 436, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 5556, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456}, []int{111, 333, 555, 777, 999, 1111, 5555, 7777, 9999})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []int{246, 468, 1357, 2468, 13579, 468, 135791, 246802}, []int{1357, 13579, 135791})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 555, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 84063, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 246802, 8068, 9079, 324}, []int{111, 333, 555, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 210, 111, 246813579, 333, 444, 1001, 555, 666, 776, 888, 999, 431, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []int{123, 234, 456, 567, 678, 789, 2, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 4444, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 8888, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []int{16, 27, 38, 16, 49, 50, 61, 8068, 83, 105}, []int{})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []int{246, 468, 1357, 2467, 2468, 24680, 83, 246, 2222, 246802, 13579}, []int{1357, 13579})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []int{67890, 13579, 18, 86420, 97531, 84063, 15792, 84063, 15792, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []int{123, 234, 456, 567, 678, 789, 2, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 4444, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 8888, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 654}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 8888}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []int{10, 2, 6046, 4, 8, 10, 13, 16, 5, 3, 324, 10}, []int{3, 5, 13})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []int{2, 4, 6, 6, 8, 7777, 14, 16, 5, 20}, []int{5, 7777})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []int{4, 6, 24681, 18, 20}, []int{})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []int{345, 444, 678, 234, 901, 181, 123, 455, 10, 345, 123}, []int{})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []int{2, 4, 8, 10, 12, 14, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []int{345, 678, 234, 567, 181, 123, 345, 123, 345}, []int{})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []int{4, 6, 8, 10, 14, 16, 18, 20, 6}, []int{})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []int{15, 33, 55, 101, 180, 2, 55, 121, 151, 181}, []int{15, 33, 55, 55, 151})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 8888, 6666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []int{4, 10, 6, 555, 18, 10}, []int{555})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []int{345, 678, 234, 181, 768, 123, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []int{246, 768, 1357, 2467, 2468, 24680, 7057, 246802, 246}, []int{1357})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []int{16, 55, 77, 101, 2, 151, 181}, []int{55, 77, 151})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []int{345, 234, 181, 123, 456, 890, 345, 456, 345}, []int{})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 431, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []int{123, 233, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 8888, 9999, 1001, 2011, 3013, 4024, 5035, 6046, 7057, 656, 8068, 9079, 1001}, []int{111, 333, 555, 999, 1111, 3333, 5555, 9999})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 103, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 7777, 9999})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 101, 213, 324, 435, 546, 657, 768, 3332, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []int{1111, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1010}, []int{1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 555, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 84063, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 987654321, 1001, 2012, 3013, 4024, 6046, 246802, 8068, 9079, 324, 6046}, []int{111, 333, 555, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []int{12345, 67890, 13579, 24681, 86419, 97531, 84063, 15792}, []int{13579, 97531})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []int{16, 27, 455, 38, 49, 50, 61, 72, 83, 94, 105}, []int{})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222, 987, 890}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []int{15, 33, 55, 77, 99, 101, 121, 181, 151, 181, 15}, []int{15, 15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []int{246, 468, 1358, 13579, 24680, 135791, 246802}, []int{13579, 135791})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []int{16, 27, 38, 49, 61, 83, 105}, []int{})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []int{2, 6046, 4, 8, 10, 14, 16, 10, 61, 8}, []int{})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 325, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2012, 3013, 4024, 3013, 6046, 7057, 8068, 9079, 666, 8888, 6666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []int{345, 234, 181, 456, 890, 345, 456, 455, 456}, []int{})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []int{345, 678, 234, 901, 567, 123, 789, 545, 456, 890}, []int{})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 7777}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 7777, 9999})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 15792, 12345, 67890, 12345}, []int{13579, 97531})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []int{123, 234, 456, 567, 678, 789, 2, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 4444, 333, 444, 666, 777, 888, 998, 999, 1111, 2222, 3333, 4444, 5555, 6666, 8888, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 777, 999, 1111, 3333, 5555})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []int{135, 345, 678, 233, 5034, 901, 789, 456, 890, 901}, []int{135})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 344, 777, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 8888}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []int{99, 2, 4, 6, 8, 10, 14, 16, 18, 20, 18, 2}, []int{99})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []int{246, 468, 1357, 2467, 2468, 13579, 24680, 246, 2222, 246802, 24680}, []int{1357, 13579})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []int{123456789, 111111112, 246813579, 111111112, 987654321}, []int{})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []int{345, 678, 777, 233, 5035, 901, 789, 456, 890, 5034, 111111112, 901}, []int{777})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []int{345, 678, 234, 123, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []int{123, 234, 677, 456, 567, 678, 789, 890, 901, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 18, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 765}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []int{4, 10, 6, 10, 18, 20}, []int{})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 1111, 2222, 790, 3333, 4444, 5555, 6666, 7777, 8888, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 987, 4444}, []int{111, 333, 555, 777, 1111, 3333, 5555, 7777})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []int{16, 27, 38, 49, 50, 37, 83, 104, 105, 105}, []int{37})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 18, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 789, 6046, 7057, 455, 9079, 666, 3013}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []int{135, 345, 678, 17, 5035, 901, 789, 456, 890, 901, 789}, []int{17, 135})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []int{12345, 2222, 105, 2222, 97531, 84063, 15792, 12345, 12345}, []int{97531})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 1001, 657, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 111111112, 8068, 9079}, []int{111, 333, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []int{345, 678, 181, 123, 456, 233, 890, 345, 678, 181, 345, 181, 345, 345}, []int{})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 765, 876, 765, 654, 543, 432, 321, 210, 111, 333, 444, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222, 987, 890, 9999}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999, 9999})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []int{2, 4, 6, 8888, 8, 10, 14, 16, 18, 20, 5, 20, 14}, []int{5})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []int{15, 33, 55, 77, 99, 101, 121, 86419, 181, 151, 181, 15}, []int{15, 15, 33, 55, 77, 99, 151})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []int{234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 325, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456, 999}, []int{111, 333, 555, 777, 999, 999, 1111, 5555, 7777, 9999})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []int{123, 234, 677, 456, 567, 678, 789, 890, 900, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 879}, []int{111, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []int{2, 4, 6, 8, 10, 14, 765, 16, 18, 20, 16}, []int{})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []int{135, 654, 678, 233, 5034, 901, 2, 456, 890, 901}, []int{135})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []int{2, 6, 10, 14, 24681, 16, 18, 20}, []int{})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []int{135, 975, 975, 642, 431, 908, 674, 235, 357, 975}, []int{135, 357, 975, 975, 975})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []int{135, 642, 431, 908, 674, 235, 456, 975, 135}, []int{135, 135, 975})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []int{345, 321, 84063, 456, 890, 345, 456}, []int{})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []int{86420, 2, 789, 678, 234, 5035, 901, 789, 890, 5035}, []int{})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []int{2, 6047, 5, 4, 7, 8, 10, 13, 16, 3, 61}, []int{3, 5, 7, 13})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 4444, 324, 435, 546, 657, 768, 879, 987, 876, 12345, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 344, 777, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 8888}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []int{6, 6, 10, 18, 10}, []int{})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 101, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 568, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 6046}, []int{111, 333, 555, 777, 999, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []int{234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 210, 111, 246813579, 333, 444, 1001, 555, 666, 776, 888, 999, 431, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068}, []int{111, 333, 555, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []int{6, 6, 18, 10}, []int{})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 123, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []int{2, 6047, 5, 4, 7, 8, 10, 13, 16, 3, 61, 2}, []int{3, 5, 7, 13})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []int{1111, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1010, 8888}, []int{1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []int{16, 27, 38, 49, 61, 72, 71, 83, 105, 72}, []int{71})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []int{768, 4, 6, 8, 14, 16, 18, 20, 20}, []int{})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 111, 222, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666, 8888, 6666}, []int{111, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []int{345, 879, 432, 234, 901, 181, 345, 123, 432}, []int{})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []int{123, 320, 234, 345, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 434, 546, 768, 879, 321, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 431, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []int{2, 4, 6, 10, 14, 17, 20, 4, 4}, []int{17})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []int{135, 654, 233, 987654321, 901, 2, 456, 890, 901}, []int{135})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 657, 222, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 674, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2012, 2012}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []int{16, 27, 38, 49, 61, 72, 71, 83, 105, 72, 27}, []int{71})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []int{768, 4, 6, 8, 14, 16, 18, 20, 20, 20}, []int{})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []int{6, 6, 10, 18, 10, 10}, []int{})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []int{123, 234, 345, 456, 567, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []int{16, 27, 38, 49, 50, 37, 14, 83, 104, 105, 105}, []int{37})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []int{345, 678, 234, 234, 5035, 901, 789, 456, 890, 456}, []int{})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 542, 432, 321, 210, 111, 9079, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 2222, 9999}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999, 9999})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []int{24681, 67890, 24680, 13579, 86420, 97531, 15792, 97531, 13579}, []int{13579, 13579, 97531, 97531})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []int{345, 678, 5035, 456, 890}, []int{})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 555, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 84063, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 987654321, 1001, 2012, 3013, 4024, 6046, 246802, 8068, 9079, 324, 6046, 555}, []int{111, 333, 555, 555, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []int{4, 14, 6, 8, 14, 16, 18, 5, 20, 10, 2, 2}, []int{5})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 1001, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 432, 321, 210, 879, 111, 222, 333, 444, 555, 666, 777, 8889, 888, 999, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 456}, []int{111, 333, 555, 777, 999, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []int{345, 234, 123, 84063, 456, 890, 768, 456}, []int{})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []int{4, 14, 17, 6, 8, 14, 16, 18, 5, 20, 10, 2, 2}, []int{5, 17})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []int{15, 33, 55, 101, 180, 2, 121, 151, 181, 55}, []int{15, 33, 55, 55, 151})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []int{246, 55, 1357, 2468, 13579, 135791, 246802}, []int{55, 1357, 13579, 135791})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []int{12345, 67890, 105, 13579, 86420, 567, 84063, 15792, 12345, 86420}, []int{13579})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []int{2, 4, 6, 8, 10, 14, 18, 20, 5, 6}, []int{5})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []int{67890, 13579, 18, 86420, 84063, 84063, 15792, 84063, 15792, 15792}, []int{13579})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []int{55, 1357, 2468, 13579, 24680, 135791, 246802}, []int{55, 1357, 13579, 135791})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 1001, 657, 768, 879, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 111111112, 8068, 9079, 2222}, []int{111, 333, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []int{345, 234, 901, 181, 123, 890, 345, 181}, []int{})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []int{2, 6046, 5, 8, 10, 13, 16, 3, 62, 17, 62}, []int{3, 5, 13, 17})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []int{12345, 67890, 24680, 13579, 24681, 86420, 84063, 15792}, []int{13579})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []int{345, 678, 777, 233, 5035, 901, 789, 456, 890, 5034, 111111112, 679, 901}, []int{777})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079, 879}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 5556, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432, 324, 901, 346}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []int{345, 900, 678, 234, 901, 123, 789, 344, 456, 890}, []int{})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []int{135, 975, 974, 642, 430, 908, 235, 105, 357, 456, 3, 975}, []int{3, 135, 357, 975, 975})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []int{12345, 67890, 24680, 13579, 24681, 86420, 97531, 84063, 555, 15792, 12345}, []int{555, 13579, 97531})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []int{123, 234, 345, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 555, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 84063, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 987654321, 1001, 2012, 3013, 4024, 6046, 246802, 8068, 9079, 324, 6046, 555}, []int{111, 333, 555, 555, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 5556, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 10, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 8888, 5035, 6046, 7057, 8068, 9079, 123, 432, 324, 901, 346, 888}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 105, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 5555, 6666, 7777, 8888, 9999, 2012, 3013, 4024, 6046, 8068, 9079, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []int{123, 234, 346, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 9079}, []int{111, 333, 555, 777, 999, 1111, 5555, 7777, 9999})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []int{24681, 246, 468, 1357, 2468, 13579, 24680, 246802, 246802}, []int{1357, 13579})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []int{468, 1357, 135791, 2468, 13579, 135791, 246802}, []int{1357, 13579, 135791, 135791})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 18, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 789, 6046, 7057, 455, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []int{16, 27, 38, 16, 49, 213, 50, 61, 8068, 72, 83, 105}, []int{})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []int{234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 323, 435, 546, 657, 768, 879, 987, 876, 654, 543, 432, 321, 210, 111, 246813579, 333, 444, 1001, 555, 666, 776, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046}, []int{111, 333, 555, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []int{4, 900, 6, 14, 24681, 16, 18, 20, 18}, []int{})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079, 3013}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []int{247, 468, 1357, 2468, 135790, 468, 135791, 246802}, []int{1357, 135791})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []int{16, 27, 37, 38, 49, 50, 61, 72, 83, 94, 105, 73, 105}, []int{37, 73})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []int{345, 677, 233, 901, 181, 890, 346, 677, 181}, []int{})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []int{2, 789, 233, 5035, 901, 789, 456, 890}, []int{})
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []int{123, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 654, 3013, 432, 321, 210, 111, 10000, 222, 333, 444, 1001, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079, 324}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []int{16, 27, 455, 38, 987654321, 50, 61, 72, 974, 94, 105}, []int{})
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, []int{246, 768, 1357, 2467, 2468, 24680, 7057, 246801, 247, 246}, []int{1357})
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, []int{12345, 67890, 105, 2222, 13579, 86420, 97531, 84063, 15792, 12345, 84063}, []int{13579, 97531})
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, []int{123, 234, 975, 345, 456, 567, 678, 789, 890, 901, 102, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 975, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, []int{101, 12345, 2222, 105, 2222, 13579, 97531, 84063, 7}, []int{7, 13579, 97531})
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 213, 102, 213, 324, 435, 546, 657, 768, 545, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 3333, 555, 666, 777, 888, 999, 1111, 8889, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 888, 999, 1111, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 3013, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 546, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 5035, 6046, 7057, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, []int{321, 900, 6, 14, 24680, 16, 18, 20, 18}, []int{})
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, []int{12345, 67890, 105, 122, 13579, 86420, 97531, 84063, 15792, 12345, 84063}, []int{13579, 97531})
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, []int{345, 677, 234, 901, 123, 890, 345}, []int{})
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 102, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 654, 543, 432, 321, 210, 111, 222, 333, 24680, 1001, 234, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 8068, 9079}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, []int{2, 5, 8, 10, 13, 16, 3, 62, 17, 62}, []int{3, 5, 13, 17})
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, []int{15, 33, 55, 77, 101, 2, 121, 101, 151, 181, 101}, []int{15, 33, 55, 77, 151})
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, []int{84063, 234, 901, 181, 123, 890, 345}, []int{})
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, []int{123, 234, 345, 456, 567, 678, 789, 890, 901, 101, 213, 324, 435, 546, 657, 768, 879, 987, 876, 765, 543, 432, 321, 210, 111, 222, 333, 444, 555, 666, 777, 999, 1111, 2222, 3333, 4444, 5555, 654, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 6046, 7057, 9079, 1111}, []int{111, 333, 555, 777, 999, 1111, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, []int{123, 234, 456, 567, 678, 789, 890, 901, 3013, 213, 324, 435, 546, 657, 768, 879, 18, 987, 876, 765, 654, 543, 432, 321, 111, 222, 333, 9079, 444, 555, 666, 777, 888, 999, 1111, 2222, 3333, 4444, 5555, 6666, 7777, 8888, 9999, 1001, 2012, 3013, 4024, 789, 6046, 7057, 545, 666}, []int{111, 333, 555, 777, 999, 1111, 3333, 5555, 7777, 9999})
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, []int{67890, 345, 13579, 18, 86420, 97531, 84063, 15792, 84063, 10000, 15792, 86420}, []int{13579, 97531})
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
}
