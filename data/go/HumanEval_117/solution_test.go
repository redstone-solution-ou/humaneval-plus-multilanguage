package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, n int, expected []string) {
	t.Helper()
	result := SelectWords(s, n)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: SelectWords(%q, %d) = %q, expected %q", c, s, n, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Mary had a little lamb", 4, []string{"little"})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "Mary had a little lamb", 3, []string{"Mary", "lamb"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "simple white space", 2, []string{})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "Hello world", 4, []string{"world"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "Uncle sam", 3, []string{"Uncle"})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "", 4, []string{})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "a b c d e f", 1, []string{"b", "c", "d", "f"})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "apple banana cherry", 3, []string{"apple", "banana"})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "random words are fun to write", 5, []string{})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "the quick brown fox jumps over the lazy dog", 6, []string{})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "the cat in the hat", 2, []string{"the", "cat", "the", "hat"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "jingle bells jingle bells jingle all the way", 8, []string{})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "Python is a popular programming language", 3, []string{})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "", 1, []string{})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "this is a test string with multiple words containing different numbers of consonants", 7, []string{"consonants"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "quack quack goes the duck", 2, []string{"goes", "the"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG", 6, []string{})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "apple banana cherry", 6, []string{})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "random words are fun to write", 2, []string{"fun"})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "Python isp a popular programming language", 3, []string{})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "apple banana chernry", 3, []string{"apple", "banana"})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "random words are fun to write", 8, []string{})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "apple banana cherry", 2, []string{})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "", 2, []string{})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "apple banana cherry", 1, []string{})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "apple banana chethe cat in the hatrry", 6, []string{})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "the quick brown fox jumps over the lazy dog", 1, []string{})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "quack quack goes the duck", 1, []string{})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "the quick browan fox jumps over the lazy dog", 0, []string{})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "Python isp a popular programming languagePython is a popular progrmming language", 2, []string{"isp"})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "appna cherry", 2, []string{})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "the quick brown fox jumps og", 1, []string{"og"})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "this is a test string with multiple words containing different numbers of consonants", 6, []string{"containing", "different"})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "Python isp a popular programmia popular progrmming language", 2, []string{"isp"})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "jingle bells jingle bells jingle all the way", 2, []string{"all", "the", "way"})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "apple banappna cherryana cherry", 2, []string{})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "apple banappna cherryana cherry", 1, []string{})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "apple banaapple banana chethe cat in the hatrryppna cherryana cherry", 8, []string{"hatrryppna"})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "Python isp a popular programmia popular progrmming language", 1, []string{})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG", 5, []string{})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "Python isp a popular programming language", 0, []string{"a"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "Python isp a popular programmia popular progrmming language", 3, []string{})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "Python isp a popular mprogramming language", 7, []string{})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "apple banana cherapple banaapple banana chethe cat ine hatrryppna cherryana cherryry", 2, []string{"cat"})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "apple banana chernry", 1, []string{})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "apple banappna cherryana cherr", 1, []string{})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "the quick brown fox jumps over the lazy dog", 0, []string{})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "apple banana chethe cat in the hatrry", 3, []string{"apple", "banana"})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "this is a test sThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoGds containing different numbers of consonants", 7, []string{"consonants"})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "Pythion isp a popular programmia popular progrmming language", 2, []string{"isp"})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "apple banana cherapple banaapple banana chethe cat ine hatrrypypna cherryana cherryry", 2, []string{"cat"})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "Python isp a popular program ming language", 3, []string{"ming"})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "apple banana cherapple banaapple banana chethe cat ine hatrrypypna cherryana chcerryry", 2, []string{"cat"})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "the quick browan fox jumps over the lazy dog", 2, []string{"the", "fox", "over", "the", "dog"})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "Python isp a popular program ming language", 1, []string{})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "apple banaapple banana chethe cat in the hatrryppna cherryana cherry", 1, []string{"in"})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "the quick brown fox jumps over the lazy dog", 8, []string{})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "eapple banana chernry", 8, []string{})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "apple banana cherry", 5, []string{"cherry"})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "random words are fun to write", 9, []string{})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "Pythion isp a popular programmia popular progrmming language", 1, []string{})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "ThE qUiCk BrOwN fOx JuMpS oVPython isp a popular program ming languageeR tHe LaZy DoG", 5, []string{"program", "languageeR"})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "this is a test s tring with multiple words containing different numbers of consonants", 5, []string{"multiple", "numbers"})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "Python isp a popular program ming language", 5, []string{"Python", "program"})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "this is a test s tring with multiple words containing different numbers of consonants", 6, []string{"containing", "different"})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "apple banana chernry", 6, []string{"chernry"})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "apple banana cheraptple banaapple banana chethe cat ine hatrrypypna cherryana chcerryry", 2, []string{"cat"})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "apple banana cherPython isp a popular mprogramming languageapple banaapple banana chethe cat ine hatrrypypna cherryana cherryry", 2, []string{"isp", "cat"})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "Thapple banana cherPython isp a popular mprogramming languageapple banaapple banana chethe cat ine hatrrypypna cherryana cherryryE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG", 6, []string{"cherryana"})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "the quick browan fox jumps over the lazy dog", 7, []string{})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "the quic k brown fox jumps over the lazy dog", 8, []string{})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "apple banaapple banana chethe cat in the hatrryppna cherryana cherry", 5, []string{"banaapple", "cherry"})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "the quick browan fox jgumps over the lazy dog", 3, []string{"quick", "lazy"})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "aeppna cherry", 2, []string{})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "Python isp a popular program mithe quick browan fox jgumps over the lazy dogng language", 1, []string{})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "Python isp a popular program ming language", 0, []string{"a"})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "the quick brown fox jumps over the laapanana chethe cat ine hatrrypypna cherryana chcerryryzy dog", 1, []string{"ine"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "this is a test string with multiplePython isp a popular program ming language words containing different numbers of consonants", 1, []string{"is", "of"})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "ther quick browan fox jumps over the lazy dog", 0, []string{})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "the quick brown fox jumps over tvhe lazy dog", 0, []string{})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "apple banaThE qUiCk BrOwN fOx JuMpS oVPython isp a popular program ming languageeR tHe LaZy DoGna cherry", 1, []string{})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "eapple banana cher nry", 8, []string{})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "apple banappna cherryana cherry", 0, []string{})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "jingle bells jingle bellthe quick brown fox jumps over the lazy dog all the way", 2, []string{"fox", "over", "the", "dog", "all", "the", "way"})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "this is a test sThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoGds containing different numbers of consonants", 6, []string{"containing", "different"})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "apple banaapple apple banana cherrybanana chethe cat in the hatrryppna cherryana cherry", 1, []string{"in"})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "apple banappna cherryanra cherry", 9, []string{})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "apple baanana chernry", 6, []string{"chernry"})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG", 9, []string{})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "Python isp a popular programming language", 9, []string{})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoGS oVeR tHe LaZy DoG", 6, []string{})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "jingle bells jingle bells jingle all the way", 3, []string{})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "ThE qUiCk BrOwN fOx JuMpS oVeR tHe LaZy DoG", 2, []string{"ThE", "fOx", "oVeR", "tHe", "DoG"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "aeppnac cherry", 0, []string{})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "jingle bells jingle bells jingle all t he way", 2, []string{"all", "way"})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "the quick browan fox jPython isp a popular program mithe qugick browan fox jgumps over the lazy dogng languageumps over the lazy dog", 0, []string{"a"})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "Pythapple banappna cherryana cherron isp a popular mprogramming language", 7, []string{"Pythapple"})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "Python isp a popular programming language", 2, []string{"isp"})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "Python isp a popular programminPython isp a popular programming languagePython is a popular progrmming languageg language", 0, []string{"a", "a", "a"})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "apple banaapple apple banana cherrybanana chethe cat in the hatrryppna cherryana cherry", 6, []string{"cherryana"})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "ThE qUiCk BrOwN fOx JuMpS oVPython isp a popular program ming languageeR tHe LaZy DoG", 6, []string{"oVPython"})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "the quick browan fox jPython isp a popular program mithe qugick browan fox jgumps over the lazy dogng languageumps over the lazy dog", 1, []string{})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "the quick brown fox jumps  og", 1, []string{"og"})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "the quick brown fox jumps over tvhe lazy dog", 1, []string{})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "eapple banana chernry", 7, []string{})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "Python isp a popular programminPython isp a populathis is a test string with multiplePython isp a popular program ming language words containing different numbers of consonants programming  languagePython is a popular progrmming languageg language", 0, []string{"a", "a", "a", "a", "a"})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "random words are funy to wrPython isp a popular programming languageite", 5, []string{"languageite"})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "", 5, []string{})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "aaa eee iii ooo uuu", 3, []string{})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "The quick brown fox jumped over the lazy dog", 6, []string{})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "The quick brown fox jumped over the lazy dog", 3, []string{"quick", "lazy"})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "The Quick brown fox jUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "ABCDEFGH", 0, []string{})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "Mississippi River", 4, []string{})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "ab cd ef gh ij", 2, []string{"cd", "gh"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "the quick brown fox", 3, []string{"quick"})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "Qwertyuiopasdfghjklzxcvbnm", 10, []string{})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "The", 5, []string{})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "The Quick brown fox jUmPed over the lAzY dog", 2, []string{"The", "fox", "over", "the", "dog"})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "Qwertyuiopasdfghjklzxcvbnm", 3, []string{})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "brown", 4, []string{"brown"})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "bwrown", 5, []string{"bwrown"})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "Thee Quick brown fox jUmPed over the lAzY dog", 2, []string{"Thee", "fox", "over", "the", "dog"})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "The Quick brown fox jUmPed over the lAzY dog", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "the quick brown fox", 6, []string{})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "The", 3, []string{})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "uuu", 3, []string{})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "uuu", 0, []string{"uuu"})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "The quick brown fox jumped over the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "the quick brown fox", 2, []string{"the", "fox"})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "ABCDEFGH", 10, []string{})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "ab cd ef gh ij", 3, []string{})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "ThTe", 3, []string{"ThTe"})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "brown", 5, []string{})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "Mississippi River", 5, []string{})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "River", 3, []string{"River"})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "aaa eee iii ooo uuu", 1, []string{})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "The quick brown fojx jumped over the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "The quick brown fox jumped over the lazy dog", 0, []string{})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "The quick brown fojex jumped over the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "Qwertyuiopasdfghjklzxcvbnm", 4, []string{})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "The Quick brown fox jUmPed over the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "gh", 0, []string{})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "The quick brown fojexd jumped over the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "aaa eee iii ooo uuu", 2, []string{})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "jumpedABCDEFGH", 10, []string{"jumpedABCDEFGH"})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "aaa eee iii ooo uuu", 0, []string{"aaa", "eee", "iii", "ooo", "uuu"})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "the quick brown fox", 0, []string{})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "Qwertyvbnm", 4, []string{})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "aaa eee iii ooo uuuQuick", 6, []string{})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "guuuh", 1, []string{})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "Thee", 3, []string{})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "uuuu", 0, []string{"uuuu"})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "Theooo quick brown fox jumped over the lazy dog", 6, []string{})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "u", 3, []string{})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "Theooo quieck brown fox jumped over the lazy dog", 6, []string{})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "the quick brown fox", 1, []string{})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "guuuuh", 3, []string{})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "wbwrown", 5, []string{})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "uuuQuick", 10, []string{})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "guuuuh", 2, []string{"guuuuh"})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "ab cd ef g ij", 2, []string{"cd"})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "The Quick brown fox jUmPed over the lAzY dog", 8, []string{})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "Thee Quick brown fox jUmPed over the lAzY dog", 3, []string{"Quick", "lAzY"})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "Misesissippi River", 1, []string{})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "Quick", 6, []string{})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "The quick brown fox jumped over the lazy dog", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "The Quick brown fox jUmPed over the lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "Misppi River", 5, []string{})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "Thee Quick brown fox jUmPed over the lAzY dog", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "thhe quick buuurown fox", 0, []string{})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "u", 2, []string{})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "The Quick brown fox jUmPed over the lAzY dog", 6, []string{})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "", 3, []string{})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "", 9, []string{})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "foTheooo quick browjn fox jumped over the lazy dog", 4, []string{"jumped"})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "Thee Quick brown fox jUmPed over the lAzY dog", 8, []string{})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "Misppi Riuuuuver", 5, []string{})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "aaoa eee iii ooo uuuQuick", 6, []string{})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "The Quick bnrown fox jUmPed over the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "Quick", 5, []string{})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "The Quick brown fox jUmPed over the lAzY dog", 10, []string{})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "guuuu", 9, []string{})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "ThTheooo quieck brown fox jumped over the lazy doge Quick brown fox jUmPed over the lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "iii", 0, []string{"iii"})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "The Quick bnrown fox jUmPed over the lAzY doggh", 2, []string{"The", "fox", "over", "the"})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "The Quick brown fox jQuickUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "buuurown", 1, []string{})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "the quick brown fox", 10, []string{})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "ab cd efb gh ij", 3, []string{})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "guuuuh", 9, []string{})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "aaoa eee iii oou uuick", 2, []string{"uuick"})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "doggh", 3, []string{})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "The quick brown fojx jumped over the lazy dog", 10, []string{})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "iii", 6, []string{})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "iicdi", 0, []string{})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "aadoga eee iii ooo uuu", 2, []string{"aadoga"})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "iiiMississippi River", 6, []string{})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "braaoa eee iii ooo uuuQuickn", 9, []string{})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "the quick brown foxwbwrown", 4, []string{"brown"})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "ab cdf gh ij", 3, []string{"cdf"})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "Thee Quick brown fox jUmPed over the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "ab", 4, []string{})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "the quick brown fox", 5, []string{})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "Qwertyuiopasdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "thhe quick buuurownfox", 1, []string{})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "The quick brown fojx jumped over the lazy dog", 3, []string{"quick", "fojx", "lazy"})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "ab cd ef gh ij", 10, []string{})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "Thee", 9, []string{})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "The Quick bnrown fox jUmPed over the lAzY doggh", 6, []string{})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "aaa eee iii ooo uuuQuickguuuuh", 9, []string{})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "brown", 0, []string{})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "quick", 9, []string{})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "ab cd ef g ij", 1, []string{"ab", "ef", "g", "ij"})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "The quick brown fox jumped over rthe lanzy dog", 5, []string{})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "bnrown", 3, []string{})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "Misesissippi River", 0, []string{})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "Qwertyuiopasdfghjklzxmcvbnm", 4, []string{})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "ab cd ef g ij", 6, []string{})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "lAzY", 5, []string{})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "quick", 10, []string{})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "bnrown", 9, []string{})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "iii", 5, []string{})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "aadoga eee iii ooo uuu", 5, []string{})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "The Quick brown foxaadoga jUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "The quick brown fojx jumped over the lazy dog", 2, []string{"The", "over", "the", "dog"})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "thjumpede quick brown fox", 0, []string{})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "iicdi", 2, []string{"iicdi"})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "thher quick buuurownfox", 1, []string{})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "ab ij", 10, []string{})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "ab cdguuuh ef g ij", 1, []string{"ab", "ef", "g", "ij"})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "aaa eee iii ooo uuu", 10, []string{})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "The Quick brown foxaadoga jUmPed over the lAzY dog", 10, []string{})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "doggh", 6, []string{})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "Thab cdf gh ijy dog", 0, []string{})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "doge", 9, []string{})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "ed over the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "Tee", 9, []string{})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "MisesissippiRiver", 0, []string{})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "the", 2, []string{"the"})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "ab cd h ij", 3, []string{})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "ef", 10, []string{})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "ab cd ef g ij", 9, []string{})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "doggh", 1, []string{})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "iiicdi", 2, []string{"iiicdi"})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "afoxb", 4, []string{})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "iii", 1, []string{})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "ij", 9, []string{})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "guu", 9, []string{})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "The", 10, []string{})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "Tee", 4, []string{})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "uuuQuick", 2, []string{})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "ab cddog ef gh ij", 2, []string{"gh"})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "The Quick brown fox jUmPed over tlanzyhe lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "The Quick brown fox juuuUmPed oveer the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "aaoa eee iii oou uuick", 1, []string{})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "ABCDab cd h ijEFGH", 5, []string{})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "aaoathher", 1, []string{})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "doghgh", 6, []string{})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "ed over the lazy dohg", 5, []string{})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "TeThe Quick brown fox jUmPed over the lAzY doge", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "thher quick buuurownfox", 10, []string{})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "jumpedABCCDEFGH", 10, []string{})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "The Quick brown fox jUmPed over the lAzY dog", 3, []string{"Quick", "lAzY"})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "thher quick buuurowuuuQuickguuuuhnfox", 7, []string{})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "ijEFGH", 5, []string{})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "ef", 9, []string{})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "ef", 11, []string{})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "iicdi", 10, []string{})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "iij", 9, []string{})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "The Quick bnrown fox jUmPed over the lAzY doggh", 8, []string{})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "The Quick bnrown fox jUmPed over the lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "Mispspi River", 5, []string{"Mispspi"})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "iiab cdf gh ij", 2, []string{"gh"})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "The quick brown fojx jumped oviiiMississippier the lazy dog", 10, []string{})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "guuuuab cd ef gh ijh", 2, []string{"guuuuab", "cd", "gh", "ijh"})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "Tee", 0, []string{})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "iiafb cdf gh ij", 2, []string{"iiafb", "gh"})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "The quick brown fox jumped over rthe lyanzy dog", 1, []string{})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "aaa eee iii obrownoo uuuQuickguuuuh", 5, []string{"uuuQuickguuuuh"})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "the quick browab", 2, []string{"the"})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "the qquick brown fox", 2, []string{"the", "fox"})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "cd", 7, []string{})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "uu", 3, []string{})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "foTheooo quick browjn fox jumped over the lazy dog", 0, []string{})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "uuuu", 3, []string{})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "doggh", 11, []string{})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "ab cd ef g ij", 5, []string{})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "Qwertyuiopasdfghjklkzxcvbnm", 6, []string{})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "ab cdf gh ij", 2, []string{"gh"})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "aaa eee iii ooo uuu", 9, []string{})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "The Quick brown fox jUmPed over the lAzY afoxbdog", 6, []string{})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "The Quick brown fox jUmPed over the lAzY dog", 0, []string{})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "foxaadoga", 7, []string{})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "thher quick buuurownfox", 11, []string{})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "aaacdguuuuh", 5, []string{})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "The Quick brown fox jUmPed over the lAzY aab cd ef g ijfoxbdog", 6, []string{"ijfoxbdog"})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "The quick brown fojx jumped oviiiMississippier the lazy dog", 6, []string{})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "iiii", 0, []string{"iiii"})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "Mab cd ef g ijisppi River", 5, []string{})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "cddog", 0, []string{})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "Thee Quick brown fox jUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "ab cddog ef gh ij", 0, []string{})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "Thee Quick brohwn fox jUmPed over the lAzY dog", 10, []string{})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "aaoathher", 6, []string{})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "aaa eee iii ooo uuuQuick", 4, []string{})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "The Quick brown foxaadAoga jUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "lazy", 3, []string{"lazy"})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "Misppi Rsr", 4, []string{"Misppi"})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "ab cdf gdh ij", 3, []string{"cdf", "gdh"})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "The quick brown fox jumped over rthe lyanzy dog", 5, []string{"lyanzy"})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "MMississippi River", 4, []string{})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "thher quick buuurownfox", 9, []string{})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "ab cddog ef g", 2, []string{})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "guuuuh", 4, []string{})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "aaoa eee iii oou uuuick", 7, []string{})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "g", 2, []string{})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "Misesissippi River", 11, []string{})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "wbwrown", 9, []string{})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "Theeab cd h ij Quick brown fox jUmPed over the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "Qwerbtyuiopasdfghjklzxcvbnm", 4, []string{})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "aadee iii ooo uuu", 5, []string{})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "Misesissippi ooover", 11, []string{})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "oviiiMississippier", 6, []string{})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "rthe", 6, []string{})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "iiab cdf gh ij", 0, []string{})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "ab cd h ij", 10, []string{})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "MisesssippiRiver", 2, []string{})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "iiiMississippi River", 10, []string{})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "Thee Quick brown fThab cdf gh ijy dogox jUmPed over the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "obrownoo", 4, []string{"obrownoo"})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "guuuuh", 8, []string{})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "Misesissippi River", 7, []string{"Misesissippi"})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "iiab cdf gh ij", 1, []string{"iiab", "ij"})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "The Quick bnrown fox jUmPed oUver the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "aadee", 0, []string{})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "MisesissippiRiver", 11, []string{})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "foxwbwrown", 5, []string{})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "aaa eee iii ooo uuu", 5, []string{})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "Thee Quick brown fox jUmPed ov dog", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "aiiafbadee iii ooo uuu", 5, []string{})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "Theeab cd h ij Quick brown fox jUmPed over the lAzY dog", 10, []string{})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "lanzy", 10, []string{})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "doggh", 9, []string{})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "ab cd ef g ij", 0, []string{})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "oviiiMississippier", 10, []string{})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "The Quick brown fox Qwertyuiopasdfghjklkzxcvbnmver the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "ijEFiGH", 5, []string{})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "the quick browab", 5, []string{})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "iiafb cdf gh ij", 7, []string{})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "Misesissippi ooover", 7, []string{"Misesissippi"})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "aadoga eee iii ooo uuu", 1, []string{})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "lyanzy", 8, []string{})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "ijy", 5, []string{})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "The Quick bnrown fox jUmPed oUver the lgAzY dog", 5, []string{"bnrown"})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "efab ij", 12, []string{})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "thher quick buuuroMisesissippiRiverx", 1, []string{})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "quieck", 2, []string{})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "juuuUmPed", 5, []string{})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "The Quick brown folx jUmPed over tlanzyhe lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "the qudoghghick brown fox", 2, []string{"the", "fox"})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "aaa eee iii obrownoo uuuQuickguuuuh", 4, []string{"obrownoo"})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "jumpedABCDQuiQwertyuiopasdfghjklkzxcvbnmverckEFGH", 10, []string{})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "The Quick bnrown fox jUmPed oUver the lg", 4, []string{"jUmPed"})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "The quick brown  fojexd jumped oover the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "oviiiMississippier", 7, []string{})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "cd", 12, []string{})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "ABCDab cd Gh ijEFGH", 5, []string{})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "oviiiMississippier", 4, []string{})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "doghggh", 11, []string{})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "Thab", 4, []string{})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "The Quick Thee Quick brown fThab cdf gh ijy dogox jUmPed over the lAzY dogbrown fox jUmPed over the lAzY aab cd ef g ijfoxbdog", 6, []string{"dogbrown", "ijfoxbdog"})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "iicd", 1, []string{})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "MisesissippiRiver", 4, []string{})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "TeThe Quick berown fox jUmPed over the lAzY doge", 6, []string{})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "aaoathher", 5, []string{})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "aadoga eee iii ooo uu", 2, []string{"aadoga"})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "Mab cd ef g ijisppi RrtheiveQwertyuiopasdfghjklkzxcvbnmverr", 13, []string{})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "The Quick brown folx jUmPed over tlanzyhe lAzY dog", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "braaoa eee iii ooo uuuQuickn", 5, []string{})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "rthe", 3, []string{"rthe"})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "quick", 12, []string{})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "guuuu", 2, []string{})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "MisesssippiTeeRiver", 2, []string{})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "Qwertyuiopasdfghjklzxmcvbnm", 6, []string{})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "The Quick brown fox jUmPed eover the lAzY dog", 0, []string{})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "dh", 6, []string{})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "foxwbrwron", 5, []string{})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "doggh", 7, []string{})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "thhe quick buuhurownfox", 1, []string{})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "QwertyuiopasdfQwertyuiopasdfghjklkzxcvbnmverghjklzxcvbnm", 10, []string{})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "bwrown", 0, []string{})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "dogghh", 9, []string{})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "The quick d over the lazy dog", 6, []string{})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "ij", 10, []string{})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "ThTe", 11, []string{})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "thher quick buuurownfox", 6, []string{"buuurownfox"})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "uu", 5, []string{})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "aaa eee iii obrowunoo uuuQuickguuuuh", 5, []string{"uuuQuickguuuuh"})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "Thee Quick brown fox jUmPed over the lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "guuuu", 7, []string{})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "thhe", 3, []string{"thhe"})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "The quick brown fojx jumped oviiiMississippier the lazy dog", 5, []string{})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "buuuroMisesissippiRiverx", 8, []string{})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "aaa eeeThe Quick brown fox jQuickUmPed over the lAzY dog iii ooo uuuQuick", 4, []string{"brown"})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "t he quick brown fox", 3, []string{"quick"})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "ab cad ef gh ij", 10, []string{})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "thher quick buuurownfox", 13, []string{})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "MisesissippiRiverQwerbtyuiopasdfghjklzxcvbnm", 0, []string{})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "TeThe Quick brown fox jUmPed oab cddog ef gver the lAzY doge", 4, []string{"brown", "jUmPed", "cddog"})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "The Quick brownThTheooo over the lAzY afoxbdog", 6, []string{})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "Misppi Riuuuuver", 7, []string{})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "bwrown", 12, []string{})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "Thee Quick brown fox jUmP ed over the lAzY dog", 9, []string{})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "Qwertyuiopasdfghjklzxcvbnm", 9, []string{})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "iiab cdf gch ij", 1, []string{"iiab", "ij"})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "iijy", 5, []string{})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "thher quick buuurownfox", 8, []string{})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "tlanzyhe", 5, []string{})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "t he quick brown fox", 12, []string{})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "guuuuh", 11, []string{})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "gownuh", 3, []string{})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "ab ij", 6, []string{})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "brrowwn", 4, []string{})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "ga", 7, []string{})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "bwrown", 4, []string{})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "aaa eee iii obrownoo uuuQuickguuuuh", 1, []string{})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "uu", 7, []string{})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "Misesissippi River", 12, []string{})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "aadoga eee iii ooo uuu", 0, []string{"eee", "iii", "ooo", "uuu"})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "browThee", 5, []string{"browThee"})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "guu", 8, []string{})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "ABCDab cd Gh ijEFGH", 4, []string{"ABCDab", "ijEFGH"})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "MisppMi Rsr", 4, []string{})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "the qrown fox", 7, []string{})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "bworon", 5, []string{})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "rthe", 2, []string{})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "iiii", 4, []string{})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "Misesssipaaoa eee iii ooo uuuQuickpiRiver", 2, []string{})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "TeThe", 0, []string{})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "uuuQuickTheooo quieck brown fox jumped over the lazy dogpiRiveruuu", 0, []string{})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "iijiii", 6, []string{})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "e", 12, []string{})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "ThTheooo quieck brown fox jumped over the lazy doge Quick brown fox jUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "the quick bthjumpedeown fox", 10, []string{})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "the quick brown foxwbwrown", 0, []string{})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "gaa", 7, []string{})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "Mab cd ef g ijisppi RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe", 5, []string{})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "ab cad ef gh ijthe quick brothherown foxwbwrown", 0, []string{})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "aaoa eee iii oou uuobrowunooick", 7, []string{})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "Mab", 5, []string{})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "ijEFiGH", 3, []string{})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "ThTe", 4, []string{})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "aadberownoga eee iii ooo uuu", 2, []string{})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "iiTheooo quieck brown fox jumped over the lazy dogicdi", 10, []string{})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "The Quickab cddog ef g brown fox jQuickUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "Thee Quick brown fThab cdf gh ijy dogox jUmPed over the lAzY dog", 4, []string{"brown", "fThab", "jUmPed"})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "uuobrowunooick", 2, []string{})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "iicdi", 3, []string{})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "uuThe Quick brown fox jQuickUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "The Quick brown fox jUmPed over iicdithe lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "Misesissippi", 10, []string{})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "The quick brown fox jumped over rthe lyanzy  dog", 5, []string{"lyanzy"})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "ee", 9, []string{})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "Theeab", 2, []string{})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "guthe quick bthjumpedeown foxuuuh", 3, []string{"guthe", "quick", "foxuuuh"})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "aadoga eee iii ooo uuu", 10, []string{})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "doge", 5, []string{})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "MMississippi River", 3, []string{"River"})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "Misesissippi River", 8, []string{})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "pjumpDEFGH", 10, []string{})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "ab cd h ij", 4, []string{})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "QweTeThe Quick brown fox jUmPed over the lAzY dogertyuiopasdfghjklzxmcvbnm", 6, []string{})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "TeThe Quick berown fox jUmPed over the lAzY doge", 7, []string{})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "juuuUmPed", 10, []string{})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "euuue", 9, []string{})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "lanlzy", 10, []string{})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "bnrown", 11, []string{})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "The Quick brown fox juuuUmPed oveer the lAzY dogaaoa eee iii oou uuick", 2, []string{"The", "fox", "oveer", "the", "dogaaoa", "uuick"})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "jUmP", 5, []string{})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "bworon", 10, []string{})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "Qwertyuiopasdfghjklzxcvberownbnm", 4, []string{})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "The Quick brown fox juuuUmPed oveer the lAzY dogaaoa eee iii oou uuick", 3, []string{"Quick", "lAzY"})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "ab ij", 9, []string{})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "ooover", 12, []string{})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "aaaab", 4, []string{})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "bwrrown", 0, []string{})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "ed over the lazy dog", 2, []string{"over", "the", "dog"})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "ABCDab cd h ijEFGH", 2, []string{"cd"})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe", 4, []string{})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "MisesissipipiRiver", 0, []string{})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "guuuu", 11, []string{})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "uuuQuick", 8, []string{})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "Theeab cd h ij Quick brown fox jUmPed over the lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe", 3, []string{})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "aadoga eee iii oab cddog ef gh ijoo uuu", 0, []string{"eee", "iii", "uuu"})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "The Quick brown fox jUmPed over the lAzY dog", 12, []string{})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "RrtheiveQwertyuiopasdfghjklkzxcvbnmverrThe", 5, []string{})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "jumpedABCCDEFGH", 4, []string{})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "The quick brown fojex jumped over theg", 5, []string{})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "MisppMi Rsr", 10, []string{})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "cc", 7, []string{})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "e quick brown foxwbwrown", 3, []string{"quick"})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "ABCDEFGH", 4, []string{})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "cc", 13, []string{})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "eQwerbtyuiopasdfghjklzxcvbnm", 1, []string{})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "Misppi River", 9, []string{})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "The Quick brown fox jUmPed over tlanzyhe lAzY dog", 12, []string{})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "thjumpede quick brown fox", 7, []string{})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "e quick brown foxwbwrown", 12, []string{})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "RrtheiveQwertyuiopasdfghjklkzxcvbnmverr", 4, []string{})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "The Quick brown folx jUmPed over tlanzyhe lAzY do", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "guuuuab cd ef gh ijh", 6, []string{})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "lanlzy", 11, []string{})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "thhe quick buuurownfox", 0, []string{})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "iicd", 4, []string{})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "RrtheiveQwerityuiopasdfghjklkzxcvbnmverrThe", 4, []string{})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "aadoga eee iiid ooo uuu", 5, []string{})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "eTee", 4, []string{})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "guuuuab cd ef gh ijh", 1, []string{"ef"})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "efab ijgownuh", 3, []string{})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "abaaa eeeThe Quick brown fox jQuickUmPed over the lAzY dog iii ooo uuuQuick cd h ij", 3, []string{"Quick", "lAzY", "uuuQuick"})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "Gh", 11, []string{})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "Thee Quick brohwn fox jUmPed over the lAzY dog", 4, []string{"jUmPed"})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "lanlzy", 9, []string{})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "dogicdi", 7, []string{})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "ab ij", 7, []string{})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "aaa eeeef iii obrownoo uuuQuickguuuuh", 5, []string{"uuuQuickguuuuh"})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "obrowunoo", 5, []string{})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "doge", 12, []string{})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "aadoga eee iii ooo uuu", 7, []string{})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "ThTheooo quieck brown fox jumped over the lazy doge Quick brown fox jUmPed over the lAzY dog", 8, []string{})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "aaoa eee iii  oou uuick", 7, []string{})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "cd", 5, []string{})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "ov", 9, []string{})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "guuuuuh", 8, []string{})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "The Quick brown fox jUmPed over the lAijthegchdog", 4, []string{"brown", "jUmPed"})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "quieck", 8, []string{})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "oab", 5, []string{})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "e quick brown foxwbwrown", 11, []string{})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "eaaacdguuuuhrown foxwbwrown", 4, []string{})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "folx", 6, []string{})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "ABCDab cd Gh ijEFGH", 12, []string{})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "folx", 12, []string{})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "thher quick buuuroMisesissippiRiverx", 4, []string{"thher"})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "TheTheooo Quick brown fox jUmPed over the lAzY dog", 5, []string{})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "guuuuuh", 11, []string{})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "ThTe", 8, []string{})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "Mab cd ef gThe Quick brown fox jUmPed over the lAzY aab cd ef g ijfoxbdog ijisppi RrtheiveQwertyuiopasdfghjklkzxcvbnmverr", 13, []string{})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "c", 10, []string{})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "Qwertiyuiopasdfghjklzxcvbnm", 3, []string{})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "iiTheooo", 9, []string{})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "ddogicdi", 7, []string{})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "jUmPed", 7, []string{})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "jumpedABCCDE", 10, []string{})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "t he quick brown fox", 13, []string{})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "ABCDEFGH", 5, []string{})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "MMississippi", 2, []string{})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "thhe quick buuhurownfox", 5, []string{})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "dbrownThTheooooge", 11, []string{})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "ijthe", 8, []string{})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "ab cd ef g ij", 10, []string{})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "ab ddog ef g", 12, []string{})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "The Quick brown fox jUmPed over tlanzyhe lAzY dog", 10, []string{})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "e quick brown foxwbwrown", 4, []string{"brown"})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "ed", 0, []string{})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "ab cd ef  ij", 6, []string{})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "dogghh", 6, []string{})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "aiiafbadee iii ooo uuulyanzy", 11, []string{})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "ab cddog ef aiiafbadee iii ooo uuulyanzygh ij", 0, []string{"iii", "ooo"})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "Te", 9, []string{})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "doggh", 8, []string{})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "eTeafoxbdoge", 4, []string{})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "iiiMississipp", 6, []string{})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "Mispspi", 5, []string{"Mispspi"})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "The Quick brown fox jUmPed over tbuuurownhe lAzY dog", 8, []string{})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "dijy", 13, []string{})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "MisppiijEFGH Riuuuuver", 7, []string{})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "Theetbuuurownhe", 3, []string{})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "aaoa eee iii  oou uuick", 9, []string{})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "The quick brown fox jumped over the lazy dog", 1, []string{})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "t xhe quick brown fox", 11, []string{})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "gouwnuh", 3, []string{})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "ooab", 5, []string{})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "Theeab cd h ij Quoverh the lAzY dog", 10, []string{})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "ijEFiGH", 7, []string{})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "uuab cdf gdh iju", 0, []string{})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "brown", 3, []string{})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "guuiiab cdf gch ijuu", 7, []string{})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "Thee Quick brown fox jUmPed over the lAzY dog", 12, []string{})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "uuuQuickTheooo quieck brown fox jumped over the lazy dogpiRiveruuu", 3, []string{"quieck", "lazy"})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "ThTheooo quieck brown fox jumped over th e lazy doge Quick brown fox jUmPed over the lAzY dog", 7, []string{})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "bthjumpedeown", 4, []string{})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "tdbrownThTheoooogehe qquick brorwn fox", 2, []string{"fox"})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "iiTheooo quieck brown fox jumped over the lazy dogicdi", 2, []string{"iiTheooo", "fox", "over", "the"})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "The Quick bnrown fox jUmPed oUver the lAzY dog", 8, []string{})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "cdddog", 7, []string{})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "the qudoghghick brown fox", 5, []string{})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "The Quick brown folx jUmPed over tlanzyhe lAzY do", 2, []string{"The", "over"})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "gdh", 5, []string{})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "brorwn", 5, []string{"brorwn"})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "The", 0, []string{})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "aoou brorwnuuuick", 7, []string{"brorwnuuuick"})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "dooeoveroggTheeabh", 6, []string{})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "MisebrowTheesissippi River", 6, []string{})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "iiii", 9, []string{})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "ij", 3, []string{})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "fox", 10, []string{})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "MisesisaoousippiRiver", 0, []string{})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "c", 9, []string{})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "wdobwrown", 5, []string{})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "oooaob", 8, []string{})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "The quick brown fox jumped over rthe lyanzy dog", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "MisebrowTheepsissippi River", 6, []string{})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "the quick browno fox", 7, []string{})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "thher quck buuurownfox", 11, []string{})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "      ", 3, []string{})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "", 0, []string{})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "aaa euee iii ooo uuu", 3, []string{})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "Quick", 3, []string{"Quick"})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "Quick", 4, []string{})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "aaa eee iiai oo", 3, []string{})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "aaa eeMissefissippie iiaia oo", 3, []string{})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "Quicck", 4, []string{"Quicck"})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "The quick brown fox jumped over tzy dog", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "quick", 3, []string{"quick"})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "ABCDEFGH", 6, []string{"ABCDEFGH"})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "the quick browcd fox", 3, []string{"quick"})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "aaa eee iiii ooo uuu", 3, []string{})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "iiiThe quick brown fox jumped over tzy dogi", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "quicqk", 3, []string{})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "The quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "aaa eee iiai oo", 2, []string{})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "", 6, []string{})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "ABCDEFGH", 9, []string{})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "aaa", 5, []string{})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "rRiver", 6, []string{})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "ABCDEFGH", 2, []string{})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "ABCDEFG", 0, []string{})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "the quick browcd fox", 9, []string{})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "the quAjUmPedBCDEFQuicckGick browcd fox", 10, []string{})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "aadoguu", 5, []string{})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "The", 4, []string{})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "over", 5, []string{})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "ABCDEFGH", 3, []string{})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "oo", 3, []string{})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "the quAjUmPedBCDEFQuicowcd fox", 3, []string{})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "The quick brown fox jumped over tzy dog", 0, []string{})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "cd", 3, []string{})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "the quAjUmPedBCDEFQuicowcd fox", 4, []string{})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "the quAjUmPedBCDEFQuicckGick browcd fox", 0, []string{})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "overQwertyuiopasdfghjklzxcvbnm", 0, []string{})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "the quick browcd fox", 0, []string{})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "the quAjUmPedBCDEFQuicckGick browcd fox", 11, []string{})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "MississiThe quick brown fox jumped over the lazy  dog River", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "MississiThe qujUmPedick brown fox jumped over the lazy  dog River", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "MississiThe qujUmPedick brown fox jumped over the lazy  dog River", 3, []string{"lazy", "River"})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "the quAjUmPedBCDEFQuicckGick browcd fox", 12, []string{})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "QQuick", 4, []string{"QQuick"})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "MississiThe quick rbrown fox jumped over the lazy  dog River", 4, []string{"jumped"})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "overxQwertyuiopasdfghjklzxcvbnm", 9, []string{})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "ABCDEFGH", 11, []string{})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "aaa", 3, []string{})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "dogEABCDEFGH", 2, []string{})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "tzyk", 5, []string{})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "aaa eee  oo", 3, []string{})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "The quick brown fox jumped over the lazy dog", 10, []string{})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "The quick brown fox jumped over tz y dog", 0, []string{})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "lazy", 5, []string{})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "quick", 0, []string{})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "quAjUmPedBCDEFQuicckGick", 0, []string{})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "aaa euee iii ooo uuu", 2, []string{})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "aaa eee iiii ooo uuu", 4, []string{})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "the quAjUmPedBCDEFQuicowcd fox", 10, []string{})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "aaa eee  oo", 4, []string{})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "Toohe quick brown fox jumped overrbrownQwertyuiopasdfghjklzxcvbnm tzy dog", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "aaa eee iiai oo", 5, []string{})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "the quAjUmPedBCDEFQuicckGick browcdfox", 2, []string{"the"})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "the quick browcd fox", 10, []string{})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "MississiThe qujUmPedick brown fox jumped over the lazy  dog River", 0, []string{})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "the quAjUmPedBDCDEFQuicckGick browcdfox", 1, []string{})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "the quAjUmPedBCDEFQuicckGick browcd fox", 6, []string{})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "The quickiiii brown fox jumped over tz y dog", 0, []string{})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "the quick browcd fox", 11, []string{})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "overQwuiopasdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "aaa eee iiii ooo uuu", 0, []string{"aaa", "eee", "iiii", "ooo", "uuu"})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "Quick", 12, []string{})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "MississiThe quick rbrown fox jumped over the lazy  dog River", 11, []string{})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "iiiThe quick brownr tzy dogi", 9, []string{})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "aaaa", 3, []string{})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "qukick", 3, []string{})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "Toohe quick brown fox jumped overrbrownQwertyuiopasdfghjklzxcvbnm tzy dog", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "aaaaa", 3, []string{})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "QQuicThe quickiiii brown fox jumped over tz y dogk", 12, []string{})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "aadogu", 5, []string{})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "overrbrownQwertyuiopasdfghjklzxcvbnm", 1, []string{})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "aadoguu", 3, []string{})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "QQuicThe quickiiii brown fox jumped over tz y dogk", 1, []string{"y"})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "QQuicThe quickiiii brown fox jumped over tz y dogk", 11, []string{})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "overthexQwertyuiopasdfghjklzxcvbnm", 9, []string{})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "the quAjUmPedBCDEFQuifcox", 4, []string{})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "the quAjUmPedBCDEFQuicckGick browcd fox", 7, []string{})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "brownr", 3, []string{})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "QQuicThe quickiiii brown fox jumped over tz y dogk", 13, []string{})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "Missisthe quick browcd foxsiThe quick brown fox jumped over the lazy  dog River", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 2, []string{"Toohe", "fox", "dog"})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "ABCDEFGAH", 6, []string{"ABCDEFGAH"})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "iiiThe quick brownr tzy dogi", 10, []string{})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "the", 11, []string{})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "Qwertyuiopasdfghjklzxcvbnm", 11, []string{})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "the quAjUmPedBCDEFQuicckGick browcd fox", 3, []string{})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "Quick", 1, []string{})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "rer", 8, []string{})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "the quick browcd fox", 6, []string{})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "quAjUmPedBCDEFQuicowcd", 3, []string{})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "browcdfox", 3, []string{})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzoverQwuiopasdfghjklzxcvbnmy dog", 2, []string{"Toohe", "fox", "dog"})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "brownr", 11, []string{})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "ab cd ef gh iquickiiiij", 3, []string{})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "aaarbrownaa", 3, []string{})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "brown", 1, []string{})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "qujUmPedick", 11, []string{})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "", 11, []string{})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "re", 8, []string{})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "oo", 4, []string{})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "nthe quick brox", 3, []string{"nthe", "quick", "brox"})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "quuick", 3, []string{"quuick"})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "The quick brown fox jumped over tz y dog", 3, []string{"quick"})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "bo", 1, []string{"bo"})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "quick", 1, []string{})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "The quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 12, []string{})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "QQuicThe quickiiii brown fox jumped over tz y dogk", 6, []string{})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "qujUmiiiiPedick", 11, []string{})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "aaa euee iii ooo uuucd", 12, []string{})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "dogiquick", 3, []string{})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "The quick brown fox jumped over tzy dog", 6, []string{})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "ABCBDEFGHoverQwuiopasdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "overQwuiopasdfghjklzxcvbnm", 9, []string{})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "quicqk", 4, []string{"quicqk"})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "QQuicThe quickiiii brown fox jumped over tz y dogk", 7, []string{})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "brownr", 4, []string{})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "overQwuiopasdfghhjklzxcvbnm", 9, []string{})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "lazy", 7, []string{})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "The Quick brown fox jUmPed over the lAzY dog", 11, []string{})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "Qaaa eee iiai oouick", 1, []string{"Qaaa"})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "aadoaaaguu", 3, []string{})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "Theaadoaaaguu", 0, []string{})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "Toohe quick xbrown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 4, []string{"jumped"})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "The quick brown fox jumpedover the lazy dog", 6, []string{"jumpedover"})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "quAjUmPEedBCDEFQuicowcd", 4, []string{})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "rer", 3, []string{})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "quAjUmPedBCDEFQuifcox", 3, []string{})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "the quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd fox", 7, []string{})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "wn fox jumped over the lazy  dog River", 13, []string{})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "ABCBDEFGHovwuiopasdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "browonr", 3, []string{})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "the quick browcdx", 0, []string{})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "lazy", 2, []string{})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "Quiick", 4, []string{})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "the quAjUmPedBCDEFQuicowcd fox", 0, []string{})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "aaaaaa", 3, []string{})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "ABCDEFGAH", 0, []string{})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "ABCDEFGA", 6, []string{})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "rRiver", 2, []string{})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "ab", 3, []string{})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "a aa euee iii ooo uuucd", 0, []string{"a", "aa", "euee", "iii", "ooo"})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "ethe quAjUmPedBCtheDEFQuicowcd foxbrowonr", 3, []string{})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "the quAjUmPedBCDEFQuicowcd fox", 1, []string{})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "euee", 0, []string{"euee"})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "foxbrowonr", 10, []string{})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "browcdfox", 12, []string{})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "T he quick brown fox jumped over tzy dog", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "cd", 10, []string{})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "aaa eee iiii ooo uuu", 2, []string{})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "re", 2, []string{})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "rRnthever", 2, []string{})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "browonABCDEFGHr", 12, []string{})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "ab cd ef gh ij", 8, []string{})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "aaaaa", 0, []string{"aaaaa"})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "over", 9, []string{})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "ABCDEFGA", 3, []string{})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "the quicktzoverQwuiopasdfghjklzxcvbnmybrowcdx", 0, []string{})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "aaa eee iiii ooo uuu", 1, []string{})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "T he quick brown fox jumped over tzy dog", 4, []string{"brown", "jumped"})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "lazzy", 2, []string{})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "aaa eee  oo", 12, []string{})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "River", 8, []string{})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "Toohe quick xbrown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 0, []string{})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "lazzy", 1, []string{})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "The quick brown fox jumped over tzy dog", 1, []string{})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "MississiThe quick rbrown fox jumped over the lazy  dog River", 2, []string{"fox", "over", "the", "dog"})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "the quick browcdx", 7, []string{})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "theMississiThe quick rbrown fox jumped over the lazy  dog River", 11, []string{})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "MississiThe", 4, []string{})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "quAPEedBCDEFQuicowcd", 7, []string{})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "the", 8, []string{})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "uuu", 2, []string{})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "oever", 9, []string{})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "lazy", 10, []string{})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "lazzy", 4, []string{"lazzy"})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "Qaaa", 5, []string{})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "QQuick", 3, []string{})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "aaa eee iiiABCDEFGAi ooo uuu", 2, []string{})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "rer", 12, []string{})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "ab cd ef glazyh ij", 2, []string{"cd"})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "wn fox jumped over the lazy  dog River", 14, []string{})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "Quick", 8, []string{})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "he", 1, []string{"he"})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "ABCFDEFGH", 9, []string{})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "uuucd", 4, []string{})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "QQuick", 1, []string{})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "ab cthe quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd foxd ef glazyh ij", 2, []string{})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "MississiThe quick brown fox jumped over the lazy  dog River", 5, []string{})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "aaa eee reriiii ooo uuu", 2, []string{"reriiii"})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "the quAjUmPedBCDEFQuicowcd fox", 9, []string{})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "ucd", 7, []string{})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "qukick", 8, []string{})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "Qick", 1, []string{})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "aaa eee iiii", 2, []string{})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "ABCDEFGH", 8, []string{})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "aaa eee iiii ooo u", 4, []string{})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "the quAjUmPedoBCDEFQuicowcd fox", 10, []string{})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "the quAjUmPedBCDEFQuicckthe quAjUAmPedBCDEFQuicckGick browcd foxwcd fox", 7, []string{})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "lazz", 2, []string{})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "the quAjUmPedBCDEFQuicowcd fox", 2, []string{"the", "fox"})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "Mississippi", 6, []string{})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "lazzMissisthe quick browcd foxsiThe quick brown fox jumped over the lazy  dog Rivery", 1, []string{})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "over", 2, []string{"over"})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "The quick brown fox jumped over tzy dog", 5, []string{})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "foxwcd", 4, []string{})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "the quAjUmPedoBCDEFQuicoox", 10, []string{})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "overQwertyuiopasdfghjklzxcvbnm", 3, []string{})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "bo", 2, []string{})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "quick", 5, []string{})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "reriiii", 5, []string{})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "the quAjUmPedBCDEthe quAjUmPedBCDEFQuicckGick browcd foxFQuicowcd fox", 11, []string{})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "browonr", 6, []string{})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "Qaaa", 10, []string{})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "The quick brown fox jumpedover the lazy dog", 1, []string{})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "the quAjUmPedBCDEFQuicckGiMississippick browcd fox", 12, []string{})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "rRnnthever", 2, []string{})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "quAjUmPeudBCDEFQuicowcd", 2, []string{})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "QuiQcck", 4, []string{})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "MississippiquAjUmPedBCtheDEFQuicowcdver", 4, []string{})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "BABCDEFGH", 11, []string{})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "ulazyuucd", 4, []string{})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "r", 8, []string{})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "QQuiucThe quickiiii brown fox jumped over tz y dogk", 1, []string{"y"})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "theMississiThe quick rbrown fox jumped over ththe quAjUmPedBCDEFQuicckGick browcd fox lazy  dog River", 9, []string{"theMississiThe"})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "wn", 11, []string{})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "MississiThe qujUmPedick brown fox jumped over the lazy  dog River", 2, []string{"fox", "over", "the", "dog"})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "River", 10, []string{})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "ethe quAjUmPedBCtheDEFQuicowcd foxbrowonr", 4, []string{})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "ucd", 6, []string{})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "quAjUmPEedBCDEFQduicowcd", 4, []string{})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "dogiquick", 7, []string{})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "Quick", 11, []string{})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "ethe quAjUmPedBCtheDEFQuicowcd foxbrowonr", 11, []string{})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "browonABCDEFGHr", 11, []string{"browonABCDEFGHr"})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "QutzoverQrwuiopasdfghjklzxcvbnmyick", 4, []string{})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "ab cd ef glazyh ij", 13, []string{})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "The quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 6, []string{})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "qucicquk", 3, []string{})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "Toohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzoverQwuiopasdfghjklzxcvbnmy dog", 3, []string{"quick"})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "The quick brownRivery fox jumped over the lazy dog", 10, []string{})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "lAzY", 2, []string{})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "he", 2, []string{})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "brownonr", 6, []string{"brownonr"})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "the quAjUmPe", 10, []string{})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "tzoverQwuiopasdfghjklzxcvbnmy", 4, []string{})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "quAjUmPedBCDEFQuicowcd", 11, []string{})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "aadoguu", 9, []string{})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "ABCDEFGH", 14, []string{})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "The quick brown fox jumped overQwernm tzy dog", 3, []string{"quick", "tzy"})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "foxbrowonr", 1, []string{})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "overQwuiopasdfghjklzxzcvbnm", 2, []string{})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "dogEABCDEFGH", 3, []string{})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "oo", 1, []string{})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "the quAjUmPedBCDEFQuicckGick browcd fx", 10, []string{})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "QQuicThe quickiiii brown fox jumped over tz y dogk", 3, []string{"quickiiii", "dogk"})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "ucd", 4, []string{})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "aaoguu", 10, []string{})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "ABCDEFdogiquick", 0, []string{})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "The quick brown fox jumped over tzy dog", 9, []string{})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "the quAjUmPedBCDEFQuicckGick browcdfox", 10, []string{})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "browonr", 7, []string{})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "fx", 3, []string{})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "aaa eee iiai oo", 1, []string{})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "quicqk", 9, []string{})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "QQuickquick", 0, []string{})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "The", 6, []string{})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "overxQwertyuiopasdfghjklzxcvbnm", 10, []string{})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "overthexQwertyuiopasdfghjklzxcvbnm", 8, []string{})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "a aa euee iii ooo uuucd", 11, []string{})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "cQuiick", 4, []string{"cQuiick"})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "ABCBDEFGHoverQwuiopajsdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "the quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd fox", 9, []string{})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "qtheMississiThe quick rbrown fox jumped over the lazy  dog Riverck", 5, []string{"rbrown", "Riverck"})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "overthexQwertyuiopasdfghjklzxcvbnm", 11, []string{})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "Toohe quick xbrown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog", 1, []string{})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "qucicuk", 0, []string{})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "rquickiiiiRiver", 2, []string{})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "aaa eee iii ouoo uuu", 1, []string{})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "fox", 8, []string{})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "lAzAY", 2, []string{})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "dogEABCDEFGH", 6, []string{})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "The quick browRnRivery fox jumped over the lazy dog", 10, []string{})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "ABCDEFdogiquick", 3, []string{})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "dgogi", 11, []string{})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "ctheABCDEFGH", 2, []string{})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "ABCBDEFGHovijerQABCDEFGAwuiopasdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "aaa eee iiii o uuu", 3, []string{})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "overQwuiopasdfghjklzxcvbnm", 1, []string{})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "tfoxFQuicowcdhe quick browcd fox", 6, []string{})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "tfoxFQuicowcdhe quick browcd fox", 2, []string{"fox"})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "quAoeverPEedBCDEFQuicowcd", 7, []string{})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "aa", 0, []string{"aa"})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "the ouooquAjUmPedoBCDEFQuicoox", 10, []string{})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "overthexQwertyuiopasdfghjklzxcvbnm", 1, []string{})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "reriiii", 4, []string{})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "he", 13, []string{})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "ABCDEFG", 5, []string{"ABCDEFG"})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "ABCBDEFGHoverQwuiopajsdfghjklzxcvbnm", 10, []string{})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "QuiQcckQuick", 4, []string{})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "foxwcdy", 5, []string{})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "the quick browcd fox", 8, []string{})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "ab", 1, []string{"ab"})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "the quickwn fox jumped over the lazy  dog Riverbrowcdx", 0, []string{})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "aaa eee iii overthexQwertyuiopasdfghjklzxcvbnmooo uuu", 2, []string{})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "Quiick", 5, []string{})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "overrbrownQwertyuiopasdfghjklzxcvbnm", 12, []string{})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "dog", 4, []string{})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "overxQwertyuiopasdfghjklzxcvbnm", 2, []string{})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "iii", 9, []string{})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "rRntheve", 2, []string{})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "overrbrownQwertyuiopabsdfghjklzxcvbnm", 12, []string{})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "wn fox jumped over the lazy  dog River", 11, []string{})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "QwertyuiopasdfghjklzxcvQQuiucThe quickiiii brown fox jumped over tz y dogkbnm", 10, []string{})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "quuick", 6, []string{})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "ucd", 9, []string{})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "the quAjUmPedBCDEFQuicckGick browcdfox", 12, []string{})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "re", 3, []string{})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "the quAjUmPedBCDEFQuricckGick browcdfox", 2, []string{"the"})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "Qaaaa", 5, []string{})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "the quAjUmPedBDCDEFQuicckGick browcdfox", 12, []string{})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "browonABCDEF", 12, []string{})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "aaa eee iiii ooou uuu", 2, []string{})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "browcodfox", 12, []string{})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "The quick brown fox jumped over tzy dog", 10, []string{})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "the", 12, []string{})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "tPhe quAjUmPe", 7, []string{})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "cd", 2, []string{"cd"})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "MississippiquAjUmPedBCtheDEFQuicowcdver", 0, []string{})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "aaa erRnnthevero", 10, []string{})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "the quick brown fox", 12, []string{})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "The quick brown fox jumped overQwernm tzy dog", 2, []string{"The", "fox", "dog"})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "QQuick", 13, []string{})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "y", 11, []string{})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "ABCBDEFGHovijerQABCDEFGAwuiopasdfghjklzxcvbnm", 7, []string{})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "AG", 11, []string{})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "quioverrbrownQwertyuiopabsdfghjklzxcvbnmck", 5, []string{})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "the quAjUmPedBCDEFQuicckthe quAjUmPedBCDEFQuicckGick browcd foxwcd fox", 8, []string{})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "aaa euee iii o uuu", 3, []string{})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "The quick brown fox jumped over the lazy dg", 6, []string{})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "qujUmPedick", 12, []string{})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "ooo", 3, []string{})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "Mississippi River", 0, []string{})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "iiaia", 10, []string{})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "ethe", 6, []string{})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "browoFnABCDthe quAjUmPedBCDEFQuicckGiMississippick browcd foxGHr", 3, []string{})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "quAjUmPedBDCDEFQuicckGick", 4, []string{})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "quioverrbrownQwertyuiopabsdfghjklzxcvbnmck", 12, []string{})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "the quictzk browcd fox", 0, []string{})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "TheQQuiucThe quick brown fox jumped over tzy dog", 9, []string{})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "quAjUmPedBCDEthe", 1, []string{})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "overQwuiopasdfghjklzxcvbnm", 0, []string{})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "oo", 0, []string{"oo"})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "the quAjUmPedBCDEFQuicowcd fox", 5, []string{})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "aaa eee iiii", 11, []string{})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "ulazyuucd", 12, []string{})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "QQuick", 14, []string{})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "ABCFDEFGHhe", 10, []string{})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "MississiThe", 3, []string{})
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "ABCBDEFGHovijerQABCDEFGAwuiopasdfBghjklzxcvbnm", 8, []string{})
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "T he quick brown fox jumped over tzy dog", 2, []string{"fox", "over", "dog"})
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "dgab", 1, []string{})
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "a", 11, []string{})
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "aadogu", 4, []string{})
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "quicqk", 11, []string{})
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "the quAjUmPedBCDEFQufoxwcdifcox", 4, []string{})
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "qucicuk", 5, []string{})
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "the qoverQwertyuiopasdfghjklzxcvbnmuick browcdx", 7, []string{})
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "ab cd efToohe quick brown fox jumped overQwertyuiopasdfghjklzxcvbnm tzy dog gh ij", 8, []string{})
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "ethhe", 6, []string{})
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "lazzMissisthe quick browcd foxsiThe quick brown fox jumped over the lazy  dog Rivery", 12, []string{})
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "iiiThe quick brownr tzy dogi", 11, []string{})
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "overthexQwertyuopasdfghjklzxcvbnm", 11, []string{})
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "quAjUmPedBDCDEFQuicckGick", 3, []string{})
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "browcdfoerRnntheverox", 3, []string{})
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "aaa eee iii overthexQwertyuiopasdfghjklzxcvbnmooo uuu", 3, []string{})
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "quAjUmPEedBCDEFQuicowcd", 12, []string{})
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "lQuiQcckQuickAzY", 2, []string{})
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "the quAjUmoouickPedBCDEFQuicowcd fox", 10, []string{})
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "dgab", 9, []string{})
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "quAjUmPedBCDEFQuicckGick", 1, []string{})
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, "tfioxFQuicowcdhe quick browcd fox", 6, []string{})
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
}
