package solution

import (
	"math"
	"testing"
	"math/big"
)

var _ = math.Copysign

func parseBig(t *testing.T, c int, s string) *big.Int {
	t.Helper()
	v, ok := new(big.Int).SetString(s, 10)
	if !ok {
		t.Fatalf("case %d: invalid integer %q in the test", c, s)
	}
	return v
}

func check(t *testing.T, c int, n string, expected string) {
	t.Helper()
	want := parseBig(t, c, expected)
	got := Digits(parseBig(t, c, n))
	if got == nil || got.Cmp(want) != 0 {
		t.Fatalf("case %d: Digits(%s) = %v, expected %v", c, n, got, want)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "5", "5")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "54", "5")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "120", "1")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "5014", "5")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "98765", "315")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "5576543", "2625")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "2468", "0")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "951", "45")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "246", "0")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "135797531", "99225")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "888", "0")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "182135", "15")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "703", "21")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "999", "729")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "111", "1")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "1001", "1")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "3", "3")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "952", "45")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "889", "9")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "998", "81")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "2", "0")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "182136", "3")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "25", "5")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "701", "7")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "4", "0")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "24", "0")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "997", "567")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "247", "7")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "6", "0")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "953", "135")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "135797532", "99225")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "7", "7")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "248", "0")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "23", "3")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "996", "81")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "135797533", "297675")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "995", "405")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "994", "81")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "891", "9")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "26", "0")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "8", "0")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "112", "1")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "22", "0")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "950", "45")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "702", "7")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "1000", "1")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "704", "7")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "182137", "21")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "893", "27")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "993", "243")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "135797534", "99225")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "135797535", "496125")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "245", "5")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "249", "9")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "9", "9")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "244", "0")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "890", "9")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "47", "7")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "992", "81")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "700", "7")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "135797530", "99225")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "705", "35")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "243", "3")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "27", "7")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "182134", "3")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "887", "7")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "46", "0")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "894", "9")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "699", "81")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "45", "5")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "707", "49")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "892", "9")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "182138", "3")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "182139", "27")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "1002", "1")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "113", "3")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "1", "1")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "88", "0")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "706", "7")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "250", "5")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "110", "1")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "949", "81")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "698", "9")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "242", "0")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "11", "1")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "135797529", "297675")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "1003", "3")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "109", "9")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "135797536", "99225")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "182133", "9")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "43", "3")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "135797538", "99225")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "241", "1")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "71", "7")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "114", "1")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "28", "0")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "135797539", "893025")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "10", "1")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "89", "9")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "954", "45")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "240", "0")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "44", "0")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "886", "0")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "115", "5")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "70", "7")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "991", "81")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "323456789101112131415161718192021222324252627282930313233343536", "83053267329375")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "182937457814614279640075438629345987263878749129823578184719333882443", "2374385525072174368125")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "8843924584737538929273870549395092387583092748327447402387489518947358439582352948", "9200959088342885342286486328125")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347584", "47338934509524145086063972158203125")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598343", "149749111277833459456445972784093017578125")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "13579", "945")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "123456789", "945")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "945", "45")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515253", "83439724563916998046875")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "182937457814614279640075438629345987263878749129823578184719333882442", "791461841690724789375")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "182937457814614279640075438629345987263878749129823578184719333882444", "791461841690724789375")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "123456788", "105")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "123456787", "735")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "944", "9")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347585", "236694672547620725430319860791015625")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347583", "142016803528572435258191916474609375")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515254", "27813241521305666015625")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598344", "49916370425944486485481990928031005859375")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "323456789101112131415161718192021222324252627282930313233343535", "415266336646875")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515252", "27813241521305666015625")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598342", "49916370425944486485481990928031005859375")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "182937457814614279640075438629345987263878749129823578184719333882441", "791461841690724789375")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "182937457814614279640075438629345987263878749129823578184719333882445", "3957309208453623946875")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "943", "27")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515251", "27813241521305666015625")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "8843924584737538929273870549395092387583092748327447402387489518947358439582352947", "64406713618400197396005404296875")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "323456789101112131415161718192021222324252627282930313233343537", "581372871305625")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "323456789101112131415161718192021222324252627282930313233343534", "83053267329375")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347587", "331372541566669015602447805107421875")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "323456789101112131415161718192021222324252627282930313233343538", "83053267329375")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347586", "47338934509524145086063972158203125")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "182937457814614279640075438629345987263878749129823578184719333882446", "791461841690724789375")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "942", "9")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "182937457814614279640075438629345987263878749129823578184719333882448", "791461841690724789375")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347582", "47338934509524145086063972158203125")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "182937457814614279640075438629345987263878749129823578184719333882447", "5540232891835073525625")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "941", "9")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347581", "47338934509524145086063972158203125")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "8843924584737538929273870549395092387583092748327447402387489518947358439582352946", "9200959088342885342286486328125")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598341", "49916370425944486485481990928031005859375")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "123456786", "105")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "8843924584737538929273870549395092387583092748327447402387489518947358439582352949", "82808631795085968080578376953125")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "13578", "105")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515255", "139066207606528330078125")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515256", "27813241521305666015625")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "8843924584737538929273870549395092387583092748327447402387489518947358439582352945", "46004795441714426711432431640625")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598346", "49916370425944486485481990928031005859375")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "8843924584737538929273870549395092387583092748327447402387489518947358439582352944", "9200959088342885342286486328125")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "8843924584737538929273870549395092387583092748327447402387489518947358439582352950", "46004795441714426711432431640625")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "53", "15")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "940", "9")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "52", "5")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "182937457814614279640075438629345987263878749129823578184719333882440", "791461841690724789375")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515257", "194692690649139662109375")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515250", "27813241521305666015625")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "946", "9")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "73", "21")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "947", "63")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "182937457814614279640075438629345987263878749129823578184719333882449", "7123156575216523104375")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "55", "25")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598340", "49916370425944486485481990928031005859375")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "323456789101112131415161718192021222324252627282930313233343539", "747479405964375")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "16", "1")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "69", "9")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "15", "5")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "13577", "735")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598345", "249581852129722432427409954640155029296875")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598347", "349414592981611405398373936496217041015625")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "30", "3")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347588", "47338934509524145086063972158203125")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "74", "7")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "64", "0")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515249", "50063834738350198828125")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515258", "27813241521305666015625")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "72", "7")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "17", "7")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "8843924584737538929273870549395092387583092748327447402387489518947358439582352951", "46004795441714426711432431640625")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "14", "1")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "51", "5")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "95", "45")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "94", "9")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "123456785", "525")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "57", "35")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "8843924584737538929273870549395092387583092748327447402387489518947358439582352943", "27602877265028656026859458984375")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "32", "3")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "65", "5")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "62", "0")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "68", "0")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "182937457814614279640075438629345987263878749129823578184719333882439", "21369469725649569313125")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "123456784", "105")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "18", "1")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "33", "9")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "323456789101112131415161718192021222324252627282930313233343533", "249159801988125")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "96", "9")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "76", "7")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "124834738571930288374895092375830274843252127479238048384758941827309258429539458173975894729347589", "426050410585717305774575749423828125")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "948", "9")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "75", "35")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "13580", "15")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "13", "3")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "182937457814614279640075438629345987263878749129823578184719333882450", "3957309208453623946875")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "123456783", "315")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "1234567891011121314151617181920212223242526272829303132333435363738394041424344454647484950515248", "5562648304261133203125")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "100", "1")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "11111111111111111111", "1")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "22222222222", "0")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "333333333333", "531441")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "13581", "15")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "123456790", "945")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598348", "49916370425944486485481990928031005859375")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "3902482539585903843732859374089573948579380957409378540930757943758435987234095873947598349", "449247333833500378369337918352279052734375")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "13576", "105")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "8843924584737538929273870549395092387583092748327447402387489518947358439582352942", "9200959088342885342286486328125")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "8843924584737538929273870549395092387583092748327447402387489518947358439582352941", "9200959088342885342286486328125")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "13582", "15")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "8843924584737538929273870549395092387583092748327447402387489518947358439582352940", "9200959088342885342286486328125")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "123456791", "945")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "8843924584737538929273870549395092387583092748327447402387489518947358439582352939", "248425895385257904241735130859375")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "323456789101112131415161718192021222324252627282930313233343532", "83053267329375")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "13583", "45")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "8843924584737538929273870549395092387583092748327447402387489518947358439582352938", "27602877265028656026859458984375")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "21", "1")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "49", "9")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "20", "0")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "13585", "75")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "123456792", "945")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "323456789101112131415161718192021222324252627282930313233343531", "83053267329375")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "99", "81")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "48", "0")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
}
