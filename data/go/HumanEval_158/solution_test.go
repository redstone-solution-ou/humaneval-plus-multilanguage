package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, words []string, expected string) {
	t.Helper()
	result := FindMax(words)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{"name", "of", "string"}, "string")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"name", "enam", "game"}, "enam")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"aaaaaaa", "bb", "cc"}, "aaaaaaa")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"abc", "cba"}, "abc")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"play", "this", "game", "of", "footbott"}, "footbott")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"we", "are", "gonna", "rock"}, "gonna")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"we", "are", "a", "mad", "nation"}, "nation")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"this", "is", "a", "prrk"}, "this")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"b"}, "b")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"play", "play", "play"}, "play")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"abcdefg", "hijklmnop", "qrstuvwxyz"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"abacbdce", "edcbacba", "dbcaebda"}, "abacbdce")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"aabbcc", "dddeee", "fff"}, "aabbcc")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"abc", "bcd", "def", "efg"}, "abc")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"abcd", "bcde", "cdef", "defg"}, "abcd")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"aaaa", "bbbb", "cccc"}, "aaaa")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"hello"}, "hello")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"xyz", "pqr"}, "pqr")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"abc", "defg"}, "defg")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"aaa", "bbb", "ccc", "aaa"}, "aaa")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"hellfffo"}, "hellfffo")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"aabbcc", "aabbdbabcdcaebdacc", "dddeee", "fff"}, "aabbdbabcdcaebdacc")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"aabbdbabcdcaebdacc", "dddeee", "fff"}, "aabbdbabcdcaebdacc")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"helloyxyz", "helloxyz"}, "helloxyz")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"pqr", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"abcdefg", "qrstuvwxyz", "qrstuvwxyz"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"xyyyz", "xyyz", "pqr"}, "pqr")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"rpqr", "xyz", "pqr"}, "pqr")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"hello", "hello"}, "hello")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{"abc", "aabbcc", "defg"}, "defg")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{"helloxyz"}, "helloxyz")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{"helloxyz", "aaaa", "helloxyz"}, "helloxyz")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{"helloyxyz", "aaaa", "helloxyz"}, "helloxyz")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"hellfff", "hellfffo", "hellffbbbfo"}, "hellffbbbfo")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"llo"}, "llo")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"abc", "aaaaa", "aaaa"}, "abc")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"helloxyabcdefgz", "helloxyz"}, "helloxyabcdefgz")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"abc", "bcd", "def", "bbcd", "efg"}, "abc")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"rpqr", "xyz", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"abc", "bcd", "bbcd", "efg"}, "abc")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"helloyxyz", "haaaaaello", "helloxyz", "helloyxyz"}, "helloxyz")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"abc", "aabbcc", "bcd", "def", "xyyyzbcd", "bbcd", "efg"}, "xyyyzbcd")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"abcdefg", "qrstuvwxyz", "qrstuedcbacbavwxyz"}, "qrstuedcbacbavwxyz")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"abc", "baabbcccd", "def", "efg"}, "baabbcccd")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"aaa", "haaaaaello", "bbb", "ccc", "aaa"}, "haaaaaello")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{"abcdefg", "qrstuvwxbbbyz", "qrstuvwxyz"}, "qrstuvwxbbbyz")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"xyyyz", "abcdefg", "qrstuyz", "qrstuvwxyz"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"xyyyzbchelloyxyzd", "abc", "aabbcc", "bcd", "def", "xyyyzbcd", "bbcd", "efqrstuvwxbbbyzg"}, "efqrstuvwxbbbyzg")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"abacdbdce", "edcbacba", "dbcaebda"}, "abacdbdce")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"helloxyabcdefgz", "helaabbccloxyabcdefgz", "helloxyz"}, "helaabbccloxyabcdefgz")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"xyyyz", "xyyz", "efgxyyz", "pqr"}, "efgxyyz")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"zxyz", "xyz", "pqr"}, "pqr")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"aabbcc", "aabbdbabcdcaebdacc", "dddeee", "fff", "fff", "dddeee", "aabbdbabcdcaebdacc"}, "aabbdbabcdcaebdacc")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{"abcrpqrdefg", "qrstuvwxyz"}, "abcrpqrdefg")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"helloyxyz", "hellffbbbfohelloxyz", "aaaa", "helloxyz"}, "hellffbbbfohelloxyz")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"xyz", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"qpqr", "pqr", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"abc", "bcd", "bbcd", ""}, "abc")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"aabbdbabcdcaebdacc", "abc", "fff"}, "aabbdbabcdcaebdacc")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"pqr", "pqr", "qr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"helloyxyz", "haaaaaello", "helloxyz", "helloyxyz", "haaaaaello"}, "helloxyz")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"aaaa", "bbbb", "cc"}, "aaaa")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"aaa", "haaaaaello", "bbb", "aa", "aaa"}, "haaaaaello")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"aabbcc", "aabbdbabcdcaebdacc", "dddeee", "fff", "fff", "dddeee", "aabbdbabcdcaebdaccabcdefg", "dddeee"}, "aabbdbabcdcaebdaccabcdefg")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"helloxyabcdefgz", "abacdbdce", "helloxyz"}, "helloxyabcdefgz")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"aabbdbabcdcaebdacc", "abc", "ff", "fff"}, "aabbdbabcdcaebdacc")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"bbbb", "cc"}, "bbbb")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"aaaa", "bbbb", "cc", "bbbb"}, "aaaa")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"aaaa", "ccccc", "cccc"}, "aaaa")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"abacdbdce", "edcbeacba"}, "abacdbdce")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"aabbcc", "aabbdbabcdcaebdacc", "dddeee", "aabbdbabcdcaebdaccdabcdefg", "fff", "fff", "dddeee", "aabbdbabcdcaebdaccabcdefg", "dddeee"}, "aabbdbabcdcaebdaccabcdefg")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"zhelloxyz", "helloxyabcdefgz", "helaabbccloxyabcdefgz", "helloxyz"}, "helaabbccloxyabcdefgz")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"abcc", "abc", "fff"}, "abc")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"xyxz", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"abcd", "bcde", "cdef", "defg", "abcd"}, "abcd")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"abc", "bcd", "dbcaebda", "bbcd", "efg", "bbcd"}, "dbcaebda")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{"aaaa", "cccc", "cccc"}, "aaaa")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"bcde", "cdef", "defg"}, "bcde")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{"zhelloxyz", "helloxyz", "aaaa", "helloxyz"}, "helloxyz")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{"zhelloxyz", "helloxyz", "aaaa", "helloxyz", "helloxyz"}, "helloxyz")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"helloyxyz", "haaaaaello", "aa", "helloxyz", "helloyxyz"}, "helloxyz")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"abc", "baabbcccd", "def"}, "baabbcccd")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"qpqr", "pqr", "pqqr", "pqr"}, "pqqr")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{"dddeee", "aacdcaebdacc", "fff"}, "aacdcaebdacc")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"abcdefg", "qrstuvwxyz", "abcdefg"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"pqr", "qr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"defg"}, "defg")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"zxyz", "xyz", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"abcc", "qrstuedcbacbavwxyz", "abc", "fff"}, "qrstuedcbacbavwxyz")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"hijklmnop", "qrstuvwxyz", "hijklmnop"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"aabbdbabcdcaebdacc", "ff", "fff"}, "aabbdbabcdcaebdacc")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"ef", "abc", "abc", "baabbcccd", "def", "efg"}, "baabbcccd")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"aaa", "helaabbccloxyabcdefgz", "bbbb", "ccc", "aaa", "aaa"}, "helaabbccloxyabcdefgz")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"helloyxyz", "haaaaaello", "helloxyz", "helloyxyz", "bbcd", "bbcd"}, "helloxyz")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"abbbcdc", "aabbcbbbbc", "defdg"}, "abbbcdc")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"abcd", "cdef"}, "abcd")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"aabbcbbbbc", "defdg"}, "defdg")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"aabbdbabcdcaeb", "dddeee", "fff"}, "aabbdbabcdcaeb")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{"helloxyz", "aaaa", "helloxydbcaebdaz", "helloxyz", "helloxyz"}, "helloxydbcaebdaz")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{"abc", "abbbcdc", "ff", "fff"}, "abbbcdc")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"dddeee", "aacdcaebdac", "fff"}, "aacdcaebdac")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"abc", "aaaaa"}, "abc")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"zxyz", "xyz", "pqr", "pqr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"qr", "pqr"}, "pqr")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"ac", "abc", "bcd", "def", "efg", "abc"}, "abc")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbsh"}, "75XPBFq19")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"aaddzz", "qrstuv", "ijklmn", "efghip", "cba"}, "efghip")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"xy", "yx", "wyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "a")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"apple", "orange", "grape", "banana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"cat", "tac", "act"}, "act")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"Eagle", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"apple", "banana", "cherry", "date", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"xy", "xyx", "wyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "date"}, "elderberry")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"wwyx", "xy", "yx", "wyx", "zyx"}, "wwyx")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{"wwyx", "xy", "yx", "wyx", "zyx", "yx"}, "wwyx")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"o", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"xky", "xyx", "wyx", "xky"}, "wyx")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{"abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "wxyz"}, "abckiwidefg")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"Eagle", "iHaTethis", "eAgLe"}, "iHaTethis")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"xy", "xyx", "zyx"}, "zyx")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"wwyx", "m", "yx", "wyx", "zyx"}, "wwyx")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"abcdefg", "grape", "hwmnop", "qrstuv"}, "abcdefg")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"apple", "orange", "abanana", "grape", "ana", "banana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "ape", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"r", "tac", "act"}, "act")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"xyx", "wyx", "zyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "j", "v"}, "cabcdefg")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{"xy", "xyx", "wyx", "zyx", "xyx"}, "wyx")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"wwyx", "m", "wyx", "zyx"}, "wwyx")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"xky", "xyx", "wyx", "xky", "xky"}, "wyx")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"xy", "grape", "xyx"}, "grape")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"wwyx", "m", "wyx"}, "wwyx")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"supersonic", "apple", "orange", "banana", "kiwi", "pear", "ape", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{"abcdefg", "yx", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"xy", "xyx", "wyx"}, "wyx")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"r", "tac", "act", "r", "tac"}, "act")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"hxy", "xyx", "zyx", "xyx"}, "hxy")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"xnyx", "hxy", "xyx", "zyx", "xyx"}, "hxy")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{"abcdefg", "hijklmnop", "qrsturv", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "lsupersonic")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"b", "cabcdefg", "iHaTethis", "aaappleddzz", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "mhwmnop", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "lsupersonic")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "j", "zyxk", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{"a", "b", "c", "d", "e", "f", "g", "h", "haaappleddzz", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "u", "z"}, "haaappleddzz")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"abcdefg", "cat", "qrstuv", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"orange", "grape", "banana", "", "pear"}, "orange")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"Eagle", "eAgLe", "tit"}, "Eagle")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"xy", "xyx", "zyx", "xyx"}, "zyx")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"wwyx", "yx", "wyx", "zyx", "yx"}, "wwyx")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"Eagle", "j", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "wxyz", "abcdefg"}, "abckiwidefg")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{"apple", "orange", "abanana", "grape", "ana", "banana", "riwi", "pear", "ana"}, "orange")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"xnyx", "hxfigy", "xyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{"hiijklmnop", "abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz"}, "hiijklmnop")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"hiijklmnop", "abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"}, "hiijklmnop")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"yx", "xy", "yx", "wyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"Eaglce", "eAgLe", "iHaTethis", "Eagle"}, "iHaTethis")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"b", "cabcdefg", "", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"xnyx", "hxfigy", "xyx", "zyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"apple", "banana", "cherry", "elderberry", "fig", "o", "date"}, "elderberry")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "riwi", "pear", "ana"}, "HhRQ35")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "v", "w", "x", "y", "ana", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{"apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "pear", "ana"}, "HhRQ35")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"abcdefg", "cat", "qrstuv", "wxyz", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"xy", "yx", "actyx", "zyx"}, "actyx")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"wxyz", "iHaTethis", "eAgLe"}, "iHaTethis")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{"xy", "yx", "zyx"}, "zyx")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "v", "w", "x", "y", "ana", "cabcdeapefg"}, "cabcdeapefg")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "lsupersonic")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"Eagle", "j", "eAgLe", "iHaTethis", "Eagle"}, "iHaTethis")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{"xy", "xiHaTethisyx", "wyx"}, "xiHaTethisyx")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []string{"Eagle", "iHaTethiss", "eAgLe"}, "iHaTethiss")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"xyx", "xy", "xyx", "wyx", "xyx"}, "wyx")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []string{"Eagle", "iHaTethi", "eAgLe"}, "iHaTethi")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []string{"wwyx", "tac", "wyx", "zyx", "yx"}, "tac")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []string{"wwyx", "xy", "yx", "wyx", "yx"}, "wwyx")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []string{"Eagle", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []string{"apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "date", "pear", "ana"}, "HhRQ35")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []string{"abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "abcxkydefg", "wxyz", "abcdefg", "abcdefg"}, "abckiwidefg")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []string{"supersonic", "apple", "orange", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []string{"tac", "wyx", "zyx", "yx"}, "tac")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"xyx", "wyx"}, "wyx")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"apple", "orange", "abanabna", "grape", "ana", "banana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []string{"apple", "banana", "", "cherry", "elderberry", "fig", "o", "date"}, "elderberry")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []string{"b", "cabcdHXs9s1Qg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg", "i"}, "cabcdHXs9s1Qg")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []string{"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "qcabcdHXs9s1Qg")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []string{"xy", "xyx", "zyx", "xy", "xy"}, "zyx")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []string{"ta", "wyx", "yzyx", "yxiHaTethisyxx"}, "yxiHaTethisyxx")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []string{"xy", "grape", "xyxx"}, "grape")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []string{"apple", "banana", "cherry", "date", "datze", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []string{"xy", "xyx", "wyx", "zyx", "xy"}, "wyx")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []string{"abcdefg", "yx", "hijklmnop", "qrstuv", "abcgdefg", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []string{"apple", "orange", "abanabna", "grape", "ana", "banana", "bb", "pear"}, "orange")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"eAgLe", "iHaTethis", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []string{"titd", "yx", "wyx", "zyx", "yx"}, "titd")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []string{"abckiwidefg", "hijklmnop", "qrstuv", "wxyz"}, "abckiwidefg")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []string{"Eagle", "iHaTethi", "eAgLee"}, "iHaTethi")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []string{"d", "wxy75XPBFq19", "iHaTethis", "eAgLe"}, "wxy75XPBFq19")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []string{"apple", "orange", "abanabna", "grape", "aana", "banana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []string{"cat", "act"}, "act")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []string{"Eadategle", "iHaTethis", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []string{"abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []string{"apple", "orange", "abanabna", "abcgdefg", "ana", "banana", "pear"}, "abcgdefg")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []string{"xy", "supersonic", "xyx"}, "supersonic")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []string{"yx", "yxhwmnop", "xy", "yx", "wyx", "yx"}, "yxhwmnop")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []string{"Eadategle", "xy", "supersonic", "xyx"}, "supersonic")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"abcdefg", "hijklmnop", "qrsturv", "quv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []string{"Eadategle", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []string{"abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []string{"supersonic", "apple", "orange", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone", "ape"}, "supersonic")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []string{"ha", "b", "c", "d", "e", "f", "g", "h", "haaappleddzz", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "u", "z"}, "haaappleddzz")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []string{"Eadategle", "wxxyz", "iHaTethis", "iHaTethis", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []string{"mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "b"}, "hijklmnop")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []string{"cat"}, "cat")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz", "ha"}, "hijklmnop")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []string{"wwyx", "wy75XPBFq19", "txy", "wyx", "zyx", "yx"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []string{"apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "riwi", "pear", "ana", "orange"}, "HhRQ35")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []string{"eAgLe", "iHaTethis", "pear", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []string{"b", "cabcdefg", "d", "e", "f", "gefghip", "h", "i", "j", "k", "l", "m", "n", "o", "p", "xx", "q", "r", "aaappleddzz", "s", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []string{"mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "b", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "actyxv", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []string{"Eadategle", "iHaTethiselderberry", "iHaTethis"}, "iHaTethiselderberry")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []string{"xnyx", "hxfigy", "zyx", "xyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []string{"xnyx", "hxfigy", "xyx", "zyx", "xnyx", "xnyx"}, "hxfigy")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []string{"o", "xyx"}, "xyx")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []string{"orange", "grape", "banana", "", "pear", "pear", "pear"}, "orange")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []string{"", "apple", "orange", "abanana", "grape", "ana", "banana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []string{"hijklmnop", "qrsturv", "wxyz", "b"}, "hijklmnop")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "wu", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []string{"Eagle", "eAgLe", "tit", "eAgLe"}, "Eagle")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []string{"b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "x"}, "lsupersonic")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []string{"yx", "yxhwmnop", "xy", "yx", "wyx", "yx", "yx"}, "yxhwmnop")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []string{"wwyx", "s", "wy75XPBFq19", "txy", "wyx", "zyx", "yx"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []string{"arbcdefg", "qrstuv", "wxyz", "wxyz", "arbcdefg"}, "arbcdefg")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"cba"}, "cba")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []string{"kiwi", "tac", "act", "r", "tac"}, "act")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "b"}, "cabcdefg")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []string{"xy", "wyx", "zyx", "xyx", "xyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []string{"Eadategle", "xy", "abcxkydefg", "xyx"}, "abcxkydefg")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []string{"a", "b", "c", "d", "e", "f", "gg", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "qcabcdHXs9s1Qg")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []string{"o", "eAgLe", "iHaTethis", "o"}, "iHaTethis")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []string{"apple", "Eadategle", "iHaTethis", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []string{"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "z"}, "a")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []string{"Eagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee"}, "eAgLcbadee")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []string{"r", "tac", "act", "tac"}, "act")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"eAgLe", "xy", "sutpersonic", "xyx"}, "sutpersonic")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []string{"b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "x", "z"}, "lsupersonic")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []string{"b", "cabcdefg", "d", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "wu", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []string{"abcdefg", "qrstuv", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"hiijklmnop", "supersonic", "apple", "orange", "grape", "kiwi", "pear", "xylophone"}, "hiijklmnop")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"Eagle", "Egle", "iHaTeth", "eAgLe", "eAgLe"}, "iHaTeth")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"abcdefg", "cat", "qrstuv", "abcdef", "wxyz", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []string{"b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "", "v", "w", "x", "y", "z", "x", "z"}, "lsupersonic")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []string{"xky", "xyx", "xky"}, "xky")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []string{"lmcnop", "abcdefg", "lmnop", "qrstuv", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []string{"hxy", "xyx", "xyx"}, "hxy")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []string{"b", "cabcdefg", "cbad", "e", "f", "g", "h", "titd", "zyxkz", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "k", "k"}, "lsupersonic")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "", "m", "n", "o", "p", "q", "r", "aaappleddzz", "s", "t", "u", "ee", "v", "w", "x", "y", "ana", "cabcdeapefg"}, "cabcdeapefg")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []string{"a", "b", "c", "abcxkydefg", "e", "f", "g", "h", "i", "j", "k", "l", "m", "o", "p", "q", "r", "s", "t", "tit", "v", "w", "x", "z"}, "abcxkydefg")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []string{"Eadategle", "xy", "xy", "supersonic", "xyx"}, "supersonic")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []string{"apple", "orange", "grape", "bbanana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []string{"supersonic", "appe", "orange", "banana", "kiwi", "pear", "ape", "xylophone", "banana"}, "supersonic")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []string{"eAgLe", "iHaTethis", "eAgLe", "iqHaTethis"}, "iqHaTethis")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []string{"Eaglexyx", "iHaTethiss", "eAgLe"}, "iHaTethiss")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []string{"apple", "orange", "abanana", "grape", "banana", "riwi", "pear", "ana", "riwi"}, "orange")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []string{"xyx", "xy", "xyx", "wyx", "xyx", "wyx"}, "wyx")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []string{"o", "eAgLe", "iHaTethis", "y", "o"}, "iHaTethis")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"abcdefg", "grape", "hwmnop", "qcabcdHXs9s1Qg", "qrstuv"}, "qcabcdHXs9s1Qg")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{"osupersonic", "o", "yzyxo", "eAgLe", "iHaTethis", "y", "o"}, "osupersonic")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []string{"a", "b", "c", "titd", "d", "e", "f", "g", "h", "haaappleddzz", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "u", "z"}, "haaappleddzz")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "ape", "xylophone", "grape"}, "supersonic")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []string{"xy", "xyx", "x", "wyx", "zyx", "xyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []string{"Eagle", "eAgLe", "Eagle"}, "Eagle")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []string{"xky", "xcbaky", "xyx", "wyx", "xky", "xky"}, "xcbaky")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []string{"Eadategle", "actyxv", "xy", "abcxkydefg", "xyx"}, "abcxkydefg")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []string{"abcdefg", "qrstuv", "wxyz", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []string{"supersonic", "appe", "orange", "banana", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []string{"supersonic", "apple", "orange", "xyx", "grape", "banana", "kiwi", "rpear", "xylophone", "datze", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []string{"b", "cbad", "e", "f", "g", "h", "titd", "i", "j", "k", "lsupersonic", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "lsupersonic")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []string{"supersonic", "appe", "orange", "banana", "xylophoneiHaTethi", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "kiwi"}, "xylophoneiHaTethi")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []string{"xky", "wy75XPBFq19", "xky"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []string{"supersonic", "appe", "orange", "banana", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "supersoniec", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []string{"a", "b", "c", "d", "e", "actyxf", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "qcabcdHXs9s1Qg")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []string{"apple", "orange", "ee", "banana", "kiwi", "pear", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"xy", "yx", "e"}, "xy")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []string{"abcdefg", "wxyz", "abckiwidefg", "hijklmnop", "qrstuactyxfv", "wxyz", "abcdefg"}, "qrstuactyxfv")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []string{"apple", "orange", "abanabna", "abcgdefg", "ana", "banana", "pear", "abcgdefg"}, "abcgdefg")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []string{"supersonic"}, "supersonic")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []string{"a", "b", "c", "d", "e", "actyxf", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "w", "x", "y", "z"}, "qcabcdHXs9s1Qg")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []string{"xky", "xcbaky", "xyx", "xky", "xky"}, "xcbaky")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []string{"orange", "grape", "banana", "date", "pear"}, "orange")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []string{"yx", "wyx", "zyx", "yx"}, "wyx")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []string{"o", "iHaTaethis", "eAgLe", "o", "o"}, "iHaTaethis")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []string{"grape", "xyxx"}, "grape")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []string{"b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "j", "zyxk", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg", "w"}, "cabcdefg")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []string{"apple", "orange", "abanana", "grape", "banana", "it", "riwi", "pear", "ana", "riwi"}, "orange")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []string{"appe", "orange", "banana", "kiwi", "pear", "ape", "xylophone", "banana", "appe"}, "xylophone")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []string{"osupersonic", "o", "quv", "eAgLe", "iHaTethis", "y", "o"}, "osupersonic")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []string{"Eaglce", "eAgLe", "abanana", "Eagle", "eAgLe"}, "Eaglce")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"abcdefg", "date", "qrstuv", "abcgdefg", "wxxyz", "date"}, "abcdefg")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []string{"supersonic", "appe", "orange", "banana", "xiHaTethisyx", "kiwi", "pear", "ape", "xylophone", "banana", "kiwi", "kiwi"}, "xiHaTethisyx")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []string{"eAgLLe", "iHaTethis", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []string{"apple", "orange", "abanabna", "grape", "ana", "banana", "bb", "pear", "bb", "banana"}, "orange")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []string{"xnyx", "hxfigy", "zyx", "xyx", "xyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []string{"yx", "yxhwmnop", "xy", "yx", "wyfwyxx", "yx"}, "yxhwmnop")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"abcdefg", "wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "qrstuactyxfv", "wxz", "abcdefg"}, "qrstuactyxfv")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []string{"iHaTethiss", "eAgLe"}, "iHaTethiss")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []string{"b", "cabcdefg", "d", "f", "g", "h", "i", "ana", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "wu", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []string{"babckiwidefg", "abckiwidefg", "qrstuv", "wxyz"}, "abckiwidefg")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []string{"abcdefg", "grape"}, "abcdefg")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []string{"a", "b", "c", "d", "e", "actyxf", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "qcabcdHXs9s1Qg", "r", "s", "t", "u", "v", "w", "x", "y", "z", "i"}, "qcabcdHXs9s1Qg")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "rr", "k", "l", "m", "actyxv", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "v"}, "cabcdefg")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []string{"xky", "cbadana", "xyx", "xky", "ana", "xky"}, "cbadana")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []string{"apple", "orange", "abanabna", "HhRQ35", "h", "banana", "riwi", "pear", "ana"}, "HhRQ35")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []string{"Eaglexyx", "hwmnop", "iHaTethiss", "eAgLe"}, "iHaTethiss")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"supersonic", "apple", "orange", "grape", "banana", "cabcdefg", "peiHaTethissar", "ape"}, "peiHaTethissar")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []string{"o", "eAgLe", "iHaTethis", "eAgLe"}, "iHaTethis")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []string{"mhwmnop", "hijklmnop", "quv", "wxyz", "b"}, "hijklmnop")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"apple", "orange", "abanabna", "abcgdefg", "ana", "Eagle", "banana", "pear", "abcgdefg", "Eagle"}, "abcgdefg")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []string{"apple", "orange", "grape", "banana", "kiwi", "pear", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []string{"hxy", "xyx", "xyx", "xyx"}, "hxy")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []string{"Eadategle", "iHaTethis", "Eaadategle", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []string{"wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "qrstuactyxfv", "wxz", "abcdefg"}, "qrstuactyxfv")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []string{"eAgLe", "TiHaTethis"}, "TiHaTethis")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []string{"wy75XPBFq19", "abckiwidefg", "qrstuv", "abcgdefg", "qrstuuv", "wxyz"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []string{"a", "b", "c", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "z", "b"}, "a")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []string{"abcdefg", "grape", "abcdefg", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []string{"Eadategle", "iHaiTethis", "iHaTethiselderberry", "iHaTethis"}, "iHaTethiselderberry")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []string{"abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxyz", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []string{"eAgLe", "xy", "sutpersonicyxgrape", "xyx", "xyx"}, "sutpersonicyxgrape")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []string{"supersonic", "ale", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []string{"Eagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee"}, "eAgLcbadee")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []string{"yx", "wyx", "zyx", "yzyx", "yx"}, "wyx")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []string{"abcdefg", "abckiwidefg", "hijklmnop", "qrstuv", "abcxkydefg", "wxyz", "abcdefg", "qrstuv"}, "abckiwidefg")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "o"}, "cabcdefg")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []string{"iHaTethiss", "eAgLe", "eAgLe"}, "iHaTethiss")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []string{"apple", "zyx", "z", "orange", "grape", "banana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"b", "cabcdHXs9s1Qg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "efghip", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg", "i"}, "cabcdHXs9s1Qg")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []string{"apple", "orange", "abanana", "grape", "banana", "pear", "ana", "riwi"}, "orange")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []string{"yx", "wyx", "zyx", "yzyx"}, "wyx")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []string{"dabcxkydefg", "Eadategle", "actyxv", "abcxkydefg", "xyx", "dabcxkydefg"}, "abcxkydefg")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []string{"Eacabcdefggle", "Eagle", "eAgLe", "tit", "eAgLe"}, "Eacabcdefggle")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []string{"Eagle", "grape", "banana", "", "pear", "pear", "pear"}, "Eagle")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []string{"supersonic", "appe", "orange", "banana", "ale", "iHaTeth", "kiwi", "pear", "apee", "xylophone", "supersoniec", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []string{"supersonic", "apple", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone", "ape"}, "supersonic")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []string{"xy", "xyx", "wyx", "zyx", "xyx", "xy"}, "wyx")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []string{"arbcdefg", "qrstuv", "iHaiTethis", "wxyz", "wyfwyxx", "arbcdefg"}, "arbcdefg")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []string{"datze", "xky", "xcbaky", "xyx", "xky", "xky"}, "xcbaky")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []string{"Eaglce", "eAgLe", "Eagle"}, "Eaglce")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []string{"xnyx", "hxfigy", "xyx", "zyx", "zyx", "xnyx"}, "hxfigy")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"abcdefg", "qqrstuv", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []string{"Eaagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee"}, "eAgLcbadee")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []string{"b", "yx", "cabcdefg", "d", "e", "f", "gefghip", "h", "i", "j", "k", "l", "m", "n", "o", "p", "xx", "q", "r", "aaappleddzz", "s", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []string{"b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "j", "zyxk", "l", "m", "n", "ziHaTethis", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "ziHaTethis")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"hijklmnactyxvp", "abcdefg", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnactyxvp")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []string{"Eadategle", "x", "actyxv", "xy", "abcxkydefg", "xyx"}, "abcxkydefg")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []string{"Eaagle", "ixteAgLee", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee", "eAgLee"}, "eAgLcbadee")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []string{"apple", "orange", "abanabna", "HhRQ35", "ana", "peaac", "banana", "riwi", "pear", "ana", "orange"}, "HhRQ35")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"hxEacabcdefggley", "xyx", "zyx", "xyx"}, "hxEacabcdefggley")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []string{"apple", "Eadategle", "iHaTethis", "iHaTethis", "apple"}, "iHaTethis")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []string{"supersonic", "apple", "orange", "xyx", "grape", "banana", "kiwi", "rpear", "supersconic", "xylophone", "datze", "supersonic"}, "supersconic")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []string{"supersonic", "apple", "orange", "banana", "pear", "ape", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []string{"abckiwidefg", "hijklmnop", "qrstuv"}, "abckiwidefg")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []string{"mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "bhijklmnop", "wxyz", "wxyz"}, "bhijklmnop")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []string{"applEaglexyxe", "banana", "cherry", "ee", "datze", "elderberry", "fig", "grape"}, "applEaglexyxe")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []string{"supersonic", "abanabna", "orange", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []string{"Eagle", "eAgLe"}, "Eagle")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []string{"wwyx", "x", "wyx", "yxwy75XPBFq19", "zyx", "yx", "x"}, "yxwy75XPBFq19")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []string{"abcdefg", "grape", "hwmnop", "qrstuv", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []string{"abcdefg", "abcdefgcba", "abckiwidefg", "hijklmnop", "qrstuv", "wxyz"}, "abckiwidefg")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []string{"Eagle", "peiHaTethissariHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee"}, "peiHaTethissariHaTethi")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []string{"e", "yx", "xy", "sutpersonic", "wyx", "zyx"}, "sutpersonic")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []string{"r", "tac", "act", "tac", "tac"}, "act")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []string{"Eaagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "eAgLee", "eAgLee"}, "eAgLcbadee")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []string{"eAgLLe", "iHaTethis", "eAgLe"}, "iHaTethis")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []string{"superbanana", "ale", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "xylophone"}, "superbanana")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []string{"f", "xyx", "zx", "xyx"}, "xyx")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []string{"supersonic", "apple", "grape", "banana", "cabcdefg", "pear", "ape", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []string{"abckiwidefg", "hijklmno", "qrstuv", "wxyz"}, "abckiwidefg")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []string{"wwyx", "s", "wy75XPBFq19", "txy", "yabcdef", "wyx", "zyx", "yx"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []string{"wwyx", "xy", "yxx", "wyx", "yx"}, "wwyx")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []string{"apple", "orange", "abanabna", "HhRQ35", "ana", "banana", "pear", "ana", "ana", "orange"}, "HhRQ35")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []string{"eAgLcbadee", "Eagle", "eAgLe"}, "eAgLcbadee")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []string{"abcdefg", "grape", "iHaTeth", "abcdefg", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []string{"yx", "wyx", "zyx", "yx", "wyx"}, "wyx")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []string{"Eagle", "peiHaTethissariHaTethi", "eAgLcbadee", "geAggrapeLee", "eAgLee", "eAgLee"}, "peiHaTethissariHaTethi")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []string{"wwyx", "yx", "wyx", "zyx", "yx", "yxx", "wyx", "yx"}, "wwyx")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []string{"b", "cabcdefg", "d", "e", "f", "g", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "b"}, "cabcdefg")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []string{"abcdefg", "cat", "qrstuv", "wxyz", "cat"}, "abcdefg")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []string{"supersonic", "ale", "orange", "h", "banana", "kiwi", "pear", "xylophone", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []string{"b", "cabcdefg", "d", "e", "f", "gg", "h", "i", "zyxk", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z", "cabcdefg"}, "cabcdefg")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{"yx", "wyx", "zyx", "yx", "wyx", "yx"}, "wyx")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []string{"Eagle", "Eagl", "eAgLe"}, "Eagle")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []string{"abcdefg", "hijklmnop", "qrstuv", "abcgdefg", "wxyz", "wxyz", "abcgdefg"}, "hijklmnop")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []string{"q", "iHaTethiselderberry", "iHaTethis"}, "iHaTethiselderberry")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []string{"dabcxkydefg", "Eadagle", "actyxv", "xyx", "dabcxkydefg"}, "dabcxkydefg")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []string{"cabcdefg", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "cabcdefg")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []string{"hxEacabcdefggleyzx", "f", "zx", "xyx"}, "hxEacabcdefggleyzx")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []string{"ixteAgLee", "fig", "hxfigy", "xyx", "zyx", "zyx"}, "ixteAgLee")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []string{"iHasTethiss", "eAgLeqrstuuv", "eAgLe"}, "eAgLeqrstuuv")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []string{"apple", "orange", "grape", "a", "ana", "banana", "kiwi", "pear", "ana"}, "orange")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []string{"yx", "yxhwmnop", "xy", "yx", "wyx"}, "yxhwmnop")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []string{"rr", "tac", "act", "r", "iHaiTethis"}, "iHaiTethis")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []string{"apple", "grape", "bbanana", "kiwi", "pear", "bbanana"}, "grape")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []string{"d", "wxy75XPBFq19", "iHaTethis", "iHaTethiis", "eAgLe"}, "wxy75XPBFq19")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []string{"xky", "wy75XPBFq19", "xEaglexyx", "wy75XPBFq19"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []string{"wyx", "zyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []string{"supersonic", "appe", "orange", "banana", "xylophoneiHaTethi", "iHaTeth", "kiwi", "pear", "ape", "xylophone", "p", "kiwi"}, "xylophoneiHaTethi")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []string{"Eeagle", "Eagle", "Eagl", "eAgLe"}, "Eagle")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []string{"Eagle", "eAgLe", "titv", "eAgLe"}, "Eagle")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"wwyx", "hxy", "wyx", "yxwy75XPBFq19", "zyx", "yx", "x", "x"}, "yxwy75XPBFq19")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"eAgLLe", "eAgLe"}, "eAgLLe")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []string{"tac", "act"}, "act")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []string{"xy", "cabcdefg", "zyx"}, "cabcdefg")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []string{"d", "wxy75XPBFq19", "iHaTethis", "iHaTethiis", "eAgLe", "iHaTethis"}, "wxy75XPBFq19")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []string{"xnyx", "hxfigy", "xyx", "xyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []string{"titv", "actyxv", "xy", "abcxkydefg", "xyx", "titv"}, "abcxkydefg")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []string{"eAgLe", "iHaTethis", "eAgLe", "iqHaTethis", "eAgLe"}, "iqHaTethis")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []string{"apple", "orange", "abanana", "grape", "ana", "banana", "riwi", "pear", "ana", "pear"}, "orange")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []string{"Eagle", "iHaTethi", "eAgLee", "iHaTethi"}, "iHaTethi")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []string{"xyx", "xy", "xyx", "wyx", "xyx", "wyx", "xyx"}, "wyx")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []string{"oarbcdefg", "o", "eAgLe", "iHaTethis", "o", "eAgLe", "o"}, "oarbcdefg")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []string{"abckiwidefg", "hijklmnop", "qrstuv", "hijklmnop"}, "abckiwidefg")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []string{"hijklmnactyxvp", "abcdefg", "hijklEaaglemnop", "qrstuv", "wxyz"}, "hijklmnactyxvp")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []string{"appe", "orange", "nana", "kiwi", "pear", "ape", "xylophone", "banana", "appe"}, "xylophone")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []string{"aana", "cat"}, "cat")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{"yx", "xy", "ywyx", "wyx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"applEaglexyxe", "banana", "fig", "cherry", "ee", "datze", "elderberry", "t", "grape"}, "applEaglexyxe")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []string{"yx", "wyx", "xzyx", "yzyx", "yzyx"}, "wyx")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []string{"wwyx", "xy", "yxx", "wyx", "yx", "wyx"}, "wwyx")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []string{"supersonic", "appe", "orange", "banana", "iHaTeth", "kiwi", "pear", "appe", "xylophone", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []string{"apple", "orange", "abanabna", "abcgdefg", "ana", "wxy75XPBFq19", "banana", "pear"}, "wxy75XPBFq19")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []string{"applEaglexyxe", "ac", "banana", "fig", "a", "cherry", "ee", "datze", "elderberry", "t", "grape"}, "applEaglexyxe")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []string{"hxy", "xyx", "xyx", "abcgdefg", "xyx"}, "abcgdefg")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []string{"", "mEagle", "apple", "orange", "abanana", "grape", "ana", "banana", "kiwi", "pear"}, "mEagle")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []string{"abcdefg", "cat", "qrstuv", "abcdef", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []string{"apple", "orange", "abanabna", "grape", "ana", "banana", "bb", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []string{"xy", "xyx", "x", "Eeagle", "wyx", "zyx", "xyx", "zyx"}, "Eeagle")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []string{"eLAgLe", "TiHaTethis"}, "TiHaTethis")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []string{"r", "tac", "acefghipt", "tac", "tac"}, "acefghipt")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []string{"rsonic", "abanabna", "orange", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"}, "xylophone")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []string{"apple", "cherry", "elderberry", "fig", "o", "date"}, "elderberry")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []string{"b", "cabcdefg", "d", "e", "f", "g", "i", "j", "k", "l", "n", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "b"}, "cabcdefg")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []string{"apple", "gdrape", "bbanana", "kiwi", "pear", "hxfigytt", "bbanana"}, "hxfigytt")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []string{"hxfigy", "zyx", "xyx", "xyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []string{"abcdefg", "wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "qrstuactyxfv", "wxz", "abcdefg", "abcdefg"}, "qrstuactyxfv")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []string{"abcdefg", "qrstuv", "abcgdefg", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []string{"Eadategle", "ta", "supersonic", "xyx"}, "supersonic")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []string{"mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "qrsturv"}, "hijklmnop")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []string{"titd", "yx", "wyx", "zyx", "yx", "yx"}, "titd")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []string{"abcdefg", "cat", "qrstuv", "wxyz", "abcdefg", "cat"}, "abcdefg")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []string{"abcdefg", "hxy", "xyx", "xyx", "abcgdefg", "xyx", "abcdefg"}, "abcdefg")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []string{"supersonic", "apple", "grapeapplEaglexyxe", "apear", "banana", "cabcdefg", "pear", "ape", "xylophone"}, "grapeapplEaglexyxe")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []string{"supersonic", "apple", "grapeapplEaglexyxe", "apear", "banana", "cabcdefg", "per", "ape", "xylophone", "supersonic"}, "grapeapplEaglexyxe")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []string{"yx", "wyx", "yzyx"}, "wyx")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []string{"b", "cabcdefg", "d", "e", "f", "g", "h", "i", "j", "l", "m", "n", "e", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "o"}, "cabcdefg")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []string{"abmEaecdefg", "hijklmnop", "abcgdefg", "wxxyz"}, "abmEaecdefg")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []string{"wy75XPBFq19", "xEaglexyx", "wy75XPBFq19"}, "wy75XPBFq19")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []string{"osupersonic", "o", "yzyxo", "eAgLe", "iHaTethis", "y", "o", "o"}, "osupersonic")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []string{"bqrstuvb", "xyx", "wyx", "zyx", "xyx"}, "bqrstuvb")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []string{"apple", "orange", "ee", "banana", "kiwi", "pear", "xylophone", "supersonic", "ear"}, "supersonic")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []string{"titd", "yx", "wyx", "zyx", "yx", "ititd", "wyefghipx", "zyx"}, "wyefghipx")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []string{"xy", "yx", "hxyyxhwmnop", "actyx", "zyx"}, "hxyyxhwmnop")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []string{"Eagle", "epeiHaTethissariHaTethi", "eAgLcbadee", "geAggrapeLee", "eAgLee", "eAgLee", "eAgLee"}, "epeiHaTethissariHaTethi")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []string{"supersonic", "appe", "orange", "banana", "xiHaTethisyx", "kiwi", "pear", "ape", "xylophone", "haaaappleddzzeaappleddezz", "banana", "kiwi", "kiwi"}, "xiHaTethisyx")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []string{"abcdefg", "abEadaglecdefg", "grape"}, "abEadaglecdefg")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []string{"apple", "orange", "abanabna", "abcgdefg", "ana", "banana", "pear", "abanabna"}, "abcgdefg")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []string{"yxiHaTethisyx", "wyx", "zyx", "yx", "wyx"}, "yxiHaTethisyx")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []string{"xnyx", "hxy", "xyx", "zyx", "xpxyx", "xpyx"}, "hxy")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []string{"xnyx", "zyxx", "hxy", "xyx", "zyx", "xyx", "xeefghiitnyx", "xyx"}, "xeefghiitnyx")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []string{"apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "supersonic", "grape"}, "supersonic")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []string{"apple", "orange", "abanana", "grape", "it", "riwi", "pear", "ana", "riwi"}, "orange")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []string{"xy", "xcbakyxyx", "xyx", "zyx", "xyx"}, "xcbakyxyx")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []string{"Eagle", "eAgLe", "iHaTethis", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []string{"abcdefg", "wxyz", "wxyyz", "abckiwigdefg", "hijklmnop", "wxz", "abcdefg", "abcdefg", "abcdefg"}, "abckiwigdefg")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []string{"apple", "banana", "", "cherry", "elderberry", "fig", "wxxyz", "date"}, "elderberry")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []string{"abcdefg", "cat", "qrstuv", "wxyz", "gdrape", "cat"}, "abcdefg")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []string{"apple", "orange", "grawxyzpe", "bbanana", "kiwi", "pear"}, "grawxyzpe")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []string{"eAgLe", "xy", "sutpersonicyxgrape", "xyx", "xyx", "eAgLe"}, "sutpersonicyxgrape")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []string{"bbanaa", "apple", "orange", "grpape", "bbanana", "kiwi", "pear"}, "orange")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []string{"abcdefg", "qrstuv", "wxyz", "abcdefg", "qrstuv"}, "abcdefg")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []string{"yEaaglex", "wwyx", "xy", "yxx", "wyx", "yx"}, "yEaaglex")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []string{"Eadategle", "xy", "supersonic", "xyx", "xyx"}, "supersonic")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []string{"Eaglexyx", "iHaTethiss", "eAgLe", "eAgLe"}, "iHaTethiss")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []string{"yx", "wyx", "zyx", "yzyx", "yx", "zyx"}, "wyx")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []string{"wwyx", "tac", "aana", "zyx", "yx"}, "tac")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []string{"xnyx", "hxfigy", "zyx", "xyx", "xyx", "yxyx", "zyx"}, "hxfigy")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []string{"tacc", "r", "o", "act", "tac", "tac", "tac"}, "act")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []string{"xy", "xyx", "appe", "zyx", "xyx"}, "appe")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []string{"yxyzyx", "tialetd", "yx", "wyx", "zyx", "yx", "hxyyxhwmnop", "ititd", "wyefghipx", "zyx"}, "wyefghipx")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz", "ha", "abcdefg"}, "hijklmnop")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []string{"Eagle", "iHaTethi", "eAgLcbadee", "geAgLee", "eAgLee", "Eagle"}, "eAgLcbadee")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz", "xylophone", "wxyz", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []string{"abmEaecdefg", "abcdefg", "hijklmnop", "qrstuv", "wxyz", "wxyz"}, "abmEaecdefg")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []string{"lmcnop", "abcdefg", "bbanaa", "wxyz"}, "abcdefg")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []string{"cat", "acat"}, "acat")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []string{"qvuv", "mhwmnop", "hijklmnop", "qrsturv", "quv", "wxyz", "qrsturv"}, "hijklmnop")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []string{"yx", "wxz", "wyx", "zyx", "yzyx", "yx"}, "wxz")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []string{"aana", "ccat", "aana", "aana"}, "ccat")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []string{"b", "cabcdefg", "d", "cacdefg", "e", "f", "g", "h", "i", "j", "l", "m", "n", "e", "o", "p", "q", "r", "s", "t", "u", "v", "x", "y", "z", "o"}, "cabcdefg")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []string{"eAgLe", "iqHaititTethis", "iHaTethis", "eAgLe", "iqHaTethis"}, "iqHaTethis")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []string{"ppear", "wwyx", "xy", "yx", "wyx", "zyx"}, "ppear")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []string{"xy", "xyx", "x", "Eeagle", "wyx", "zyx", "zyx"}, "Eeagle")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []string{"xy", "xxxyxiHaTethisyx", "wyx"}, "xxxyxiHaTethisyx")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []string{"titv", "actyxv", "xy", "abcxkydefg", "xyx", "titv", "titv"}, "abcxkydefg")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []string{"supersonic", "abanabna", "orange", "kiqHaititTethisiwi", "grape", "banana", "kiwi", "pear", "apeAgLee", "xylophone"}, "kiqHaititTethisiwi")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []string{"xky", "cbabana", "xyx", "xky", "ana", "xky"}, "cbabana")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []string{"yxiHaTethisyx", "wyx", "yx", "wyx"}, "yxiHaTethisyx")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []string{"apple", "orange", "abanabna", "abcgdefg", "ana", "wxy75XPBFq19", "baxyxnana", "pear"}, "wxy75XPBFq19")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []string{"wwyx", "xwyx", "wyx"}, "wwyx")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []string{"xy", "cabcdefg", "zyx", "zyx"}, "cabcdefg")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []string{"apple", "oarange", "abanabna", "ana", "banana", "bb", "pear"}, "oarange")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []string{"xyx", "xy", "xyx", "wyx", "xyx", "wyx", "wyx"}, "wyx")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []string{"a", "b", "c", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "abcdef", "s", "t", "u", "v", "w", "x", "y", "z", "z", "b"}, "abcdef")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []string{"yx", "zyx", "yzyx", "yx"}, "yzyx")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []string{"xnyx", "xyx", "xyx", "zyx"}, "xnyx")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []string{"xy", "xyx", "wyx", "xyx"}, "wyx")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []string{"supersonic", "appe", "orange", "banana", "xiHaTethisyx", "kiwi", "pear", "rr", "ape", "xylophone", "haaaappleddzzeaappleddezz", "banana", "kiwi", "kiwi"}, "xiHaTethisyx")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []string{"ppear", "wwyx", "xy", "yx", "eAgLee", "wjyx", "zyx"}, "eAgLee")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []string{"hiijklm", "apee", "apple", "orange", "grape", "kiwi", "pear", "xylophone"}, "xylophone")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []string{"lmcnpop", "abcdefg", "qrmeAgLLeuv", "lmnop", "qrstuv"}, "qrmeAgLLeuv")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []string{"abcdef", "ghijkl", "mnopqr", "stuvwx"}, "abcdef")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []string{"aaa", "bbb", "ccc", "ddd"}, "aaa")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []string{"a", "b", "c", "d"}, "a")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []string{"aaaa", "aaaaaa", "aaaaaaaa", "aaaaaaaaaa"}, "aaaa")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []string{"apple", "banana", "cherry", "dates"}, "cherry")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []string{"abcdefghijklmnopqrstuvwxyz", "a"}, "abcdefghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []string{"word", "word", "word"}, "word")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []string{"cat", "dog", "pig"}, "cat")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []string{"a", "b", "c"}, "a")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []string{"supersonic", "apple", "orange", "grape", "kiwi", "pear", "xylophone", "grape"}, "supersonic")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []string{"aaddzz", "f", "ijklmn", "efghip", "cba"}, "efghip")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []string{"f", "ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []string{"apple", "banana", "cherry", "l", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []string{""}, "")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []string{"saaddzzupersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []string{"aaddzz", "f", "d", "efghip", "cba"}, "efghip")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []string{"ijklmn", "efghwxyzip", "cbca"}, "efghwxyzip")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []string{"iHaTethis", "apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "dwate", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []string{"HhRQ35", "gBFWztts67", "75X1PBFq19", "75XPBFq19", "HXs9s1Q", "HSSbsh", "HSSbsh"}, "75X1PBFq19")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []string{"applle", "banana", "cherry", "l", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear"}, "supersonic")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []string{"dwate", "saaddzzupersonic", "xylopthone", "m", "kiwi", "pear", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []string{"f", "ff", ""}, "f")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []string{"aaddzz", "qrstuv", "ijklmn", "cb", "efghip", "cba"}, "efghip")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []string{"saaaddzzupersonic", "xylophonee", "apple", "xylopthone", "m", "pear", "xylophone", "saaaddzzupersonic"}, "saaaddzzupersonic")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []string{"abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []string{"applle", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []string{"aaddzz", "qrstuv", "ijklmn", "efghip", "cba", "qrstuv"}, "efghip")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []string{"a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "a")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []string{"supersonic", "kiw", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q"}, "75XPBFq19")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []string{"abcdefg", "hijklmnop", "qrstuv", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []string{"applle", "banana", "cherry", "l", "banaapplena", "yelderberry", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67", "HXs9s1Q"}, "75XPBFq19")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []string{"applle", "banana", "cherry", "l", "elderberry", "fig", "grape", "cherry"}, "elderberry")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []string{"ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []string{"EEaglcbe", "EE", "EEagle", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []string{"applle", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []string{"Eagle", "eAgLe", "iHaTethis", "Eagle"}, "iHaTethis")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []string{"ff", ""}, "ff")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []string{"supersonic", "ae", "orange", "grape", "banana", "kiwi", "pear"}, "supersonic")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []string{"Eagle", "eAgLe", "u", "iHaTethis", "Eagle"}, "iHaTethis")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []string{"appHSSbzyxshle", "banana", "cherry", "l", "elderberry", "fig", "grape"}, "appHSSbzyxshle")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []string{"apple", "xylopthone", "m", "kiwi", "pear", "xylophone"}, "xylopthone")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []string{"supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []string{"aaddzz", "", "HXs9s1Q", "efghip", "cba", "aaddzz"}, "HXs9s1Q")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []string{"cat", "act", "tac", "cat"}, "act")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []string{"ijklmn", "efghwxyzip"}, "efghwxyzip")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []string{"ijklmn", "efghwxyezip", "efghwxyzip"}, "efghwxyezip")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []string{"hijklmnop", "wcbcaxyz", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []string{"cat", "act", "tac", "cat", "cat"}, "act")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []string{"f"}, "f")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []string{"v", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []string{"apple", "orange", "grape", "banana", "kiwi", "pear", "banana"}, "orange")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []string{"banana", "l", "elderberry", "fig", "grape", "cherry"}, "elderberry")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []string{"ijklnmn", "efghwxyzip", "cbca"}, "efghwxyzip")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []string{"kiw", "abcdefg", "wcbcawxyz", "hijklmnop", "qrstuv", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []string{"kiw"}, "kiw")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []string{"HXs9s1", "HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HSSbsh"}, "75XPBFq19")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []string{"dwate", "saaddzzupersonic", "xylopthone", "m", "kiwi", "perar", "ae"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []string{"applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []string{"supersonic", "apple", "orange", "grape", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []string{"abcdefg", "hijklmnop", "qrstuv", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []string{"aaddzz", "qrstuv", "ijklmn", "efghip", "qrstuv"}, "efghip")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []string{"icbajklmn", "efghwzip"}, "icbajklmn")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []string{"b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z"}, "b")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []string{"EwEaglcbe", "EE", "EEagle", "eAgLe", "iHaTethis"}, "EwEaglcbe")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []string{"", "ijklmn", "ikjklmn", "efghwxyzip"}, "efghwxyzip")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []string{"EEaglcbe", "EE", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []string{"wcbcaxyz", "banana", "cherry", "l", "elderberry", "fig", "fg", "grape"}, "wcbcaxyz")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []string{"abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg", "hijklmnop"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []string{"apple", "banana", "cherry", "date", "elderberry", "fig"}, "elderberry")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "z", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []string{"Eagle", "eAgLe", "iHaTethis", "Eagle", "Eagle"}, "iHaTethis")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []string{"apple", "banana", "cherry", "date", "elderberry", "chery", "efghwxyezip", "grape", "apple"}, "efghwxyezip")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []string{"applle", "y", "banana", "cherry", "l", "banaapplena", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []string{"xy", "ijklmn", "ikjklmn", "efghwxyzip", "ijklmn"}, "efghwxyzip")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []string{"abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg", "abcdefg"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []string{"supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []string{"supersonic", "kiw", "apple", "orange", "grape", "banana", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []string{"supersonic", "apple", "grape", "banana", "kiwi", "pear"}, "supersonic")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "tac", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9s1Q"}, "75XPBFq19")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []string{"c", ""}, "c")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "z", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []string{"abcdgefg", "x", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []string{"apple", "banana", "cherry", "l", "elderberry", "fig", "grape", "cherry"}, "elderberry")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []string{"xy", "yx", "wyx", "zyx", "yx"}, "wyx")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []string{"dwate", "saaddzzupersonic", "m", "kiwi", "t", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []string{"aaddzz", "qrstuv", "ijklmn", "cb", "efgphip", "cba"}, "efgphip")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []string{"banana", "elderberry", "fig", "grape", "chehrry"}, "elderberry")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "dwate", "pear", "xylophone", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []string{"saaddzzupersonic", "apple", "xylopthone", "m", "kiwi", "pear"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []string{"ijklmn", "ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []string{"qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn"}, "efghip")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []string{"qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn", "ijklmn"}, "efghip")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []string{"applle", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape", "cherry", "banana"}, "banaapplena")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []string{"hijklmnop", "qrstuv", "wxyzs", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []string{"banana", "l", "elderberry", "fig", "grape", "cherry", "cherry", "banana"}, "elderberry")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []string{"abcdefg", "hijklmnop", "abcdefg", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []string{"EEaglcbe", "EE", "eAgLe", "EEaglcbe"}, "EEaglcbe")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []string{"aaddzz", "ijklmn", "qrstuv"}, "ijklmn")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []string{"datev", "v", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []string{"apple", "orange", "grape", "banana", "kiwi", "pear", "banana", "banana"}, "orange")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []string{"jijklmn", "ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []string{"ijklnmn", "efghwxyzip", "cbbcca", "cbcca"}, "efghwxyzip")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []string{"EEaglcbe", "EE", "EEagle", "eAgLe"}, "EEaglcbe")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []string{"Eagle", "eAgL", "iHaaTethis"}, "iHaaTethis")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []string{"cc", "c", ""}, "c")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []string{"qrsutuv", "aaddzz", "qrstuv", "ijklmn", "efghip", "cba", "qrstuv"}, "efghip")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []string{"applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grape", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []string{"HhRQ35", "75XPBFq19", "HXs9s1Q", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67", "HhRQ35"}, "75XPBFq19")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []string{"supersonic", "apple", "gerape", "xylopthone", "epear", "grape", "m", "kiwi", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "pear"}, "supersonic")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []string{"HhRQ35", "gBFWztts67", "75X1PBFq19", "75XPBFq19", "HXs9s1Q", "gBFWzFtts67", "HSSbsh", "HSSbsh"}, "75X1PBFq19")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []string{"xy", "yx", "zyx", "xy"}, "zyx")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []string{"abcdefg", "hijklmnop", "qrtuv"}, "hijklmnop")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []string{"aaddzz", "", "HXs9s1Q", "efghip", "f", "cba", "aaddzz"}, "HXs9s1Q")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []string{"jijlklmn"}, "jijlklmn")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []string{"abcdefg", "hijklmnop", "wcbz", "qrstuv", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []string{"hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "wcbcaxyz", "hijklmnop"}, "hijklmnop")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []string{"supersonic", "orange", "grape", "banana", "kiwi", "apear"}, "supersonic")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []string{"supersonic", "apple", "gerape", "xylopthone", "epear", "grape", "dwate", "m", "kiwi", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []string{"abcdefg", "hijklmnop", "hijklkmnop", "wxyzz", "qrstuvwxyz", "wxyz", "abcdefg"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []string{"applle", "y", "banana", "cherry", "l", "banaapplena", "fig", "rgrape"}, "banaapplena")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []string{"supersonic", "kiw", "apple", "orange", "grape", "banana", "peqrstuvar", "xylophone"}, "peqrstuvar")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []string{"ijklmmn", "efghwxyezip", "efghwxyzip"}, "efghwxyezip")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []string{"supersonic", "kiw", "apple", "orange", "banana", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []string{"supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "Eagle", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []string{"efghwezip"}, "efghwezip")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []string{"applle"}, "applle")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []string{"HXs9s1", "HhRQ35", "HhRQ35h", "gcbbccaBFWztts67", "75XPBFq19", "HSSbsh"}, "gcbbccaBFWztts67")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []string{"supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "pear", "gxylophoneerape"}, "gxylophoneerape")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []string{"cat", "act", "tac", "catcb", "cat"}, "catcb")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []string{"chery", "efghwxyzip", "cbca"}, "efghwxyzip")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []string{"ijklnmn", "efghwxyzip", "cbca", "efghwxyzip"}, "efghwxyzip")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []string{"l", "elderberry", "fig", "grape", "cherry", "cherry", "banana"}, "elderberry")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []string{"xy", "ikjklmn", "efghwxyzip", "ijklmn"}, "efghwxyzip")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []string{"jimjlk", "jimjlklmn"}, "jimjlklmn")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []string{"fg", "ikjklmn", "efghwxyzip", "ijklmn"}, "efghwxyzip")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []string{"banana", "l", "elderberry", "fig", "grape", "cherry", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []string{"HXs9s1", "HhRQ35", "gcbbccaBFWztts67", "75XPBFq19", "HSSbsh"}, "gcbbccaBFWztts67")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []string{"applle", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "pgrape"}, "banaapplena")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []string{"supefgphipersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi"}, "supefgphipersonic")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []string{"elderberryEEaglcbe", "Echehrry", "EEagle", "eAgLe", "elderberryEEaglcbe"}, "elderberryEEaglcbe")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "z", "xylophone", "ccff"}, "supersonic")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []string{"supersonic", "apple", "xylopthone", "grape", "peear", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "grape"}, "supersonic")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []string{"supersonic", "ae", "orange", "grape", "kiwi", "orangchehrrye", "pear"}, "orangchehrrye")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []string{"apple", "banana", "cherry", "l", "fig", "grape", "cherry"}, "cherry")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []string{"hijklmnop", "wcbca", "wcbcaxyz", "wcbcaxyz", "wcbca"}, "hijklmnop")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []string{"apple", "banana", "cherry", "l", "elderberry", "fifg", "grape", "l"}, "elderberry")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []string{"ff", "", ""}, "ff")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []string{"dwate", "saaddzzupersonic", "mm", "kiwi", "t", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []string{"supersonic", "apple", "xylopthone", "grape", "peHXs9s1ear", "kiwi", "pear", "xylophone", "grape", "xylopthone", "xylophone", "qrsutuv"}, "peHXs9s1ear")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []string{"applle", "banana", "cherry", "l", "elderberry", "l", "grape", "cherry"}, "elderberry")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "apple", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []string{"supersonic", "apple", "orange", "qrsutuv", "ap", "banana", "kiwi", "pear", "orange"}, "supersonic")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []string{"supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "wyx", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []string{"appllle", "y", "banana", "cherry", "l", "elderberry", "fig", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []string{"iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "dwate", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []string{"datev", "v", "hijklmnop", "qrstuv", "wxyz", "hijklmnop"}, "hijklmnop")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi", "supersonic", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []string{"abcdgefg", "x", "", "hijklmnop", "qrstuv", "wxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []string{"l", "elderberry", "fig", "grape", "nbanana", "cherry", "cherry", "banana"}, "elderberry")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []string{"abcdefg", "banaapplena", "qrstuv", "wcbcaxyz"}, "abcdefg")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []string{"elderberryfigEEaglcbe", "Echehrry", "EEagle", "eAgLe", "elderberryEEaglcbe"}, "elderberryfigEEaglcbe")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []string{"EEaglcbe", "ueAgL", "EE", "EEagle", "eAgLe"}, "EEaglcbe")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []string{"hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "hijklmjnop", "wcbcaxyz", "hijklmnop"}, "hijklmjnop")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []string{"appllle", "y", "banana", "cherry", "l", "elderberry", "fig", "elderberry", "banana"}, "elderberry")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []string{"EEaglcbe", "EE", "eAgLe"}, "EEaglcbe")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []string{"appll", "banana", "cherry", "l", "banaapplena", "yelderberry", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []string{"supersonic", "apple", "gerape", "xylopthone", "grape", "rgrape", "kiwi", "grape"}, "supersonic")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []string{"EEaglcbe", "EE", "eAgLe", "iHaTethis", "EEaglcbe"}, "iHaTethis")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "cherry", "HSSbsh", "cherry"}, "75XPBFq19")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []string{"applle", "banana", "cherry", "l", "elderberry", "fig", "grrape", "cherry", "b"}, "elderberry")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []string{"qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn", "HXs9s1", "ijklmn"}, "efghip")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []string{"datev", "v", "hijklmnop", "qrstuv", "gBFWztts67wxyz"}, "gBFWztts67wxyz")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []string{"dwate", "saaddzzupersonic", "mm", "kiwi", "t", "h"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []string{"Eagle", "eAgLe", "Eagele", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []string{"v", "hijklmnop", "qrstuv", "hijklmnnop", "wxyz"}, "hijklmnnop")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []string{"dwate", "saaddzzupersonic", "xylopthone", "m", "pear", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []string{"EEaglcbe", "EE", "grape", "iHaTethis", "EEaglcbe"}, "iHaTethis")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []string{"f", "ff"}, "f")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []string{"abcdefg", "wcbcaxyz", "qrtuv"}, "abcdefg")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []string{"chehrry"}, "chehrry")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []string{"qrstuv", "hijklmnop", "qrstuv", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []string{"q"}, "q")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []string{"aaddzz", "injklmn", "qrstuv"}, "injklmn")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []string{"cc", "c", "", "", ""}, "c")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []string{"iHaTethis", "apple", "banana", "cherry", "date", "ae", "fig", "grape", "dwate", "iHaTethis", "grape"}, "iHaTethis")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []string{"applle", "y", "banana", "chey", "l", "elderberry", "fig", "grape", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []string{"abcdefg", "hijklmnop", "ijklmn", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []string{"l", "grape", "cherry", "cherry", "banana"}, "cherry")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []string{"elderberryEEaglcbe", "Echehrry", "EEagle", "eAgLe"}, "elderberryEEaglcbe")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []string{"EE", "eAgLee", "EEaglcbe"}, "EEaglcbe")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []string{"applle", "", "banana", "cherry", "l", "banaapplena", "fig", "grape", "banaapplena", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []string{"qrstuvwxyz", ""}, "qrstuvwxyz")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []string{"dwate", "cc", "c", ""}, "dwate")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []string{"supersonic", "apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "pear", "xylophone", "kiwi", "supersonic", "kiwi", "pear"}, "supersonic")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []string{"supersonic", "apple", "orange", "grape", "a", "banana", "kiwi", "dwate", "ange", "pear", "xylophone", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []string{"ijklmn", "ijklmn", "ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []string{"dwate", "saaddzzupersonic", "xylopthone", "m", "pear"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []string{"hijklmnop", "wcbca", "i", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []string{"supersonic", "apple", "orange", "grape", "banana", "kiwi", "r", "xylophone", "kiwi", "supersonic", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []string{"gcbbccaBFWztts67", "act", "tac", "catcb", "cat", "act", "tac"}, "gcbbccaBFWztts67")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []string{"q", "q"}, "q")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []string{"apple", "xylopthone", "m", "gBFWztts67", "xylophone"}, "gBFWztts67")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HSSbzyxsh", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []string{"gBFWztts67wxyz", "saaddzzupersonic", "xylopthone", "m", "pear"}, "gBFWztts67wxyz")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []string{"abcdefg", "hijklmnop", "qrstuvwxyz", "wxyz", "abcdefg", "jimjllklmn"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "zz", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []string{"y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []string{"supersonic", "ae", "orange", "grape", "kiwi", "pear"}, "supersonic")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []string{"hijklmnop", "wcbcaxyz", "hijklmjnop", "wcbcaxyz", "hijklmnop"}, "hijklmjnop")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9s1Q", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []string{"appllle", "banana", "cherry", "l", "elderberry", "elderberry", "banana"}, "elderberry")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []string{"qrstuv", "ijkl", "efghip", "ijklmn"}, "efghip")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []string{"hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "hijklmjnop", "wcbcaxyz", "hijklmnop", "hijklmjnop"}, "hijklmjnop")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []string{"dwate", "saaddzzupersonic", "mmjijlklmn", "kiwi", "t", "h"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []string{"jijlklmln", "jijlklmn"}, "jijlklmln")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []string{"cat", "act", "tac", "catcb", "cat", "cat"}, "catcb")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "tac", "HXs9s1Q", "qrtuv", "HXs9s1Q", "gBFWztts67", "HXs9s1Q"}, "75XPBFq19")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "grape"}, "supersonic")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []string{"supersonic", "EEaglcbee", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "z", "xylophone", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []string{"EEaglcbe", "hijklkmnop", "grape", "iHaTethis", "EEaglcherrycbe"}, "EEaglcherrycbe")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []string{"wcbcaxyz", "banana", "HhRQ35fg", "cherry", "l", "elderberry", "kiwefghipifig", "fg", "grape"}, "HhRQ35fg")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []string{"dasaaddzzupersonictev", "v", "hijklmnop", "qrstuv", "HSSbzyxsh", "wxyz"}, "dasaaddzzupersonictev")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []string{"jimjlk", "elderberryEEaglcbe"}, "elderberryEEaglcbe")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []string{"appllle", "y", "banana", "rry", "l", "elderberry", "fig", "elderberry", "banana"}, "elderberry")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []string{"ff", "y", "", "", ""}, "ff")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []string{"ijklmmn", "efghwxyezip", "immn", "efghwxyzip"}, "efghwxyezip")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []string{"applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grape", "elderberry", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []string{"EEaglcbe", "EE", "EEagl", "eAgLe", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []string{"xy", "icbajklmn", "yx", "zyx", "xy"}, "icbajklmn")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []string{"applle", "y", "qrstuvl", "banana", "cherry", "l", "banaapplena", "fig", "rgrape"}, "qrstuvl")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []string{"supersonic", "apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "pear", "kiwi", "supersonic", "kiwi", "pear"}, "supersonic")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []string{"chery", "efghwxyzip", "cherhy", "cbca"}, "efghwxyzip")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []string{"apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []string{"grrape", "xylopthone", "m", "pear", "xylophone", "m"}, "xylopthone")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []string{"supersonic", "apple", "grhijklmjnope", "orange", "grape", "kiwi", "pear", "xylophone", "grape"}, "grhijklmjnope")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []string{"ijklnmn", "cbca"}, "ijklnmn")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []string{"hchehr"}, "hchehr")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []string{"EEaglcbe", "EErgrape", "EE", "eAgLe"}, "EEaglcbe")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []string{"hijklmnop", "qrstuvwxyz", "wxyz", "nbanana", "hiEEagljklmnop", "hijklmnop"}, "hiEEagljklmnop")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []string{"lijklmn", "abcdefg", "hijklmnop", "ijklmn", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []string{"appllgcbbccaBFWztts67e", "y", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"}, "appllgcbbccaBFWztts67e")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []string{"gcbbccaBFWztts67", "tac", "catcb", "cat", "act", "tac"}, "gcbbccaBFWztts67")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []string{"grrape", "xylopthone", "m", "pear", "xylophone", "m", "m"}, "xylopthone")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []string{"hijklmnop", "qrstuvwxyz", "wxyz", "ywxyz", "nbanana", "hiEEagljklmnop", "hijklmnop"}, "hiEEagljklmnop")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []string{"supersonic", "apple", "gerape", "xylopthone", "grape", "rgrape", "kiwi", "mm", "grape"}, "supersonic")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []string{"supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone", "m"}, "supersonic")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []string{"dwate", "saaddzzupersonic", "xylopthone", "pea", "m", "pear", "m"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []string{"supersonic", "apple", "gerape", "xylopthone", "epear", "m", "kiwi", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []string{"ff", "y", "", "banana", ""}, "banana")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []string{"dwate", "ccc", "c", ""}, "dwate")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []string{"supersonic", "apple", "gerape", "xylopthone", "grape", "rgrape", "kiwi", "grape", "grape", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []string{"iHaTethis", "iHaTethiis", "apple", "banana", "cherry", "date", "elderberry", "fig", "grape", "dwate", "iHaTethis"}, "iHaTethiis")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []string{"ijklmmn", "efghwxyezip", "immn", "efghwxyzip", "ijklmmn"}, "efghwxyezip")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []string{"dwaxylophoneete", "saaddzzupersonic", "xylopthone", "m", "pear", "xylophone", "xylopthone"}, "dwaxylophoneete")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []string{"qrsutuv", "aaddzz", "qrstuv", "ijklmn", "efghip", "cba", "qrstuv", "cba"}, "efghip")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []string{"abcdgefg", "eAgLe", "hijklmnop", "qrstuv", "wxyz", "eAgLe"}, "hijklmnop")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []string{"supersonic", "apple", "grhijklmjnope", "orange", "grape", "pear", "xylophone", "grape"}, "grhijklmjnope")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []string{"hchehr", "hchehr"}, "hchehr")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []string{"qrstuv", "ijklmn", "efghip", "qrstuv", "HXs9s1", "ijklmn"}, "efghip")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []string{"wcbcaxyz", "banana", "cherry", "grappe", "l", "fig", "fg", "grape", "grappe"}, "wcbcaxyz")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []string{"abcdefg", "ijklmn", "wcbcaxyz"}, "abcdefg")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []string{"aaddzz", "qrstuv", "ijklmn", "cb", "efghip", "cba", "cb"}, "efghip")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []string{"dwaefghwxyezipte", "dwate", "datev", "c", ""}, "dwaefghwxyezipte")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []string{"apple", "n", "cherry", "date", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []string{"abcdefg", "hijklmnop", "qrstuv", "akiwibcdefg", "wcbcaxyz"}, "akiwibcdefg")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []string{"supersonic", "apple", "xylopthone", "m", "kiwi", "pear", "xylophone", "m", "kiwi"}, "supersonic")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []string{"iHaTethis", "apple", "banana", "cherry", "date", "ae", "fig", "grape", "dwate", "iHaTethefghwxyezipis", "grape"}, "iHaTethefghwxyezipis")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []string{"abcdefg", "hijklmnop", "abcdem", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []string{"supersonic", "apple", "orange", "grape", "a", "banana", "kiwi", "dwate", "ange", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []string{"hijklmnop", "qrstuvwxyz", "wxyz", "nbanana", "hiEEagljklmnop", "hijklmnop", "wxyz"}, "hiEEagljklmnop")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []string{"HhRQ35", "75XPBFq19", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9s1Q", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "wcbcawxyz", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []string{"mhijklmnop", "wcbbcaxyz", "jijlklmn", "wcbcaxyz"}, "mhijklmnop")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []string{"dasaaddzzupersonictev", "v", "hijklmnop", "qrstuv", "HSSbzyxsh"}, "dasaaddzzupersonictev")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []string{"dwate", "c", "Eagle"}, "Eagle")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []string{"applle", "y", "banana", "cherry", "l", "elderberry", "fig", "grapse", "elderberry", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []string{"apple", "xylopthone", "m", "gBFgcbbccaBFWztts67Wztts67", "xylophone"}, "gBFgcbbccaBFWztts67Wztts67")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []string{"cc", "c", "75XPBFq19", ""}, "75XPBFq19")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []string{"injklmn", "qrstuv", "injklmn"}, "injklmn")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []string{"supersonic", "apple", "xylopthone", "grape", "peHXs9s1ear", "kiwi", "pear", "bananaar", "xylophone", "grape", "xylopthone", "xylophone", "qrsutuv"}, "peHXs9s1ear")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []string{"supersonic", "iHaTethiis", "orange", "grape", "banana", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []string{"applle", "y", "chey", "l", "elderberry", "fig", "grape", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []string{"applle", "y", "nbanana", "cherry", "l", "elderberry", "fig", "grape", "elderberry", "elderberry"}, "elderberry")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []string{"HhRQ35", "gBFWztts67", "7P5XPBFq19", "75X1PBFq19", "75XPBFq19", "HXs9s1Q", "HSSbsh", "HSSbsh", "75X1PBFq19"}, "75X1PBFq19")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []string{"supersonic", "iHaTethiis", "orange", "grape", "banana", "kiwi", "pear", "xlylophone"}, "supersonic")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []string{"supersonic", "apple", "orange", "qrsutuv", "ap", "banana", "kiwi", "pear", "orange", "qrsutuv"}, "supersonic")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []string{"", "act", "tac", "cat", "cat"}, "act")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []string{"iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "dwate", "bananaar"}, "iHaTethis")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []string{"supersonic", "apple", "gerape", "HhRQ35", "iHaTethis", "m", "kiwi", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []string{"aaddzz", "hijklkmnop", "qrstuv", "ijklmn", "cb", "efghip", "cba", "cbakiwibcdefg"}, "cbakiwibcdefg")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []string{"abcdgefg", "eAgLe", "hijklmnop", "qrstuv", "wcbcaxyzyz", "eAgLe"}, "hijklmnop")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []string{"iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "dbwate", "dwate", "bananaar"}, "iHaTethis")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []string{"HhRQ35", "zz", "gBFWztts67", "75XPBFq19", "wcbcawxyz", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []string{"aaddzz", "ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []string{"y", "banana", "cherry", "rry", "yelderberry", "banaapplena", "elderberry", "fig", "grjHIjpape", "banaapplena"}, "grjHIjpape")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []string{"abcdefg", "d", "hijklmnop", "abcdem", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []string{"catcb", "supersonic", "apple", "aaddzz", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "apple", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []string{"supersonic", "apple", "xylopthone", "grape", "m", "kiwi", "xylophoone", "pear", "xylophone", "grape", "z", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []string{"abcdefg", "d", "hijklmnop", "abcdem", "wxyz", "qrstuv", "abcdem"}, "hijklmnop")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []string{"mhijklmnop", "wcbbcaxyz", "jijlklmn", "wcbcaxyz", "jijlklmn"}, "mhijklmnop")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []string{"supersonic", "orange", "grape", "banana", "kiwi", "pear", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []string{"catcb", "supersonic", "apple", "aaddzz", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "appapearle", "grape", "xylophone", "appple", "xylophone", "appple"}, "supersonic")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []string{"aaddzz", "f", "d"}, "aaddzz")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []string{"apear", "c", "75XPBFq19", "", "", ""}, "75XPBFq19")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []string{"ikjklmn", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape"}, "banaapplena")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []string{"apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "kiwefghipi", "pear", "orcheyange", "kiwi", "supersonic", "kiwi", "pear"}, "orcheyange")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []string{"c"}, "c")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []string{"abcdefg", "hijklmnop", "hijklkmnop", "qrstuvwxyz", "wxyz", "abcdefg", "wxyz"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []string{"elderberryEEaglcbe", "Echehrry", "EEagle", "eAgLe", "elderberryEEaglcbe", "elderberryEEaglcbe"}, "elderberryEEaglcbe")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []string{"applle", "banana", "cherry", "l", "banaapplena", "elderberry", "fig", "grape", "l"}, "banaapplena")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []string{"saaaddzzupersonic", "xylophonee", "apple", "xylopthone", "m", "pear", "saaaddzzupersonic"}, "saaaddzzupersonic")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []string{"supersonic", "kiw", "apple", "orange", "grape", "peqrstuvar", "banana", "pear", "xylophone"}, "peqrstuvar")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []string{"hijklmnop", "HhRQ35h", "hijklmjnop", "wcbcaxyz", "hijklmnop", "wcbcaxyz"}, "hijklmjnop")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []string{"apple", "gerape", "xylopthone", "epear", "grape", "m", "kiwi", "actm", "pear", "grape", "pear"}, "xylopthone")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []string{"supersonic", "apple", "gerape", "xylopthone", "peacheyrr", "pearr", "grape", "m", "pgrhijklmjnopeear", "kiwi", "pear", "grape"}, "pgrhijklmjnopeear")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []string{"HhRQ35", "gBFWztts67", "75XPBFq19", "tac", "HXs9s1Q", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []string{"dwate", "c", "Egagle", "Eagle"}, "Eagle")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []string{"applle", "", "banana", "cherry", "l", "banaapplena", "fiig", "grape", "banaapplena", "grape", "banana"}, "banaapplena")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []string{"iHaTethis", "apple", "banana", "cherry", "elderberry", "fig", "grape", "w", "iHaTethis"}, "iHaTethis")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []string{"gcbbccaBFWztts67", "act", "tac", "catcb", "cat", "act", "tac", "gcbbccaBFWztts67"}, "gcbbccaBFWztts67")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []string{"HhRQ35", "75XPBFq19", "HXs9s1Q", "HXs9s1Q", "gBFWztts67", "HXs9ss1Q", "HXs9s1Q", "gBFWztts67"}, "75XPBFq19")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []string{"saaddzzupersonic", "oxylopthone", "m", "kwi", "p", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []string{"applle", "y", "banana", "cherry", "l", "dwate", "elderberry", "fig", "grape"}, "elderberry")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []string{"saaddzzupersonic", "apple", "x", "xylopthone", "m", "kiwi", "pear", "xylophone", "xylophone"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []string{"apple", "xylopthone", "m", "xe", "gBFWztts67", "xylophone", "xe", "m", "m"}, "gBFWztts67")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []string{"supersonic", "apple", "kiwefghipi", "orange", "grape", "banana", "kiwi", "pear", "kiwi", "supersonic", "kiwi", "pear", "grape"}, "supersonic")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []string{"supersonic", "ae", "orange", "grape", "kiwi", "orangchehrrye", "c"}, "orangchehrrye")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []string{"applle", "y", "chey", "l", "elderberry", "fig", "grape", "elderberry", "l"}, "elderberry")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []string{"applle", "banana", "cherry", "ll", "fig", "grape"}, "cherry")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []string{"ijklnmn", "efghwxyzip", "cbbcca", "cbccca"}, "efghwxyzip")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []string{"gBFkiwtts67", "apple", "m", "gBFWztts67", "appple"}, "gBFkiwtts67")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []string{"supersonic", "apple", "xylophonechehrry", "xylopthone", "grape", "m", "kiwi", "pear", "xylophone", "grape", "xylophone"}, "xylophonechehrry")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []string{"dwatwe", "ccc", "c", "", "ccc"}, "dwatwe")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []string{"applleEEagl", "banana", "cherry", "l", "elderberry", "fig", "grrape", "cherry", "b"}, "applleEEagl")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []string{"ijklnmn", "efghwxyzip", "ijklnmn"}, "efghwxyzip")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []string{"wcbcaxyzyz", "applle", "chey", "l", "elderberry", "fig", "grape", "elderberry", "l"}, "wcbcaxyzyz")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []string{"Eagle", "jijlklmlneAgLe", "eAgLe", "u", "iHaTethis", "Eagle"}, "jijlklmlneAgLe")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []string{"supersonic", "apple", "xylopthone", "epear", "grape", "m", "kiwi", "wyx", "pear", "grape", "pear", "supersonic"}, "supersonic")
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []string{"ijklmmn", "ijklmn", "ijklmn"}, "ijklmmn")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []string{"", "ijklmn"}, "ijklmn")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []string{"v", "hijklmnop", "qrstuv", "grhijklmjnope"}, "grhijklmjnope")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []string{"dwatell", "saaddzzupersonic", "mm", "b", "t", "h"}, "saaddzzupersonic")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []string{"qrtuv", "orange", "grape", "banana", "kiwi", "pear", "xylophone"}, "xylophone")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []string{"wcbcaxyz", "banana", "mhijklmnop", "cherry", "l", "elderberry", "kiwefghipifig", "fg", "grape", "cherry", "fg"}, "mhijklmnop")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []string{"catcb", "supersonic", "apple", "xylopthone", "y", "m", "kiwi", "pear", "xylophone", "grape", "xylophone", "apple", "xylophone"}, "supersonic")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []string{"qrstuv", "ijklmn", "efghip", "qrstuv", "ijklmn", "eghip", "HXs9s1", "ijklmn"}, "efghip")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []string{"abcdefg", "abcdem", "hijklmnop", "qrstuv", "wcbcaxyz"}, "hijklmnop")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []string{"wcbcaxyz", "banana", "cherry", "l", "elderberry", "fg", "grape"}, "wcbcaxyz")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []string{"abcdefg", "hijklmnop", "abcdefg", "wxangez", "qrstuv", "abcdefg"}, "hijklmnop")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []string{"supersonic", "apple", "orange", "grape", "kiwi", "r", "kiwi", "supersonic", "supersonic", "supersonic", "supersonic", "apple"}, "supersonic")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []string{"EE", "eAgLEageleee", "eAgLee", "EEaglcbe"}, "EEaglcbe")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []string{"EEaglcbe", "ueAgL", "EEagle", "eAgLe"}, "EEaglcbe")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []string{"hijklmnop", "a", "wcbcaxyz", "wcbcaxyz", "wcbcaxyz", "hijklmnop", "hijklmnop"}, "hijklmnop")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []string{"oxylopthone", "hijklmnop", "abcdem", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []string{"apple", "xylopthone", "m", "xe", "gBFWztts67", "xylophone", "xe", "m", "m", "xe"}, "gBFWztts67")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []string{"ijklmmn", "efghwxyezip", "efghwxzyezip", "efghwxyzip"}, "efghwxyezip")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []string{"qrstuvwxyz", "yx"}, "qrstuvwxyz")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []string{"supersonic", "apple", "xylopthone", "grape", "peHXs9s1ear", "kiwi", "pear", "grape", "xylopthone", "xylophone", "qrsutuv"}, "peHXs9s1ear")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []string{"hijklmnnop"}, "hijklmnnop")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []string{"oxylopthone", "hijklmnop", "abcdem", "hmijklmnop", "wxyz", "qrstuv"}, "hijklmnop")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []string{"hijklmnnop", "c", "Egagle", "Eagle"}, "hijklmnnop")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
}
