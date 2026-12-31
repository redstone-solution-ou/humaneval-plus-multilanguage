package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s, substr string, expected int) {
	t.Helper()
	got := HowManyTimes(s, substr)
	if got != expected {
		t.Fatalf("case %d: HowManyTimes(%q, %q) = %d, expected %d", c, s, substr, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "", "x", 0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "xyxyxyx", "x", 4)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "cacacacac", "cac", 4)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "john doe", "john", 1)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "ababa", "aba", 2)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "abcdefg", "efg", 1)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "abababab", "aba", 3)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "hello world", "o", 2)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "aaaabbbbcccc", "bb", 3)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "12211221122", "122", 3)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "racecar", "car", 1)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "mississippi", "ss", 2)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "thequickbrownfox", "fox", 1)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "fizzbuzz", "zz", 2)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "aaaabbbbccccc", "bb", 3)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "bbb", "bb", 2)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "zz", "bbb", 0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "122", "zz", 0)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "bb", "bb", 1)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "misracecarsissippi", "ss", 1)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "abababab", "fox", 0)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "e", "e", 1)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "thequickbrownfox", "thequickbrownfox", 1)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "bb", "thequickbrownfox", 0)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "fizzbuzz", "fizzbuzz", 1)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "122", "12mississippi2", 0)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "aaacarabbbbcccc", "efg", 0)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "hello world", "fox", 0)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "ababa", "ababa", 1)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "fizzbuzz", "fizzzbuzz", 0)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "12mississippi2", "efg", 0)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "hello worrld", "ababao", 0)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "thebquickbrownfox", "thequickbrownfox", 0)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "aaacarabbbbcccc", "aaacabrabbbbcccc", 0)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "zz", "ababao", 0)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "thequickbrrownfox", "thequickbrrownfox", 1)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "hello woorrld", "abaabaaoo", 0)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "aaaabbbbcccc", "thequickbrownfox", 0)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "abababab", "hello woorrld", 0)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "zz", "efhello worrldssg", 0)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "fiuzzbuzz", "efg", 0)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "aaaabbbcbcccc", "hello woorrld", 0)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "bb", "bssb", 0)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "zz", "zz", 1)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "12hello woorrld", "zz", 0)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "bbaaaabbbcbcccc", "bssb", 0)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "sss", "sefhello worrldssgs", 0)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "fiuzzbuzz", "aaaabbbbccccc", 0)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "efg", "hello woorrld", 0)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "ababathequickbrownfox", "abaaba", 0)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "efgg", "12mtheqabaabaaoouickbrrownfoxississippi2", 0)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "bb", "mississippababao", 0)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "fizzbuzz", "fizzzbbbzz", 0)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "sss", "sfizzzbbbzzss", 0)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "ccar", "rccar", 0)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "efg", "abaabaabcdefg", 0)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "bbaaaabbbcbccc", "bbb", 1)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "hello world", "oo", 0)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "fizzbuz", "zzz", 0)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "aaaabbbcbcccc", "aaaaabbbcbcccc", 0)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "hello lwoorrld", "hello lwoorr", 1)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "eg", "egccarfiuzzbuzz", 0)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "12211221122", "1222", 0)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "efg", "efg", 1)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "ss", "ssfizzzbbbzzsss", 0)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "zz", "zzz", 0)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "s1222bssbs", "s1222bssbbs", 0)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "12hello woo1rrcarld", "zz", 0)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "hello worrlod", "ababao", 0)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "sfizabaabazbbbzzss", "sfizabaabazbbbzzsabcdefg", 0)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "ezzbuzz", "essfizzzbbbzzssszzbuzz", 0)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "zz", "zmississippababaoz", 0)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "mississiezzbuzzpi", "ss", 2)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "eg", "eg", 1)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "abababab", "ab", 4)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "12hello woorrld", "zzz", 0)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "efgbbaaaabbbcbcccc", "efgbbaaababbbcbcccc", 0)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "hello woorrld", "hello worldaaacarabbbbcccc", 0)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "aba", "aba", 1)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "ef12mtheqabaabaaoouickbrrownfoxississippi2g", "effg", 0)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "ezzbuzz", "efg", 0)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "cgareg", "careg122", 0)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "122bbaaaabbbcbcccc11221122", "1221122112aaaabbbcbcccc2", 0)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "sefhello worrldssgs", "aaaaabbbcbcccc", 0)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "fiuababathequickbrownfoxzzbuzz", "fiuizzbuzz", 0)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "zzz", "z", 3)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "fizzbuzz", "effg", 0)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "caregsfizabaabazbbbzzss122", "cggareg", 0)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "fiuzzbuzz", "egfg", 0)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "hellol lwoorr", "hellol lw", 1)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "12mtheqabaabaaoouickbrrownfoxississippi2", "efgg", 0)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "12hello whello lwoorroorrld", "zabababab", 0)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "zz", "zzzz", 0)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "hello lwoorr", "zz", 0)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "efg", "effizzbuzzfg", 0)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "efg", "egfg", 0)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "zef12mtheqabaabaaoouickbrrownfoxississippi2gz", "zz", 0)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "hello woorrld", "whello woorrld", 0)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "thequickbrownfox", "thequickbrownracecarfox", 0)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "bb", "thequickbrownracecarfoxbbb", 0)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "fiessfizzzbbbzzssszzbuzzuababathequickbrownfoxzzbuzz", "fiuizzbuzz", 0)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "bbaaaabbbcb12hello whello lwoorroorrldcccc", "bssb", 0)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "therbquickbrownfox", "thequickbrownfox", 0)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "bbaaaabbbcbccc", "oo", 0)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "aaaaabbbbaaaa", "aaa", 5)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "abcdefghijklmnopqrstuvwxyzabc", "abc", 2)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", "ipsum", 1)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "The quick brown fox jumps over the lazy dog.", "the", 1)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "aaaaaaaabaaaaaaa", "ba", 1)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "banana", "ana", 2)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "cacccccac", "cac", 2)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "fofofofofofofof", "of", 7)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "racecarapenapapayapineapple", "ap", 5)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "AAAAAAA", 44)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "dog.", "ap", 0)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "aaabrownaaaa", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "The quicfoxk brown fox jumps over the lazy dog.", "the", 1)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "The quick brown fox jumps over the lazy dog.", "foipsumx", 0)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, ".dogfox.", "dogfox.", 1)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", "ipsum", 1)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "ba", "aaaaadogfox.aa", 0)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "quickraceacarapenapapayapineapple", "quickracecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "AAAAAAA", "ap", 0)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "The quick brown fox jumps over the lazy dog.", "aaaaofabbbbtheaaaa", 0)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "the", "the", 1)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "The quick brown fox jumps over the lazy dog.", "aaaaofabbbbtheaelit.aaa", 0)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "aaaaaaaabaaaabrownaaaaaaaaaa", "ba", 1)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "abc", "abc", 1)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "quicfox", "ba", 0)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "sit", "sit", 1)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "The quick brown fox jumps over the lazy dog.", "The quick brown fox jumps over the lazy dog.", 1)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "gg.", "dog.", 0)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "cac", "cac", 1)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "quickraceacarapenapapayapineapple", "quickraceacarapenapapayapineapple", 1)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "amlazyet,", "ba", 0)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "cacccccac", "cacc", 1)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, ".dogfox.", "quickcfoxk", 0)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 1)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "quicfoxcacccccac", "quicfoxcacccccac", 1)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "aaabrownaaaa", "over", 0)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "The quicfoxk brown fox jumps over the lazy dog.", "cacccccac", 0)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "cacccccac", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "cacccccaac", "cac", 1)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "the", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "The quicfoxk brown fox jumps over the lazy dog.", "The quick brown fox jumps over the  lazy dog.", 0)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "AAAAAAA", "foipsuconsecteturmx", 0)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "AAAAA", "abc", 0)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "ataaaaaaaabaaaabrownaaaaaaaaaa", "thequickracecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "AAAAA", "elit.", 0)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "taaaaofabbbbtheaelit.aaahe", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "The quick brown fox jumps over the  lazy dog.", "brown", 1)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "baccac", "cacccccac", 0)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "ccccacc", "cacc", 1)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "cacccccaac", "quickraecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "taaaaofabbe", "ccccacc", 0)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "amet,", "cac", 0)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "consectetur", "ataaaaaaaabaaaabrownaaaaaaaaaa", 0)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe", "taaaaofabbbbtheaelit.abrownaahe", 0)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "ap", "of", 0)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "quicaccfox", "ba", 0)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "The quicfoxk brown fox jumps over the lazy dog.", "cacccccacipsum", 0)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "quickraceacarapenapapayapineapple", "eapple", 1)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", "ielit.psum", 0)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "aaabrownaaaa", "aaabrownaaaa", 1)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "aaaaadogfox.aa", "ccccacc", 0)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "consectetur", "consectetur", 1)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "over", "over", 1)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, ".dogfox", "dogfdox.", 0)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "abcdefghijklmnopqrstuvwxyzabc", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "foipsumx", "foipsumx", 1)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "aaaaaaaabaaaabrownaaaaaaaaaa", "aaaaaaaabaaaabrownaaaaaaaaaa", 1)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "ipsum", "ipsum", 1)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "consectetur", "consecur", 0)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "foipsumx", "cacccccaac", 0)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa", "ba", 0)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "b", "b", 1)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "sit", "foipsuconsecteturmx", 0)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "aaAAAAAaaaaaabaaaabrownaaaaaaaaaa", "ba", 1)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "foipsuconsecteturmx", "foipsuconsecteturmx", 1)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "aaAAAAAaaaaaabaaLorem ipsum dolor sit amet, consectetur adipiscing elit.aaaaaaaa", "ba", 1)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "eapple", "ap", 1)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "AAAAAAA", 44)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "bThe quick brown fox jumps over the lazycacccccacipsum dog.a", "bThe quick brown fox jumps over the lazy dog.a", 0)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "c", "cac", 0)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "amlazyet,", "amlazyet,", 1)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "bThe quick brown fox jumps over the lazy dog.a", "banana", 0)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "consectetur", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "cacccccac", "cacbaaaaofabbbbtheaelit.aaaa", 0)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "aaaaaaaabaaaaaaa", "jumps", 0)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "ccccacc", "ccccacc", 1)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "Lorem ipsum dolor sit amt, consectetur adipiscing elit.", "ipsum", 1)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "quicfoxcaccccccac", "quicfoxcacccccac", 0)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "abcdefghijklmnopqrstuvwxsityzabc", "abc", 2)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "bb", "bba", 0)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "cac", 0)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "AAAAA", "AAAAAAAA", 0)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "banana", ".dogfox.", 0)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "quicaccfox", "quicaccfox", 1)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "abcdefghijklmnopqrstuvwxsvityzabct", "abcdefghijklmnopqrstuvwxsityzabct", 0)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "foipsumx", "abcdefghijklmnopqrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "AAA", "ipsum", 0)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "cacccccac", "caac", 0)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "bbb", "bbbb", 0)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "Lorem ipsum dolor sit amt, consectetur adipiscing elit.", "cacccccaac", 0)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "taaaaofabcacccccacipsumbbbtheaelit.aaahe", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "abcdefghijklmnopqrstuvwxsvityzabct", 0)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "aaabbaaabbbbaaaa", "aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", 0)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "laz", "lazy", 0)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "caac", "cacccccac", 0)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "foipsuconsequickcfoxkurmx", "AAAAAAA", 0)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "bana", "thequickracecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "ipoversum", "aaaaadogfox.aa", 0)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "foipsuconsequickcfoxkurmx", "foipsuconsecteturmx", 0)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "amt,", 0)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "aaaaadogfLoremox.aa", "ccccacc", 0)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "quicfoxcacccccacc", "quicfoxcacccccacc", 1)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "The quicfoxk brown fox jumps over the lazy dog.", "quicaccfox", 0)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "thequickracecarapenapapayapineapple", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "over", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "b", "cac", 0)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "eapple", ".dogfox.", 0)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "consecur", "aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa", 0)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "quickraceacarapenapapayapineapple", "eaAAApple", 0)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "bba", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa", "bbaba", 0)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "aap", "ap", 1)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "abcdefghijklmnopqrstuvwxsityzabc", "The", 0)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "amlazyet,", "amlazyety,", 0)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "ccccacc", "cacac", 0)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "banaipsum", "thequickracecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "ccaccccccac", "caccccccac", 1)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "bana", "cquicfoxkacc", 0)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "ovlazycacccccacipsumer", "over", 0)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "bLorem ipsum dolor sit amet, consetctetur adipiscing elit.a", "ba", 0)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "cacccccac", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "bb", "cac", 0)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "aaaaadogfox.aa", "aaaaadogfox.aa", 1)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "foipsumx", "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "bbaccac", "cacccccac", 0)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "ataaaaaaaabaaaabrownaaaaaaaaaa", "aaabrownaaaa", 1)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "cacbaaaaofabbbbtheaelit.aaaa", "cacccccacipsum", 0)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "fofofofofofofofaaabrownaaaa", "oof", 0)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "amlazyety,", "amlazyety,", 1)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "taaaaofabbbbtheaelit.aaahbThee", "taaaaofabbbbtheaelit.aaahe", 0)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "amet,", "AAAAA", 0)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "over", "dog.", 0)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "aaAAAAAaaaaaabaaLorem", "quicfox", 0)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "oveamt,", "dog.", 0)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "cacccccac", 0)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "tAAAAAAAAAAAbanaAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "ovlazycacccccacipsumer", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", 0)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "cacbaaaaofabbbbtheaelit.aaaa", "aap", 0)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "The quick brown fox jumps over the lazy dog.", "sit", 0)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "consectetur", "bLorem ipsum dolor sit amet, consetctetur adipiscing elit.aconsecur", 0)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "dog.", "dog.", 1)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "aaaamt,", "amt,", 1)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "cacbaaaaofabbbbtheaelit.aaaa", "cacbaaaaofabbbbtheaelit.aaaa", 1)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "AAAAAAA", "AAAAAAA", 1)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "bb", "sit", 0)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "qLoremuicaccfox", "ba", 0)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "taaaaofabbe", "celit.acccacc", 0)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "baccac", "ccacccccac", 0)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "aaaamt,", "cacccccacamt,", 0)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "cacccccac", "cacccccac", 1)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "caac", "caac", 1)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "ap", "quick", 0)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "quicaccfox", "aa", 0)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.", "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.", 1)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "thequickracecarapenapapayaquicfoxcacccccaccpineapple", "thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple", 0)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.", "over", 0)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "abcdefghijklmnopqrstuvwxyzabc", "oever", 0)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, ".dogfox.", "quicfoxcacccccacc", 0)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "AAAAA", "ba", 0)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "banana", "bbaba", 0)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa", "oof", 0)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "consectetur", "The", 0)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "AAA", "cac", 0)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "dog.a", "epjs", 0)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "ipoccccaccversum", "aaaaadogfox.aa", 0)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "aap", "cacbaaaaofabbbbtheaelibLoremaaaa", 0)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "ataaaaaaaabaaaabrownaaaaaaaaaa", "The quicfoxk brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "amt,", "sit", 0)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, ".dogfox", "dogfox.", 0)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "Lorem ipsum dolor sit amet, consetctetur adipiscing eliot.", "ipsum", 1)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "cac", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "taaaaofabbbbtheaelit.aaahbThee", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "AAAAAAA", "AAAAAA", 2)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "elit.a", "foipsuconsequickcfoxquicfoxcaccccccackurmx", 0)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "consecteur", "ataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaa", 0)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "cquicfoxkacc", "quick", 0)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "AAAAAA", "AAAAAAAA", 0)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "AAA", "bbelit.a", 0)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "Lorem ipsum dolor sit amet, consetctetur aditamet,piscing elit.", "quicaccfoxsit amet, consetctetur adiamet,piscing elit.", 0)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "The quicfoxk brown fobbaccacx jumps over the lazy dog.", "The quick brown fox jumps over the  lazy dog.", 0)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "aaaaabbbbaaaa", "aaaaabbbbaaaa", 1)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "fofoothequickracecarapenapapayapineapplefoofof", "of", 3)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "The quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.", "The quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.", 0)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "foipsuconsecteturmx", "foataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmx", 0)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "quicfoxcacccccac", "cacccccac", 1)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "cac", "cafoipsuconsecteturmxc", 0)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "foipsumx", "abcdefghijklmnopqrstuvwxsvityzabct", 0)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "the", "AAAAAA", 0)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "ba", "ba", 1)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "cacccccacamt,", "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", 0)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "quicfoxcacccccacc", "quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc", 0)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "cacccccaac", "cacc", 1)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "quicaccfox", "elit.a", 0)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "bba", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "consectetur", "consuecur", 0)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "ccccacc", "fofofofofofofof", 0)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.", "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa", 0)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "etaaaaofabbe", "taaaaofabbe", 1)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "anab", "ana", 1)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "boverb", "sit", 0)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "ovlazycacccccer", "over", 0)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "fobccacx", "aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa", 0)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "gg.", "dodg.", 0)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et,", "amet,", 2)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "quickcfoxk", "qLoremuicaccfox", 0)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "taaaaobfabbbbtheaelit.aaahe", "TThe quick brown fox jumps over the lazy dog.he quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "Lorem ipsum odolor sit amet, consetctetur adipiscing elit.", "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", 0)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "Thconsecteture", "The", 0)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "bba", "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa", 0)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "AAA", "ap", 0)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", "ipsu", 1)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "quicfoxacccccac", "quicfoxcacccccac", 0)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "aaabrownaaaaa", "over", 0)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "aaAAAAAaaaaaabaaaabrownaaaaaaaaaa", "foataaLorem", 0)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "cccacc", "cccquicfoxcacccccaccacc", 0)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "aaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaa", "ccacccccac", 0)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "caccccc", "cacc", 1)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "AAAAAAA", "aap", 0)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "cafkoipsuconsequickcfoxkurmxcac", "cafoipsuconsequickcfoxkurmxcac", 0)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "quickcfoxk", "quickcfoxk", 1)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "aaaamt,", "aaaamt,", 1)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "dodg.", "abc", 0)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "AA", "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.", 0)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "abc", "ab", 1)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "aaaaababbbaaaa", "aaa", 5)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "abcdefghijklmnopqrstuvwxsityzabc", "abcdefghijklmnopqrstuvwxsityzabc", 1)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "aaabrownaaaaa", "aaabrownaaaa", 1)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "fofofofofofofof", "AAAAAAAthequickracecaraaaapenapapayaquicfoxcacccccaccpineappleAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", 0)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "eliot.", "ap", 0)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "cccacc", "ccaccccccac", 0)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "Lorem ipsum dolor sit amet, consetctetur adipiscilang elit.", "dolor", 1)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "aaaabrownaaaa", "aaabrownaaaa", 1)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "quuicaccfox", "elit.a", 0)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "quickraceacarapenapapayapineapplee", "quickraceacarapenapapayapineapple", 1)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "cac", "cacccccaac", 0)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn", "brothequickracecarapenapapayaquicfoxcacccccaccpineapplewwn", 0)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "gg", "brownfoipsuconsequickcfoxquicfoxcaccccccackurmx", 0)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "amet,", "aemet,", 0)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "caacc", "caac", 1)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", "AAA", 0)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAelit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmxAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn", "brothequickraAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcarapenapapayaquicfoxcacccccaccpineapplewwn", 0)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "o.dogffox", "aaaaofabbbbtheaaaa", 0)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "foipsuconsecteturmx", "faaaaaaaabaaaaaaaoiconsecteturmx", 0)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "foipsumx", "eaAAApple", 0)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "dog.he", "consuecur", 0)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "racecarapenapapayapineapple", "quickcfoxk", 0)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "dodg.", "b", 0)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "bbc", "cacccccac", 0)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "elit.aconsecur", "bbbbquicfoxcacccccacap", 0)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "brown", "brown", 1)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "foipsuconsecteturmx", "faaaaaaaabaaaaoiconsecteturmx", 0)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple", "quickracecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "The qfoxuick brown fox jumps over the lazy dog.", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "of", "brown", 0)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "fmoipsumx", "foipsumx", 0)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "elit.aconsecur", "ab", 0)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "amlazyetquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccThconsectetureccccackurmx fox jumps over azy dog.oxcacccccacc", "amlazyetquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc", 0)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "ovver", "oveThe quicfoxk brown fobbaccacx jumps over the lazy dog.r", 0)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "cacccc", "caac", 0)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "amt,", "aaabrownaaaa", 0)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", 1)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "tAAAAAAAAAAdolorAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "The quick brownn fox jumps over the lazy dog.", "the", 1)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAadipiscingAAAAAAAAAAAAAAAAAAAAAAAABhe", 1)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "quickraceacarapeabcnapapayapineapple", "eapple", 1)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe", 1)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "cacccccacccac", "cacc", 2)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "baditamet,piscinga", "quicaccfox", 0)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "etaaaaofabbe", "etaaaaofaeapplee", 0)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "ipsu", "cacc", 0)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "elit.aconsecur", "elit.aconsecur", 1)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "foipsumx", "cfofoothequickracecarapenapapayapineapplefoofofacccccaac", 0)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "ccaccccccac", "ccaccccccac", 1)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "foipsuconsecamlazyety,teturmx", "foipsuconsecteturmx", 0)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "aaaabrownaaaa", "brown", 1)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "elit.aaaaaaaa", "quicfox", 0)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "etaaaaofaeapplee", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "oveamt,", "aemet,", 0)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "foipsuconsecteturtmx", "foipsuconsecteturtmx", 1)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, ".cafoipsuconsecteturmxcdogfox.", ".dogfox.", 0)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "aaaaabbbbaaaa", "aaaaabbbbaaaaa", 0)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "gg.", "Thconsecteture", 0)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "aaAAAAAaaaaaabaaaabrownaaaaaaaAaaa", "cacccccac", 0)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe", "taaaaofabbbcfofoothequickracecaracaaccpenapapayapineapbbaccacplefoofofacccccaacbtheaelit.abrownaahe", 0)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "bannana", "banana", 0)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "cacccccc", "cacc", 1)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "dog.r", "cquicfoxkacc", 0)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "ba", "abcdefghijklmnopqrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "cacccccacipsum", "cacccccacipsum", 1)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "sist", "sist", 1)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "cafoipsuconsequickcfoxkurmxcac", "cafoipsuconsequickcfoxkurmxcac", 1)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "bLorem ipsum dolor sit amet, consetctetur adipiscing elit.a", "bThe quick brown fox jumps over the lazycacccccacipsum dog.a", 0)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "laz", "cacccccacipsum", 0)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "caccccccaac", "cacccccaac", 0)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "ovvr", "ovver", 0)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "foipsucAAAAAx", "foipsuconsecteturtmx", 0)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "foipsuconsecteturmx", "aquicaccfoxsit", 0)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "quicfoxcacccccocac", "quicfoxcaccccThe quicfoxk brown fox jumps over the lazy dog.cac", 0)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "bbbbquicfoxcacccccacap", "bbbbquicfoxcacccccacap", 1)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "bbb", "oever", 0)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "taaabbaaabbbbaaaahe", "the", 0)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "browwn", "brown", 0)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "Lorem", "banana", 0)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "foipsuconsecteturmx", "fquickcfoxkaaaaaaaabaaaaoiconsecTThe quick brown fox jumps over the lazy dog.he quick brown fox jumps over the lazy dog.teturmx", 0)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "eappleThe qfoxuick brown fox jumps over the lazy dog.", "The qfoxuick brown fox jumps over the lazy dog.", 1)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "quicaccfoxsit amet, consetctetur adiamet,piscing elit.", "quicaccfoxsit amet, consetctetur adiamet,piscing telit.", 0)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "acaac", "caac", 1)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "ataaaaaaaabaaaabrownaaaaaaaaaa", "thequickracelcarapenapapayapineappl", 0)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "quicfoxdolor", "The", 0)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "ccaccccccac", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "ipsu", "sit", 0)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "caac", "ba", 0)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "baccac", "baccac", 1)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "caaaabrownaaaaac", "ccccacc", 0)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "Lorem ipsum dolor sit amet, consectetur adip.iscing elit.", "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", 0)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "faaaaaaaabasecteturmx", "faaaaaaaabasecteturmx", 1)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "dog.aaaaaofabbbbtheaaaa", "epjs", 0)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "browwn", "browwn", 1)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "thequickracecaraaaapenapapayaquicfoxcacccccaccpineapple", 0)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "racecarapenapapayapineapple", "racecarapenapapaeyapineapple", 0)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "oof", "bThe quick brown fox jumps over the lazy dog.a", 0)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "Lorem ipmet, consectetur adip.iscing elit.", "Lorem ipsum dol adipiscing elit.", 0)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "amet,", "aemaditamet,piscing", 0)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "aquicaccfoxsit amet, consetctetur adiamet,pistcing elit.et,", "amlazyet,", 0)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "caccccccacac", "cacccccacac", 0)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "quickcfoxk", "quic", 1)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", "ana", 0)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "ccabbbccccccac", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "brothequirckracecarapenapapayaquicconsetcteturfoxcacccccaccpineapplewwn", "brothequickracecarapenapapayaquicfoxcacccaaaaofabbbbtheaelit.aaaccaccpineapplewwn", 0)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "AAAAAA", "sist", 0)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "dol", "a", 0)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "aaaamt,", "racecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "fofoothequickracecarapenapapayapineapplefoofof", "abcdefghijklmnopqrstuvwxsvityzabct", 0)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "dog.a", "cacc", 0)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "taaaaofoipsumxfabbbbtheaelit.aaahe", "The quick brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "aaAAAAAaaaaaabaaaabrownaaaaaaaaaaa", "quicfoxamlazyet,k", 0)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "cacccccacccac", "banana", 0)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc", "cacccccacccac", 0)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "foipsruconsecteturmquicfoxcaccccccacx", "foipsuconsecteturmquicfoxcaccccccacx", 0)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "elit.aaaaaaa", "consectetur", 0)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "dogfdox.", "quickraceacarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "dog.", "gdog.", 0)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "qLoremuicaccfox", "of", 0)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "Lor", "Lorem", 0)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "aaabrowanaaaa", "aaabrowanaaaa", 1)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "caccccaaataaLoremc", "caccccaaataaLoremc", 1)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "ccafkoipsuconsequickcfoxkurmxcac", "ccafkoipsuconsequickcfoxkurmxcac", 1)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "banana", "g.dogfox.", 0)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "AquicfoxAAAAA", "cafkoipsuconsequickcfoxkurmxcac", 0)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "cacccccc", "aaaaofabbbbtheaelit.aaa", 0)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "faaaaaaaabaaaaoiconsecteturmx", "foipsucoonsecteturmx", 0)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "adipiscingcor", "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe", 0)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "quiickraecarapenapapayapineapple", "quickraecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or", "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or", 1)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "cccquicfoxcacccccaccacc", "b", 0)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "banna", "anna", 1)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "cactAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABheccc", "cactAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAhAAAAAAAAAAAAAABheccc", 1)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "ieliLorem ipsum dol adipiscing elit.t.psum", "ielit.psum", 0)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "bananna", "bThe quick brown fox jumps over the lazy dog.a", 0)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "vvr", "vvr", 1)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "The quick brown fox jumps over the lazy dog.", "The quick brown fox jumps ovefr the lazy dog.", 0)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "taaaaofabbbbtheaelit.aaahbThee", "tAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", 0)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "aaabrowanaaaa", "aaaabrowanaaaa", 0)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "ovver", "sit", 0)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "aqeuicaccfoxsit amet, consetctetur adiamet,pistcing elit.et,", "aquicaccfoxsit amet, consetctetur adiamet,pistcing elit.et,", 0)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "aaaaabbbbaaaaa", "aaaaabbbbaaaa", 1)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "thequickracelcarapenapapayapineappl", "the", 1)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "", "adipiscilang", 0)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "tAAAAAAAAAAAAAAapAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "c", 0)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "Lorem ipsum dol adipiscing elit.", "Lorem ipsum dol adipiscing elit.", 1)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or", "Lorem ipsum dol adipiscing adip.iscingit.", 0)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "fofoothequickracecarapenapapayapineapplefoofof", "abcdeuvwxsvityzabct", 0)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "Lorem ipsum dolor sit amet, consetctetur adipiscilng eolit.", "Lorem ipsum dolor sit amet, consetctetur adipiscilng elit.", 0)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et,", "bba", 0)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "consecttetur", "The", 0)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "fofoothequickracecarapenapapayapineapplefoofof", "oabcdefghijklmnopqrstuvwxsvityzabctf", 0)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "b", "bbbb", 0)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "amet,", "aemaditametn,piscing", 0)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "aemet,", "aemet,", 1)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "dooveamt,dg.", "dodg.", 0)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "Lorem ipsum dolor sit amet, consetcteadipiscilangtur adipiscing elit.", "Lorem ipsum dolor sit amet, consetctetur adipiscing elit.", 0)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "etaaaaaofabbe", "etaaaaofabbe", 0)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "abcc", "abcc", 1)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "bananna", "bananna", 1)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "faaaaaaaabasecteturmx", "aaabrowanaaaa", 0)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "quickraceacarapenapapayapineapple", "quickraceacarapenapapayapineappple", 0)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "dolor", "Lorem ipsum dol adipiscing elit.", 0)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "Lorem ipmet, consectetur adip.iscing elit.", "Lorem ipmet, consectetur adip.iscing elit.", 1)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe", "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe", 1)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "aaaaoaaabbThefabbbbtheaelit.aaa", "cacccccc", 0)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "aaabbaaabbbbaaaa", "browwn", 0)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "ipsum", "quicbbbbquicfoxcacccccacapk", 0)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "quickraceacarapenapapayapineapelit.t.psumple", 0)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "aaaaabbbbaaaa", "aacaccccccacacaaabbbbaaaaa", 0)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "quuicaccfox", "faaaaaaaabasecteturmx", 0)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "abcdefghijklmnopqrstuvwxyzabc", "quicfoxcacccccacc", 0)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "abcc", "elit.aconsecur", 0)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "browwn", "etaaaaaofabbe", 0)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "foipsucaaabbaaabbbbaaaaonsecteturmx", "foataaLorem ipsum dolor sit amet, consetctetur adipiscing elit.aaaaaabaaaabrownaaaaaaaaaaipsuconsecteturmx", 0)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "dogetaaaaofaeapplee.cac", "dog.cac", 0)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "dolor", "ana", 0)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "laz", "laz", 1)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "banaipsum", "acaadog.rc", 0)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "thte", "the", 0)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a", "bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a", 1)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or", "aemaditametn,piscing", 0)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "caacc", "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "AA", "AA", 1)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "caaaabrownaaaaac", "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa", 0)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "cquicfoxkacc", "dog.r", 0)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "banaana", "banaacaccccccacacaaabbbbaaaaaana", 0)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "quicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dog.oxcacccccacc", "bThe quick brown fox jumps over the lazycacccccacipsum dog.a", 0)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "AAA", "bThe quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a", 0)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "caaaabrownaaaaaac", "aaaaathequickracecarapenapapayapineapplerownaaaaaaaaaa", 0)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "LLorem ipsum dolobanar sit amt, consectetur adipiscing elit.or", "taaaaofoipsumxfabbbbtheaelit.aaahe", 0)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "fobccacx", "taaaaobfabbbbtheaelit.aaahe", 0)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "cacbaaaaofabbbbtheaelibLoremaaaa", "Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit.", 0)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "caccccc", "AA", 0)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "The quicfoxk brown fox jumpxs over the lazy dog.", "quicaccfoxsit", 0)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "acaagdog.rc", "acaadog.quickraceacarapeabcnapapayapineapplerc", 0)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "bbbb", "bbbb", 1)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "dog.aaaaaofabbbbtheaaaa", "ovvr", 0)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "adiamet,piscing", "bannana", 0)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "ccaac", "caac", 1)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "cacccccac", "cacccccacipsum", 0)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "eielit.psumfabbe", "etaaaaofaeapplee", 0)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "aquicaccfoxsit amet, consetctetur adiamet,piscing elit.et,", "bThe quick brown fox jumps over the lazycacccccacipsum dog.a", 0)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "racecarapernapapayapineapple", "racecarapernapapayapineapple", 1)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "tAAAAAAquicfoxAAAAAeAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABhe", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "a", "AAAAAA", 0)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "bbelit.a", "acaadog.rc", 0)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "bThse quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a", "bThse quick brown fox jumps over the lazycaccoveamt,cccacipsum dog.a", 1)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "bba", "quicfox", 0)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, ".cafoipsuconfobbaccacxsecteturmxcdogfox.", ".cafoipsuconsecteturmxcdogfox.", 0)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "ccabcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabcccacc", "fofofofofofofof", 0)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "browbwn", "browwn", 0)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "aaaaamt,", "bbc", 0)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "banaana", "aaa", 0)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "bbbbb", "bbbb", 2)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "banaipsum", "banaipsum", 1)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "dogovlazycaccccAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.", "dogovlazycacccccacipstAAAAAAquicfoxAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABheumer.", 0)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "abcc", "aabcc", 0)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "anab", "adiamet,pistcing", 0)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "cacccccaac", "cacccccaac", 1)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "caacccccac", "caacccccac", 1)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "aap", "aaabbThe quicfoxamlazyet,k brownfoipsucolnsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaaap", 0)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABcacccccaac", "caac", 1)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "quicfoxcacccccac", "racecarapenapapaeyapineapple", 0)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "aaAAAAAaaaaaabaaaabrownaaaaaaaaaa", "quickcfoxk", 0)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "foipsumx", "dodg.", 0)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa", "fofofofofofofofaaabroaaAAAAAaaaaaabaaaabrownaaaaaaaaaaaaaa", 1)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "abcdefghijklmnopqrstuvwxsityzabc", "ThLorem ipsum dolor sit amet, consetctetur adipiscilang elit.e", 0)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "aaAAAAAaaaaaabaaLorem", "daog.a", 0)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "vvr", "ba", 0)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "faaaaaaaabaaaaoaaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaiconsecteturmx", "faaaaaaaabaaaaoaaabbThe quicfoxamlazyet,k brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumups over the lazy dog.aabbbbaaaaiconsecteturmx", 1)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "celit.aaaaaaacabcdefghijklmnopqovlazycacccccacipsumerrshtuvwxyzabcccacc", "dgog.cac", 0)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "The quicfoxk brown fox jumps over the lazy dog.", "cacccccabThe quick brown fox jumps over the lazy dog.ac", 0)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "laz", "cccaacacccccacipsum", 0)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "Lorem ipsccccaccum dolor sit amet, consetctetg elit.", "Lorem ipsum dooveamt,or sit ametfaaaaaaaabaaaaaaaoiconsecteturmx, consetctetur adipiscing elit.", 0)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "The quicfoxk brown foxbrothequickracecarapenapapayaquicfoxcacccaaaaofabbbbtheaelit.aaaccaccpineapplewwn jumps over the lazy dog.", "The quicfoxk brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "elit.", "Lor", 0)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "gg.", "dogg.dg.", 0)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "bbaba", "bbaba", 1)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "aaabrquicbbbbquicfoxcacccccacapkaquicaccfoxsitowanaaaa", "aaabrowanaaaa", 0)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "quicfoxcacccccacc", "taaabbaaabbbbaaaahe", 0)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "The quicfoxkthe brown fox jumps over the lazy dog.", "The quicfoxk brown fox jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "cacccccabThe", "ab", 1)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "The quick brown fps over the lazy dog.", "The quick brown fps over the lazy dog.", 1)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "aaaaabbaaAAAAfoipsuconsequickcfoxkurmxAaaaaaabaaaabrownaaccccaccaaabbaaaa", "aaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", 0)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc", "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc", 1)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "abcdefghijklmnopqovlazycacccccacipsumerrstuvkwxyzabc", "abcdefghijklmnopqovlazycacccccacipsumerrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "quicacthequickracecarapenapapayapineapplecfox", "quicaccaaaaaaaabaaaabrownaaaaaaaaaafox", 0)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "cccaacacccccacipsum", "etaaaaofaeapplee", 0)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "fofofbLorem ipsum dolor sit amet, consetctetur adipiscing elit.aofofofofof", "fofofofofofofof", 0)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "consuecurAquicfoxAAAAA", "consuecur", 1)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "aaaaaaelit.aaaaaaaaabaaaabrownaaaaaaaaaa", "aaaaaaaabaaaabrownaaaaaaaaaa", 1)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "of", "ccaac", 0)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "elit.aconsbbbbecu", "elit.aconsecu", 0)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "g.dogfox.", "aaaabofabbbbtheaaaa", 0)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "quicaccfoxsit amet, consetctetur adiamet,piscing elit.", "quicaccfoxsit amet, consetctetur adiamet,piscing elit.", 1)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABhe", 1)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", "acaagdog.rc", 0)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "ab", "ba", 0)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "cafoipsuconsequickcfoxkurmxcac", "consuecur", 0)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "quiaaaaoaaabbThefabbbbtheaelit.aaacfoxcacccccac", "cacccccaquicfThe quicfoxk brownfoipsuconsequickcfoxquicfoxcaccccccackurmx fox jumps over azy dofoxcaccc", 0)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", "taaaaofabbbbtheaelitaaaaofabbbbtheaaaa.abrownaahe", 0)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapcaaabbaaaa", "tAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAquickracecarapenapapayapineappleAAAAAABheaaaaabbaaAAAAAaaaaaabaaaabrownaaccccaccaaabbaaaa", 0)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "celit.aaaaaaacabcdefghijklmnopqovlazycacccccacipsumerrshtuvwxyzabcccacc", "dgog.cacc", 0)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "Lorem ipsum dolor sit amt, consectetur adipiscing elit.", "cac", 0)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "abaccac", "ccacccccac", 0)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "theequickracecarapenapapayaquicfoxcacccccaccpineapple", "theequickracecarapenapapayaquicfoxcacccccaccpineapple", 1)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit.", "Lorem ipsum dolor sit amet, consetctetur aditpiacaacscilang elit.", 1)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "", "xyz", 0)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "hello", "hello world", 0)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "apple", "pineapple", 0)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "12$34$56", "$", 2)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "x", "x", 1)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "x", "y", 0)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, " ", " ", 1)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "hellohello", "hello", 2)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "aaaaaa", "aa", 5)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "abcabcabc", "abcabc", 2)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "racecarapenapapayapineapple", "ana", 0)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "The quick brown foxamet, jumps over the lazy dog.", "the", 1)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "anaap", "ana", 1)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "racecarapenapapayapineapple", "The quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "elit.", "abcdefghijklmnopqrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "racecarrapenapapayapineapple", "ana", 0)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "aAAAAAAAna", "racecaracecarrapenapapayapineapplerrapenapapayapineapple", 0)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "aaaaaaaabaaaaaaa", "jumpsba", 0)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "ipsum", "the", 0)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "racecarapenapapayapineapple", "appp", 0)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "AAAAaaaaaaaabaaaaaaaAAA", "AAAAAAA", 0)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "anabanana", "ana", 3)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "anracecarapenapapayapineapplea", "ana", 0)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "of", "fofofofofofofof", 0)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "racecarapenaapapayapineapple", "ap", 5)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "ipsum", "sit", 0)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "racecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "AAAAAAAA", 43)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "ba", "basit", 0)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "ap", "ap", 1)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "consectetur", "racecaracecarrapenapapayapineapplerrapenapapayapineapple", 0)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "of", "of", 1)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "ana", "anaap", 0)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "anaba", "anabanana", 0)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "consecteturr", "consectetur", 1)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "foxamet,", "foxamet,", 1)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "anracecarapenapapayapineapplea", "an", 1)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "AAAAAAAA", "racecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "racecarrapenapapayapineapple", "racecarrapenapapayapineapple", 1)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "aaaa", "aaa", 2)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "aaaaaaaabaaaaaaa", "jfoxumpsba", 0)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "racecaAAAAAAArapenapapayapineapple", "ana", 0)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "Lorem", "aAAAAaaaaaaaabaaaaaaaAAAaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "fofofofofofofof", "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", 0)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "oof", "of", 1)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "anracecarapenapapayapineapplea", "lazzy", 0)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "fofofofofofofof", "lazy", 0)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", "sit", 1)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "foxaet,", "quick", 0)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "foxamconsecteturet,", "foxamet,", 0)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "abcdefghijklmnopqrstuvwxyzabc", "abcdefghijklmnopqrstuvwxyzabc", 1)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "anaap", "aaaaaaaabaaaaaaaana", 0)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "racecarapenapapayapineapple", "na", 1)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "racecarapenanpapayapineapple", "foxaet,", 0)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "AAAAAAA", "consecteturr", 0)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "aaaaabbbbaaaa", "of", 0)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "anaap", "anaap", 1)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "Lorem", "ipsum", 0)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "consecrteturr", "consecteturr", 0)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "ba", "of", 0)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "racecarapenaapapayapineapple", "The quick brown foLoremxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "The", "ap", 0)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "ajumpsaaa", "jumps", 1)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "abcdefghijklmnopqrstuvwxyzabcipsum", "ipsum", 1)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "aaaaaaaabaaaaaaa", "ana", 0)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "na", "racecaracecarrapenapapayapineapapapayapineapple", 0)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "ba", "an", 0)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "abasitna", "ana", 0)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "abasitna", "racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple", 0)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "obrownf", "anabanana", 0)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "ajumpsaaa", "racecaracecarrapenapapayapineapapapayapineapple", 0)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "racecarapenanpapayapineapeple", "foxfaet,", 0)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "fofofofofofofof", "dog.", 0)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "abcdefghijklmnopqrstuvwxyzabcipsum", "consectetur", 0)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "Thazy dog.", "the", 0)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "racepcaAAAAAAArapenapapayapineapplee", "ana", 0)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "The", "dog.", 0)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "racecarapenapapayapineapple", "ba", 0)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "appp", "apppp", 0)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "racecarapenaapapayapineapple", "racecarapenaapapayapineapple", 1)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "abasitna", "ba", 1)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "of", "aaaaabbbbaaaa", 0)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "appp", "appp", 1)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "cacccccac", "appp", 0)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "AAAAaaaaaaaabaaaaaaaAAA", "racepcaAAAAAAArapenapapayapineapplee", 0)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "racepcaAAAAAAArapenapaadipiscingpayapineapplee", "aaaaaaaabaaaaaaaaana", 0)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "cacc", "cacc", 1)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "elit.", "abcdefghijklmnopqrappppstuvwxyzabc", 0)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "the", "lazy", 0)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "ajumpsaaa", "anaba", 0)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "AAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAA", "Aelit.AAAAAA", 0)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "foxamconsecteturet,", "p", 0)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "na", "sit", 0)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "appppconsAelit.AAAAAAectetur", "consecteturr", 0)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "consecteturr", "consecteturr", 1)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "na", "anaba", 0)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "aaaaabbbbaaaa", "consectedturThe quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "The quick brown fox jumps over the lazy dotheg.", "racecarapenaapapayapineapple", 0)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "racecarapenanpapayapineapple", "foxfaet,", 0)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "ba", "babcdefghijklmnopqrstuvwxyzabcsit", 0)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "fofofofofofofof", "dolorof", 0)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "oof", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", 0)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "appp", "app", 1)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "cacccccac", "foxaet,", 0)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "The quick brown fox jumps over the lazy dotheg.", "racecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "foxfaect,consecteturr", "appppconsAelit.AAAAAAectetur", 0)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "appppconsAelit.AAAAAAectetur", "conse ctedturThe quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "aAAAAAAAna", "aAAAAAAAnaracecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "foxamconsecteturet,", "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", 0)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "oof", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", 0)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "foxamconsecteturet,", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", 0)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "Aelit.AAAAAAA", "Aelit.AAAAAA", 1)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "AAAAAAAA", "AAAAAAA", 2)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "aaaaabbbbaaaa", "e", 0)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "conse ctedturThe quick brown foxamet, jumps over the lazy dog.", "abcdefghijklmnopqrappppstuvwxyzabc", 0)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "abcdefghijklmnopqrstuvwxyzaaAAAAAAAnabcipsum", "consectetur", 0)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "foxamconsecteturet,", "pp", 0)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "aaaaabbbbafofofofofofofofaaa", "aaaaabbbbafofofofofofofofaaa", 1)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "aaaaaaaabaaaaaaa", "appp", 0)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", "conse ctedturThedotheg. quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "jumpsba", "AAAAAAA", 0)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "aaaaabbba", "aaa", 3)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "elit.", "jumpsba", 0)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "racecarapenaapapayapineappale", "racecarapenaapapayapineappale", 1)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "consecteturr", "racecarapenaapapayapineapple", 0)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "foxaomconsecteturet,", "foxamconsecteturet,", 0)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "conse ctedturThedotheg. quick brown foxamet, jumps over the lazy dog.", "aaa", 0)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "pcacp", "AAAAAAAA", 0)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "fofofofofofofof", "racecaAAAAAAArapenapapayapineapple", 0)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "aaaaracecarapenanpapayapineapeplea", "aaaaa", 0)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "Lorem", "cac", 0)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "The quick brown foLoremxamet, jumps over the lazy dog.", "an", 0)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "aanaap", "aaaaaaaabaaaaaaaana", 0)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "conse ctedturThsit over the lazy dog.", "conse ctedturThe quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "AAAAAAAanaba", "AAAAAAAanaba", 1)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "racecarapenaapapayapineapple", "The quick brown fox jumps over the lazy dotheg.", 0)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "dog.", "foxamconsecteturet,", 0)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "quAAAAAAAAA", "quAAAAAAAAA", 1)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "elit.", "basit", 0)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "consectetuabcdefghijklmnopqrappppstuvwxyzabcrr", "consectetur", 0)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", 0)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "babcdefghijklmnopqrstuvwxyzabcsit", "consecuteturr", 0)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", 1)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "racecarapenapapayeapineapple", "ba", 0)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "foxaet,", "foxaet,", 1)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "cacccccac", "consecteturr", 0)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "baa", "ba", 1)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "anaaa", "anaaa", 1)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "racecarapenaapapayapineappale", "an", 0)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "anaap", "apfoox", 0)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "app", "apppp", 0)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "quick", "quicik", 0)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "conse", "The quick brown foxamet, jumps over the lazy doTg.", 0)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "sbasit", "an", 0)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", 1)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "nna", "racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple", 0)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "anaaaLorem", "anaaa", 1)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "conse", "coonse", 0)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", "consectetur", 1)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "racecarapenaapapayapineappale", "racecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "foxamet,", "fxoxamet,", 0)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "apppp", "appp", 1)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "basit", "apppp", 0)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "oxaet,", "foxaet,", 0)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", "abc", 0)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "racepcaAAAAAAAranpenapapayapineapplee", "racepcaAAAAAAArapenapapayapinThazy dog.eapplee", 0)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "e", "conse", 0)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "AAAAAAAA", "quicik", 0)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "ana", 0)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "sbasit", "anaap", 0)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", 1)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "AAAAAAAA", "AAAAAAAA", 1)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "fooff", "foof", 1)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "basit", "basit", 1)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "aaaaabbbbafofofofofofofofaaa", "Thazy dog.", 0)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "na", "anaana", 0)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "sit", "na", 0)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "racecarapenaapapayapineappapfooxale", "racecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "Aelit.AAAAAA", "racecaracecarrapenapapayapineapplerrapenapapayapineapple", 0)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "racecarapenaapapayapineappapfooxale", "ana", 0)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr", "aaa", 0)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "The", "ddog.", 0)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "foxamconsecteturetp,", "foxaomconsecteturet,p", 0)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "anaba", "anaba", 1)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "over", "racecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", "bc", 0)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "aThazynaap", "anaap", 0)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "The", "TAAAAaaaaaaaabaaaaaaaAAAhe", 0)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "e", "laazy", 0)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "coonsecteturr", "consecteturr", 0)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "conse ctedturThsit over the lazy dog.", "aThazynaap", 0)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "thhe", "the", 0)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "basit", "bassit", 0)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "foLoremxamet,", "quicik", 0)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "anaba", "abcdefghijklmnopqrappppstguvwxyzabc", 0)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "annnaaba", "anaba", 0)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "sit", "bassit", 0)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "racecaracecarrapenapapayapineapplerrapenapapayapineapple", "racecaracecarrapenapapayapineapplerrapenapapayapineapple", 1)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "fofofofofofofof", "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", 0)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", 0)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "racepcaAAAAAAArapenapapayapineapplee", "racecaAAAAAAArapenapapayapifoxaet,neapple", 0)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "sbasist", "anaap", 0)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "sitfox", "bassit", 0)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "bAAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAAa", "ba", 1)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", "oxaet,", 0)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "fofofofofofofof", "racecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr", "jracecarapenanpapayapineappleumps", 0)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "sit", "ncaca", 0)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "jumpsba", "consectedturThe quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "abcdefghijklmnopqrstuvwxyzaaAAAAAAAnaabcipsum", "consectetur", 0)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "AAAAAAA", "cac", 0)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "laazy", "aapfoox", 0)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "racecarapenracecaAAAAAAArapenapapayapineapple", "racecarapenaapapayapineapple", 0)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "jumpsba", "AA", 0)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "consectedturThe", "conse", 1)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "AAAAaaaaaaaabaaaaaaaAAA", 0)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", "dolor", 0)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "jracecarapenanpapayapineappleumps", "consectetur", 0)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.", "aThazynddog.aap", 0)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "racepcaAAAAAAArapenapapayapinThazy", "racecarapenaapapayapineappapfooxale", 0)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "tbassithe", "the", 1)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", "Lorem ipsum dolor sit amet, consectetur adipiscing elit.", 0)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "racecarapenanpapayapineapeple", "an", 1)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "Lor", "ipsum", 0)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", 1)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "foxamconsectetret,", "Th e quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the lazy dog.", 0)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "Lconse ctedturThsit over the lazy dog.orem ipsum dolor sit amet, consectetur adipiscing elit.", "sit", 2)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "foxamconsecteturet,", "foxamconsecteturetp,", 0)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "aaaaaaaabaaaaaaa", "racecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog.", "dconsectedturThe quick brown foxamet, jumps over the lazy dog.og.", 0)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "aAAAAAAAnaracecarapenaapapayapineappale", "foxfaect,consecteturr", 0)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "jraaaaaaaabaaaaaaaaanaaceacarapenanpapayapineappleumps", "consectetur", 0)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "foxaomconseet,", "foxamconsecteturet,", 0)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "jracecarapenanpapayapiracepcaAAAAAAArapenapapayapineappleeneappleumps", "jracecarapenanpapayapiracepcaAAAAAAArapenapapayapineappleeneappleumps", 1)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "Th", "doTg.", 0)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "foxamconsecteturet,", "foxamconsecteturet,", 1)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "doTg.", "oof", 0)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog.", "foxaomconsecteturet,p", 0)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "babcdefghianaaajklmnopqrstuvwxyzabcsit", "babcdefghijklmnopqrstuvwxyzabcsit", 0)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "aaaaabbbbaaaa", "racecaAAAAAAArapenapapayapifoxaet,neapplee", 0)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "racecarapenanpapayapineapple", "racecarapenanpapayapineapple", 1)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "aAAAAAAAna", "racecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapple", 0)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "aapfoox", "laazy", 0)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "abasitna", "racecarapenanpapayapineapeple", 0)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "aaaaabbbracecarapenaapapayapineappapfooxalebaaaa", "consectedturThe quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "thlaazyeana", "the", 0)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "oxt,", "oxaet,", 0)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "an", "an", 1)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "AAAAAAA", "apfoo", 0)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "racepcaAAAAAAArapenapapayapineapplee", "racepcaAAAAAAAraracecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapplepenapapayapineapplee", 0)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "foLoremxamet,", "qk", 0)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "conse", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", 0)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "rpapayeapineapple", "anaap", 0)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "ajumpsaaa", "racecaracecarrapenapapayanpineapapapayapineapple", 0)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "appppconsAelit.AAAAAAectetur", "bc", 0)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "AAAAAAThe quick brown foLoremxamet, jumps over the lazy dog.A", "AAAAAAThe quick brown foLoremxamet, jumps over the lazy dog.A", 1)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "baa", "Aelit.AAAAAA", 0)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "quAAAAAAAAA", "Aelit.AAAAAAAaaa", 0)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "aana", "ana", 1)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "racecarrapenapapayapineapple", "aaa", 0)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "abcdefghijklmnopqrappppstguvwxyzabc", "racecarapenaapapayapineappapfooxale", 0)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "consectedtAelit.AAAAAAick brown foxamet, jumps over the lazy dog.", "racecaraquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABrpenapapayapineapple", 0)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "racecfoxfaect,consecteturrarapenaapapayapineappapfooxale", "racecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "foxfaect,consecteturr", "anaaa", 0)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "aac", "abcappppbc", 0)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "anaaaLorem", "abcdefghijklmnopqrappppstguvwxyzabc", 0)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "Th e quAAAAAAAAA AAAAaazy dog.", "dconsectedturThe", 0)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "coonsecteturr", "consencteturr", 0)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "aaaa", "aaaa", 1)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "qobrownffuick", "abcdefghijklmnopqrstuvwxbc", 0)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "aapfoox", "aapfoox", 1)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "racecarapenanpapayapineappl", "racecarapenanpapayapineapple", 0)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "abcdefghijklmnopqrstuvwxyzabc", "racecarapenaapapayapineappale", 0)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "AAAsitAAAA", "apfoo", 0)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "na", "aanaana", 0)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "anracecarapenapapayapineapplea", "nan", 0)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "consectedturThe quick brown foxamet, jumps over the lazy dog.consecrteturr", "consecrteturr", 1)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "racecaAAAAAAArapenapapayapifoxaet,neapple", "jfoxumpsba", 0)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "ffoxamconsecteturet,", "ffoxamconsecteturet,", 1)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "racecarapenapapayapineapple", "The quick brown foxamet,racecarapenanpapayapineapple jumconsecteturps over the lazy dog.", 0)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", "conse ctedturThedotheg. quick brown foxamet, juAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABmps over the lazy dog.", 0)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "racecarapenanpapayapineapepl", "racecarapenanpapayapineapeple", 0)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "oof", "babcdefghianaaajklmnopqrstuvwxyzabcsit", 0)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "consectetur", "AAAAAAA", 0)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "racecarapenaapapayapineappapfooxale", "of", 0)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe", "TAAAAaaaaaaaabaaaaaaaAAAhe", 0)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "aanaap", "aaaaconsecteturaaaabaaaaaaaana", 0)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "confoLoremxamet,e", "conse", 0)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "AAAdotheg.AAA", "AAAAAAA", 0)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "The", "aap", 0)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "racecarapenapineppale", "racecarapenapapayapineapple", 0)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "aanaap", "rpapayeapineapple", 0)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", "ee", 0)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "anabba", "anaba", 0)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "conscectetur", 0)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "AAAAAAAA", "abcdefghijklmnopqrstuvwxyzaaAAAAAAAnabcipsum", 0)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "AAAAAAAanaba", "aaaaabbbbafofofofofofofofaaa", 0)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "consectedturThe", "dog.eapplee", 0)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "racecarapenaapapThe quick brown foLoremxamet, jumps over the lazy dog.ayapineapple", "racecarapenaapapayapineapple", 0)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "aaconsannnaabae ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.aa", "aaaa", 0)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "quAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr", "aThazynddog.aapquAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr", 0)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "deTg.", "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "laaaaabbbbaaaaazy", "The quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "fofofofofofofof", ".dog.", 0)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "dog.eapplee", "oof", 0)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "caccccacac", "cacccccac", 0)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "pappp", "appp", 1)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "Lorem", "Lorappem", 0)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "dog.A", "aaconsannnaabae ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.aa", 0)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "dog.eapplee", "quAAAAAAAAA", 0)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", "racecaAAAAAAArapenapapayapineapple", 0)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "app", "app", 1)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "dog.eappleerT", "TAAAAaaaaaaaabaaaaaaaAAAhe", 0)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "iracecarapenracecaAAAAAAArapenapapayapineapplesum", "ipsum", 0)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "oof", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB", 0)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "aaaaabbba", "AAAdotheg.AAA", 0)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "Lor", "anaba", 0)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "jus", "aaaaaaaabaaaaaaaana", 0)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "TAAAAaaaaaaaabaaaaaaaAAAhe", "The", 0)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "consectedturThe quick brown foxamet, jumps over the lazThazy dog.y dog.", "consectedturThe quick brown foxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "racepcaAAAAAAArapenapapayapineapplee", "racecaAAAAAAArapenapapAelit.AAAAAAayapifoxaet,neapple", 0)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.", "conse ctedturacepcaAAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.", 1)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "babcdefghijklmnopqrstuvwxyzabcsit", "babcdefghijklmnopqrstuvwxyzabcsit", 1)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "oof", "ofracepcaAAAAAAArapenapaadipiscingpayapineapplee", 0)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "Tjfoxumpsbahe", "TAAAAaaaaaaaabaaaaaaaAAAhe", 0)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "nana", "ana", 1)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "aanaanasit", "na", 2)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "apgciRKR", "dPgciRKR", 0)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "an", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", 0)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "sitoof", "na", 0)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "aaaaabbbbafofofofofofofofaaa", "aaaaabbbbafofofofofofaa", 0)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "aAAAAAAAnaconsecteturracecarapenaapapayapineappale", "foxfaect,consecteturr", 0)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "an", "AAAdotheg.AAA", 0)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "ajumpsaaa", "ajumpsaaa", 1)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "laaznay", "laazy", 0)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "AAAAAAAAAAAAAAAAAAAAAAAAAAAB", 1)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "Lorem", "racepcaAAAAAAAraracecaracecarrapenapapayapineracecaracecarrapenapapayapineapapapayapineappleapplerrapenarpapayapineapplepenapapayapineapplee", 0)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "na", "na", 1)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "foxamconsecteracecarapenanpapayapineapplre,", "foxamconsecteracecarapenanpapayapineapplret,", 0)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "laazy", "alaazy", 0)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "abcdefghijklmnopqrstuvwxyzabc", "c", 2)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "o", "of", 0)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "p", "p", 1)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "conaaaaracecarapenanpapayapineapepleasectetur", "AAAAAAA", 0)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "ssit", "ncaca", 0)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "coonsecteturr", "aana", 0)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "foxamconsecteturet,", "racecfoxfaect,consecteturrarapenaapapayapineappapfooxale", 0)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "anaaaLelit.or", "anaaaLelit.or", 1)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "daog.aa", "daog.aa", 1)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "foxamconsectetuAAAdotheg.AAAret,", "foxamconsecteturet,", 0)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "racecarapenapineppale", "racecarapenapineppale", 1)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "foxaomconsecteturet,p", "foxaomconsecteturet,p", 1)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "brown", "e", 0)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "anabanana", "anabanana", 1)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe", "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe", 1)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "jumpsba", "jumpsba", 1)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "aaaaaa", "aaaaa", 2)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "abcdefghijklmnopqrstuvconsectedturThe quick brown foxamet, jumps over the lazy dog.wxyzabc", "abcdefghijklmnopqrstuvwxyzabc", 0)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "consectedtAelit.AAAAAAick brown foxamr theconse ctedturThe quick brown foxamet, jumps over the lazy dog.g.", "consectedtAelit.AAAAAAick brown foxamr the lazy dog.", 0)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "cc", "cc", 1)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAB", "racecarapenaaanabapapayapineapple", 0)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "apppp", "apppp", 1)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "nana", "racecarapenanpapayapineapple", 0)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB", "quAAAAAAAAA", 0)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "racecarapenapapayapineapple", "The quick brown foxamet,racecarapenanpapayapineapple jumconsecrps over the lazy dog.", 0)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "dog.y", "dconsectedturThe quick brown foxamet, jumps over the lazy dog.og.", 0)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", "conse ctedturThedotheobrownfg. quick brown foxamet, jumps over the lazy dog.", 1)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "iupsum", "the", 0)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "ansbasit", "Th e quAAAAAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABr the laaaaabbbbaaaaazy dog.", 0)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "ccac", "cac", 1)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "sitoof", "consectetur", 0)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "aana", "anaap", 0)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "aAAAAAAAAAAAAAAAAAAAAAAAAAAAABna", "ana", 0)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "foxaet,", "cquick", 0)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "racecarapenaapapayapbAAAAaaaafoxamconsecteturet,aaaabaaaaaaaAAAapple", "The quick brown foLoremxamet, jumps over the lazy dog.", 0)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "anaaaLorem", "anaaaLorem", 1)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "anabanana", "anansbasitabanana", 0)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "oxaet,", "foxaeet,", 0)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "conse ctedturacepcaAcAAAAAArapenapapayapinThazy dog.eappleerThsit over the lazy dog.", "aThazynddog.aap", 0)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "abcdefghijklmnopqrappppstguvwxyzabc", "abcdefghijklmnopqrappppstguvwxyzabc", 1)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "anabanana", "annabanana", 0)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "TAAAAaaaaaaaaaaaaaadog.AbaaaaaaaAAAhe", "TAAAAaaaaaaaadog.AbaaaaaaaAAAhe", 0)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "broown", "e", 0)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "Th", "Th", 1)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "aadipiscing", "aadipiscing", 1)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "aAAAAAAAAabcdefghijklmnopqrstuvwxyzaaAAAAAaaaaaAAnabcipsumna", "aAAAAAAAAabcdefghijklmnopqrstuvwxyzaaAAAAAaaaaaAAnabcipsumna", 1)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "foxaet,", "quickanansbasitabanana", 0)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "appppconsAelit.AAAAAAectretur", "bc", 0)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB", "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjracecarapenanpapayapineappleuctedturThempsAAAAAAAAAAAAAAAAAB", 1)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "consecrteturr", "consecrteturr", 1)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
}
