package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func check(t *testing.T, c int, num string, wantEven, wantOdd int) {
	t.Helper()
	n, ok := new(big.Int).SetString(num, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, num)
	}
	even, odd := EvenOddCount(n)
	if even != wantEven || odd != wantOdd {
		t.Fatalf("case %d: EvenOddCount(%s) = (%d, %d), expected (%d, %d)", c, num, even, odd, wantEven, wantOdd)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "7", 0, 1)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "-78", 1, 1)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "3452", 2, 2)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "346211", 3, 3)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "-345821", 3, 3)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "-2", 1, 0)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "-45347", 2, 3)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "0", 1, 0)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "2368", 3, 1)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "-111", 0, 3)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "-2468031", 5, 2)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "1010101", 3, 4)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "-123456789", 4, 5)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "-590", 1, 2)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "125890", 3, 3)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "444444444", 9, 0)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "-1111111", 0, 7)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "-222222222", 9, 0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "-591", 0, 3)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "444444443", 8, 1)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "444444445", 8, 1)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "-222222221", 8, 1)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "-1111110", 1, 6)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "-592", 1, 2)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "-222222224", 9, 0)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "-222222223", 8, 1)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "-7", 0, 1)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "2369", 2, 2)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "-2468032", 6, 1)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "-112", 1, 2)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "125889", 3, 3)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "-589", 1, 2)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "-588", 2, 1)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "-123456790", 4, 5)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "-593", 0, 3)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "-2468033", 5, 2)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "-222222225", 8, 1)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "-222222226", 9, 0)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "2367", 2, 2)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "-110", 1, 2)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "-113", 0, 3)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "444444442", 9, 0)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "1010100", 4, 3)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "-114", 1, 2)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "-67", 1, 1)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "-586", 2, 1)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "-1111112", 1, 6)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "1010099", 3, 4)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "1010098", 4, 3)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "-222222227", 8, 1)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "-2468034", 6, 1)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "-123456791", 3, 6)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "2366", 3, 1)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "-9", 0, 1)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "-123456792", 4, 5)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "-587", 1, 2)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "-1111113", 0, 7)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "-2468035", 5, 2)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "444444446", 9, 0)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "11", 0, 2)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "-222222220", 9, 0)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "444444447", 8, 1)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "-109", 1, 2)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "-6", 1, 0)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "-585", 1, 2)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "125891", 2, 4)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "-93", 0, 2)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "-10", 1, 1)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "12", 1, 1)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "125888", 4, 2)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "-115", 0, 3)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "125892", 3, 3)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "13", 0, 2)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "-48", 2, 0)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "37", 0, 2)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "-97", 0, 2)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "-94", 1, 1)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "-92", 1, 1)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "-98", 1, 1)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "-11", 0, 2)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "-1", 0, 1)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "36", 1, 1)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "2370", 2, 2)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "14", 1, 1)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "-1111109", 1, 6)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "15", 0, 2)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "-222222228", 9, 0)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "-123456793", 3, 6)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "34", 1, 1)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "-16", 1, 1)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "35", 0, 2)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "10", 1, 1)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "-68", 2, 0)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "444444441", 8, 1)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "-1111114", 1, 6)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "-69", 1, 1)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "-222222229", 8, 1)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "444444440", 9, 0)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "-15", 0, 2)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "444444439", 7, 2)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "33", 0, 2)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "-5", 0, 1)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "-2468036", 6, 1)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "-1111115", 0, 7)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "-53", 0, 2)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "-358947934856", 5, 7)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "54837398243239", 6, 8)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "-78653034582", 6, 5)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "-1021021021021021021021021021021021021021021021021", 32, 17)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "-923456789", 4, 5)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "9876543210", 5, 5)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "246813579", 4, 5)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "-1234567890987654321", 9, 10)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "11111", 0, 5)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "-2222", 4, 0)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "54837398243240", 8, 6)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "-923456790", 4, 5)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "11112", 1, 4)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "-358947934857", 4, 8)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "-1234567890987654320", 10, 9)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "-923456792", 4, 5)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "-2221", 3, 1)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "-1021021021021021021021021021021021021021021021020", 33, 16)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "-2219", 2, 2)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "54837398243238", 7, 7)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "-70", 1, 1)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "-71", 0, 2)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "11110", 1, 4)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "-2223", 3, 1)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "-1021021021021021021021021021021021021021021021019", 31, 18)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "-18", 1, 1)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "-358947934858", 5, 7)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "-2220", 4, 0)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "-1021021021021021021021021021021021021021021021018", 32, 17)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "-923456788", 5, 4)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "3", 0, 1)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "-1234567890987654322", 10, 9)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "-17", 0, 2)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "-78653034583", 5, 6)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "54837398243241", 7, 7)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "246813578", 5, 4)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "-1021021021021021021021021021021021021021021021022", 33, 16)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "-85", 1, 1)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "-923456793", 3, 6)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "-78653034584", 6, 5)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "11109", 1, 4)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "-8", 1, 0)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "-59", 0, 2)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "-19", 0, 2)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "-66", 2, 0)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "-923456794", 4, 5)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "-923456787", 4, 5)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "-58", 1, 1)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "-923456785", 4, 5)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "-2218", 3, 1)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "9876543211", 4, 6)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "-80", 2, 0)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "46", 2, 0)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "-358947934855", 4, 8)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "-60", 2, 0)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "-81", 1, 1)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "4", 1, 0)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "-1234567890987654323", 9, 10)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "246813577", 4, 5)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "-12", 1, 1)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "-923456786", 5, 4)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "-1021021021021021021021021021021021021021021021017", 31, 18)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "-358947934854", 5, 7)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "11107", 1, 4)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "19", 0, 2)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "5", 0, 1)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "9876543212", 5, 5)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "-1021021021021021021021021021021021021021021021016", 32, 17)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "54837398243242", 8, 6)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "-61", 1, 1)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "-14", 1, 1)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "18", 1, 1)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "-1021021021021021021021021021021021021021021021015", 31, 18)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "11106", 2, 3)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "-13", 0, 2)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "20", 2, 0)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "-56", 1, 1)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "-923456795", 3, 6)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "11108", 2, 3)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "-1021021021021021021021021021021021021021021021023", 32, 17)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "17", 0, 2)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "2", 1, 0)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "-923456784", 5, 4)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "-65", 1, 1)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "1", 0, 1)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "54837398243243", 7, 7)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "89", 1, 1)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "-64", 2, 0)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "-82", 2, 0)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "-63", 1, 1)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "64", 2, 0)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "11105", 1, 4)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "90", 1, 1)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "-358947934859", 4, 8)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "99", 0, 2)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "65", 1, 1)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "11104", 2, 3)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "11113", 0, 5)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "-83", 1, 1)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "6", 1, 0)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "-62", 2, 0)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "9876543213", 4, 6)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "53", 0, 2)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "-84", 2, 0)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "-2224", 4, 0)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "66", 2, 0)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "11103", 1, 4)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "-358947934853", 4, 8)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "-86", 2, 0)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "67", 1, 1)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "-35", 0, 2)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "-1021021021021021021021021021021021021021021021013", 31, 18)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "-2217", 2, 2)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "-2216", 3, 1)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "9876543215", 4, 6)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "-923456783", 4, 5)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "-3", 0, 1)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "-57", 0, 2)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "-77777777777777777777", 0, 20)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "22222222222", 11, 0)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "-33", 0, 2)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "13579", 0, 5)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "-2468", 4, 0)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "2147483647", 6, 4)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "11111111111111111111", 0, 20)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "-11111111111111111111", 0, 20)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "-2147483648", 7, 3)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "9876543209", 5, 5)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "9876543208", 6, 4)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "246813580", 6, 3)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "246813581", 5, 4)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "-1234567890987654319", 8, 11)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "16", 1, 1)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "78", 1, 1)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "77", 0, 2)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "76", 1, 1)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "-78653034581", 5, 6)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "-1234567890987654318", 9, 10)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "75", 0, 2)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "-2225", 3, 1)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "58", 1, 1)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "-78653034585", 5, 6)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "246813576", 5, 4)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "39", 0, 2)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "246813583", 5, 4)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "-1234567890987654324", 10, 9)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "38", 1, 1)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "48", 2, 0)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "-21", 1, 1)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "40", 2, 0)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
}
