package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func check(t *testing.T, c int, value string, expected string) {
	t.Helper()
	want, ok := new(big.Int).SetString(expected, 10)
	if !ok {
		t.Fatalf("case %d: invalid expected value %q", c, expected)
	}
	got := ClosestInteger(value)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: ClosestInteger(%q) = %v, expected %v", c, value, got, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "10", "10")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "14.5", "15")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "-15.5", "-16")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "15.3", "15")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "0", "0")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "-2.8", "-3")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "3.6", "4")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "5.5", "6")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "-6.5", "-7")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "0.5", "1")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "1.6", "2")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "-1.6", "-2")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "0.0003", "0")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "99.99", "100")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "-99.99", "-100")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "-99.9", "-100")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "00", "0")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "999.99", "1000")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "99.9999", "100")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "99.999", "100")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "9.999", "10")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "999.999", "1000")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "000", "0")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "09.99900", "10")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "-999.99", "-1000")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "99.9", "100")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "-99", "-99")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "-6.", "-6")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "0900", "900")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "0000", "0")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "-6.00000", "-6")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "6", "6")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "-999", "-999")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "999", "999")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "11.6", "12")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "-6.00099900", "-6")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "111.6", "112")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "00900", "900")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "-66.", "-66")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "11.", "11")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "-9111.699", "-9112")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "-6.65", "-7")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "5", "5")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "0009000", "9000")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "-99.", "-99")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "-9.", "-9")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "-99000", "-99000")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "-5", "-5")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "900.999", "901")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "911.600", "912")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "-66666.", "-66666")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "-9111.6919", "-9112")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "999.9999", "1000")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "-090109111.6919", "-90109112")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "-9111.19", "-9111")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "009090", "9090")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "-6.000999006", "-6")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "9999.99", "10000")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "0009000000", "9000000")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "-91111.691", "-91112")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "999000.999", "999001")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "-6.00", "-6")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "-6.000999900", "-6")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "-090109111.6919999", "-90109112")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "-6.9096", "-7")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "911", "911")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "-6.000000", "-6")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "-666666.", "-666666")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "66666.", "66666")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "9999.9999", "10000")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "9.9", "10")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "1", "1")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "999.99999", "1000")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "-699.990", "-700")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "-66.6000", "-67")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "9999", "9999")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "00090000", "90000")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "0099090", "99090")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "00009000", "9000")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "9", "9")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "-919", "-919")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "000600", "600")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "-9900", "-9900")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "00090099990", "90099990")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "-6666666.", "-6666666")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, ".9096", "1")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "00090000000", "90000000")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "00600", "600")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "9.9999", "10")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "111.", "111")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "99", "99")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "00090000009.999000", "90000010")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "-6999.99000", "-7000")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "0.000", "0")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "000900", "900")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "-66666666.", "-66666666")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "000900000000", "900000000")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "-9111191.691", "-9111192")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "99990099090.99", "99990099091")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "99999", "99999")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "0090900", "90900")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "-60.00099900", "-60")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "-66966666.", "-66966666")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "-111.900090099990900", "-112")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "-54.9999", "-55")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "0.0001", "0")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "12345678.54321", "12345679")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "-87654321.12345", "-87654321")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "0.0000000009", "0")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "1.234567890000000001", "1")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "-1.234567890000000001", "-1")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "-5.5", "-6")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "1.2345678900040000001", "1")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "0.00000000009", "0")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "0.000000000009", "0")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "0.9", "1")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "-787654321.12345", "-787654321")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "1.0001", "1")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "1.01", "1")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "-87654321.123345", "-87654321")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "4.9999", "5")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "11", "11")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "10.2345678900000000001", "10")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "10.23456789000000000001", "10")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "1.0", "1")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "-187654321.123345", "-187654321")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "1.", "1")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "-51.234567890000000001", "-51")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "0.09", "0")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "-9", "-9")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "-51.2354567890000000001", "-51")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "0.", "0")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "1.001", "1")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "1.011", "1")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "-51.27890000000001", "-51")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "5.55", "6")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "-91.01", "-91")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "-87654321.212345", "-87654321")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "-51.278900000000001", "-51")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "10.234567890000000000091", "10")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "0.000000000000", "0")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "11.99", "12")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "55.5", "56")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "1.00001", "1")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "-51.278590000000001", "-51")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "0.00000000", "0")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "1234567821", "1234567821")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "111", "111")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "01", "1")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "-51.1234567890000000001", "-51")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "11.9", "12")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "-5787654321.12345", "-5787654321")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "1.00", "1")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "1111", "1111")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "00.0000000000000", "0")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "-599.5", "-600")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "001", "1")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "00.00000000000000", "0")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "11111", "11111")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "0.0000000010", "0")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "10.23456789000000000011101", "10")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "911.99", "912")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "10.23456789000000011111000091", "10")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "111111", "111111")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "10.00001", "10")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "000.000000000000000", "0")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "-51.123456789001111100000001", "-51")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "-91.", "-91")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "00000000", "0")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "0.0000000000000", "0")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "10001", "10001")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "-511.23545678900000500001", "-511")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "-687654321.12345", "-687654321")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "-578000000007654321.12345", "-578000000007654321")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "-51.1223456789001111100000001", "-51")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "-5780000000076254321.162345", "-5780000000076254321")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "-01.234567890000000001", "-1")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "0.0", "0")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "000.00000000000000000", "0")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "-687654321.152345", "-687654321")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "-5787.12345", "-5787")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "10.2345678900000001", "10")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "5.555", "6")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "1111.", "1111")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "00.0001", "0")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "-54.99999", "-55")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "1111111", "1111111")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "1.1001", "1")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "-51.2345678900000002001", "-51")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "0.011111", "0")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "12534567821", "12534567821")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "1.0000011", "1")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "9111.9900", "9112")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "1000101", "1000101")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "12345678.521", "12345679")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "1.0111", "1")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "10.234567890000001", "10")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "555.5", "556")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "-51.20000000001", "-51")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "101.234567890000001", "101")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "1.0099", "1")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "911001.99", "911002")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "-787654321.12", "-787654321")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "1.00111", "1")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "-54.999", "-55")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "-191.01", "-191")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "-5780007.12345", "-5780007")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "-7876521.12345", "-7876521")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "-599", "-599")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "0010.234567890000000000091000000", "10")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "1.000001", "1")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "125345678221", "125345678221")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "10.0000000010", "10")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "-687654321.122345", "-687654321")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "-5780017.12345", "-5780017")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "1.10001010", "1")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "100001", "100001")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "111.9", "112")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "-51.12340001", "-51")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "10.234567890000000001", "10")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "91000000", "91000000")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "99.99999", "100")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "10.21", "10")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "9911.99", "9912")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "-051.278900000000001", "-51")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "11100", "11100")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "-5787.122345", "-5787")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "4.94999", "5")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "-051.123456789001111100000001", "-51")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "10.234556789000000000011101", "10")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "1.1001010", "1")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "12534567", "12534567")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "000000000", "0")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "-511.235456789000005000001", "-511")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "00.", "0")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "-51.2789000", "-51")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "101", "101")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "0101", "101")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "125345678.521", "125345679")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "123456782101.2345678900000011", "123456782101")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "654321.12345", "654321")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "-6876542345", "-6876542345")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "0111111101", "111111101")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "-87654321.123485", "-87654321")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "-0051.123456789001111100000001", "-51")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "1.000011011", "1")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "-51.1234001", "-51")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "-57008000000007654321.12345", "-57008000000007654321")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "-5780000000076254654321.123452345", "-5780000000076254654321")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "11111111", "11111111")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "-876514321.212345", "-876514321")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "9911.919", "9912")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "-00.55", "-1")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "94.9999", "95")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "-570080000000076543221.12345", "-570080000000076543221")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "55", "55")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "000.0000000000000000", "0")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "-57817654321.12345", "-57817654321")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "1.00111100015", "1")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "-0000921.12345", "-921")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "-5700800.12345", "-5700800")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "00.000001", "0")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "111111111", "111111111")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "9100", "9100")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "995", "995")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "-51.279989000", "-51")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "-0.000000000099599", "0")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "10.2345567890000000000111091001", "10")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "10.000001", "10")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "-876543345", "-876543345")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "10.234556789000000011101", "10")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "-5787.123345", "-5787")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "10.234567890001", "10")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "10.2345567189000000000011101", "10")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "0000.0000", "0")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "3231.12345", "3231")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "601111111101345", "601111111101345")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "-876000.000000000000000543345", "-876000")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "94999", "94999")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "00.000000000000011111", "0")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "1111111111", "1111111111")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "0.1011111", "0")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "10.2345678900000011", "10")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "10.23456789000000001", "10")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "100011.0011110001501", "100011")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "12345678.543211", "12345679")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "-55.5", "-56")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "011", "11")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "-27890000000001", "-27890000000001")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "0010.234567890000000601111111101345000091000000", "10")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "11.1011", "11")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "-87654", "-87654")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "-26876542345", "-26876542345")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "-9599.5", "-9600")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "0101.234567890000001", "101")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "109100", "109100")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "-5787.123", "-5787")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "10.23000091", "10")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "990.001", "990")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "-87654321.1213485", "-87654321")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "5125345678215", "5125345678215")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "111.10111", "111")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "111.5510111", "112")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "125345678221111", "125345678221111")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "9955", "9955")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "-574321.12345", "-574321")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "-51.02789000", "-51")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "-5.55", "-6")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "-8761.0154", "-8761")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "1911.9925345678221", "1912")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "-68765424345", "-68765424345")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "11.00001000", "11")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "-51.2785900000000001", "-51")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "9995100", "9995100")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "123475678.521", "123475679")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "0.000000", "0")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "000.", "0")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "-59654321.12345", "-59654321")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "-2687654245", "-2687654245")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "-278900000", "-278900000")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "1000.00000000000000001111", "1000")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "-26876540010.234567890000000010000002345", "-26876540010")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "-57101817654321.12345", "-57101817654321")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "5.5125345678215555", "6")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "1000012345678.5432111", "1000012345679")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "-51.1234567890011111000000", "-51")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "4.994999", "5")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "1.00111101", "1")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "494.9999", "495")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "94.99999", "95")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "654321.123345", "654321")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, ".12345", "0")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "-9999955", "-9999955")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "-57121.12345", "-57121")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "-99999955", "-99999955")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "-51.23456789000000002001", "-51")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "654321.122345", "654321")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "-51234567820.10111111", "-51234567820")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "111.1", "111")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "-57121.125345", "-57121")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "604555.55", "604556")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "000.0001253456700000000000000", "0")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "-151.0279000", "-151")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "1001", "1001")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "10.001", "10")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "-9999995", "-9999995")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "0010.2345678900000000091000000", "10")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "00125345678.521000000", "125345679")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "-8769955543345", "-8769955543345")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "10.2300", "10")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "-99999995", "-99999995")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "-51.12314567890011111000500001", "-51")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "0000.", "0")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "1100010.234567890001", "1100010")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "0.0111011", "0")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "-00009121.12345", "-9121")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "5.5551", "6")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "-51.1234567890011511100000001", "-51")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "11001", "11001")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "10.234569100000078900000000001", "10")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "99501015", "99501015")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "0000.00000", "0")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "-51.27859000000001", "-51")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "-268555.576542345", "-268556")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "10.234100015678900000011", "10")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "1111.5510111", "1112")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "-0.00000099599", "0")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "00000.0000", "0")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "-.27859000000001", "0")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "-154.949990", "-155")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "1.0011110", "1")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "1000.000125345670000000000000011111", "1000")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "12345678.5251", "12345679")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "1100010.2934567890001", "1100010")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "1111.11011", "1111")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "5.51253345678215555", "6")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "94.99991111119", "95")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "111.511", "112")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "0.00000099550009", "0")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "00.00001", "0")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "-876543211001.123345", "-876543211001")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "99.001", "99")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "0.011", "0")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "110.00001", "110")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "0.0000000000099", "0")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "10001011", "10001011")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "0.00000000010", "0")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "-51.202789000", "-51")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "12345678.5431", "12345679")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "111001", "111001")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "10.230", "10")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "-91.011", "-91")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "1911.99253452678221", "1912")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "-51.2729989000", "-51")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "110010.9", "110011")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "9911.999", "9912")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "11.000001000", "11")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "9911999", "9911999")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "6045555.55", "6045556")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "01111111101", "1111111101")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "-51.2789000000001", "-51")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "-9991.011", "-9991")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "0.0000000", "0")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "-187654321.1345", "-187654321")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "-268765410.000001245", "-268765410")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "1000101.0011110001501", "1000101")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "10.2341006015678900000011", "10")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "1253456782211111.0", "1253456782211111")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "9499", "9499")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "5123475678.521", "5123475679")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "19111.99253452678221", "19112")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "10.12345678900000000001", "10")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "1111.50111", "1112")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "-876514321.21234", "-876514321")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "789000001.123345", "789000001")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "-051.02789000", "-51")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "-2687654235", "-2687654235")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "10011", "10011")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "9911.9999", "9912")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "-5787.1233", "-5787")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "1909100", "1909100")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "-51.23001", "-51")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "1000.000000000000000001111", "1000")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, ".011", "0")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "-51.027890000", "-51")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "-268765421.0000145", "-268765421")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "-999.011", "-999")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "100.001", "100")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "-999999955", "-999999955")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "0.000000000000000000000000000000000000000000000000000000000000000000000000000001", "0")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "-1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "-1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "-0.000000000000000000000000000000000000000000000000000000000000000000000000000000001", "0")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "-0", "0")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "-0.5", "-1")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "9999999999999999999999999999999999999999999999999999999999999.5", "10000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "-9999999999999999999999999999999999999999999999999999999999999.5", "-10000000000000000000000000000000000000000000000000000000000000")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "0.00001", "0")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "-1.23405678900000000001", "-1")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "-8761.12345", "-8761")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "-1.2034567890000000001", "-1")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "-454.9999", "-455")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "1.2345607890000000001", "1")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "-1.201345678900000000001", "-1")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "-1.2013456789000000000001", "-1")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "-876544321.12345", "-876544321")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "1.2345678900000000001", "1")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "-876654321.12345", "-876654321")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "-1.20134560789000000000001", "-1")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "1.23456078900000000001", "1")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "-8765421.12345", "-8765421")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "-2345", "-2345")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "-234", "-234")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "-1.2345607890000000001", "-1")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "0.000001", "0")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "-87654432.12345", "-87654432")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "-1", "-1")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "-1.20134567890000000000001", "-1")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "-54.9", "-55")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "-454.59999", "-455")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "-1.234056789000000000001", "-1")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "-1.20134567899000000000001", "-1")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "-1.2013945678900000000001", "-1")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "-1.20345672890000000001", "-1")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "12678.54321", "12679")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "-1.234055670001", "-1")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, ".5", "1")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "-24345", "-24345")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "12678.254321", "12678")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "12678.543251", "12679")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "-2334", "-2334")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "-23", "-23")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "-1.2340567890000000001", "-1")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "-87565421.12345", "-87565421")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "-1.20304567890000000001", "-1")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "-1.2034567890001", "-1")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "-1.201345678900000000000091", "-1")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "-243545", "-243545")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "-11.234055670001", "-11")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "1.230456789000000001", "1")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "-1.230304567890000000001", "-1")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "-21.23456789000000000013", "-21")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "-1.201394567890000001", "-1")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "-1.20134567899000000000", "-1")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "-454.", "-454")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "-1.23405567000", "-1")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "-1.203045678900000000901", "-1")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "00.0000000009", "0")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "-1.203456728900000000401", "-1")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "-234523", "-234523")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "126784.2544321", "126784")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "-1.234560789000000000010000000001", "-1")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "-41.20134560789000000000001", "-41")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "-245", "-245")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "-23412345678.54321", "-23412345679")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "-2344", "-2344")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "1.237890000000001", "1")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "9999.99999", "10000")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "-2234", "-2234")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "-87654321.121345", "-87654321")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "1.234560789000000000091", "1")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "000001", "1")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "-1.2013456780900000000001", "-1")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "000000", "0")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "-1.2013456078900000300", "-1")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "00.00000000009", "0")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "-1.2303045678900000000001", "-1")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "-875654221.12345", "-875654221")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "12678.5432", "12679")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "-2435545", "-2435545")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "0.0000001", "0")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "-22234", "-22234")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "-1.2345607890000000000100000700001", "-1")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "-1.2303045067890000000001", "-1")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "-1.23456078900100000000100000700001", "-1")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "-222324", "-222324")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "-1.20134567809000000000001", "-1")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "-1.230304501", "-1")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "-2", "-2")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "-1.2030456708900000000901", "-1")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "-8235412345678.5", "-8235412345679")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "-87654321.123450000000", "-87654321")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "-876654321.125345", "-876654321")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "-2312678.54325134", "-2312679")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "-1.2345678900000050001", "-1")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "123456678.54321", "123456679")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "-1.23405670001", "-1")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "-1.203456724890000000001", "-1")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "-1.201345678900000000000000000001", "-1")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "-2223224", "-2223224")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "99999.99999", "100000")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "-200.00000000009", "-200")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "-24", "-24")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "-1.23400000000000001", "-1")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "-87654321.1213435", "-87654321")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "999999999", "999999999")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "-8745", "-8745")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "-23434", "-23434")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "-22324", "-22324")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "-323", "-323")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "-22434", "-22434")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "-1.20139456789000000050001", "-1")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "0.000000009009", "0")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "-541.234567890000000000199999", "-541")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "-8745654221.12345", "-8745654221")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "00005", "5")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "-2312678.543251334", "-2312679")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "-24512345678.54321", "-24512345679")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "999999.99999", "1000000")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "-10.00001", "-10")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "-1.201", "-1")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "123456678.543221", "123456679")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "-1.23456078900000050001", "-1")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "-8235412345678.25", "-8235412345678")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "-22", "-22")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "99.999999", "100")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "-31.2303045067890000000001", "-31")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "999999.999999", "1000000")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "00999.999990001", "1000")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "-1.20131", "-1")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "1.234560789000000000001", "1")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "-87654432.1234", "-87654432")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "1.2345607890000000000091", "1")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "1234566678.543221", "1234566679")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "-87654432.212345", "-87654432")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "-1.234056711", "-1")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "-299.9999992434", "-300")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "-1.23030450678900000030001", "-1")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "-1.23456078900000000001", "-1")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "-454.59", "-455")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "-1.2034567289000200000401", "-1")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "-1.234105678900000000001", "-1")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "-5.555", "-6")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "-87654321.12145", "-87654321")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "-877654321.12345", "-877654321")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "-2434123456738.54321", "-2434123456739")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "39456789009000000001", "39456789009000000001")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "-1.201345670809000000000001", "-1")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "-11.201", "-11")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "-224", "-224")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "-544.95999", "-545")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "-1.2101", "-1")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "-1.2013456708090008000000001", "-1")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "-243554500", "-243554500")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "-876754321.12134335", "-876754321")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "-5944.95999", "-5945")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "1.23456078900000000000091", "1")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "000.00000000009", "0")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "-41.0000001", "-41")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "1.234560578900000000001", "1")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "-87456542121.12345", "-87456542121")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "-24341", "-24341")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "1.234560789000000000000091", "1")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "-1.23030567890000000001", "-1")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "1.2345060578900000000001", "1")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "-1.2013435678900000000001", "-1")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "-1.230305678890000000001", "-1")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "1.234500000", "1")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "-1.23900000000001", "-1")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "-875654221.123445", "-875654221")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "-1.2341050678900000000001", "-1")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "-8890090000000013435", "-8890090000000013435")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "-1.201394567890", "-1")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "-1.2021345678900000000000000000001", "-1")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "1.23457890000000001", "1")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "-1.2034567289", "-1")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "-876543211.121345", "-876543211")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "1.23435678900000000001", "1")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "-1.230405670001", "-1")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "-5000054.99999", "-5000055")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "-872654321.121345", "-872654321")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "-1.203456728890000000001", "-1")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "-1.2013645678900000000001", "-1")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "-88990090000000013435", "-88990090000000013435")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "-2222324", "-2222324")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "-5941.23450000095999", "-5941")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "1.2304567890000000901", "1")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "-13.234056789000000000001", "-13")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "01.23456078900000000", "1")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "-45554.59", "-45555")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "12678.85432", "12679")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "-2312678.5432511334", "-2312679")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "-1.20345678900000000001", "-1")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "-88900900080000013435", "-88900900080000013435")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "-2424345", "-2424345")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "-1.2134560789000000000010000000001", "-1")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "0000000", "0")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "000001.234560789000000000000911", "1")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "-454.99", "-455")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "-1.23456001", "-1")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "-871.12345", "-871")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "1.234560789000001", "1")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "-1.234560789001000000001000007600001", "-1")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "-1.23030456789000000001", "-1")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "-8765421.122345", "-8765421")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "-1.201345678909000000000001", "-1")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "-812345", "-812345")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "-1.203045607890000000001", "-1")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "-8776654321.12345", "-8776654321")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "-594.9999", "-595")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "3456789000000000001", "3456789000000000001")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "-001", "-1")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "-594.9", "-595")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "-876654321.142345", "-876654321")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "-2435544500", "-2435544500")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "-1.23456078900000001", "-1")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "9999999", "9999999")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "-871.125", "-871")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "-21.234567890000000003", "-21")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "-24355450099.9999", "-24355450100")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "-8765443241.12345", "-8765443241")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "-8766543821.142345", "-8766543821")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "-1.2013456789000000000000091", "-1")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "-5944.959999", "-5945")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "1.2345300000", "1")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "-11.2343055670001", "-11")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "-1.2034560728900000000401", "-1")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "61.23435678900000000001", "61")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "-1.20134569078900000300", "-1")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "-1.2034567248900005000001", "-1")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "999999", "999999")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "-0304567089000000901", "-304567089000000901")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "-234123455678.54321", "-234123455679")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "-1.20345672890000000000001", "-1")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "012678.543210", "12679")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "-1.203456789000000100001", "-1")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "-1.2034567248900000000001", "-1")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "00.000000000009", "0")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "-455554.59", "-455555")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "-876654342345", "-876654342345")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "-29999934", "-29999934")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "-244", "-244")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "-11.234305567004301", "-11")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "-1.234000000000000001", "-1")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "-876543211.1215", "-876543211")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "-1.201394567890000000000", "-1")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "0.00000010001", "0")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "-1.201394567890000000050001", "-1")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "-23126578.54325134", "-23126579")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "1234566178.54321", "1234566179")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "-1.2013945678900000000050001", "-1")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "1234566781.543221", "1234566782")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "-5944.995999", "-5945")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "0000000001.2345607890000000001", "1")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "991.23453000009999999", "991")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "-000052", "-52")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "4512345678.54321", "4512345679")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "-82354123645", "-82354123645")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "1.23045678900000901", "1")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "-594.99949", "-595")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "-10.0000", "-10")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "-23126781.543251334", "-23126782")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "-1.2013456789090000000900001", "-1")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "-1.23141050678900000000001", "-1")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "-45.59", "-46")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "54.9", "55")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "00000", "0")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "-1.2011", "-1")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "-234123456728.54321", "-234123456729")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "-22312678.543251334", "-22312679")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "-5954.9999", "-5955")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "0.0009", "0")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "-991.23453000009999999001", "-991")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "-1.21345607890000000000100000000011", "-1")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "-1.201345670809000000000999999001", "-1")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "100901", "100901")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "1.2304567890000000001", "1")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "1.23400091", "1")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "123456378.54321", "123456379")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "-1.203045670890000000001", "-1")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "-1.2013456750809000000000001", "-1")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "-1.2034567890", "-1")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "-1.2034567289000000000401", "-1")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "-1.2345678900000000001", "-1")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
}
