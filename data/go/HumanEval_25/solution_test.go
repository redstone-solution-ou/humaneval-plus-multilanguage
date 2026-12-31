package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, n int, expected []int) {
	t.Helper()
	result := Factorize(n)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: Factorize(%d) = %v, expected %v", c, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, 2, []int{2})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, 4, []int{2, 2})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, 8, []int{2, 2, 2})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, 57, []int{3, 19})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, 3249, []int{3, 3, 19, 19})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, 185193, []int{3, 3, 3, 19, 19, 19})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, 20577, []int{3, 19, 19, 19})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, 18, []int{2, 3, 3})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, 10, []int{2, 5})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, 15, []int{3, 5})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, 28, []int{2, 2, 7})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, 1024, []int{2, 2, 2, 2, 2, 2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, 131, []int{131})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, 33, []int{3, 11})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, 1000, []int{2, 2, 2, 5, 5, 5})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, 100, []int{2, 2, 5, 5})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, 123456789, []int{3, 3, 3607, 3803})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, 987654321, []int{3, 3, 17, 17, 379721})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, 1025, []int{5, 5, 41})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, 11, []int{11})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, 1026, []int{2, 3, 3, 3, 19})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, 29, []int{29})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, 1027, []int{13, 79})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, 14, []int{2, 7})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, 34, []int{2, 17})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, 13, []int{13})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, 99, []int{3, 3, 11})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, 132, []int{2, 2, 3, 11})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, 123456790, []int{2, 5, 37, 333667})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, 1023, []int{3, 11, 31})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, 123456788, []int{2, 2, 7, 13, 17, 71, 281})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, 32, []int{2, 2, 2, 2, 2})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, 31, []int{31})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, 1022, []int{2, 7, 73})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, 987654320, []int{2, 2, 2, 2, 5, 37, 333667})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, 123456791, []int{123456791})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, 1028, []int{2, 2, 257})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, 123456787, []int{31, 31, 128467})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, 123456792, []int{2, 2, 2, 3, 59, 87187})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, 27, []int{3, 3, 3})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, 39, []int{3, 13})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, 12, []int{2, 2, 3})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, 30, []int{2, 3, 5})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, 2147483647, []int{2147483647})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, 1207943, []int{11, 11, 67, 149})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, 112234369, []int{13, 8633413})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, 999983, []int{999983})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, 1003001001, []int{3, 31, 10784957})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, 43121192843, []int{26731, 1613153})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, 1073741789, []int{1073741789})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, 9999999967, []int{9999999967})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, 1003001000, []int{2, 2, 2, 5, 5, 5, 1003001})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, 112234370, []int{2, 5, 11223437})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, 56, []int{2, 2, 2, 7})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, 9999999966, []int{2, 3, 11, 457, 331543})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, 2147483646, []int{2, 3, 3, 7, 11, 31, 151, 331})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, 1003000999, []int{7, 11, 13, 41, 24439})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, 1207942, []int{2, 41, 14731})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, 999984, []int{2, 2, 2, 2, 3, 83, 251})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, 79, []int{79})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, 80, []int{2, 2, 2, 2, 5})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, 1003001002, []int{2, 181, 631, 4391})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, 78, []int{2, 3, 13})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, 77, []int{7, 11})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, 112234368, []int{2, 2, 2, 2, 2, 2, 2, 3, 19, 15383})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, 9999999965, []int{5, 29, 1327, 51971})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, 83, []int{83})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, 76, []int{2, 2, 19})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, 75, []int{3, 5, 5})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, 112234367, []int{7, 16033481})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, 52, []int{2, 2, 13})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, 112234371, []int{3, 37411457})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, 2147483645, []int{5, 19, 22605091})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, 53, []int{53})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, 9999999964, []int{2, 2, 17, 17, 31, 173, 1613})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, 112234372, []int{2, 2, 28058593})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, 1003001004, []int{2, 2, 3, 3, 27861139})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, 101, []int{101})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, 6, []int{2, 3})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, 1003001005, []int{5, 200600201})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, 1073741788, []int{2, 2, 7, 2341, 16381})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, 67, []int{67})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, 123456786, []int{2, 3, 20576131})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, 1003001003, []int{17, 59, 101, 9901})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, 47, []int{47})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, 58, []int{2, 29})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, 26, []int{2, 13})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, 51, []int{3, 17})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, 55, []int{5, 11})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, 38, []int{2, 19})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, 37, []int{37})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, 17, []int{17})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, 125, []int{5, 5, 5})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, 7919, []int{7919})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, 987654322, []int{2, 701, 704461})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, 43121192841, []int{3, 3, 131, 1237, 29567})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, 43121192844, []int{2, 2, 3, 3593432737})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, 987654323, []int{987654323})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, 43121192842, []int{2, 7, 13, 5717, 41443})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, 123456785, []int{5, 24691357})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, 112234366, []int{2, 56117183})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, 999982, []int{2, 79, 6329})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, 112234365, []int{3, 3, 5, 23, 108439})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, 43121192845, []int{5, 8624238569})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, 2147483644, []int{2, 2, 233, 1103, 2089})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, 1207944, []int{2, 2, 2, 3, 3, 19, 883})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, 1073741790, []int{2, 3, 5, 11, 47, 107, 647})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, 1073741791, []int{29, 97, 381707})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, 9999999969, []int{3, 3333333323})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, 2147483643, []int{3, 715827881})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, 1207945, []int{5, 241589})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, 43121192840, []int{2, 2, 2, 5, 11, 98002711})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, 1207946, []int{2, 31, 19483})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, 1003000998, []int{2, 3, 167, 1000999})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, 43121192839, []int{239, 180423401})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, 112234364, []int{2, 2, 11, 643, 3967})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, 9999999968, []int{2, 2, 2, 2, 2, 7, 7, 6377551})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, 987654324, []int{2, 2, 3, 443, 185789})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, 1207947, []int{3, 13, 47, 659})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, 999980, []int{2, 2, 5, 49999})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, 999979, []int{999979})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, 999981, []int{3, 3, 111109})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, 43121192838, []int{2, 3, 7186865473})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, 987654319, []int{987654319})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, 999985, []int{5, 7, 28571})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, 2147483642, []int{2, 23, 46684427})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, 2147483641, []int{2699, 795659})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, 46, []int{2, 23})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, 43121192837, []int{769, 2383, 23531})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, 999987, []int{3, 257, 1297})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, 987654325, []int{5, 5, 7, 337, 16747})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, 1003000997, []int{23, 317, 137567})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, 987654326, []int{2, 131, 3769673})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, 1207948, []int{2, 2, 7, 7, 6163})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, 999986, []int{2, 13, 38461})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, 987654327, []int{3, 11, 31, 163, 5923})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, 50, []int{2, 5, 5})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, 999978, []int{2, 3, 7, 29, 821})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, 999988, []int{2, 2, 11, 22727})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, 999977, []int{11, 90907})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, 999989, []int{19, 52631})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, 9999999963, []int{3, 3, 3, 370370369})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, 44, []int{2, 2, 11})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, 43, []int{43})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, 42, []int{2, 3, 7})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
}
