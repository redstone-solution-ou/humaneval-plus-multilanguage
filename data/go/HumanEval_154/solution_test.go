package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, a, b string, expected bool) {
	t.Helper()
	got := CycPatternCheck(a, b)
	if got != expected {
		t.Fatalf("case %d: CycPatternCheck(%q, %q) = %t, expected %t", c, a, b, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "xyzw", "xyw", false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "yello", "ell", true)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "whattup", "ptut", false)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "efef", "fee", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "abab", "aabb", false)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "winemtt", "tinem", true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "hello", "olelh", false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "abcdefg", "cde", true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "banana", "nab", false)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "python", "nthy", false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "onomatopoeia", "onat", false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "racecar", "race", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "mississippi", "sis", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "coffee", "ffeco", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "programming", "ammiprogr", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "anagram", "margana", false)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "mississipi", "mississipi", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "scdeis", "sis", false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "python", "nythy", false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "marganaa", "marganaa", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "anagram", "anagram", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "nthny", "nythny", false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "ntnabhny", "nthny", false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "nthnyanagram", "nythny", false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "racanagramecar", "race", false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "racanagrameca", "race", false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "banana", "nthnyanagram", false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "pyammscdeisiprogrthon", "pyammiprogrthon", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "mississipi", "mississipionomatopoeia", false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "missiissippi", "sis", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "race", "race", true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "racanagramecaanagram", "anagram", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "mississippi", "siss", true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "coffee", "ffolelheco", false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "miffecossissipi", "miffescossissipi", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "ntnabhny", "anagrammiffescossissipi", false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "mississispi", "mississispi", true)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "marganaaffolelheco", "marganaaffolelheco", true)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "mississispi", "mississispii", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "abcdefg", "cmississipionomatopoeiade", false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "bananamissiissippi", "nthnyanagram", false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "coffeemississpi", "coffeemississpi", true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "mississispi", "i", true)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "hoeollo", "olelh", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "nythy", "miffecossissipi", false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "onomatopoeia", "nythy", false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "abcdefdg", "abcdefg", false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "nthny", "xbQkq", false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "mnythnyisssissipi", "mississicdepi", false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "racanagrameca", "racanagrameeca", false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "racecar", "marganaamarganaaffolelheco", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "olelnab", "olelh", false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "marganaaffolelheico", "marganaaffolelheico", true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "hoeollo", "olelolelnabh", false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "sffecocdeis", "sis", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "onamississipit", "onat", false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "racmarganaamarganaaffolelheco", "rac", true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "onomatopoeia", "olelh", false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "racanagrameca", "racanagrameca", true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "b", "nthnyanagram", false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "marganaamarganaaffolelhe", "marganaamarganaaffolelheco", false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "xbQkq", "xbQkq", true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "onmargafolelhecoat", "onomatopoeia", false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "rac", "racmarganaamarganaaffolelheco", false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "", "", true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "pyon", "nythy", false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "nythy", "anagrammiffescossissipi", false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "scmarganadeis", "sis", false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "ammiprogr", "marganaaffolelheco", false)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "cdde", "cde", false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "scmargeanadeis", "scmarganadeis", false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "pyon", "nythnythnyy", false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "onomatopoeia", "onomatopoeia", true)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "onat", "sis", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "coffeemississpisis", "sis", true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "onomatopoeia", "olelhh", false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "abcdefg", "cmississispide", false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "siss", "iscracecardeis", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "ntnabhny", "nthbananany", false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "siolelhhs", "siolelhhs", true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "onamississipit", "onamiffescossissipit", false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "ffeco", "coffee", false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "cdde", "coffee", false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "fffeco", "coffee", false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "sisss", "siiss", false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "anagraracescmarganadeiscarmmiffescossissipi", "anagraracecarmmiffescossissipi", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "anagraracescmarganadeiscarmmiffescossisisipi", "anagraracecarmmiffescossissipi", false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "ntonamiffescossissipithbfffenany", "nthbfffenany", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "python", "nyth", false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "scmarganadeis", "scmarganadeis", true)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "oleelh", "olelh", false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "racanagramecar", "", true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "racanagrameeca", "mississispi", false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "cmissipssispide", "cmississispide", false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "nabb", "nab", true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "misracanagramecarsissispi", "mississispi", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "misracanagramecarsissispi", "mississiispi", false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "coffecoffeemississpisianagrams", "siss", true)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "mississipi", "mississmisracanagramecarsissispiipi", false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "pyammscdeisiprogrthon", "mississippi", false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "coffee", "coffee", true)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "sisssonamississipit", "siis", true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "hhelnythyo", "olelh", false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "mississipi", "mississmisracanagramecarsisssispiipi", false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "coffeemississpisis", "ssmarganaaffolelhecois", false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "marganaaffolelheco", "racanagrameeca", false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "abcdefghijklm", "njkl", false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "lmno", "onom", false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "abcd", "cdab", true)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "powerful", "furpowl", false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "abcdefghijklmnopqrstuvwxyz", "yzabcdefghijklmnopqrstuvwx", true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "abcdefg", "gabc", false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "manipulation", "ationmani", false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "logarithmic", "thmicgloa", false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "thmicgloa", "thmicgloa", true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "thmicgloa", "othmicgloa", false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "onom", "onom", true)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "onnom", "onom", false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "abcdefghijklm", "njknjkl", false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "lthmic", "thmicgloa", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "abcdefghijklm", "njkononm", false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "abcdefghijklm", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "abcdefghijklm", "thmicgloagabc", false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "hijklm", "njknjkl", false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "oonom", "thmicgloagabc", false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "thmicgl", "othmicgloa", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "abecdefg", "abcdefg", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "oonom", "oonom", true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "cdb", "abcd", false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "logarithmic", "cdb", false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "njknjkjl", "njknjkl", false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "onnom", "lthmic", false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "manipulation", "thmicgloagabc", false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "abthmicgloacdefghijklm", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "oonom", "njknjkl", false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "abcdefghijklm", "abcdefghijklm", true)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "logarithmic", "oonom", false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "manipulation", "oonom", false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "abcdlthmicefg", "gabc", false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "powerful", "thmicgloa", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "ationmani", "ationmani", true)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "othmicgloa", "ationmaninom", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "abcd", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "cdb", "abdcd", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "powerful", "njknjkl", false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "abecdefg", "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "onom", false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "ationmanninom", "ationmanninom", true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "lmono", "onom", true)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "cdab", "cdab", true)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "yzabcdefghijklmnopqrstuvwx", "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful", false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "cda", "ationmani", false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "ationmaninom", false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "abcdefghijklm", "abecdefg", false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "furpowl", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "hijklm", "abcdefghijklm", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "thmicgloa", "abthmicgloacdefghijklm", false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "oonom", "njknjk", false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "lmono", "lmono", true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "cda", "njknjkl", false)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "cddb", "abdcd", false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "manpipulation", "ationmani", false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "abationmaninomecdefg", false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "ationmanninom", "aionmanninom", false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "aionmanniino", "aionmannino", false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "thicgloanjkothmicgloanjkl", "thmicgloanjkotthmicgloagabccgloanjkl", false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "thmicgl", "powerful", false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "manpipulacdation", "ationmani", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "onnom", "logarithmic", false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "abcdefghijklmnopqrstuvwxyz", "njknjkl", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "onnom", "onnom", true)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "hijklm", "ononom", false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "njknjkl", "njknjkl", true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "abcdefghijkllmonom", "abcdefghijkllmonom", true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "gabc", "gabc", true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "abationmaninomecdefg", "onom", false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "abcdefg", "abcdefg", true)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "cdbb", "abcd", false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "thmicgloanjkotthmicgloagabccgloanjkl", "thmicgloanjkotthmicgloagabccgloanjkl", true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "cdb", "cdb", true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", "cdb", true)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "hithicgloanjkothmicgloanjkljklm", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "abcdlthmicefg", "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc", false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "thmicgl", "powerfabthmicgloacdefghijklmul", false)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "abcdefghijklm", true)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderful", "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful", false)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "abcdefghlijklmnopqrstuvwx", "njknjkl", false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "abwcdefghijklmnopqrstuvwxyz", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "thmicgloa", "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic", false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "abthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrm", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcccccbbaothmiccgloaaacccabcdcbbaaabc", false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "oonom", false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "abcdefghijlm", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "cdab", "cbdab", false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "manpipulacdation", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "njkononm", "njkononm", true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "abecdefg", "abccdefg", false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "abwcdefghijklmnopqrstuvwxyz", "njkononm", false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "dcdb", "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "dcdb", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "lthmicthmicgl", "thmicgloagabc", false)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "abcdefghijklm", true)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", "ationmtann", false)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "aionmanninom", "onom", false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "abcd", "cdaaionmanniino", false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "abcdefghijlm", "manipulation", false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "adbcd", "ababthmicgloacdefghijklmcd", false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "abwcdefghijcklmnopqrsthuvwxyz", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "hijklabationmaninomecdefgm", false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "abc", false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "aaionmanninotii", "aaionmanninotii", true)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "gabc", "abdcd", false)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "abbcd", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "njknjkl", false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "njknjkjl", "ationmani", false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "aabationmaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabc", "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc", false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful", "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc", false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "furpowol", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", "abcdltabcdefghijklmnopqrstuvwxyzhmicefg", false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "njkl", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "thmicgl", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx", "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx", true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "njknjkjl", "lthmicthmicgl", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "oonooom", "njknjk", false)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "powerful", "furporwl", false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "dabbcd", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "lmno", false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "cddb", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "acbbbcd", "abbbcd", false)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "bbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "ationmanninom", false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "othmicgloa", "othmicgloa", true)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "abcdefghijklmnopqaionmanninorstuvwxyz", "njknjkl", false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "hijklm", "hijklm", true)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "hijkl", "ononom", false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "lthmic", "ationmani", false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "abcdefghijlm", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "thmicgloanjkotthmicgloagabccgloanjkl", "thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl", false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "oonm", "oonm", true)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", "cbdb", false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "abcudefghlijklmnopqrstuvwx", "abcudefghlijklmnopqrstuvwx", true)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "ationmtann", "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "abababababababababababbbbaaaaccbbaaaccccabbaaaccbaa", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "abcdhijklm", false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "abcd", false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "ationmtann", false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "abcdefg", "ggabc", false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "furpowl", "abationmaninomecdefg", false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "bbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "manpipulation", "ationman", false)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "abcdefghijlm", "abcd", true)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "njkl", "hijklm", false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "aionmannino", "manipulation", false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "abcdefghijklmnopqaionmanninorstuvwxyz", "njadbcdknjk", false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "hijklm", "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg", "abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg", false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "manpipualation", "ationman", false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "ationmaninom", "furpowl", false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "manpipualation", "yzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwx", false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "abbcbd", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "cdab", "njknjkl", false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "antionmani", "ationmani", false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "abcdefghijklmnopqrstuvwxyz", "njknjk", false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "abcadefghijklm", "cdab", false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", "furpowl", false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "ationmanninom", "ationnninom", false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "gabc", true)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "abcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "njknjkmanipulation", "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "ationmani", "ationmanninom", false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "njadbcdknjk", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "abcdefghijkllmonom", "abcdefghijkll", true)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "aionmannino", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaaicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "abc", "abc", true)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "ationnninom", "abthmicgloacdefghijklm", false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "ababthmicgloacdefghijklmcd", "abcdltabpcdefghijklmnopqrstuvwxyzhmicefg", false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", "thmicgloa", false)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "abcdefghijlm", "njkononm", false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "adbcd", "abcdefghijlm", false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "abcdefghijklm", "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful", false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "powerfabthmicgloacdefghijklmul", "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc", false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "thmicgloa", "thicgloanjkothmicgloanjkl", false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "thimicgloa", "othmicgloa", false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "abcadefghijklm", "dcdab", false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "aaionmanninotii", "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "ationnninom", "vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd", false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "manipation", "ationmani", false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "njknjabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaakl", false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "manpipulacdation", "njkl", false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "manipulation", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "thmicmgloa", "abthmicgloacdefghijklm", false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "ononom", "ononom", true)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "abbcbd", false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "lthmicdac", "ationmani", false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "thmigcgloa", "thmicgloa", false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "furpornjknjkwl", "furpowl", false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "abcdefcdaaionmanniinoghijklm", "abcdefcdaaionmanniinoghijklm", true)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "ithmicgloanjkotcbdabmicgloagabccgloanjkl", "thmicgloanjkotthmicgloagabccgloanjkl", false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "abcdefghijklmnopkqrstuvwxyz", "njknjkl", false)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "abwcdefghijcklmnopqrsthuvwxyz", "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz", false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "abcdefhijklm", "abcdefghijklm", false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "hijklabationmaninnomecdefgm", false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "hijklabationmaninomecdefgm", "abcdefghijlm", false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm", "abcdefghijklm", false)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "abcadefghijklm", "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "abcd", "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "abcdceffg", "ggabc", false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "aionmanninom", "aihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznronmanninom", false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "manpipulacdation", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "cbdb", "cbbbacccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "hijkl", "njkononm", false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "ationmtann", "ationmani", false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacabcdefghijkllmonomaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "abkwcdefghijcklmnopqrsthuvwxyz", "abwcdefghijcklmnopqrsthuvwxyz", false)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccationnninombothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "thl", "thmicgl", false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "abcdefghijklmnopqrstuvwxyz", "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "aionmanninom", "abcdefghijlm", false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "cbdab", "cbdab", true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic", "ationmani", false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "aaionmanni", "aaionaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmmanninotii", false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "ccbbbacccbbaothmaicgloaaaccccbbaaabcdbda", "abcdefghijklmnopkqrstuvwxyz", false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "abcdefghijlthlm", "manipulation", false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "cbdab", "cdab", false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "thmiacgloa", "abthmicgloacdefghijklm", false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "abcdefghijklmnopqrstuvwxyz", "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx", false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic", "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic", true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqnkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", true)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "ationnninom", "thmigcgloa", false)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "abecdbefg", false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggthmicgloagabcunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "abecdbefg", false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "lmono", false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", "thmicgloanjkotthmicgloagabccgloanjkl", false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "powerful", "fpurpowl", false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "njabcdefghijklmnopkqrstuvwxyzknjkl", "njknjkl", false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "abcdefghijlm", "thmicgl", false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "abijlm", "thmicgl", false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "njadbcdknjk", "abcdefghlijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "onnom", "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic", false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "manpipualation", "thmicmgloa", false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "abcudefghlijklmnopqrstuvwx", "acbbbcd", false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", "ationman", false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "aionmanninomationmtann", "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "hmicgloa", "thmicgloa", false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "thmi", "thmicgl", false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "thmicglbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcoanjkotthmicgloagabccgloanjkl", "cbbbacccbbaothmaicgloaaacccdb", false)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "abdcbd", "thmicgloa", false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "lomno", "lomno", true)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "aioonmannino", "manipulation", false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "thmicmmgloa", "thmicmgloa", false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "njknjkabcdefghijkllmdonom", "abcdefghijkllmonom", false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", "atiodabbcdnman", false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "llthmicdac", "lthmicdac", true)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "thimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloa", "thimicgloa", false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "cdb", true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "manipulation", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd", false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "abcdltabcdefghijklmnopqrstuvwxyzhmicefg", "lmono", false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", "abcdltabcdefghijklmnopqrstuvwxyzhmicefg", false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", "cbbbacccbbaothmaicgloaaacccdb", false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "njnknjkononmnjk", "njnknjk", true)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "thmiacgloa", "aationmaninomcbbbcd", false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "ationnninom", "njknjkl", false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "llthmicdaationmtannc", "llthmicdac", false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom", false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "bbbaaaaccbbaaaccccabbbaaaccccccbbzderfulbaionmanninombaaabc", "bbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabc", false)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "njadbcdknjk", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklm", "vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm", false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc", true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "opowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderfuloonom", "ooonom", false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "aabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlhirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "cbdab", "njknjkl", false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "abcudefghlijklmnopqrstuvwxcbdab", "njknjkl", false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "aationmaninomcbbbcdabcdefghijklmnopqrstuvwxyz", "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "powerful", "powerful", true)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "bbbaaaaccbbaaaccccabbaaacccccbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "ooonom", false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "othmicabcdefghijklmloa", "othmicgloa", false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "antionmani", "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "adbcd", "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic", false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "cbbbacccbbathmaicgloaaaccccbbaaabcdb", "abbcbd", false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "bbbaaaaionnjknjkmanipulationbaaabc", "ationmanninom", false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaafurpornjknjkwlcccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "abcdltabcdefghijklmnopqrstuvwxyzhmicgabcfg", "thmicgl", false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom", "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom", true)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "hijkjlabationmaninomecdefgm", "lthabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaamic", false)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "llmno", false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "cbdb", "cdab", false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "onnom", "lththmicmmgloaic", false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "gabrcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdc", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "abcd", "ccdab", false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "cddab", "cddab", true)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "cbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbotchmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcdb", "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz", false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicglocaaaccccbbaaabc", "aionomanninom", false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "lthmicthmicgl", "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "abdcaionomanninm", "abdcd", false)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc", false)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "ooonom", false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "abcdefghijkll", false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "abkwcdefghijabcdcklmnopqrsthuvwxyz", "adbcd", false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "alam", "abdcbd", false)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "nl", "njknjkl", false)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "abcdefghijklmnopkqrstuvwxyz", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "abbcd", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "manpipulacdation", "acbbbcd", false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "oonom", false)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "gabc", "gabwcdefghijcklmnopqrsthuvwzabc", false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "ooonomonom", "onom", true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "hijklm", "furpowl", false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "abcdlthcmicefg", "gabc", false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "abcd", "abcd", true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "abcdefghijlthlm", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "thmicgl", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac", false)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaionmanninomationmtannaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg", "oonom", false)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "gabcvnzrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm", false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "thmi", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccatiodabbcdnmanbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "furpornjknjkwl", "cbbbacccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "thmigcggloa", "thmigcgloa", false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", "abwcdefghijcklmnopqrsthuvwxyz", false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "ativnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzdonnninom", "vnzrhmweyyvvinugnaolmshzd", false)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "abcdefghijlm", "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful", false)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcabwcdefghijcklmnopqrsthuvwxyz", "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "thmicgl", "thmiabcdltabpcdefghijklmnopqrstuvwxyzhmicefgcgl", false)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "lthmic", "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "abbcbad", "abbcbd", false)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "hijkjlabationmaninomecdefgm", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaabwcdefghijcklmnopqrsthuvwxyzcbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "furpornjknjkwl", "njkononm", false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz", "abcdefghijklmnonjknjkabcdefghijkllmdonompqrstuvwxyz", true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "oonooom", "oonooom", true)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx", "yzabcdefghijklmnopqrstuvwbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabcx", true)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "njknjkl", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "antiongabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdcmani", "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "njknjkjl", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdipulacdation", "njkl", false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "furbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwl", "cbbbacccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", "ationmani", false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "ationmtann", "ononooom", false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "abcudefghlijklmnopqrstuvwxcbdab", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccabcdlthmicefgbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc", "abcdefghijlm", false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "abcdefghijklmnopkqrstuvwxyz", "abcdefg", true)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful", "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzderful", true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "frurpowol", "frurpowol", true)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "cdab", "cdabb", false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "ationmanni", "ationmani", false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "dcdb", "ationmani", false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "hmicgloa", "thmicgabcdefgoa", false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "abcdlthmicebbbaaaaccbbthmicgabcdefgoaaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfg", "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc", false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "aionmanninocdab", "cdab", true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "abcadefghijklm", "cbbbacccbbaothmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "thmicgloanjkotthmicgloagabccgloanjkl", "thmicgloanjkotthmicgloagabccgloabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabkwcdefghijcklmnopqrsthuvwxyzabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcnjkl", false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaaccccacbbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "l", "njkl", false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "thmicgloanjkotthmicgloagabccgloanjkl", "thmlicgloanjkotthmicgloagabccgloanjkl", false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm", "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaqbcdefghiklmhijklm", true)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "njkononm", "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "abkwpowerfabthmdicgloacdefghijklmulcdefghijcklmnopqrsthuvwxyz", "aabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninom", false)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "abcdefghijlm", "ltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmic", false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "lthmicthmicgl", "lththmicmmgloaic", false)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "logarithmic", "njknjk", false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "manilpulation", "oonom", false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "maanipulation", "manipulation", false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "furpornjknjkwl", "cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "aioonmanninom", "obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom", false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", true)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl", "njknjkjl", false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "abcd", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "abcd", "cdaaiino", false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "ggabc", "abcdhijahbbcbadklm", false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "yzabcdrstuvwx", "yzabcdrstuvwx", true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "aabecdefg", "abccdefg", false)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "ooonomonomabijlm", "thmicgl", false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "omanipation", "ationmani", false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "abcdefghijlthlm", "ationmaninom", false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "onnom", "lthmabababababababababababbbbaaaaccbbaaaccccabbaaacccccaabcdefghijklmnopqrstuvwxyzbbaaaaccccbbaaaaccccbbaaaccccbbaaic", false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd", true)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "on", "onnom", false)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "abecdbefg", false)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "thmigcggloa", "bbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihncbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "abcdefghijklmcdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbacbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "aioonmanninoaabationmvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomm", "aioonmanninom", false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", "thmicgloanjkotthmicgloagabccgloanjkl", false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderful", "abbcbd", false)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "bbbaaaaccbbaaaccccabbaaacccccbbcbbbacccbbathmaicgloaaaccccbbaaabcdbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaacccacbbaaabc", "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc", false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "llthmicdaationmtaonnc", "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd", "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "ationmanninomanpipulationm", "ationmanninom", true)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", "lthmicvnzrhmweyyvvucserwzggunqinzqkihncxxfchabcdefghijklmuxjvlquvdnxlirainugnaolmshzd", true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "aationmaninomcbbbcd", "vnzrhmweyyvvucserwzgguanqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmd", false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaabcdefghijklmnopkqrstuvwxyz", true)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "abcudefghlijklmnopqrstuvwxcbdab", "abcdefghijklmnopqaionmanninorstuvwxyz", false)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "abcdefghijlthlm", "tationmaninom", false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjk", false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "othmicabcdefghijklmloa", "thimicgloa", false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "abcdefghijklm", "njknjabcdhijklmkl", false)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "njknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaathmigcggloaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "abcdhijahnjknjkbbcbadklm", "abcdhijahbbcbadklm", false)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicglothmicgloabaothmaicgloaaaccccbbaaabcderful", "abcdfrurpowcdabbol", false)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "thmi", "thmabcdefghijklmnonjknjkabbbbaacaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccdefghijkllmdonompqrstuvwxyzicgl", false)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "manipuabcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainugnaolmshzderfulbaionmanninombaaabcfglation", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlltbbbaaaaccbbaaaccccavnzrhmweyyvvucserwzggunqinzqkihnrcxxfchhuxjvlquvdnxlirainugnaolmshzdbbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabchmicirainugnaolmshzd", false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "abwcdefghijcklmnopqrsthuvwxyz", "aationmaninomcbbbcd", false)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "abcudefghlijklmnopqrstuvwxcdaaionmanniinocbdab", "abcdefghijklmnopqaionmanninorstuvwxyz", false)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "thmicgl", "thmicgl", true)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", true)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "althmabababababababababababbbbaaaaccbbaaaccccabbaaacccccabbaaaaccccbbaaaaccccbbaaaccccbbaaic", "cdaaionmanniino", false)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "lmno", "aaionmanninotii", false)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "abdcaionomanninm", "othmicabcdefghijklmloa", false)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "abcudefghlijklmnopqrstuvwx", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccboththimicgyzabcdefghijklmnoabthmicgloacdefghihweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrmqrstuvwxloac", false)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "ccdb", "ccdb", true)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "aioonmannino", "manipoulation", false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "thmggabcicmmgloa", "thmicmgloa", false)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "ationnninnom", "vnzrhmweyyvvucserwzggaionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmunqinzqkihncxxfchabcdaefghijklmuxjvlquvdnxliraabcdinugnaolmshzd", false)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaanmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccccacbbaaabc", true)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "njknjkjl", "abcdlthmicebbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaacabcdcccbbaaaccccbbaaaccccbbaaaccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgoloaaaccccbbaaabcionmanninombaaabcfg", false)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "ggabc", "abcdhijahbbcbithmicgloanjkotcbdabmicgloagacbccgloanjkladklm", false)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", "lmabcdefghijlmno", false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "aabationmaninomecdefgtionationmanninomanpipulationmninom", false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "abcdefghijklmnopkqrstuvwxyz", "llthmicdaationmtannc", false)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "yzabcdefghijklmnopqrstuvwx", "yzabcdefghijklmnopqrstuvwx", true)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "abcdfrurpowcdaabbol", "abcdfrabdcdurpowcdaabbol", false)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "manipatiabccbadklmon", "manipatiabcdhijahnjknjkbbcbadklmon", false)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", "furpowl", false)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "vnzrhmweeyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdllthmicdaationmtaonncnaolmshzd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "abbcbad", "abationnninnomad", false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "aionmanninomationn", "aionmanninomationmtann", false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", "thmicgloanjkotthmicgloanjkl", false)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "aionmanninocdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaabationmvnzrhmweyyvvucserwzggunqinzqkihnbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccxxfchhuxjvlquvdnxlirainugnaolmshzdaninomecdefgtionmaninomaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcm", "faabationmaninomecdefgtionationmanninomanpipulationmninomwl", false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "abdcd", "abcd", false)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "logarithmic", "cbbbacccbbaologarithmicthmaicgloaaaccccbbaaabcdb", false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "atnionmaninom", "ationmaninom", false)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "cbd", "cdab", false)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "gabc", "gabcvnzllthmicdacrhmwehweyyrnilrxfziojjsvvucserhwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghklm", false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "aionmananinocdab", "cdab", true)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "thmicgloagabc", "ationmani", false)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "vnzrhmwehweyyrnilrxfziojjsvvucserwzaaionmanninotiiggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghiklm", "njknjkl", false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "bbbcaaaaccbbaaaccccabbaaacccccbbalthmicthmicglaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "bbbcaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "lomno", false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxluirainumanipulationzderful", "powvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmainjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmcgloaaaccccbbaaabcderful", false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "lthmic", "lthaionmanninommic", false)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "bbbaaagunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc", false)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "vnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirjainugnaolmshzd", false)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "atioanmanninomanpipulationm", "abcdcefffg", false)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbblaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabc", "bbbaaaacbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbaionmanninombaaabc", false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbfurbbbaaaaccbbaaaccccabbaaaccccccbbzderfulbaionmanninombaaabcpornjknjkwlbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccnjknjkaionmanninocdbbbbaaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmccbbaaaccccbbaaacccacbbaaabc", false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom", "thmigcgloa", false)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "thmigcgloa", "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconom", false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "ccdb", false)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "abbcd", "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraixnugnaolmshzd", false)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "furpowowl", "furpowowl", true)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "abcdefghijklmnopqrstuvtwxyz", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "dcdb", "gabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraiznugnaolmshzdc", false)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "cbbdab", "obbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaacaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcnom", false)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "bbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaacmanpipulationloaaaccccbbaaabc", "aabationmaninomecdefgtionationmanninomanpipulationmninom", false)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaacccacbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccabbaaaccccbbaaacccacbbaaabc", false)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "gabcvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdcddbnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklm", "thmicgloagabc", false)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl", "lthbbbaaaaccbbaaaccccabbaaaccccbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmicthmicgl", true)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "atiaonmani", "ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani", false)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "onomm", "onombvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjgnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdabcdefghijklmcccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "bbbaaaaccccbbaaaaccccbbanaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmmanpipulationicgloaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "vnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquhvdnxlirabbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaabcacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcinugnaolmshzd", "thmicgloanjkotthmicgloanjkl", false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "ationbbbaaaaionmanninomaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcmani", false)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "abbcd", "njadbcdknjk", false)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "cbbdab", false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "abecdefmag", "abthicgloanjkothmicgloanjklccdefg", false)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "hijklagm", false)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkabcdefghijklmnopqrstuvwxyzihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccpowvnzrhmweyyvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmaicgloaaaccccbbaaabcderfulbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", "cdbbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabc", true)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "abccd", "abccd", true)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation", "manpvnzrhmwehweyyrnilrxfziojjsvvuvcserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdirpulacdation", true)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "powerful", "agabvnzrhmwehweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznryyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdconomtionma", false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "thmimanpipulacdationcmmgloa", "thmicmgloa", false)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "ationmannbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaccccbbaaabcnjadbcdknjkinom", "nmtanbbbaaaaccbbaaaccccabbaaacccccbbaaabbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaabcaccccbbaaaaccccbothmicgloabaaaccccbbaaaccccbbaothmicgloaaaaabc", false)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "", "abc", false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "abc", "", true)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "hello", "loh", false)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "ab", "ba", true)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "abcde", "eabcd", true)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "aaaaa", "a", true)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "abcd", "dabc", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "abcd", "dcba", false)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "abcabc", "cabcab", true)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "abcdefghijklm", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "abcdefghijklm", "njjkl", false)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "njkl", "njkl", true)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "powferful", "furpowl", false)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "powferful", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", "gabc", false)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "gabc", "gabmanipulationc", false)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "abcdefghijklm", "abcdefgjklm", false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "onom", "furpowl", false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "njkabcdefgjklml", "njkabcdefgjklml", true)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "abcdefghijklm", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "ationmani", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "abcdefgjklm", "njjkl", false)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "thmicghloa", "thmicgloa", false)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "abcdefghijklm", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "thmvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzdicghloa", "thmicghloa", false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "abcdeefg", "abcdeefg", true)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "yzabcdefg", "yzabcdefg", true)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "yzabcdefghijklmnopqrstuvwx", "ationmani", false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "yzabcdefg", "furpowl", false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "yzabcdefg", "abcdefghijklm", false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "logarithmic", "logarithmic", true)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "furabcdefghijklmpowl", "furpowl", false)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "njkl", "nljkl", false)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "anmani", "ationmani", false)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "logiarithmic", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "thmicghloagabc", "gabc", true)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "abcdnljklefg", "abcdefg", false)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "aebcdefg", "yzabcdefg", false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "njlogiarithmickl", "njkl", false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "furabcdefghijklmpowl", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "abcdefghijklm", "yzabcdefg", false)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "abicdefghijklm", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation", "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation", true)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "abcdefghijklm", "powerful", false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "gabmanipultationc", "gabmanipulationc", false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "abcdefghijklm", "abcdefghijkanmanilm", false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "gabmanilmnopulationc", "gabmanipultationc", false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "thmicgloa", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "knjkabcdefgjkclml", "njkabcdefgjkclml", true)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "abcdnljkleationmanifg", "abcdnljkleationmanifg", true)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "powerful", "abcdeffghijklm", false)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "abcdefm", "njkl", false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "anmani", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "abcd", "thmicghloa", false)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "ul", "ul", true)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "nnjkl", "njkl", true)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "gabmanipulationc", "gabmanipaulationc", false)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "mthmicgloa", "nnjkl", false)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "gabmanipulationc", "gabmanipulationc", true)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "abcdefghijklm", "abcdnljklefg", false)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "nanmani", "ationmani", false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "abcdefghijklm", "abcdefm", false)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "gabcnjkl", "njkl", true)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "anmanai", "anmanai", true)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "gabmanilmnopulationc", "gabmanipultatioc", false)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "abcdg", "abcdeefg", false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "gabmanipaulationc", "gabmanipaulationc", true)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "furpowl", "furpowl", true)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "abcdefm", "mthmithmicghloagabccgloa", false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "njkabcdefgjklml", "powerful", false)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "furpowl", "furpownnjkll", false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "abcdefghijklm", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl", false)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "abklm", "abcdefgjklm", false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "abcdefam", "abcdefam", true)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl", "atioanmaninmuli", false)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa", "powferful", false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "anmanai", "ul", false)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "abcdefghijklm", "abcanmanidefghijklm", false)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "furpowl", false)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", "powerful", false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "abcdefghijkanmanilm", "abcdefghijkanmanilm", true)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfg", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg", false)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "gabmanipaulationc", "abcdnljklefg", false)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg", false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "njkabcadefgjklml", "njkabcdefgjklml", false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "powferful", "powferful", true)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "nj", "njkl", false)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "nnjkl", "thmicgloa", false)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "abcdeefg", "abcdthmicghloagabceefg", false)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "abcdefghijklm", "abcdefghhijkanmanilm", false)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "yzabcfdefg", "yzabcdefcg", false)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "abcdefghhijkanmanilm", "anmanai", false)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "abcdefgabklmhijklm", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "gabmanipultatioc", false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "logiarithmic", "gabmanipulationc", false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "nj", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaacklfg", false)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "gabmanonc", "gabmanonc", true)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "gabmanipulltatioc", "gabmanipultatioc", false)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "thmicghloagabc", "abcdnljklepowerfulfg", false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "gabmanipultatioc", "ationmani", false)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "abcdefm", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "abcdefgabklmhijklm", "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "yzabcdefg", "furpabcanmanidefghijklmowl", false)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "abcdefghijabcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", "powerfunj", false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "abcdefghijklm", "abababababacccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "nnjgabmanipultationnck", "nnjgabmanipultationck", false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck", "nnjgabmanipultationnck", false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "furpownnjkll", "powerful", false)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "yzabcdefcg", "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "thmicghloa", "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", false)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "cdab", "manipulatilon", false)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "furpowull", "njkabcdefgjklml", false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", "manipulatilon", false)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "anmaini", "anmani", false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "abcdefggabchijklm", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "gabcnjkl", "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation", false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "onomnjkabcdefgjklml", "lmno", false)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "yzabcdefg", "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation", false)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "anmaini", "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani", false)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "nnjkl", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg", false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "gabcnjkl", "gabc", true)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "aabcdefghijkanmanilmbcdefghijklm", "abcdefghijklm", false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "ationmani", "manipulatilon", false)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "gabmanipultatioc", "ationmanni", false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "gabmanonc", "gabmanipultatioc", false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "njkabcdefgjklml", "abcdefghijkanmanilmm", false)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "nnjgabmanipultationnck", "nnjgabmanipultationnck", true)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "gabmanipulltatgioc", "thmicghloa", false)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjkl", "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "logarithmic", "thmicglofurpowulla", false)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "logaritic", "logarithmic", false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani", "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani", false)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "nnnnjgabmanipultationckjkl", "mthmicgloa", false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "njkabcdefgjkclml", "njkabcdefgjkclml", true)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani", "powerfulnjkl", false)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "ul", "uationmannil", false)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "cgabc", "gabnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanic", false)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "gabmanipulationc", "gabcdnljklepowerfulfgabmanipulationc", false)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc", "gabmanipultatioc", false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa", "njkl", false)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani", "abklm", false)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "abcdefam", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "abcdefghijklmnopqrstuvwxyz", "njkabcdefgjkclml", false)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg", "nnjkl", false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "abcdg", "abcdeeabcdfg", false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "anmanni", "nbbbaaaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "abcdefghijgklm", "abcdefghijklm", false)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "gabmanipultatioc", "anmanai", false)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", false)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "cdabb", "manipulatilon", false)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "abicdefghijkmlm", "anmaini", false)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "nnjgabmanipultationck", "abcdefghijklm", false)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "acgabacfg", "acgabcfg", false)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "abcdthmicghloagabceefg", "abcdthmicghloagabceefg", true)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "logiarithmic", "cgabc", false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "cdabb", "abababababababaaaccccbbaccccbbaa", false)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "gabc", "gabmabnipulationc", false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "powrfunj", "powrfunj", true)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "anmayzabcdefcgii", "anmaini", false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "njlogiarithmickl", "yzabcdefg", false)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani", "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccmanipulationbbaaabcjklanmani", true)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "gabmanipulltatgioc", "hmicghloa", false)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa", "abababababacccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "gabcnjkl", "atioanmaninmuli", false)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "logiarithmic", "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm", false)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "nnjkl", "thmicgloaabkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm", false)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "logarithmic", "thabcdefghhijkanmanilmmicgloa", false)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "abcdthmicghloagabceefg", "abcdefghijkanmanilmm", false)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani", "gabmanipulationc", false)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "gabmanipulaanmannitionc", "gabmanipulationc", false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "nnjkl", "njjkl", false)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabc", "gabmanipultatioccgabc", false)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "abababababababaaacccccbbaccccbbaa", "abababababababaaacccccbbaccccbbaa", true)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "alogiarithmic", "logiarithmic", true)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani", "powerful", false)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "abcdefa", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "thmicghloagabc", "abcdnljklepowebrfulfg", false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "njkabcdefgjklml", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "nnjgabababababababaaaccbaationnck", "nnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnck", false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "", "ul", false)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "nnjgabmanipulthgnaolmshzhdwmnmvznrationck", "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck", false)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "furpownnjkll", "furpownnjkll", true)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "abcdefghabcdefghijklmnopqrstuvwxyzijklm", "abcdefghijklm", true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "acchmicghloadabbgabacfgnjjkl", "accdabbgabacfgnjjkl", false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "abcdnljklefg", "gabmanipulltatgioc", false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "abcdeffghijklm", "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "abcanmanidefghijklm", false)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "hmicghloa", "cgabcthmicgloa", false)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "abcdefghijkjlm", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl", false)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "ulabcdeeabcdfg", "ul", true)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "anmana", "anmanagabmanilmnopulationci", false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "ationmani", "ationma", true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmani", "abcanmanidefghijklmpowerful", false)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "abcdefghijkanmaniabcdefmlm", "abababababacccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "knjkaefgjkclml", "njkabcdefgjkclml", false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "njknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmani", "abcanmanidefghijklmpowerful", false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "abcdefghijkfurabcdefghijklmpowllm", "abcdefghijklm", true)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "abcdnljkleffg", "abcdefg", false)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "mthmithmicghloagabccgloa", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "oonom", "furpowl", false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "yzabcdefg", "yzabcde", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "logiarithmic", "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznrationck", false)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "yzabcdefg", "acbgabcfg", false)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "ul", "ull", false)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbnnjgabmanipultaa", "powferful", false)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "nabcdefgnjkl", "njjkl", false)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "p", "powferfl", false)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "gabc", "nnjkl", false)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "abcdefgjklm", "abcdefgjklm", true)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "gabmanipultationc", "gabmanipulaticdabbonc", false)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa", "abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "gabcnjkl", "gabcnjkl", true)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "acchmicghloadabbgabacfgnjjkl", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "logiaritlhmic", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbcccbbaa", false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "abcdeghijklm", "abcdefgjklm", false)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "njkmabcdefgnjkclml", "njkabcdefgjkclml", false)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "gabcnjkl", "gnabcnjkl", false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbabaaaccccbbaaaccccbbaa", true)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "abcdefam", "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "l", "ull", false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "abklm", "gabmabnipulationc", false)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "ul", "abababababababababababbbbaaaaccbbaaaccccabbabaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaull", false)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", "manilpulatilon", false)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "acchmicghloadabbgabacfgnjjkl", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl", false)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "yzabcdeefg", "yyzagbcdefg", false)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "anmaini", "abababababacccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "agabmanipulltatiocbcdefa", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "logarithmic", "thmicgla", false)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "gabcnjkkl", "gabcnjkl", false)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation", "manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation", false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "alogiarithmic", "alogiarithmic", true)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "logarithnnjgabmanipultnbbbaabaaccbaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklationnckmic", "logarithmic", false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "yzabcdefghijklmnopqrstvnzrhmweyycserwzggunqinzqkihnhzduvwx", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "abcdefg", "gagabmabnipulationcbc", false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "manilpulatilon", "abcdeefg", false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbbaaaaccccbbaaaccccbbaaabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "ationmani", "aebcdefg", false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "abcdanljklefg", "manipabababababbabuabababababbbbaaaaccbbaaacccccbbaaulation", false)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccgabcthmicgloacccbcccbbaa", "gabmanipulatacgabcfgionc", false)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "powerfunj", "abcdefg", false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl", true)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "ationmlmnoani", "ationmani", false)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "nnjgabmanipfurpownnjkllultationck", "nnjgabmanipultationck", false)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "gabmanonc", "abcdeeabcdlogariticfg", false)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "furpogabmanoncwull", "njkabcdefgjklml", false)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck", "nnjgabmanipultationanck", false)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "abcanmanidefghijklm", "abcanmanidefghijklm", true)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "gjabcnjkl", "atioanmaninmuli", false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", true)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "abcdefghijkanmanilm", "furpowull", false)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "anmanii", "anmani", true)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "gabmanipaulationc", "gabc", false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "logaritic", "ul", false)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "manipulatilon", "manipulatilon", true)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "abcanmanidefghijklm", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "anmanii", "logiarithmic", false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "gabgc", "gabc", false)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "aebcdefg", "yzadefg", false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "gabcnjkl", "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaagagabmabnipulationcbcaccccbbaaaaccccbbaaaccccbbaaulation", false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajklm", false)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "abcdefghijkjelm", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjkl", false)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm", "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghiajnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcbjklklm", true)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "yyzagbthmicglafg", "yzabcdeezfg", false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "yyzagbthmicglafg", "njkl", false)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "mtulabcdeeabcdfghmithmicghloagabccgloa", "mtulabcdeeabcdfghmithmicghloagabccgloa", true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "nbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "furpowl", false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "njkabcdefgjkclml", "uationmannil", false)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", false)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "gabmanipulaanmannitionc", "gabmanipulataionc", false)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "nnnnjgapbmanipultationckjkl", "gabcdnljklepowerfulfgabmanipulationc", false)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "gabmanipulltatgioc", "gabmanipulltatgioc", true)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa", "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaaccccbbbabaaaccccbbaaaccccbbaa", true)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "thmicgloa", "abababababababababababbbbaaaabcdefgabklmhijklmaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "abababababababaaacccccbbaccccbbaapowferful", "l", true)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "abcdefghijkfurabcdefghijklmpowllm", "abcdecgabclm", false)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl", "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "abababababaabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccabbaaaaccccbbaaccccbbaa", "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm", false)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "abcdefghijkanmanil", "furpowull", false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "yzabcdefcg", "abcdefgjklm", false)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "abcdnljkleffgknjkabcdefgjkclml", "abcdefg", true)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "manipabababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaulation", "njkabcadefgjklml", false)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "aabcdefghijkanmanilmbcdefghijklm", "abababaababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaa", false)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "anmanagabmanilmnopulationci", false)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "abcdefklmpowllm", "abcdefghijklm", false)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica", "mtulabcdeeabcdfghmithmicgahmloagabccgloa", false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "abcdnljkleffgknjkabcdeafgjkclml", "abcdnljkleffgknjkabcdeafgjkclml", true)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "aabcdefghijkanmanilmbcdefghijklm", "abcdefghiljklm", false)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "nnjkl", "anmanagabmanilmnopulationci", false)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "abcdefgjklm", "abcdefgjkljm", false)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "yzabcfdefg", "abababababababaaacccccbbaccccbbaa", false)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklfg", true)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "gabcnjbkl", "atmioationmlmnoanianmaninmuli", false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "ngabmanonc", "gabmanonc", true)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "njkabcdefgjklml", "wpowerful", false)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkl", "gabmanipultatioccgabc", false)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "gagabmabnipulationcbc", "gagabmabnipulatiabcdoncbc", false)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "nnjkl", "thmicgloaabkbbbaacaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm", false)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "abababababababaaaccccbbaccccbbaal", "abcdefghijkanmanilmm", false)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "cdbb", "cda", false)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "logiarithmicacgabacfg", "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck", false)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "gabjkl", "njkl", false)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "yzabcdefghijklmnopqrstuvwx", "njkabcdefgjklml", false)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "cdbb", "yzabcdefghijklmnopqrstuvwx", false)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "logiarithmicagabmanipulatacgabcfgionccgabacfg", "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck", false)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "abababababababaaaccccbbaccccbbaal", "abcdefghijkannjjklmanilmm", false)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "mtulabcdeeabcdfghmithmicghloagabccgloa", "powerfunj", false)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "abcdefghijgklm", "uationmannil", false)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "mtulabcdeeabcdfghmithmicghloagabccgloalogiarithmica", "nnjgabmanipulthweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxliraainugnaolmshzhdwmnmvznrationck", false)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "furpownnjkll", "furnbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjklanmanipownnjkll", false)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", false)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm", "abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm", false)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "abababababababaaacccccbbaccccbbaa", "mthmicgloa", false)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "abcdefghijkannjjklmanilmm", false)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "abababababababababababbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbaccgabcthmicgloacccbcccbbaa", "gabmanipulatacgabcfgionc", false)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "atioanmaninmuli", "abcdefghijkannjjklmanilmm", false)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "abcdefghijkaanmanilmm", "abcdefghijkanmanilmm", false)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "gabmanipulcdabtatiocc", "gabmanipulcdabtatiocc", true)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjabcanmanidefghijklmlqcuvdnxlirainugnaolmshzduvwx", "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", false)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "abababababababaaaccccbbaccccbbaal", "aabcdefghijkanmanilmbcdefghijklm", false)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "l", "manipulatilon", false)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "gabcdnljklepowerfulfgabmanipulationc", "anmana", false)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "yyzagbthmicglafg", "yyzagbthmicglafg", true)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "atiionmathmicgloa", "atiionma", true)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolknjkabcdefgjkclmld", false)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "abcpowerfulnjkldeghijklm", "abcdeghijklm", false)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "abcdeeabcdlogariticfg", "om", false)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "thmicgloa", "yzabcfdefg", false)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "nanmani", "atiaonmani", false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "fuwrpowl", "furpowl", false)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "gabcnjkl", "bgnabcnjkl", false)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "acchmicghloadabbgabacfgnjjkl", "acchmicghloadabbgabacfgnjjkl", true)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "nbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "njkabcdefgjkclml", false)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "gabmianipulcdabtatiocc", "gabmanipulcdabtatiocc", false)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "aabcdefghijkanmanilmbcdefghijklm", "ul", false)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "anmani", "anmani", true)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "logiaritlchmic", "logiaritlhmic", false)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "nj", "nj", true)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "ationmannfurpogabmantiionmaanoncwull", "ul", true)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "nnjgnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbcaaaccccbbaaaccccbbaaabcjkltationnck", "abcdefghabcdefghijklmnopqrstuvwxyzijklm", false)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", "powerfunbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkll", false)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", "nbbcbbaaaaccabcdefghijklmnopqrstuvwtxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", true)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "ationmafurpogabmanoncwull", "njkabcdefgjklml", false)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhmuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", "njkabcdefgjklml", false)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "njkabcadefgjklml", "njkabcadefgjklml", true)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "abcabcdefghijklmnopqrstuvwxyzdnljklepowerfulfg", "abcdnljklepowerfulfg", false)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "abcdefghiljklm", "thmicgla", false)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "yzabcdenljkyzabcdeefglfg", "yzabcdyzabcdefghijklmnopqrstuvwxenljklfg", false)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", true)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "yzabcdefghijklmnopqrstvqnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlqatiaonmaniuvdnxlirainugnaolmshzduvwx", false)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "gabcdnljklepowerfulfgabyzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserabcbdefgjklmwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwxationc", "gabmanipulationc", false)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "furpogabmanoncwull", "yzabcfdefg", false)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "logarithmic", "manipulation", false)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "hweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzhdwmnmvznr", "knjkabcdefgjkclml", false)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "bbbaaaaccbbaaaccccabbaaaccaccccbbaaabc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "vnzrhmweyyrnilrxfziojjsvvucserwzggunqinfurpowlzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzd", "abcdeeabcdfg", false)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "logarithmicabcdefggabchijklm", "logarithmic", true)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "abcpowerfulnjkldeghijklm", "gabmanipaulationc", false)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "acchmicghloadabbgabacfgnjhjkl", "acchmicghloadabbgabacfgnjjkl", false)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "abcdefghijkl", "abcdefghijkl", true)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvpbcjkl", "gabmanipulltatgioc", false)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl", "abcdefam", false)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "abicdefghijkmaabcdefghijkanmanilmbcdefjghijklmlm", "abicdefghijkmaabcdgabmanipultationcefghijkanmanilmbcdefghijklmlm", false)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "nbbbaaaacvnzrhmweyyrnilraccccbbcaaaccccbbaaaccccbbaaabcjkl", "gabmianipulcdabtatiocc", false)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani", "powerfulnjkl", false)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "gabmanipulaanmannitionc", "ggabmanipulataionc", false)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "powlerfulnjkl", "powerfuulnjkl", false)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "gjabcnjkl", "nnnnjgapbmanipultationckjkl", false)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "abcdefghijklmnopqrstuvwxyz", "nnjkl", false)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "abcanmeanidefghijklm", "abcanmanidefghijklm", false)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "logiaritahmic", "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm", false)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "gagabmabnipulatiabcdoncbc", "abcdefghabcdefghijklmnopqrstuvwxyzijklabcanmanidefghijklmm", false)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbbaaaccccbbaaaccccbbaaabclm", "njkabcadefgjklml", false)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "gabmanipaulationc", "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", false)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccnnjklccbbaaabcjklefghijklm", "abcdnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccibbaaaccnnjklccbbaaabcjklefghnbbcbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkliajklm", false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "thmicglanmanaoa", "thmicgloa", false)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "nbbbaaaaccbbaaaccccabaccccbbaaaccccbbaaaccccbbaaabcjkl", "powerful", false)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "yzabcdefghijklmnopqrstvnzrhmweyyrnilrxfziojjsvvucserwzggunqinzqkihncxxfchhuxjvlquvdnxlirainugnaolmshzduvwx", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcjkl", false)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "njknbbbaaaaccbbaaaccccabbaaaccccccbbaaaacccncbbaaaccccbbaaaccccccmanipulationbbaaabcjklanmani", "abkbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaacccaaccccbbaaabclm", false)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "bbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaaabc", "thmicgloa", false)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "njkabcadefgjklml", "abicdefghijkmaabcdefghijkanmanilmbcdefghijklmlm", false)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbaaaaccccbbaaaccccbbaaaccccbbaaaccccbbaakabcjklanmanibcdefghijklm", "thmicghloagabc", false)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "furpownnjkll", "atmioationmlmnoanianmaninmuli", false)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "nnnnjgabmanipultationckabcdnljkleffgknjkabcdeafgjkclmljkl", "mthmicgloa", false)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "thabcdefghhijkanmanilmmicgonomloa", "thabcdefghhijkanmanilmmicgloa", false)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "gabcnnbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmnopqrstuvwxyzccbbaaaccccbbaaaccccbbaaaccccbbaaabcabcdefmlfgjkl", "gabcnjkl", false)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "acchmicghloadabbgabacfgnjjkl", "nbbbaaaaccbbaaaccccabbaaacccccbbaaaaccccbbaaaaccabcdefghijklmntopqrstuvwxyzccbbbaaaccccbbaaaccccbbaaaccnnjklccbabaaabcjkl", false)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "anjknbbbaaaaccbbagabmanipultatiocaaccccabbaaaccccccbbacbbaaaccccbbaakabcjklanmanibcdefghijklm", "thmicghlcgabcthmicgloaoagabc", false)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
