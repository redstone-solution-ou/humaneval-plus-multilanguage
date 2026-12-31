package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func mustBig(s string) *big.Int {
	n, ok := new(big.Int).SetString(s, 10)
	if !ok {
		panic("invalid integer in test: " + s)
	}
	return n
}

func check(t *testing.T, c int, x, y, want *big.Int) {
	t.Helper()
	got := Add(x, y)
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: got %v, want %v", c, got, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, mustBig("0"), mustBig("1"), mustBig("1"))
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, mustBig("1"), mustBig("0"), mustBig("1"))
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, mustBig("2"), mustBig("3"), mustBig("5"))
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, mustBig("5"), mustBig("7"), mustBig("12"))
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, mustBig("7"), mustBig("5"), mustBig("12"))
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, mustBig("480"), mustBig("593"), mustBig("1073"))
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, mustBig("139"), mustBig("579"), mustBig("718"))
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, mustBig("300"), mustBig("77"), mustBig("377"))
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, mustBig("569"), mustBig("756"), mustBig("1325"))
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, mustBig("911"), mustBig("703"), mustBig("1614"))
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, mustBig("197"), mustBig("326"), mustBig("523"))
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, mustBig("123"), mustBig("102"), mustBig("225"))
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, mustBig("671"), mustBig("705"), mustBig("1376"))
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, mustBig("101"), mustBig("721"), mustBig("822"))
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, mustBig("735"), mustBig("413"), mustBig("1148"))
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, mustBig("923"), mustBig("369"), mustBig("1292"))
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, mustBig("938"), mustBig("221"), mustBig("1159"))
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, mustBig("59"), mustBig("772"), mustBig("831"))
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, mustBig("540"), mustBig("790"), mustBig("1330"))
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, mustBig("244"), mustBig("6"), mustBig("250"))
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, mustBig("705"), mustBig("148"), mustBig("853"))
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, mustBig("890"), mustBig("180"), mustBig("1070"))
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, mustBig("342"), mustBig("129"), mustBig("471"))
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, mustBig("946"), mustBig("559"), mustBig("1505"))
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, mustBig("623"), mustBig("593"), mustBig("1216"))
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, mustBig("825"), mustBig("294"), mustBig("1119"))
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, mustBig("124"), mustBig("732"), mustBig("856"))
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, mustBig("333"), mustBig("987"), mustBig("1320"))
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, mustBig("269"), mustBig("347"), mustBig("616"))
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, mustBig("826"), mustBig("822"), mustBig("1648"))
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, mustBig("157"), mustBig("479"), mustBig("636"))
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, mustBig("534"), mustBig("184"), mustBig("718"))
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, mustBig("418"), mustBig("549"), mustBig("967"))
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, mustBig("855"), mustBig("765"), mustBig("1620"))
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, mustBig("666"), mustBig("55"), mustBig("721"))
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, mustBig("428"), mustBig("315"), mustBig("743"))
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, mustBig("704"), mustBig("645"), mustBig("1349"))
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, mustBig("183"), mustBig("272"), mustBig("455"))
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, mustBig("966"), mustBig("528"), mustBig("1494"))
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, mustBig("571"), mustBig("697"), mustBig("1268"))
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, mustBig("610"), mustBig("541"), mustBig("1151"))
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, mustBig("249"), mustBig("665"), mustBig("914"))
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, mustBig("452"), mustBig("186"), mustBig("638"))
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, mustBig("421"), mustBig("529"), mustBig("950"))
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, mustBig("860"), mustBig("376"), mustBig("1236"))
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, mustBig("172"), mustBig("601"), mustBig("773"))
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, mustBig("30"), mustBig("177"), mustBig("207"))
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, mustBig("35"), mustBig("753"), mustBig("788"))
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, mustBig("818"), mustBig("902"), mustBig("1720"))
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, mustBig("618"), mustBig("175"), mustBig("793"))
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, mustBig("165"), mustBig("302"), mustBig("467"))
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, mustBig("405"), mustBig("836"), mustBig("1241"))
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, mustBig("574"), mustBig("555"), mustBig("1129"))
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, mustBig("152"), mustBig("343"), mustBig("495"))
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, mustBig("882"), mustBig("225"), mustBig("1107"))
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, mustBig("670"), mustBig("359"), mustBig("1029"))
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, mustBig("480"), mustBig("476"), mustBig("956"))
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, mustBig("265"), mustBig("822"), mustBig("1087"))
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, mustBig("390"), mustBig("904"), mustBig("1294"))
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, mustBig("570"), mustBig("503"), mustBig("1073"))
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, mustBig("660"), mustBig("18"), mustBig("678"))
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, mustBig("457"), mustBig("319"), mustBig("776"))
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, mustBig("724"), mustBig("18"), mustBig("742"))
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, mustBig("469"), mustBig("235"), mustBig("704"))
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, mustBig("91"), mustBig("322"), mustBig("413"))
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, mustBig("91"), mustBig("789"), mustBig("880"))
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, mustBig("361"), mustBig("945"), mustBig("1306"))
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, mustBig("272"), mustBig("952"), mustBig("1224"))
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, mustBig("567"), mustBig("768"), mustBig("1335"))
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, mustBig("264"), mustBig("478"), mustBig("742"))
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, mustBig("57"), mustBig("615"), mustBig("672"))
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, mustBig("301"), mustBig("553"), mustBig("854"))
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, mustBig("191"), mustBig("93"), mustBig("284"))
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, mustBig("125"), mustBig("119"), mustBig("244"))
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, mustBig("528"), mustBig("936"), mustBig("1464"))
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, mustBig("314"), mustBig("7"), mustBig("321"))
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, mustBig("270"), mustBig("420"), mustBig("690"))
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, mustBig("25"), mustBig("435"), mustBig("460"))
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, mustBig("876"), mustBig("389"), mustBig("1265"))
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, mustBig("502"), mustBig("653"), mustBig("1155"))
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, mustBig("519"), mustBig("807"), mustBig("1326"))
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, mustBig("345"), mustBig("523"), mustBig("868"))
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, mustBig("473"), mustBig("231"), mustBig("704"))
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, mustBig("746"), mustBig("105"), mustBig("851"))
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, mustBig("18"), mustBig("434"), mustBig("452"))
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, mustBig("659"), mustBig("191"), mustBig("850"))
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, mustBig("855"), mustBig("65"), mustBig("920"))
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, mustBig("843"), mustBig("872"), mustBig("1715"))
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, mustBig("997"), mustBig("59"), mustBig("1056"))
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, mustBig("420"), mustBig("134"), mustBig("554"))
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, mustBig("950"), mustBig("85"), mustBig("1035"))
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, mustBig("223"), mustBig("50"), mustBig("273"))
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, mustBig("473"), mustBig("244"), mustBig("717"))
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, mustBig("994"), mustBig("169"), mustBig("1163"))
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, mustBig("287"), mustBig("494"), mustBig("781"))
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, mustBig("528"), mustBig("830"), mustBig("1358"))
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, mustBig("492"), mustBig("739"), mustBig("1231"))
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, mustBig("483"), mustBig("198"), mustBig("681"))
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, mustBig("228"), mustBig("863"), mustBig("1091"))
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, mustBig("345"), mustBig("405"), mustBig("750"))
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, mustBig("878"), mustBig("86"), mustBig("964"))
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, mustBig("841"), mustBig("854"), mustBig("1695"))
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, mustBig("950"), mustBig("134"), mustBig("1084"))
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, mustBig("550"), mustBig("501"), mustBig("1051"))
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, mustBig("371"), mustBig("167"), mustBig("538"))
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, mustBig("-2"), mustBig("3"), mustBig("1"))
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, mustBig("0"), mustBig("0"), mustBig("0"))
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, mustBig("-5"), mustBig("-7"), mustBig("-12"))
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, mustBig("10"), mustBig("-15"), mustBig("-5"))
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, mustBig("999"), mustBig("1"), mustBig("1000"))
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, mustBig("-10"), mustBig("10"), mustBig("0"))
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, mustBig("10000"), mustBig("-1000"), mustBig("9000"))
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, mustBig("1"), mustBig("-1"), mustBig("0"))
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, mustBig("-5"), mustBig("10"), mustBig("5"))
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, mustBig("-100"), mustBig("-250"), mustBig("-350"))
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, mustBig("-250"), mustBig("-1"), mustBig("-251"))
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, mustBig("-1"), mustBig("-2"), mustBig("-3"))
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, mustBig("-6"), mustBig("-5"), mustBig("-11"))
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, mustBig("-5"), mustBig("-8"), mustBig("-13"))
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, mustBig("-15"), mustBig("-15"), mustBig("-30"))
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, mustBig("-15"), mustBig("-250"), mustBig("-265"))
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, mustBig("-10"), mustBig("-5"), mustBig("-15"))
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, mustBig("-10"), mustBig("1"), mustBig("-9"))
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, mustBig("-1"), mustBig("-1"), mustBig("-2"))
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, mustBig("-2"), mustBig("-2"), mustBig("-4"))
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, mustBig("10000"), mustBig("-15"), mustBig("9985"))
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, mustBig("10"), mustBig("10"), mustBig("20"))
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, mustBig("-15"), mustBig("-2"), mustBig("-17"))
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, mustBig("-6"), mustBig("-6"), mustBig("-12"))
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, mustBig("-6"), mustBig("-8"), mustBig("-14"))
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, mustBig("10000"), mustBig("-16"), mustBig("9984"))
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, mustBig("-1000"), mustBig("10"), mustBig("-990"))
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, mustBig("-3"), mustBig("-2"), mustBig("-5"))
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, mustBig("-1000"), mustBig("-251"), mustBig("-1251"))
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, mustBig("0"), mustBig("-1"), mustBig("-1"))
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, mustBig("-3"), mustBig("-3"), mustBig("-6"))
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, mustBig("-15"), mustBig("-249"), mustBig("-264"))
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, mustBig("0"), mustBig("-2"), mustBig("-2"))
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, mustBig("3"), mustBig("3"), mustBig("6"))
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, mustBig("-5"), mustBig("-5"), mustBig("-10"))
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, mustBig("10000"), mustBig("1"), mustBig("10001"))
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, mustBig("-5"), mustBig("1"), mustBig("-4"))
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, mustBig("999"), mustBig("-2"), mustBig("997"))
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, mustBig("-10"), mustBig("-250"), mustBig("-260"))
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, mustBig("3"), mustBig("-251"), mustBig("-248"))
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, mustBig("-16"), mustBig("-249"), mustBig("-265"))
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, mustBig("-7"), mustBig("-7"), mustBig("-14"))
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, mustBig("9"), mustBig("-15"), mustBig("-6"))
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, mustBig("10000"), mustBig("10000"), mustBig("20000"))
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, mustBig("1"), mustBig("-3"), mustBig("-2"))
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, mustBig("-2"), mustBig("-250"), mustBig("-252"))
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, mustBig("-1"), mustBig("9"), mustBig("8"))
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, mustBig("1"), mustBig("-999"), mustBig("-998"))
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, mustBig("0"), mustBig("-15"), mustBig("-15"))
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, mustBig("-7"), mustBig("-15"), mustBig("-22"))
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, mustBig("-5"), mustBig("-6"), mustBig("-11"))
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, mustBig("-1"), mustBig("-250"), mustBig("-251"))
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, mustBig("10000"), mustBig("999"), mustBig("10999"))
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, mustBig("-10"), mustBig("-10"), mustBig("-20"))
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, mustBig("-1"), mustBig("-249"), mustBig("-250"))
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, mustBig("-16"), mustBig("-16"), mustBig("-32"))
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, mustBig("0"), mustBig("-250"), mustBig("-250"))
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, mustBig("1"), mustBig("-251"), mustBig("-250"))
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, mustBig("-3"), mustBig("-100"), mustBig("-103"))
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, mustBig("-10"), mustBig("-249"), mustBig("-259"))
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, mustBig("-101"), mustBig("-251"), mustBig("-352"))
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, mustBig("10000"), mustBig("-7"), mustBig("9993"))
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, mustBig("0"), mustBig("10000"), mustBig("10000"))
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, mustBig("-998"), mustBig("10"), mustBig("-988"))
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, mustBig("-3"), mustBig("-1000"), mustBig("-1003"))
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, mustBig("-101"), mustBig("-15"), mustBig("-116"))
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, mustBig("-4"), mustBig("-100"), mustBig("-104"))
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, mustBig("10001"), mustBig("10000"), mustBig("20001"))
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, mustBig("8"), mustBig("-998"), mustBig("-990"))
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, mustBig("-1000"), mustBig("-249"), mustBig("-1249"))
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, mustBig("-4"), mustBig("0"), mustBig("-4"))
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, mustBig("-100"), mustBig("-100"), mustBig("-200"))
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, mustBig("-101"), mustBig("-8"), mustBig("-109"))
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, mustBig("-250"), mustBig("-250"), mustBig("-500"))
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, mustBig("-249"), mustBig("-249"), mustBig("-498"))
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, mustBig("-15"), mustBig("1"), mustBig("-14"))
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, mustBig("-249"), mustBig("-5"), mustBig("-254"))
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, mustBig("-100"), mustBig("3"), mustBig("-97"))
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, mustBig("-5"), mustBig("3"), mustBig("-2"))
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, mustBig("-101"), mustBig("3"), mustBig("-98"))
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, mustBig("-4"), mustBig("-5"), mustBig("-9"))
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, mustBig("10"), mustBig("-13"), mustBig("-3"))
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, mustBig("-1000"), mustBig("8"), mustBig("-992"))
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, mustBig("-4"), mustBig("-4"), mustBig("-8"))
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, mustBig("8"), mustBig("10000"), mustBig("10008"))
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, mustBig("-2"), mustBig("10001"), mustBig("9999"))
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, mustBig("9"), mustBig("-13"), mustBig("-4"))
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, mustBig("-4"), mustBig("-2"), mustBig("-6"))
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, mustBig("-249"), mustBig("-10"), mustBig("-259"))
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, mustBig("0"), mustBig("10002"), mustBig("10002"))
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, mustBig("9"), mustBig("-10"), mustBig("-1"))
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, mustBig("2"), mustBig("-999"), mustBig("-997"))
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, mustBig("10001"), mustBig("10001"), mustBig("20002"))
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, mustBig("8"), mustBig("-15"), mustBig("-7"))
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, mustBig("10"), mustBig("1"), mustBig("11"))
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, mustBig("-3"), mustBig("0"), mustBig("-3"))
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, mustBig("-13"), mustBig("-15"), mustBig("-28"))
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, mustBig("-1001"), mustBig("-1000"), mustBig("-2001"))
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, mustBig("-100"), mustBig("-101"), mustBig("-201"))
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, mustBig("8"), mustBig("-249"), mustBig("-241"))
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, mustBig("-1000000000000000000000"), mustBig("1000000000000000000000"), mustBig("0"))
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, mustBig("1000000000000000000"), mustBig("999999999999999999999"), mustBig("1000999999999999999999"))
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, mustBig("123456789098765432101234567890"), mustBig("98765432101234567890123456789"), mustBig("222222221199999999991358024679"))
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, mustBig("-98765432101234567890123456789"), mustBig("-123456789098765432101234567890"), mustBig("-222222221199999999991358024679"))
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, mustBig("-10"), mustBig("5"), mustBig("-5"))
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, mustBig("-99"), mustBig("-99"), mustBig("-198"))
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, mustBig("10000"), mustBig("-9999"), mustBig("1"))
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, mustBig("-100"), mustBig("1000"), mustBig("900"))
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, mustBig("1000000"), mustBig("-999999"), mustBig("1"))
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, mustBig("10000"), mustBig("-10000"), mustBig("0"))
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, mustBig("98765432101234567890123456789"), mustBig("999999999999999999999"), mustBig("98765433101234567890123456788"))
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, mustBig("123456789098765432101234567891"), mustBig("98765432101234567890123456789"), mustBig("222222221199999999991358024680"))
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, mustBig("1000000000000000000000"), mustBig("98765432101234567890123456789"), mustBig("98765433101234567890123456789"))
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, mustBig("999998"), mustBig("999999"), mustBig("1999997"))
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, mustBig("999998"), mustBig("999998"), mustBig("1999996"))
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, mustBig("-10000"), mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234557891"))
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, mustBig("999998"), mustBig("1000000000000000000"), mustBig("1000000000000999998"))
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, mustBig("1000000000000000000"), mustBig("999998"), mustBig("1000000000000999998"))
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, mustBig("1000000000000000000000"), mustBig("1000000000000000000000"), mustBig("2000000000000000000000"))
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, mustBig("98765432101234567890123456789"), mustBig("999999"), mustBig("98765432101234567890124456788"))
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, mustBig("1000000000000000000"), mustBig("-123456789098765432101234567890"), mustBig("-123456789097765432101234567890"))
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, mustBig("999999999999999999999"), mustBig("999999999999999999999"), mustBig("1999999999999999999998"))
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, mustBig("-9999"), mustBig("-9999"), mustBig("-19998"))
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, mustBig("0"), mustBig("999998"), mustBig("999998"))
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, mustBig("-9999"), mustBig("-99"), mustBig("-10098"))
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, mustBig("98765432101234567890123456789"), mustBig("5"), mustBig("98765432101234567890123456794"))
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, mustBig("999999999999999999999"), mustBig("-123456789098765432101234567890"), mustBig("-123456788098765432101234567891"))
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, mustBig("-99"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456690"))
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, mustBig("999999999999999999999"), mustBig("5"), mustBig("1000000000000000000004"))
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, mustBig("123456789098765432101234567891"), mustBig("999999"), mustBig("123456789098765432101235567890"))
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, mustBig("1000"), mustBig("1000"), mustBig("2000"))
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, mustBig("0"), mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234567891"))
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, mustBig("999999999999999999999"), mustBig("1000000000000000000000"), mustBig("1999999999999999999999"))
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, mustBig("1000000000000000000000"), mustBig("98765432101234567890123456790"), mustBig("98765433101234567890123456790"))
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, mustBig("98765432101234567890123456789"), mustBig("-10000"), mustBig("98765432101234567890123446789"))
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, mustBig("9999"), mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234577890"))
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, mustBig("-10000"), mustBig("-99"), mustBig("-10099"))
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, mustBig("98765432101234567890123456789"), mustBig("-99"), mustBig("98765432101234567890123456690"))
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, mustBig("10000"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234557890"))
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, mustBig("999999"), mustBig("999999"), mustBig("1999998"))
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, mustBig("98765432101234567890123456788"), mustBig("999999999999999999998"), mustBig("98765433101234567890123456786"))
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, mustBig("1000000000000000000"), mustBig("1000000000000000000"), mustBig("2000000000000000000"))
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, mustBig("999999"), mustBig("1000000000000000000"), mustBig("1000000000000999999"))
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, mustBig("98765432101234567890123456790"), mustBig("-10000"), mustBig("98765432101234567890123446790"))
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, mustBig("999998"), mustBig("999997"), mustBig("1999995"))
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, mustBig("999997"), mustBig("999998"), mustBig("1999995"))
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456790"), mustBig("197530864202469135780246913580"))
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234567891"), mustBig("246913578197530864202469135782"))
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, mustBig("999999999999999999999"), mustBig("-10000"), mustBig("999999999999999989999"))
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, mustBig("98765432101234567890123456788"), mustBig("1000000000000000000"), mustBig("98765432102234567890123456788"))
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, mustBig("0"), mustBig("-99"), mustBig("-99"))
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, mustBig("1001"), mustBig("1002"), mustBig("2003"))
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, mustBig("123456789098765432101234567890"), mustBig("-999998"), mustBig("123456789098765432101233567892"))
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, mustBig("1000000000000000000"), mustBig("1000"), mustBig("1000000000000001000"))
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, mustBig("-1000000000000000000000"), mustBig("1000000"), mustBig("-999999999999999000000"))
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567890"), mustBig("-246913578197530864202469135780"))
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, mustBig("1000000"), mustBig("1000000"), mustBig("2000000"))
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, mustBig("98765432101234567890123456790"), mustBig("999999999999999999998"), mustBig("98765433101234567890123456788"))
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, mustBig("1000000000000000000000"), mustBig("10000"), mustBig("1000000000000000010000"))
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, mustBig("999999"), mustBig("999998"), mustBig("1999997"))
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, mustBig("98765432101234567890123456788"), mustBig("-123456789098765432101234567890"), mustBig("-24691356997530864211111111102"))
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123456787"), mustBig("197530864202469135780246913575"))
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, mustBig("0"), mustBig("-100"), mustBig("-100"))
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, mustBig("98765432101234567890123456787"), mustBig("-123456789098765432101234567890"), mustBig("-24691356997530864211111111103"))
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, mustBig("123456789098765432101234567890"), mustBig("999998"), mustBig("123456789098765432101235567888"))
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, mustBig("123456789098765432101234567890"), mustBig("-999997"), mustBig("123456789098765432101233567893"))
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, mustBig("1000000000000000000000"), mustBig("123456789098765432101234567891"), mustBig("123456790098765432101234567891"))
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123456788"), mustBig("197530864202469135780246913575"))
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456789"), mustBig("197530864202469135780246913578"))
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, mustBig("999999999999999999998"), mustBig("98765432101234567890123456789"), mustBig("98765433101234567890123456787"))
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, mustBig("999998"), mustBig("-9999"), mustBig("989999"))
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, mustBig("1000000"), mustBig("-1000000"), mustBig("0"))
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123456787"), mustBig("197530864202469135780246913574"))
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, mustBig("123456789098765432101234567891"), mustBig("-999998"), mustBig("123456789098765432101233567893"))
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, mustBig("1000000000000000000"), mustBig("999997"), mustBig("1000000000000999997"))
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, mustBig("-999999"), mustBig("-98765432101234567890123456789"), mustBig("-98765432101234567890124456788"))
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, mustBig("-123456789098765432101234567890"), mustBig("-98"), mustBig("-123456789098765432101234567988"))
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, mustBig("9999"), mustBig("123456789098765432101234567889"), mustBig("123456789098765432101234577888"))
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, mustBig("9998"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123466785"))
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, mustBig("9998"), mustBig("-10000"), mustBig("-2"))
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, mustBig("-9999"), mustBig("-999997"), mustBig("-1009996"))
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, mustBig("1000000"), mustBig("-999998"), mustBig("2"))
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, mustBig("999997"), mustBig("999997"), mustBig("1999994"))
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, mustBig("999999"), mustBig("123456789098765432101234567891"), mustBig("123456789098765432101235567890"))
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, mustBig("-999999999999999999999"), mustBig("1000000000000000000000"), mustBig("1"))
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, mustBig("1"), mustBig("1"), mustBig("2"))
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, mustBig("999997"), mustBig("999999"), mustBig("1999996"))
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, mustBig("98765432101234567890123456789"), mustBig("10000"), mustBig("98765432101234567890123466789"))
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, mustBig("98765432101234567890123456790"), mustBig("-9999"), mustBig("98765432101234567890123446791"))
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, mustBig("9998"), mustBig("9998"), mustBig("19996"))
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, mustBig("-10000"), mustBig("-10000"), mustBig("-20000"))
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, mustBig("5"), mustBig("5"), mustBig("10"))
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, mustBig("-98765432101234567890123456788"), mustBig("999998"), mustBig("-98765432101234567890122456790"))
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, mustBig("999998"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890124456787"))
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, mustBig("10002"), mustBig("10001"), mustBig("20003"))
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, mustBig("-10000"), mustBig("1000000000000000000000"), mustBig("999999999999999990000"))
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, mustBig("-999997"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890122456792"))
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, mustBig("1000"), mustBig("-999997"), mustBig("-998997"))
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, mustBig("98765432101234567890123456791"), mustBig("-9999"), mustBig("98765432101234567890123446792"))
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, mustBig("-9999"), mustBig("10001"), mustBig("2"))
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, mustBig("-9999"), mustBig("-10001"), mustBig("-20000"))
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, mustBig("999999999999999999999"), mustBig("98765432101234567890123456788"), mustBig("98765433101234567890123456787"))
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, mustBig("-9999"), mustBig("-98765432101234567890123456789"), mustBig("-98765432101234567890123466788"))
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, mustBig("-999998"), mustBig("-98"), mustBig("-1000096"))
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, mustBig("999997"), mustBig("-9999"), mustBig("989998"))
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, mustBig("98765432101234567890123456788"), mustBig("6"), mustBig("98765432101234567890123456794"))
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, mustBig("123456789098765432101234567891"), mustBig("-10000"), mustBig("123456789098765432101234557891"))
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, mustBig("0"), mustBig("0"), mustBig("0"))
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, mustBig("98765432101234567890123456787"), mustBig("10001"), mustBig("98765432101234567890123466788"))
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, mustBig("5"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123456792"))
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, mustBig("-999999999999999999998"), mustBig("1000000000000000000000"), mustBig("2"))
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, mustBig("999999999999999999999"), mustBig("9997"), mustBig("1000000000000000009996"))
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, mustBig("1000000000000000000001"), mustBig("1000000000000000000000"), mustBig("2000000000000000000001"))
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, mustBig("98765432101234567890123456789"), mustBig("-1000000"), mustBig("98765432101234567890122456789"))
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, mustBig("1000000000000000000"), mustBig("999996"), mustBig("1000000000000999996"))
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, mustBig("-10000"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234577890"))
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, mustBig("-1000000000000000000000"), mustBig("98765432101234567890123456787"), mustBig("98765431101234567890123456787"))
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, mustBig("1"), mustBig("6"), mustBig("7"))
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, mustBig("999999"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890124456786"))
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, mustBig("-10000"), mustBig("-999998"), mustBig("-1009998"))
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, mustBig("98765432101234567890123456788"), mustBig("-999998"), mustBig("98765432101234567890122456790"))
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, mustBig("-1000000000000000000000"), mustBig("-1000000000000000000000"), mustBig("-2000000000000000000000"))
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, mustBig("10002"), mustBig("5"), mustBig("10007"))
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, mustBig("-98"), mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234567793"))
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, mustBig("10001"), mustBig("999998"), mustBig("1009999"))
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, mustBig("999997"), mustBig("1000000"), mustBig("1999997"))
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, mustBig("999999999999999999998"), mustBig("-10001"), mustBig("999999999999999989997"))
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, mustBig("-98"), mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456692"))
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, mustBig("-999999999999999999998"), mustBig("1000000000000000000001"), mustBig("3"))
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, mustBig("1000000"), mustBig("10001"), mustBig("1010001"))
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, mustBig("1000000000000000000002"), mustBig("1000000000000000000000"), mustBig("2000000000000000000002"))
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, mustBig("-1000000000000000000000"), mustBig("98765432101234567890123456786"), mustBig("98765431101234567890123456786"))
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, mustBig("10002"), mustBig("123456789098765432101234567889"), mustBig("123456789098765432101234577891"))
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, mustBig("10003"), mustBig("123456789098765432101234567889"), mustBig("123456789098765432101234577892"))
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, mustBig("7"), mustBig("-999997"), mustBig("-999990"))
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, mustBig("5"), mustBig("1000"), mustBig("1005"))
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123456788"), mustBig("-197530864202469135780246913576"))
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, mustBig("98765432101234567890123456789"), mustBig("-999998"), mustBig("98765432101234567890122456791"))
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, mustBig("-98"), mustBig("-999999"), mustBig("-1000097"))
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, mustBig("-9"), mustBig("-10"), mustBig("-19"))
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, mustBig("999998"), mustBig("999996"), mustBig("1999994"))
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, mustBig("-999998"), mustBig("9999"), mustBig("-989999"))
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, mustBig("-999998"), mustBig("-999999"), mustBig("-1999997"))
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, mustBig("-1000000000000000000000"), mustBig("10002"), mustBig("-999999999999999989998"))
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, mustBig("-98765432101234567890123456788"), mustBig("-123456789098765432101234567891"), mustBig("-222222221199999999991358024679"))
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, mustBig("999999999999999999998"), mustBig("-999997"), mustBig("999999999999999000001"))
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, mustBig("-9999"), mustBig("-10000"), mustBig("-19999"))
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, mustBig("98765432101234567890123456788"), mustBig("-999999999999999999999"), mustBig("98765431101234567890123456789"))
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, mustBig("-98765432101234567890123456789"), mustBig("-99"), mustBig("-98765432101234567890123456888"))
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, mustBig("-999996"), mustBig("-999996"), mustBig("-1999992"))
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, mustBig("999998"), mustBig("-999996"), mustBig("2"))
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, mustBig("-9999"), mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123466787"))
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, mustBig("123456789098765432101234567889"), mustBig("123456789098765432101234567889"), mustBig("246913578197530864202469135778"))
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, mustBig("999998"), mustBig("1002"), mustBig("1001000"))
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, mustBig("-999997"), mustBig("-10000"), mustBig("-1009997"))
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, mustBig("-999996"), mustBig("1000000000000000000"), mustBig("999999999999000004"))
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, mustBig("1"), mustBig("0"), mustBig("1"))
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, mustBig("-100"), mustBig("10000"), mustBig("9900"))
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, mustBig("98765432101234567890123456786"), mustBig("98765432101234567890123456789"), mustBig("197530864202469135780246913575"))
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, mustBig("123456789098765432101234567890"), mustBig("999999"), mustBig("123456789098765432101235567889"))
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, mustBig("9999"), mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123466787"))
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, mustBig("98765432101234567890123456786"), mustBig("98765432101234567890123456787"), mustBig("197530864202469135780246913573"))
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, mustBig("123456789098765432101234567891"), mustBig("999997"), mustBig("123456789098765432101235567888"))
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123456789"), mustBig("197530864202469135780246913577"))
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, mustBig("999999999999999999998"), mustBig("0"), mustBig("999999999999999999998"))
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, mustBig("98765432101234567890123456790"), mustBig("123456789098765432101234567891"), mustBig("222222221199999999991358024681"))
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, mustBig("98765432101234567890123456786"), mustBig("98765432101234567890123456788"), mustBig("197530864202469135780246913574"))
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234567890"), mustBig("246913578197530864202469135781"))
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, mustBig("123456789098765432101234567892"), mustBig("123456789098765432101234567891"), mustBig("246913578197530864202469135783"))
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, mustBig("123456789098765432101234567890"), mustBig("-100"), mustBig("123456789098765432101234567790"))
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, mustBig("-9999"), mustBig("999999999999999999999"), mustBig("999999999999999990000"))
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, mustBig("10001"), mustBig("9997"), mustBig("19998"))
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, mustBig("-10000"), mustBig("-999999"), mustBig("-1009999"))
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, mustBig("0"), mustBig("1"), mustBig("1"))
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, mustBig("1002"), mustBig("1002"), mustBig("2004"))
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, mustBig("10002"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123466789"))
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, mustBig("-100"), mustBig("-99"), mustBig("-199"))
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, mustBig("-99"), mustBig("1000"), mustBig("901"))
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, mustBig("1000000000000000000"), mustBig("5"), mustBig("1000000000000000005"))
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, mustBig("-123456789098765432101234567891"), mustBig("10001"), mustBig("-123456789098765432101234557890"))
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, mustBig("4"), mustBig("4"), mustBig("8"))
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, mustBig("5"), mustBig("999999999999999999998"), mustBig("1000000000000000000003"))
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, mustBig("10002"), mustBig("10002"), mustBig("20004"))
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, mustBig("1000001"), mustBig("-10001"), mustBig("990000"))
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, mustBig("-999998"), mustBig("-999998"), mustBig("-1999996"))
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, mustBig("10002"), mustBig("1000000000000000000"), mustBig("1000000000000010002"))
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, mustBig("9998"), mustBig("1000000000000000000000"), mustBig("1000000000000000009998"))
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, mustBig("999999999999999999998"), mustBig("98765432101234567890123456788"), mustBig("98765433101234567890123456786"))
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, mustBig("-100"), mustBig("6"), mustBig("-94"))
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, mustBig("9999"), mustBig("9999"), mustBig("19998"))
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, mustBig("999999999999999999997"), mustBig("0"), mustBig("999999999999999999997"))
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, mustBig("1001"), mustBig("999998"), mustBig("1000999"))
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, mustBig("98765432101234567890123456790"), mustBig("-98765432101234567890123456788"), mustBig("2"))
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, mustBig("-9999"), mustBig("1000000000000000000001"), mustBig("999999999999999990002"))
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, mustBig("98765432101234567890123456787"), mustBig("10000"), mustBig("98765432101234567890123466787"))
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, mustBig("98765432101234567890123456788"), mustBig("5"), mustBig("98765432101234567890123456793"))
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, mustBig("-9999"), mustBig("999999999999999999998"), mustBig("999999999999999989999"))
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, mustBig("98765432101234567890123456787"), mustBig("4"), mustBig("98765432101234567890123456791"))
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, mustBig("-10001"), mustBig("-999999"), mustBig("-1010000"))
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, mustBig("123456789098765432101234567891"), mustBig("98765432101234567890123456788"), mustBig("222222221199999999991358024679"))
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, mustBig("98765432101234567890123456786"), mustBig("98765432101234567890123456786"), mustBig("197530864202469135780246913572"))
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123456788"), mustBig("197530864202469135780246913576"))
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, mustBig("10000"), mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123466788"))
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, mustBig("999999999999999999996"), mustBig("999999999999999999997"), mustBig("1999999999999999999993"))
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, mustBig("-1000000"), mustBig("98765432101234567890123456788"), mustBig("98765432101234567890122456788"))
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, mustBig("-999997"), mustBig("-1000000"), mustBig("-1999997"))
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, mustBig("-10000"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123446789"))
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, mustBig("999999999999999999"), mustBig("1000000000000000000"), mustBig("1999999999999999999"))
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, mustBig("-1000000000000000000000"), mustBig("0"), mustBig("-1000000000000000000000"))
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, mustBig("1000000"), mustBig("5"), mustBig("1000005"))
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, mustBig("999999999999999999997"), mustBig("98765432101234567890123456788"), mustBig("98765433101234567890123456785"))
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, mustBig("999999999999999999"), mustBig("999999999999999999"), mustBig("1999999999999999998"))
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, mustBig("999999999999999999999"), mustBig("999999999999999999"), mustBig("1000999999999999999998"))
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, mustBig("98765432101234567890123456791"), mustBig("98765432101234567890123456790"), mustBig("197530864202469135780246913581"))
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, mustBig("-98765432101234567890123456788"), mustBig("999999999999999999999"), mustBig("-98765431101234567890123456789"))
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, mustBig("98765432101234567890123456791"), mustBig("999999999999999999999"), mustBig("98765433101234567890123456790"))
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, mustBig("123456789098765432101234567892"), mustBig("123456789098765432101234567890"), mustBig("246913578197530864202469135782"))
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, mustBig("-999999999999999999998"), mustBig("-123456789098765432101234567891"), mustBig("-123456790098765432101234567889"))
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, mustBig("-9999"), mustBig("999999999999999999997"), mustBig("999999999999999989998"))
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, mustBig("-999999999999999999999"), mustBig("98765432101234567890123456788"), mustBig("98765431101234567890123456789"))
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, mustBig("98765432101234567890123456790"), mustBig("-100"), mustBig("98765432101234567890123456690"))
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, mustBig("-999998"), mustBig("-9999"), mustBig("-1009997"))
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, mustBig("1000000000000000000"), mustBig("-10"), mustBig("999999999999999990"))
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, mustBig("98765432101234567890123456790"), mustBig("5"), mustBig("98765432101234567890123456795"))
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, mustBig("1000"), mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123457788"))
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, mustBig("-98765432101234567890123456788"), mustBig("98765432101234567890123456791"), mustBig("3"))
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, mustBig("-123456789098765432101234567891"), mustBig("9999"), mustBig("-123456789098765432101234557892"))
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, mustBig("-123456789098765432101234567891"), mustBig("10003"), mustBig("-123456789098765432101234557888"))
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, mustBig("123456789098765432101234567890"), mustBig("1000000"), mustBig("123456789098765432101235567890"))
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, mustBig("999998"), mustBig("1001"), mustBig("1000999"))
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, mustBig("1000000000000000000"), mustBig("-98765432101234567890123456788"), mustBig("-98765432100234567890123456788"))
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, mustBig("10003"), mustBig("10001"), mustBig("20004"))
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, mustBig("0"), mustBig("-999999999999999999999"), mustBig("-999999999999999999999"))
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, mustBig("999999999999999999"), mustBig("123456789098765432101234567892"), mustBig("123456789099765432101234567891"))
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, mustBig("98765432101234567890123456789"), mustBig("-999999999999999999998"), mustBig("98765431101234567890123456791"))
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456788"), mustBig("197530864202469135780246913577"))
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, mustBig("999999999999999999998"), mustBig("999999999999999999998"), mustBig("1999999999999999999996"))
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, mustBig("-1000000000000000000000"), mustBig("10003"), mustBig("-999999999999999989997"))
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, mustBig("-123456789098765432101234567891"), mustBig("98765432101234567890123456790"), mustBig("-24691356997530864211111111101"))
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, mustBig("123456789098765432101234567890"), mustBig("98765432101234567890123456788"), mustBig("222222221199999999991358024678"))
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, mustBig("-99"), mustBig("-98"), mustBig("-197"))
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, mustBig("4"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123456791"))
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, mustBig("-1000000"), mustBig("-999999"), mustBig("-1999999"))
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, mustBig("999997"), mustBig("1000000000000000000001"), mustBig("1000000000000000999998"))
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, mustBig("9998"), mustBig("123456789098765432101234567893"), mustBig("123456789098765432101234577891"))
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, mustBig("10003"), mustBig("5"), mustBig("10008"))
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, mustBig("9999"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123466786"))
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, mustBig("123456789098765432101234567890"), mustBig("123456789098765432101234567891"), mustBig("246913578197530864202469135781"))
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, mustBig("999999999999999999999"), mustBig("98765432101234567890123456790"), mustBig("98765433101234567890123456789"))
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, mustBig("-98765432101234567890123456788"), mustBig("-9"), mustBig("-98765432101234567890123456797"))
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, mustBig("1"), mustBig("7"), mustBig("8"))
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, mustBig("-97"), mustBig("-98"), mustBig("-195"))
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, mustBig("98765432101234567890123456786"), mustBig("98765432101234567890123456785"), mustBig("197530864202469135780246913571"))
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, mustBig("98765432101234567890123456789"), mustBig("1000000000000000000001"), mustBig("98765433101234567890123456790"))
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, mustBig("98765432101234567890123456790"), mustBig("-98765432101234567890123456789"), mustBig("1"))
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, mustBig("1001"), mustBig("-999996"), mustBig("-998995"))
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, mustBig("-99"), mustBig("-10"), mustBig("-109"))
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, mustBig("-999999"), mustBig("-999999"), mustBig("-1999998"))
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, mustBig("98765432101234567890123456787"), mustBig("-999997"), mustBig("98765432101234567890122456790"))
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, mustBig("999997"), mustBig("-999999999999999999999"), mustBig("-999999999999999000002"))
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, mustBig("98765432101234567890123456791"), mustBig("4"), mustBig("98765432101234567890123456795"))
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, mustBig("123456789098765432101234567891"), mustBig("98765432101234567890123456786"), mustBig("222222221199999999991358024677"))
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, mustBig("3"), mustBig("4"), mustBig("7"))
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, mustBig("-123456789098765432101234567891"), mustBig("-123456789098765432101234567891"), mustBig("-246913578197530864202469135782"))
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, mustBig("98765432101234567890123456790"), mustBig("-1000000"), mustBig("98765432101234567890122456790"))
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, mustBig("-97"), mustBig("10001"), mustBig("9904"))
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, mustBig("1000000000000000000"), mustBig("-10000"), mustBig("999999999999990000"))
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, mustBig("6"), mustBig("1000000000000000000"), mustBig("1000000000000000006"))
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, mustBig("999999999999999999998"), mustBig("-98765432101234567890123456788"), mustBig("-98765431101234567890123456790"))
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, mustBig("123456789098765432101234567893"), mustBig("123456789098765432101234567893"), mustBig("246913578197530864202469135786"))
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, mustBig("-999997"), mustBig("-999996"), mustBig("-1999993"))
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, mustBig("999999999999999999999"), mustBig("999999999999999999998"), mustBig("1999999999999999999997"))
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, mustBig("98765432101234567890123456790"), mustBig("-999999"), mustBig("98765432101234567890122456791"))
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, mustBig("999997"), mustBig("1001"), mustBig("1000998"))
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, mustBig("123456789098765432101234567891"), mustBig("4"), mustBig("123456789098765432101234567895"))
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, mustBig("-1000001"), mustBig("-999998"), mustBig("-1999999"))
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, mustBig("999999999999999999999"), mustBig("-999999999999999999998"), mustBig("1"))
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, mustBig("-10001"), mustBig("-9999"), mustBig("-20000"))
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, mustBig("1000001"), mustBig("1000001"), mustBig("2000002"))
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, mustBig("10001"), mustBig("10002"), mustBig("20003"))
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, mustBig("98765432101234567890123456790"), mustBig("1000000000000000000002"), mustBig("98765433101234567890123456792"))
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, mustBig("98765432101234567890123456790"), mustBig("123456789098765432101234567892"), mustBig("222222221199999999991358024682"))
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, mustBig("-999997"), mustBig("98765432101234567890123456788"), mustBig("98765432101234567890122456791"))
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, mustBig("1000001"), mustBig("123456789098765432101234567893"), mustBig("123456789098765432101235567894"))
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, mustBig("1002"), mustBig("-9999"), mustBig("-8997"))
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, mustBig("999996"), mustBig("999997"), mustBig("1999993"))
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, mustBig("98765432101234567890123456791"), mustBig("123456789098765432101234567891"), mustBig("222222221199999999991358024682"))
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456785"), mustBig("197530864202469135780246913575"))
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, mustBig("98765432101234567890123456791"), mustBig("-1000000"), mustBig("98765432101234567890122456791"))
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, mustBig("9997"), mustBig("-999999"), mustBig("-990002"))
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, mustBig("-98765432101234567890123456789"), mustBig("10001"), mustBig("-98765432101234567890123446788"))
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, mustBig("-999996"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890122456793"))
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, mustBig("-123456789098765432101234567891"), mustBig("98765432101234567890123456791"), mustBig("-24691356997530864211111111100"))
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, mustBig("0"), mustBig("999999999999999999997"), mustBig("999999999999999999997"))
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, mustBig("98765432101234567890123456787"), mustBig("999999999999999999999"), mustBig("98765433101234567890123456786"))
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, mustBig("-999999999999999999997"), mustBig("-999999999999999999998"), mustBig("-1999999999999999999995"))
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, mustBig("123456789098765432101234567891"), mustBig("98765432101234567890123456787"), mustBig("222222221199999999991358024678"))
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, mustBig("-1000002"), mustBig("-999999"), mustBig("-2000001"))
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, mustBig("-123456789098765432101234567892"), mustBig("98765432101234567890123456791"), mustBig("-24691356997530864211111111101"))
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, mustBig("1000000000000000000002"), mustBig("999999999999999999998"), mustBig("2000000000000000000000"))
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, mustBig("-999999999999999999999"), mustBig("-999999999999999999999"), mustBig("-1999999999999999999998"))
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, mustBig("-98"), mustBig("1000000000000000000"), mustBig("999999999999999902"))
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, mustBig("98765432101234567890123456791"), mustBig("-1000001"), mustBig("98765432101234567890122456790"))
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, mustBig("-98"), mustBig("1000001"), mustBig("999903"))
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, mustBig("999999999999999999998"), mustBig("-999999"), mustBig("999999999999998999999"))
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, mustBig("98765432101234567890123456788"), mustBig("999998"), mustBig("98765432101234567890124456786"))
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, mustBig("1000000"), mustBig("1000000000000000000002"), mustBig("1000000000000001000002"))
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, mustBig("1000"), mustBig("123456789098765432101234567891"), mustBig("123456789098765432101234568891"))
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, mustBig("1000"), mustBig("1001"), mustBig("2001"))
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, mustBig("-999997"), mustBig("98765432101234567890123456785"), mustBig("98765432101234567890122456788"))
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, mustBig("-10001"), mustBig("-1000002"), mustBig("-1010003"))
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, mustBig("999999999999999999998"), mustBig("1000001"), mustBig("1000000000000000999999"))
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, mustBig("-9"), mustBig("10000"), mustBig("9991"))
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, mustBig("-999999"), mustBig("-1000002"), mustBig("-2000001"))
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, mustBig("0"), mustBig("999999999999999999999"), mustBig("999999999999999999999"))
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, mustBig("98765432101234567890123456788"), mustBig("98765432101234567890123456791"), mustBig("197530864202469135780246913579"))
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, mustBig("1000000000000000000003"), mustBig("999999"), mustBig("1000000000000001000002"))
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, mustBig("9998"), mustBig("98765432101234567890123456786"), mustBig("98765432101234567890123466784"))
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, mustBig("123456789098765432101234567892"), mustBig("1000000000000000000003"), mustBig("123456790098765432101234567895"))
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, mustBig("-123456789098765432101234567890"), mustBig("98765432101234567890123456785"), mustBig("-24691356997530864211111111105"))
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, mustBig("-97"), mustBig("-99"), mustBig("-196"))
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, mustBig("-99"), mustBig("-100"), mustBig("-199"))
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, mustBig("-1000000000000000000000"), mustBig("-999999999999999999999"), mustBig("-1999999999999999999999"))
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, mustBig("123456789098765432101234567890"), mustBig("1"), mustBig("123456789098765432101234567891"))
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, mustBig("10002"), mustBig("123456789098765432101234567890"), mustBig("123456789098765432101234577892"))
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, mustBig("10002"), mustBig("10003"), mustBig("20005"))
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, mustBig("999999999999999999996"), mustBig("999998"), mustBig("1000000000000000999994"))
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, mustBig("999999999999999999998"), mustBig("999999999999999999999"), mustBig("1999999999999999999997"))
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, mustBig("9997"), mustBig("9997"), mustBig("19994"))
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, mustBig("999995"), mustBig("999996"), mustBig("1999991"))
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, mustBig("1000001"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890124456790"))
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, mustBig("-1000001"), mustBig("-1000002"), mustBig("-2000003"))
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, mustBig("-1000000000000000000000"), mustBig("10001"), mustBig("-999999999999999989999"))
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, mustBig("-98"), mustBig("-999998"), mustBig("-1000096"))
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, mustBig("-10000"), mustBig("999999999999999999999"), mustBig("999999999999999989999"))
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, mustBig("999999"), mustBig("-999999999999999999999"), mustBig("-999999999999999000000"))
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, mustBig("-999999999999999999997"), mustBig("1000000000000000000000"), mustBig("3"))
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, mustBig("-9999"), mustBig("98765432101234567890123456787"), mustBig("98765432101234567890123446788"))
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, mustBig("1000002"), mustBig("1000001"), mustBig("2000003"))
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, mustBig("3"), mustBig("1000000000000000000002"), mustBig("1000000000000000000005"))
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, mustBig("123456789098765432101234567889"), mustBig("98765432101234567890123456789"), mustBig("222222221199999999991358024678"))
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, mustBig("1000000000000000000003"), mustBig("-999999"), mustBig("999999999999999000004"))
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, mustBig("123456789098765432101234567891"), mustBig("1000000000000000000002"), mustBig("123456790098765432101234567893"))
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, mustBig("10003"), mustBig("10003"), mustBig("20006"))
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, mustBig("1000000000000000000003"), mustBig("1000000000000000000000"), mustBig("2000000000000000000003"))
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, mustBig("999999999999999999998"), mustBig("-1"), mustBig("999999999999999999997"))
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, mustBig("-98765432101234567890123456789"), mustBig("123456789098765432101234567890"), mustBig("24691356997530864211111111101"))
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, mustBig("1000"), mustBig("-100"), mustBig("900"))
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, mustBig("-999999"), mustBig("1000000000000000000"), mustBig("999999999999000001"))
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, mustBig("98765432101234567890123456792"), mustBig("-9999"), mustBig("98765432101234567890123446793"))
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, mustBig("123456789098765432101234567892"), mustBig("-10001"), mustBig("123456789098765432101234557891"))
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, mustBig("-1000000"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890122456789"))
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, mustBig("123456789098765432101234567893"), mustBig("-97"), mustBig("123456789098765432101234567796"))
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, mustBig("1000000000000000000002"), mustBig("-99"), mustBig("999999999999999999903"))
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, mustBig("1000000000000000000002"), mustBig("98765432101234567890123456791"), mustBig("98765433101234567890123456793"))
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, mustBig("1000000000000000000002"), mustBig("1000000000000000000002"), mustBig("2000000000000000000004"))
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, mustBig("-10000"), mustBig("-9999"), mustBig("-19999"))
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, mustBig("7"), mustBig("-999999999999999999997"), mustBig("-999999999999999999990"))
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, mustBig("123456789098765432101234567893"), mustBig("10000"), mustBig("123456789098765432101234577893"))
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, mustBig("5"), mustBig("-999999999999999999998"), mustBig("-999999999999999999993"))
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456790"), mustBig("197530864202469135780246913579"))
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, mustBig("1000002"), mustBig("-999999999999999999999"), mustBig("-999999999999998999997"))
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, mustBig("999999999999999999999"), mustBig("-999996"), mustBig("999999999999999000003"))
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, mustBig("1000000"), mustBig("1001"), mustBig("1001001"))
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, mustBig("-999999999999999999998"), mustBig("-999999999999999999997"), mustBig("-1999999999999999999995"))
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, mustBig("1"), mustBig("-999998"), mustBig("-999997"))
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, mustBig("-10"), mustBig("1000000000000000000002"), mustBig("999999999999999999992"))
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, mustBig("999996"), mustBig("1000000000000000000000"), mustBig("1000000000000000999996"))
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, mustBig("123456789098765432101234567894"), mustBig("-97"), mustBig("123456789098765432101234567797"))
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, mustBig("-999999999999999999997"), mustBig("-999999999999999999997"), mustBig("-1999999999999999999994"))
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, mustBig("-9999"), mustBig("-97"), mustBig("-10096"))
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, mustBig("-98765432101234567890123456789"), mustBig("10000"), mustBig("-98765432101234567890123446789"))
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, mustBig("98765432101234567890123456785"), mustBig("98765432101234567890123456786"), mustBig("197530864202469135780246913571"))
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, mustBig("10003"), mustBig("10002"), mustBig("20005"))
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, mustBig("10001"), mustBig("999999"), mustBig("1010000"))
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, mustBig("98765432101234567890123456788"), mustBig("-1000000000000000000000"), mustBig("98765431101234567890123456788"))
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, mustBig("1002"), mustBig("0"), mustBig("1002"))
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, mustBig("-1000000000000000000000"), mustBig("-1000002"), mustBig("-1000000000000001000002"))
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, mustBig("1000001"), mustBig("1000000"), mustBig("2000001"))
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, mustBig("-98"), mustBig("-99"), mustBig("-197"))
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, mustBig("-1"), mustBig("1"), mustBig("0"))
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, mustBig("2147483647"), mustBig("1"), mustBig("2147483648"))
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, mustBig("-2147483648"), mustBig("-1"), mustBig("-2147483649"))
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, mustBig("-5"), mustBig("7"), mustBig("2"))
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, mustBig("-68"), mustBig("-577"), mustBig("-645"))
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, mustBig("0"), mustBig("-10"), mustBig("-10"))
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, mustBig("-1000000"), mustBig("0"), mustBig("-1000000"))
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, mustBig("-9"), mustBig("-999999"), mustBig("-1000008"))
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, mustBig("1000000000000000000"), mustBig("-999999"), mustBig("999999999999000001"))
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, mustBig("98765432101234567890123456791"), mustBig("-999999"), mustBig("98765432101234567890122456792"))
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, mustBig("-98765432101234567890123456789"), mustBig("0"), mustBig("-98765432101234567890123456789"))
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, mustBig("123456789098765432101234567890"), mustBig("5"), mustBig("123456789098765432101234567895"))
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, mustBig("-123456789098765432101234567890"), mustBig("9999"), mustBig("-123456789098765432101234557891"))
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, mustBig("999999999999999999999"), mustBig("-999998"), mustBig("999999999999999000001"))
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, mustBig("1"), mustBig("1"), mustBig("2"))
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, mustBig("98765432101234567890123456791"), mustBig("98765432101234567890123456791"), mustBig("197530864202469135780246913582"))
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, mustBig("-999999"), mustBig("1000000000000000000000"), mustBig("999999999999999000001"))
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, mustBig("-2"), mustBig("0"), mustBig("-2"))
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, mustBig("-10"), mustBig("-9"), mustBig("-19"))
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, mustBig("123456789098765432101234567890"), mustBig("-999999"), mustBig("123456789098765432101233567891"))
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, mustBig("-1000000000000000000000"), mustBig("-1000000000000000000001"), mustBig("-2000000000000000000001"))
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, mustBig("-8"), mustBig("-10"), mustBig("-18"))
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, mustBig("-999998"), mustBig("-97"), mustBig("-1000095"))
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, mustBig("-999999"), mustBig("-9999"), mustBig("-1009998"))
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, mustBig("-999999"), mustBig("-9"), mustBig("-1000008"))
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, mustBig("-97"), mustBig("-999998"), mustBig("-1000095"))
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, mustBig("-9998"), mustBig("-9999"), mustBig("-19997"))
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, mustBig("-9"), mustBig("1000000000000000000"), mustBig("999999999999999991"))
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, mustBig("-8"), mustBig("-8"), mustBig("-16"))
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, mustBig("-1000000000000000000000"), mustBig("98765432101234567890123456790"), mustBig("98765431101234567890123456790"))
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, mustBig("1000000000000000000000"), mustBig("-1000000000000000000000"), mustBig("0"))
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, mustBig("-999998"), mustBig("1000000000000000000000"), mustBig("999999999999999000002"))
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, mustBig("-2"), mustBig("-1000000000000000000000"), mustBig("-1000000000000000000002"))
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, mustBig("123456789098765432101234567890"), mustBig("99"), mustBig("123456789098765432101234567989"))
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, mustBig("-1000000000000000000001"), mustBig("-1000000000000000000000"), mustBig("-2000000000000000000001"))
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, mustBig("99"), mustBig("2"), mustBig("101"))
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, mustBig("-9999"), mustBig("-2"), mustBig("-10001"))
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, mustBig("-97"), mustBig("-1000000"), mustBig("-1000097"))
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, mustBig("-98"), mustBig("-97"), mustBig("-195"))
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, mustBig("5"), mustBig("0"), mustBig("5"))
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, mustBig("1"), mustBig("-9999"), mustBig("-9998"))
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, mustBig("-999998"), mustBig("-9"), mustBig("-1000007"))
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, mustBig("10000"), mustBig("-1000000000000000000001"), mustBig("-999999999999999990001"))
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, mustBig("-98765432101234567890123456789"), mustBig("-100"), mustBig("-98765432101234567890123456889"))
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, mustBig("98765432101234567890123456791"), mustBig("-1"), mustBig("98765432101234567890123456790"))
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, mustBig("0"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567890"))
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, mustBig("10000"), mustBig("-1000000"), mustBig("-990000"))
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, mustBig("-9"), mustBig("9999"), mustBig("9990"))
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, mustBig("-9998"), mustBig("1000"), mustBig("-8998"))
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, mustBig("-99"), mustBig("-1"), mustBig("-100"))
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, mustBig("10000"), mustBig("-999999"), mustBig("-989999"))
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, mustBig("-9"), mustBig("-9"), mustBig("-18"))
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, mustBig("1000000000000000000000"), mustBig("5"), mustBig("1000000000000000000005"))
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, mustBig("-97"), mustBig("-97"), mustBig("-194"))
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, mustBig("-1000000000000000000000"), mustBig("-9"), mustBig("-1000000000000000000009"))
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, mustBig("-123456789098765432101234567890"), mustBig("10000"), mustBig("-123456789098765432101234557890"))
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, mustBig("-2"), mustBig("-1000000"), mustBig("-1000002"))
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, mustBig("-123456789098765432101234567890"), mustBig("-100"), mustBig("-123456789098765432101234567990"))
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, mustBig("-99"), mustBig("-2"), mustBig("-101"))
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, mustBig("-999998"), mustBig("999999999999999999999"), mustBig("999999999999999000001"))
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, mustBig("1000000000000000000000"), mustBig("-9999"), mustBig("999999999999999990001"))
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, mustBig("-1000000"), mustBig("98765432101234567890123456791"), mustBig("98765432101234567890122456791"))
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, mustBig("-9999"), mustBig("-9998"), mustBig("-19997"))
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, mustBig("-2"), mustBig("-999999"), mustBig("-1000001"))
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, mustBig("9999"), mustBig("-1000000000000000000000"), mustBig("-999999999999999990001"))
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, mustBig("5"), mustBig("-1000000"), mustBig("-999995"))
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, mustBig("-9998"), mustBig("-999999999999999999999"), mustBig("-1000000000000000009997"))
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, mustBig("1000"), mustBig("9999"), mustBig("10999"))
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, mustBig("-999999"), mustBig("999999999999999999999"), mustBig("999999999999999000000"))
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, mustBig("0"), mustBig("-999999999999999999998"), mustBig("-999999999999999999998"))
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, mustBig("-999999"), mustBig("-1000000000000000000000"), mustBig("-1000000000000000999999"))
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, mustBig("98765432101234567890123456789"), mustBig("-8"), mustBig("98765432101234567890123456781"))
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, mustBig("2"), mustBig("-8"), mustBig("-6"))
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, mustBig("99"), mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123456689"))
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, mustBig("99"), mustBig("-1000000"), mustBig("-999901"))
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, mustBig("98765432101234567890123456790"), mustBig("1000000000000000000000"), mustBig("98765433101234567890123456790"))
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, mustBig("1000000"), mustBig("-100"), mustBig("999900"))
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, mustBig("-999998"), mustBig("-10"), mustBig("-1000008"))
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, mustBig("999999999999999999999"), mustBig("-999997"), mustBig("999999999999999000002"))
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, mustBig("1000001"), mustBig("-97"), mustBig("999904"))
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, mustBig("1"), mustBig("-99"), mustBig("-98"))
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, mustBig("98765432101234567890123456790"), mustBig("-97"), mustBig("98765432101234567890123456693"))
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, mustBig("66"), mustBig("-1000000000000000000000"), mustBig("-999999999999999999934"))
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, mustBig("-99"), mustBig("1000000"), mustBig("999901"))
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, mustBig("-10"), mustBig("9999"), mustBig("9989"))
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, mustBig("2"), mustBig("1"), mustBig("3"))
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, mustBig("-2"), mustBig("-10"), mustBig("-12"))
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, mustBig("-8"), mustBig("-9999"), mustBig("-10007"))
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, mustBig("-1000000"), mustBig("-1000000"), mustBig("-2000000"))
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, mustBig("-999999999999999999999"), mustBig("1"), mustBig("-999999999999999999998"))
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, mustBig("1000001"), mustBig("-999998"), mustBig("3"))
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, mustBig("5"), mustBig("-100"), mustBig("-95"))
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, mustBig("66"), mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456856"))
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, mustBig("98765432101234567890123456789"), mustBig("4"), mustBig("98765432101234567890123456793"))
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, mustBig("4"), mustBig("5"), mustBig("9"))
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, mustBig("-101"), mustBig("1000"), mustBig("899"))
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, mustBig("-11"), mustBig("-10"), mustBig("-21"))
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, mustBig("5"), mustBig("1000000"), mustBig("1000005"))
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, mustBig("1000000000000000000000"), mustBig("1000000000000000000"), mustBig("1001000000000000000000"))
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, mustBig("9999"), mustBig("999999999999999999998"), mustBig("1000000000000000009997"))
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, mustBig("-9999"), mustBig("-8"), mustBig("-10007"))
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, mustBig("-98"), mustBig("-98"), mustBig("-196"))
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, mustBig("-98765432101234567890123456789"), mustBig("2"), mustBig("-98765432101234567890123456787"))
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, mustBig("-1000000"), mustBig("-9999"), mustBig("-1009999"))
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, mustBig("-99"), mustBig("0"), mustBig("-99"))
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, mustBig("-9"), mustBig("-11"), mustBig("-20"))
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, mustBig("1000000000000000000000"), mustBig("1000000000000000001"), mustBig("1001000000000000000001"))
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, mustBig("4"), mustBig("-1000000000000000000000"), mustBig("-999999999999999999996"))
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, mustBig("9998"), mustBig("9999"), mustBig("19997"))
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, mustBig("-98765432101234567890123456789"), mustBig("66"), mustBig("-98765432101234567890123456723"))
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, mustBig("-10"), mustBig("-97"), mustBig("-107"))
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, mustBig("99"), mustBig("99"), mustBig("198"))
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, mustBig("0"), mustBig("9998"), mustBig("9998"))
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, mustBig("-99"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567989"))
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, mustBig("-103"), mustBig("1000"), mustBig("897"))
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, mustBig("9999"), mustBig("1000000000000000000001"), mustBig("1000000000000000010000"))
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, mustBig("-9999"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234577889"))
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, mustBig("-999999999999999999999"), mustBig("-99"), mustBig("-1000000000000000000098"))
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, mustBig("-8"), mustBig("-123456789098765432101234567889"), mustBig("-123456789098765432101234567897"))
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, mustBig("-2"), mustBig("1"), mustBig("-1"))
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, mustBig("-123456789098765432101234567890"), mustBig("-99"), mustBig("-123456789098765432101234567989"))
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, mustBig("-1000000000000000000001"), mustBig("-98765432101234567890123456789"), mustBig("-98765433101234567890123456790"))
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, mustBig("-999999"), mustBig("-11"), mustBig("-1000010"))
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, mustBig("-101"), mustBig("-9"), mustBig("-110"))
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, mustBig("-10"), mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123456798"))
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, mustBig("-100"), mustBig("-1"), mustBig("-101"))
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, mustBig("1000000000000000000"), mustBig("-9"), mustBig("999999999999999991"))
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, mustBig("1000001"), mustBig("-2"), mustBig("999999"))
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, mustBig("-11"), mustBig("-999999999999999999998"), mustBig("-1000000000000000000009"))
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, mustBig("1000000000000000000000"), mustBig("4"), mustBig("1000000000000000000004"))
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, mustBig("-999996"), mustBig("-999995"), mustBig("-1999991"))
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, mustBig("-98"), mustBig("-9"), mustBig("-107"))
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, mustBig("9999"), mustBig("-10"), mustBig("9989"))
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, mustBig("-1"), mustBig("0"), mustBig("-1"))
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, mustBig("-98765432101234567890123456789"), mustBig("-98765432101234567890123456789"), mustBig("-197530864202469135780246913578"))
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, mustBig("99"), mustBig("-99"), mustBig("0"))
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, mustBig("-999997"), mustBig("-10"), mustBig("-1000007"))
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, mustBig("-10"), mustBig("-999999999999999999999"), mustBig("-1000000000000000000009"))
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, mustBig("1000000000000000001"), mustBig("-11"), mustBig("999999999999999990"))
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, mustBig("1000000000000000000"), mustBig("-999997"), mustBig("999999999999000003"))
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, mustBig("2"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456791"))
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, mustBig("-999999"), mustBig("-10000"), mustBig("-1009999"))
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, mustBig("-999997"), mustBig("1000001"), mustBig("4"))
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, mustBig("-2"), mustBig("-102"), mustBig("-104"))
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, mustBig("1000001"), mustBig("-98"), mustBig("999903"))
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, mustBig("-99"), mustBig("1"), mustBig("-98"))
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, mustBig("66"), mustBig("2"), mustBig("68"))
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, mustBig("-98"), mustBig("-1000000"), mustBig("-1000098"))
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, mustBig("-97"), mustBig("-999997"), mustBig("-1000094"))
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, mustBig("-1000000"), mustBig("-10000"), mustBig("-1010000"))
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, mustBig("1000000000000000001"), mustBig("-99"), mustBig("999999999999999902"))
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, mustBig("-8"), mustBig("1000000000000000001"), mustBig("999999999999999993"))
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, mustBig("2"), mustBig("2"), mustBig("4"))
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, mustBig("1000001"), mustBig("-11"), mustBig("999990"))
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, mustBig("-99"), mustBig("1000000000000000001"), mustBig("999999999999999902"))
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, mustBig("-1000000000000000000001"), mustBig("-1000000000000000000001"), mustBig("-2000000000000000000002"))
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, mustBig("-9997"), mustBig("1000"), mustBig("-8997"))
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, mustBig("69"), mustBig("70"), mustBig("139"))
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, mustBig("98765432101234567890123456791"), mustBig("-100"), mustBig("98765432101234567890123456691"))
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, mustBig("98765432101234567890123456790"), mustBig("-9"), mustBig("98765432101234567890123456781"))
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, mustBig("-97"), mustBig("-999999999999999999999"), mustBig("-1000000000000000000096"))
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, mustBig("999999999999999999998"), mustBig("2"), mustBig("1000000000000000000000"))
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, mustBig("-9"), mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123456797"))
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, mustBig("-999999"), mustBig("999999999999999999"), mustBig("999999999999000000"))
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, mustBig("-2"), mustBig("-103"), mustBig("-105"))
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, mustBig("-1000000"), mustBig("1000000000000000000000"), mustBig("999999999999999000000"))
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, mustBig("1000000000000000000"), mustBig("-999996"), mustBig("999999999999000004"))
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, mustBig("4"), mustBig("-98"), mustBig("-94"))
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, mustBig("67"), mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456857"))
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, mustBig("-999999999999999999999"), mustBig("-1000000000000000000001"), mustBig("-2000000000000000000000"))
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, mustBig("10000"), mustBig("9999"), mustBig("19999"))
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, mustBig("999999999999999999998"), mustBig("-100"), mustBig("999999999999999999898"))
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, mustBig("98765432101234567890123456790"), mustBig("9998"), mustBig("98765432101234567890123466788"))
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, mustBig("71"), mustBig("71"), mustBig("142"))
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, mustBig("99"), mustBig("-9999"), mustBig("-9900"))
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, mustBig("-999999"), mustBig("-10"), mustBig("-1000009"))
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, mustBig("-98765432101234567890123456790"), mustBig("-123456789098765432101234567890"), mustBig("-222222221199999999991358024680"))
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, mustBig("-10"), mustBig("98765432101234567890123456791"), mustBig("98765432101234567890123456781"))
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, mustBig("-1000000"), mustBig("999999999999999999999"), mustBig("999999999999998999999"))
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, mustBig("1"), mustBig("-999999"), mustBig("-999998"))
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, mustBig("98765432101234567890123456791"), mustBig("6"), mustBig("98765432101234567890123456797"))
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, mustBig("-100"), mustBig("999999999999999999998"), mustBig("999999999999999999898"))
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, mustBig("2"), mustBig("4"), mustBig("6"))
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, mustBig("-96"), mustBig("-97"), mustBig("-193"))
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, mustBig("-999997"), mustBig("-98"), mustBig("-1000095"))
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, mustBig("-100"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567990"))
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, mustBig("99"), mustBig("98"), mustBig("197"))
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, mustBig("70"), mustBig("-999999"), mustBig("-999929"))
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, mustBig("999999"), mustBig("-100"), mustBig("999899"))
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, mustBig("-123456789098765432101234567891"), mustBig("999999999999999999998"), mustBig("-123456788098765432101234567893"))
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, mustBig("-123456789098765432101234567890"), mustBig("-101"), mustBig("-123456789098765432101234567991"))
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, mustBig("-11"), mustBig("-2"), mustBig("-13"))
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, mustBig("-98"), mustBig("-96"), mustBig("-194"))
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, mustBig("-1"), mustBig("-101"), mustBig("-102"))
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, mustBig("-9997"), mustBig("-1000000"), mustBig("-1009997"))
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, mustBig("99"), mustBig("-10000"), mustBig("-9901"))
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, mustBig("1000000000000000000"), mustBig("-1000000000000000000000"), mustBig("-999000000000000000000"))
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, mustBig("-999999"), mustBig("-1000000"), mustBig("-1999999"))
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, mustBig("-123456789098765432101234567889"), mustBig("-2"), mustBig("-123456789098765432101234567891"))
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, mustBig("69"), mustBig("1000000000000000000000"), mustBig("1000000000000000000069"))
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, mustBig("-101"), mustBig("-101"), mustBig("-202"))
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, mustBig("-98765432101234567890123456789"), mustBig("-97"), mustBig("-98765432101234567890123456886"))
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, mustBig("999999999999999999"), mustBig("98765432101234567890123456789"), mustBig("98765432102234567890123456788"))
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, mustBig("10000"), mustBig("999999999999999999"), mustBig("1000000000000009999"))
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, mustBig("-103"), mustBig("-103"), mustBig("-206"))
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, mustBig("-101"), mustBig("-999999999999999999999"), mustBig("-1000000000000000000100"))
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, mustBig("98765432101234567890123456790"), mustBig("-1000000000000000000000"), mustBig("98765431101234567890123456790"))
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, mustBig("1000000"), mustBig("-999997"), mustBig("3"))
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, mustBig("66"), mustBig("66"), mustBig("132"))
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, mustBig("-123456789098765432101234567890"), mustBig("1000000000000000000"), mustBig("-123456789097765432101234567890"))
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, mustBig("98765432101234567890123456790"), mustBig("0"), mustBig("98765432101234567890123456790"))
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, mustBig("-1000000000000000000001"), mustBig("-999999"), mustBig("-1000000000000001000000"))
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, mustBig("-999998"), mustBig("-8"), mustBig("-1000006"))
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, mustBig("6"), mustBig("-123456789098765432101234567891"), mustBig("-123456789098765432101234567885"))
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, mustBig("1000000000000000000000"), mustBig("69"), mustBig("1000000000000000000069"))
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, mustBig("67"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456856"))
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, mustBig("67"), mustBig("-99"), mustBig("-32"))
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, mustBig("999999999999999999998"), mustBig("-123456789098765432101234567891"), mustBig("-123456788098765432101234567893"))
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, mustBig("-98765432101234567890123456790"), mustBig("1000000000000000000"), mustBig("-98765432100234567890123456790"))
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, mustBig("-2"), mustBig("4"), mustBig("2"))
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, mustBig("1"), mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456791"))
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, mustBig("-99"), mustBig("9999"), mustBig("9900"))
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, mustBig("-98765432101234567890123456790"), mustBig("-9999"), mustBig("-98765432101234567890123466789"))
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, mustBig("123456789098765432101234567890"), mustBig("-1000000000000000000000"), mustBig("123456788098765432101234567890"))
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, mustBig("-999999999999999999998"), mustBig("-999999999999999999999"), mustBig("-1999999999999999999997"))
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, mustBig("-102"), mustBig("1000000000000000000000"), mustBig("999999999999999999898"))
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, mustBig("-98765432101234567890123456788"), mustBig("-999998"), mustBig("-98765432101234567890124456786"))
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, mustBig("66"), mustBig("1000000000000000000"), mustBig("1000000000000000066"))
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, mustBig("99"), mustBig("10000"), mustBig("10099"))
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, mustBig("-100"), mustBig("9998"), mustBig("9898"))
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, mustBig("1000000000000000000000"), mustBig("-1000000000000000000001"), mustBig("-1"))
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, mustBig("1000000"), mustBig("999999999999999999999"), mustBig("1000000000000000999999"))
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, mustBig("100"), mustBig("-999999"), mustBig("-999899"))
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, mustBig("-9998"), mustBig("999"), mustBig("-8999"))
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, mustBig("-9996"), mustBig("-10"), mustBig("-10006"))
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, mustBig("6"), mustBig("1"), mustBig("7"))
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, mustBig("999999999999999999998"), mustBig("-8"), mustBig("999999999999999999990"))
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, mustBig("-98765432101234567890123456789"), mustBig("98765432101234567890123456789"), mustBig("0"))
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, mustBig("9998"), mustBig("999999999999999999998"), mustBig("1000000000000000009996"))
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, mustBig("5"), mustBig("-9996"), mustBig("-9991"))
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, mustBig("4"), mustBig("999999999999999999"), mustBig("1000000000000000003"))
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, mustBig("-8"), mustBig("-999998"), mustBig("-1000006"))
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, mustBig("-11"), mustBig("-999996"), mustBig("-1000007"))
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, mustBig("-10"), mustBig("-2"), mustBig("-12"))
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, mustBig("-999999999999999999998"), mustBig("-10"), mustBig("-1000000000000000000008"))
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, mustBig("5"), mustBig("-3"), mustBig("2"))
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, mustBig("-10"), mustBig("-100"), mustBig("-110"))
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, mustBig("-999999999999999999997"), mustBig("-999999999999999999999"), mustBig("-1999999999999999999996"))
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, mustBig("1000"), mustBig("-9"), mustBig("991"))
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, mustBig("-9997"), mustBig("-9998"), mustBig("-19995"))
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, mustBig("-10001"), mustBig("70"), mustBig("-9931"))
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, mustBig("0"), mustBig("-98765432101234567890123456789"), mustBig("-98765432101234567890123456789"))
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, mustBig("-2"), mustBig("-1"), mustBig("-3"))
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, mustBig("-999999999999999999998"), mustBig("-9999"), mustBig("-1000000000000000009997"))
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, mustBig("69"), mustBig("69"), mustBig("138"))
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, mustBig("69"), mustBig("99"), mustBig("168"))
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, mustBig("98765432101234567890123456789"), mustBig("-999999"), mustBig("98765432101234567890122456790"))
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, mustBig("6"), mustBig("-1000000000000000000001"), mustBig("-999999999999999999995"))
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, mustBig("2"), mustBig("-2"), mustBig("0"))
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, mustBig("-8"), mustBig("-3"), mustBig("-11"))
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, mustBig("-99"), mustBig("-9999"), mustBig("-10098"))
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, mustBig("1"), mustBig("-2"), mustBig("-1"))
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, mustBig("-98765432101234567890123456790"), mustBig("-98765432101234567890123456790"), mustBig("-197530864202469135780246913580"))
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, mustBig("9999"), mustBig("-11"), mustBig("9988"))
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, mustBig("70"), mustBig("70"), mustBig("140"))
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, mustBig("70"), mustBig("999"), mustBig("1069"))
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, mustBig("1000000"), mustBig("0"), mustBig("1000000"))
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, mustBig("-98765432101234567890123456790"), mustBig("1000001"), mustBig("-98765432101234567890122456789"))
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, mustBig("-1000000"), mustBig("-999998"), mustBig("-1999998"))
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, mustBig("-100"), mustBig("66"), mustBig("-34"))
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, mustBig("1000000000000000000"), mustBig("-12"), mustBig("999999999999999988"))
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, mustBig("-9998"), mustBig("-9997"), mustBig("-19995"))
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, mustBig("98"), mustBig("98"), mustBig("196"))
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, mustBig("-999998"), mustBig("99"), mustBig("-999899"))
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, mustBig("-99"), mustBig("-1000000000000000000000"), mustBig("-1000000000000000000099"))
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, mustBig("99"), mustBig("10001"), mustBig("10100"))
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, mustBig("4"), mustBig("1000"), mustBig("1004"))
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, mustBig("-999999"), mustBig("-999999999999999999999"), mustBig("-1000000000000000999998"))
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, mustBig("999999999999999999999"), mustBig("-1"), mustBig("999999999999999999998"))
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, mustBig("97"), mustBig("1"), mustBig("98"))
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, mustBig("-98765432101234567890123456791"), mustBig("5"), mustBig("-98765432101234567890123456786"))
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, mustBig("-10002"), mustBig("5"), mustBig("-9997"))
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, mustBig("-1000000000000000000001"), mustBig("-97"), mustBig("-1000000000000000000098"))
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, mustBig("1000"), mustBig("5"), mustBig("1005"))
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, mustBig("-123456789098765432101234567891"), mustBig("-123456789098765432101234567890"), mustBig("-246913578197530864202469135781"))
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, mustBig("-9999"), mustBig("1000000000000000000000"), mustBig("999999999999999990001"))
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, mustBig("999999999999999999998"), mustBig("3"), mustBig("1000000000000000000001"))
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, mustBig("-9998"), mustBig("-9998"), mustBig("-19996"))
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, mustBig("-1000000000000000000001"), mustBig("1"), mustBig("-1000000000000000000000"))
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, mustBig("-10000"), mustBig("-9"), mustBig("-10009"))
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, mustBig("97"), mustBig("96"), mustBig("193"))
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, mustBig("-98765432101234567890123456788"), mustBig("2"), mustBig("-98765432101234567890123456786"))
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, mustBig("2"), mustBig("97"), mustBig("99"))
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, mustBig("98765432101234567890123456791"), mustBig("1000000"), mustBig("98765432101234567890124456791"))
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, mustBig("1000000000000000000000"), mustBig("1000001"), mustBig("1000000000000001000001"))
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, mustBig("1000001"), mustBig("-123456789098765432101234567889"), mustBig("-123456789098765432101233567888"))
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, mustBig("6"), mustBig("6"), mustBig("12"))
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, mustBig("-1000000000000000000000"), mustBig("-101"), mustBig("-1000000000000000000101"))
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, mustBig("-999995"), mustBig("-999995"), mustBig("-1999990"))
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, mustBig("-1000000"), mustBig("999999999999999999"), mustBig("999999999998999999"))
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, mustBig("-123456789098765432101234567891"), mustBig("-999999999999999999999"), mustBig("-123456790098765432101234567890"))
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, mustBig("-1000000"), mustBig("123456789098765432101234567890"), mustBig("123456789098765432101233567890"))
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, mustBig("-98765432101234567890123456790"), mustBig("-9"), mustBig("-98765432101234567890123456799"))
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, mustBig("-100"), mustBig("1"), mustBig("-99"))
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, mustBig("-96"), mustBig("70"), mustBig("-26"))
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, mustBig("-999995"), mustBig("-98765432101234567890123456790"), mustBig("-98765432101234567890124456785"))
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, mustBig("1000000000000000001"), mustBig("1000000000000000001"), mustBig("2000000000000000002"))
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, mustBig("-999997"), mustBig("-8"), mustBig("-1000005"))
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, mustBig("1"), mustBig("-999999999999999999999"), mustBig("-999999999999999999998"))
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, mustBig("1"), mustBig("-9"), mustBig("-8"))
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, mustBig("67"), mustBig("67"), mustBig("134"))
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, mustBig("-3"), mustBig("1000001"), mustBig("999998"))
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, mustBig("69"), mustBig("98"), mustBig("167"))
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, mustBig("1000000000000000001"), mustBig("-98765432101234567890123456788"), mustBig("-98765432100234567890123456787"))
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, mustBig("-98765432101234567890123456790"), mustBig("0"), mustBig("-98765432101234567890123456790"))
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, mustBig("-999998"), mustBig("1000"), mustBig("-998998"))
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, mustBig("-96"), mustBig("-999998"), mustBig("-1000094"))
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, mustBig("-1000000000000000000002"), mustBig("-1000000000000000000002"), mustBig("-2000000000000000000004"))
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, mustBig("-1000000000000000000001"), mustBig("-9999"), mustBig("-1000000000000000010000"))
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, mustBig("-999999999999999999999"), mustBig("97"), mustBig("-999999999999999999902"))
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, mustBig("-999999999999999999999"), mustBig("-9997"), mustBig("-1000000000000000009996"))
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, mustBig("-1000000"), mustBig("-1000001"), mustBig("-2000001"))
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, mustBig("-100"), mustBig("96"), mustBig("-4"))
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, mustBig("66"), mustBig("-9996"), mustBig("-9930"))
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, mustBig("-999997"), mustBig("9999"), mustBig("-989998"))
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, mustBig("-9"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567899"))
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, mustBig("99"), mustBig("-10001"), mustBig("-9902"))
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, mustBig("-123456789098765432101234567889"), mustBig("-100"), mustBig("-123456789098765432101234567989"))
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, mustBig("5"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567885"))
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, mustBig("-8"), mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123456796"))
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, mustBig("-11"), mustBig("-9"), mustBig("-20"))
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, mustBig("-123456789098765432101234567891"), mustBig("-98765432101234567890123456789"), mustBig("-222222221199999999991358024680"))
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, mustBig("-9"), mustBig("-98"), mustBig("-107"))
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, mustBig("-10001"), mustBig("1000"), mustBig("-9001"))
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, mustBig("-999998"), mustBig("-1000000000000000000002"), mustBig("-1000000000000001000000"))
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, mustBig("999999999999999999998"), mustBig("-10"), mustBig("999999999999999999988"))
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, mustBig("-999999"), mustBig("-1"), mustBig("-1000000"))
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, mustBig("-123456789098765432101234567891"), mustBig("96"), mustBig("-123456789098765432101234567795"))
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, mustBig("-2"), mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456788"))
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, mustBig("-12"), mustBig("-12"), mustBig("-24"))
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, mustBig("-8"), mustBig("1000000000000000000000"), mustBig("999999999999999999992"))
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, mustBig("-100"), mustBig("-9999"), mustBig("-10099"))
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, mustBig("97"), mustBig("-10"), mustBig("87"))
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, mustBig("66"), mustBig("98765432101234567890123456789"), mustBig("98765432101234567890123456855"))
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, mustBig("-100"), mustBig("-9997"), mustBig("-10097"))
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, mustBig("-2"), mustBig("-98765432101234567890123456788"), mustBig("-98765432101234567890123456790"))
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, mustBig("9998"), mustBig("-98"), mustBig("9900"))
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, mustBig("-999999999999999999999"), mustBig("100"), mustBig("-999999999999999999899"))
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, mustBig("-1000000"), mustBig("-1000000000000000000000"), mustBig("-1000000000000001000000"))
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, mustBig("2"), mustBig("-999997"), mustBig("-999995"))
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, mustBig("98765432101234567890123456791"), mustBig("-1000000000000000000001"), mustBig("98765431101234567890123456790"))
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, mustBig("-9996"), mustBig("-1000001"), mustBig("-1009997"))
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, mustBig("3"), mustBig("-101"), mustBig("-98"))
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, mustBig("-123456789098765432101234567890"), mustBig("1000"), mustBig("-123456789098765432101234566890"))
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, mustBig("123456789098765432101234567890"), mustBig("98765432101234567890123456790"), mustBig("222222221199999999991358024680"))
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, mustBig("-11"), mustBig("2"), mustBig("-9"))
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, mustBig("-10001"), mustBig("-10000"), mustBig("-20001"))
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, mustBig("-999999999999999999999"), mustBig("-999995"), mustBig("-1000000000000000999994"))
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, mustBig("-1000000"), mustBig("-101"), mustBig("-1000101"))
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, mustBig("99"), mustBig("-9998"), mustBig("-9899"))
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, mustBig("-11"), mustBig("-11"), mustBig("-22"))
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, mustBig("-103"), mustBig("-123456789098765432101234567890"), mustBig("-123456789098765432101234567993"))
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, mustBig("999999999999999999998"), mustBig("-1000000"), mustBig("999999999999998999998"))
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, mustBig("-9997"), mustBig("-98765432101234567890123456791"), mustBig("-98765432101234567890123466788"))
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, mustBig("98765432101234567890123456789"), mustBig("-98"), mustBig("98765432101234567890123456691"))
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, mustBig("-98765432101234567890123456791"), mustBig("69"), mustBig("-98765432101234567890123456722"))
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, mustBig("4"), mustBig("-999996"), mustBig("-999992"))
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, mustBig("-99"), mustBig("999999999999999999998"), mustBig("999999999999999999899"))
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, mustBig("-123456789098765432101234567890"), mustBig("5"), mustBig("-123456789098765432101234567885"))
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, mustBig("99"), mustBig("100"), mustBig("199"))
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, mustBig("-99"), mustBig("-9996"), mustBig("-10095"))
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, mustBig("998"), mustBig("-10002"), mustBig("-9004"))
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, mustBig("-123456789098765432101234567889"), mustBig("999999999999999999999"), mustBig("-123456788098765432101234567890"))
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, mustBig("98765432101234567890123456791"), mustBig("1000000000000000000000"), mustBig("98765433101234567890123456791"))
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, mustBig("98765432101234567890123456790"), mustBig("98765432101234567890123456791"), mustBig("197530864202469135780246913581"))
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, mustBig("-999999"), mustBig("98765432101234567890123456791"), mustBig("98765432101234567890122456792"))
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, mustBig("9998"), mustBig("-100"), mustBig("9898"))
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, mustBig("4"), mustBig("2"), mustBig("6"))
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, mustBig("-98765432101234567890123456791"), mustBig("-98765432101234567890123456791"), mustBig("-197530864202469135780246913582"))
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, mustBig("97"), mustBig("-999999"), mustBig("-999902"))
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, mustBig("999999999999999998"), mustBig("999999999999999998"), mustBig("1999999999999999996"))
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, mustBig("999"), mustBig("-1000000"), mustBig("-999001"))
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, mustBig("999999"), mustBig("-999999999999999999998"), mustBig("-999999999999998999999"))
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, mustBig("98765432101234567890123456791"), mustBig("-98765432101234567890123456788"), mustBig("3"))
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
}
