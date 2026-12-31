package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := Strlen(s)
	if result != expected {
		t.Fatalf("case %d: Strlen(%q) = %d, expected %d", c, s, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "", 0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "x", 1)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "asdasnakj", 9)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "Hello, World!", 13)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "12345", 5)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, " ", 1)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "This is a long string that has many characters in it", 52)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "abcdefghijklmnopqrstuvwxyz", 26)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "Testing testing 123", 19)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "The quick brown fox jumps over the lazy dog", 43)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "one\ntwo\nthree\nfour\nfive", 23)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "1234567890", 10)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "This string has a \n newline character", 37)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "one\ntwo\nthree\nf\nfoive", 21)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "The quick brown fox jumps overq the lazy dog", 44)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "abcdefgjklmnopqrstuvwxyz", 24)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "three\nfour\nfive", 15)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, " This striThis is a long string that has many characters in itng has a \n newline character", 90)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "The quick brown fox jumps over the lazy This striThis is a long string that has many characters in itng has a \n newline character dog", 133)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "1234 This striThis is a long string that has many characters in itng has a \n newline character5", 95)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "The quick brown fox jumps over the lazy This striThis is aaracter dog", 69)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "one\ntwot\nthree\nfour\nfive", 24)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "11234567890", 11)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "one\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive", 76)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "The quick brown f ox jumps over the lazy dog", 44)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "122345", 6)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "Testing testingone\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive 123", 95)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "one\ntwot\nthrThis is a long string thtat has many characters in itee\nfour\nfive", 77)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "123345", 6)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog", 69)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "GNDKQyadEb", 10)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "Hello, Woorld!", 14)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "of\nfoive", 8)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "The quick brown fox jumps overq theHello, World! lazy dog", 57)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "M", 1)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "NEvG", 4)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "Hello, Woorlod!", 15)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "thrieeThe quick brown fox jumps overq the lazy dog\nfour\nfive", 60)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "one\ntwot\nthree\nfour\nfiv", 23)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "abcdefghijklmnopq1234 This striThis is a long string that has many characters in itng has a \n newline character5rstuvwxyz", 121)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "Hello, Woo12345rld!", 19)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "one\ntwot This striThis is a long streing that has many characters in itng has a \n newline character\nthree\nfour\nfive", 115)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, " This striThis is a long string that has many characters in itng has a \n neawline character", 91)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "1223545", 7)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "one\ntwota\nthrThis is a long string that has many characters in itee\nfour\nfive", 77)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "The quick brzown fox jumps over the leazy Thisis is aaracter dog", 64)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "1234 This sitriThis is a long string that has many characters in itng has a \n newline character5", 96)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "TestiTng testing 123", 20)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "GNDThis string has a \n newline characterdEb", 43)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "The quick brzown fox sjumps over the leazy Thisis is aaracter dog", 65)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "G1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKQyadEb", 106)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "The quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dog", 113)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "G1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dogQyadEb", 219)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "oef\nffoive", 10)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "one\ntwot\nthrThis is a long string that has many characters in itee\nfoour\nfive", 77)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "of\nfoivfe", 9)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "Testing te stingone\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive 123", 96)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "Hello, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazby Thisthree\nfour\nfiveracter dogQyadEborlod!", 235)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "Hello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld!", 88)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "Hello, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick by Thisthree\nfour\nfiveracter dogQyadEborlod!", 197)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "off\nfoiivfe", 11)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "912345667890", 12)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "abcdefgjklmnopqrstuvwxyzive", 27)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "The quick brown fox jumps over the lazy This striThis is aaracter dogM", 70)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "Hello, WoG1234 This sitriThis is a long string that has many characters in itng h as a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazby Thisthree\nfour\nfiveracter dogQyadEborlod!", 236)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "The quick brown f ox jumps over the lazyg", 41)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "one\ntwot\nthrThis is a long string that has  many characters in itee\nfour\nfive", 77)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "one\n\ntwot\nthrThis is a long string that has many characters in itee\nfoour\nfive", 78)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "thrieeThe quick brown f ox jumps over the lazy dogThe quick brown fox jumps overq the lazy dog\nfour\nfive", 104)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "G1The quick brown f ox jumps over the lazy dog234  has a \n newline character5NDKQyadEb", 86)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "TheHello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld! quick broThis string Thas a \n newline characterwn fox jumps over the lazy Thisthree\nfour\nfiveracter dog", 195)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "off\nfoivife", 11)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "three\nefour\noff\nfoiivfe", 23)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "Test1iTng testing 123", 21)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "one\ntwota\nthrThis is a long string that has many chone\ntwot\nthrThis is a long string that has  many characters in itee\nfour\nfivearacters in itee\nfour\nfive", 154)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "TheHello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld! quick broThis string Thas a \n newline characterwn fox jumps over theone\ntwota\nthrThis is a long string that has many characters in itee\nfour\nfive dog", 241)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "thrieeThe quick brown f ox jumps over the lazy dogThe quick brown fox jumps overq the lazy dog\nfour\nfive ", 105)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "oene", 4)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "off\nabcdefgjklmnopqrstuvwxyzfoivife", 35)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "The quick brown f ox jumps over the lazy", 40)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "abcdefghijklTest1iTng testing 123mnopq1234 This striThis is a long string that has many characters in itnghas a \n newline character5rstuvwxyz", 141)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "abcdeflghijklmnopqrstuvwxyz", 27)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "1o, Woorld!890", 14)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "12333345", 8)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "1122345", 7)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "one\ntwota\nthrThis is a long string that has many characters ien itee\nfour\nfive", 78)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "Hello, W123345orld!", 19)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "one\ntwo\nthrfoive", 16)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "one\ntwot\nthrThis is a long string that has  many characterns in itee\nfour\nfive", 78)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "one\ntwotaa\nthrThis is a long string that has many characters ien itee\n1234 This sitriThis is a long string that has many characters in itng has a \n newline character5four\nfive", 175)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "The quick brzown fox sjumps over the leazy Thisis is aaThe quick brown fox jumps overq theHello, World! lazy dogracter dog", 122)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "MThe quick brown fox jumps over the lazy This striThis is aaracter dogM", 71)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "The quick brzown fox jumps over the leazy Thisis is aaracter Hello, Woorld!dog", 78)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "1234 This sitriThis is a long string that has many character12345s in itng has a \n newline character5", 101)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "1234 This sitriThis is a long string that has many characters in itng has a \n neThe quick brown f ox jumps over the lazygwline character5", 137)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "912345667890The quick brown fox jumps over the lazy This striThis is aaracter dogM", 82)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "Hellone\ntwot\nthree\nfour\nfivo, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quirck brown fox jumps over theThe quick by Thisthree\nfour\nfiveracter dogQyadEborlod!", 221)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "The quick brown fox11234567890 jumps over the lazy This striThis is aaracter dog", 80)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "one\ntwota\nthrThis is a long string that has many characters iThe quick bis striThis is aaracter dogMen itee\nfour\nfive", 117)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "The quick brown fox jumps over theThe quick brown fox jxumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dog", 114)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "one\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfiveabcdefghijklmnopqrstuvwxyz", 102)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "Testing te stingone\ntwot\nthrThis is a long strinThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dogg that has many characters in itee\nfour\nfive 123", 209)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "  ", 2)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "\t", 1)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "\n", 1)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "\r", 1)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 26)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "This is a sample string to test the function", 44)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "The Quick Brown Fox Jumps Over The Lazy Dog", 43)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t", 35)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "          ", 10)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "   \n\n   ", 8)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "Quick", 5)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "   ", 3)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "           ", 11)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 37)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "      ", 6)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "w1th", 4)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "Th!", 3)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "   \n\n 1s  ", 10)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "Jumps", 5)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "Fox", 3)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "1t", 2)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "    This is a sample string to test the function          ", 58)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "Th!s 1s 4 str1ng wtest5ymb0ls !n 1t", 35)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "    This is a sampleto string to test the function          ", 60)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "Qukick", 6)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "    \t ", 6)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "            ", 12)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "   \n\n  string", 13)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "Tish!", 5)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n", 36)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "ps", 2)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "a", 1)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "Dog", 3)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "Tish!           ", 16)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "4", 1)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "is", 2)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "Jummtops", 8)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "!n", 2)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "Tish!           4", 17)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "yLazy", 5)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, " \u00e3          \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 38)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "LqNCZA", 6)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "Over", 4)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "hyNcJH", 6)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "QFoxukick", 9)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "Fo    This is a sampleto string to test the function  n        x", 64)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "!nn", 3)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "\t\t", 2)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "whyNcJH1th", 10)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "TheTe", 5)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "    This is a sampl           eto string to test the func tion          ", 72)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "     \u00e3          \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  ", 44)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "QFoQxukick", 10)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "tn", 2)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "Th!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\n", 44)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "iw1th", 5)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "x      ", 7)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "D\u00e0\u00e8\u00ec\u00f2\u00f94\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7gog", 31)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "    This is a sample    \n\n 1s  string to test the functoion          ", 69)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "isJumps", 7)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "function", 8)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "func", 4)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "D\u00eb\u00e0\u00e8\u00ec\u00f2\u00f94\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00ff\u00e7gog", 30)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "sampl", 5)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "funcc", 5)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "Lazy", 4)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "Th!s 1s 4 str1ng wtest5ymb40ls !n 1t\n", 37)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "n", 1)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "Doo", 3)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "aOver", 5)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "Th!s 1s 4 str1ng wtest5ymb0lse !n 1t\n", 37)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "D\u00eb\u00e0\u00e8\u00ec\u00f2\u00f9\u00f5\u00e4\u00eb\u00ef\u00ff\u00e7gog", 16)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "str1ng", 6)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "    This is a sampl            eto string to test the func Theon          ", 74)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "Tish!           4!n", 19)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "Th!s40ls !n 1t\n", 15)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "cQukick", 7)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "   \n\n     ", 10)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "QuaOverick", 10)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "Te", 2)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "QFoxuk", 6)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "Jum5ymb0lsmtops", 15)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "Th!s40ls", 8)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "   \n\n  1s  ", 11)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "funnc", 5)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "eto", 3)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "    This is a sample string to test the function  i        ", 59)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "sample", 6)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "        functoion   ", 20)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "     \u00e3         \u00f4 \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  ", 45)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "Tetn", 4)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "mThfGqorZJum5ymb0lsmtops", 24)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "   \n\nwtest5ymb40ls    ", 22)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "    This is a sample strinisg to test the function          ", 60)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "   \nhyNcJH\n  string", 19)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "str1ngsampl", 11)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "       ", 7)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "   \n\nwwtest5ymb40ls    ", 23)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "iwTish!1th", 10)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "test", 4)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "TTetn", 5)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "    ", 4)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "   \n\nwwtes            ls    ", 28)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyicky", 40)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "ver", 3)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "    4\n\n  1s  ", 13)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "    This is a sample TTetnstrinisg to test the function           ", 66)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "This is a sample string    This is a sampl            eto string to test the func Theon           to test the function", 118)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "tn \u00e3          \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 40)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "Tish!          4", 16)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "strin", 5)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00e8\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 27)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string", 80)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "funthec", 7)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "  Tish!           4!n \n\n  1s  ", 30)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "funtThis is a sample string    This is a sampl            eto string to test the func Theon           to test the functionhec", 125)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "        ", 8)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "Th!s1s 1s 4 str1ng w1th 5ymb0ls !n 1t", 37)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "   \n\nBrown", 10)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "   \n\n wwtest5ymb40ls    ", 24)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "iis", 3)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "                \u00e3           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00f6\u00fc\u00ff\u00e7   ", 41)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "astr1ngsampl", 12)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "QQFoxuk", 7)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "functoion", 9)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "   \nTetn\nBrown", 14)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "Th!s40ls !n 1t   \n\n wwtest5ymb40ls    \n", 39)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "nFo", 3)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "The QuiisJumpsck Brown Fox Jg", 29)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "Th!s 1s 4 stTheTer1ng wtest5ymb0lse !n 1t\n", 42)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "Jum5ymb0lsmfunction", 19)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "iiis", 4)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "        funthec    ", 19)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "hyNcJ", 5)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "TTh!s40lsh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n", 45)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "    This is a sample string to tea  ", 36)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "fufncc", 6)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "p1ss", 4)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "wiw1th", 6)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "44", 2)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "eeTe", 4)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 47)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "Lazyy", 5)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "This is a sample string    This is a sampl            eto string to test the func Theon       to test the function", 114)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "RLkion", 6)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "stricQukickn", 12)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "funtht", 6)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "TheyLazyTe", 10)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string4", 81)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "i        s", 10)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "etoo", 4)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "Th!s 1s 4 str1ng wtest5ymb40ls s!n 1t\n", 38)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "FoFxuk", 6)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "The Quick Brown Fox Jumpe Lazy Dog", 34)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "4!n", 3)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "QuiisJumpsck", 12)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "This is a sample string    This is a sampl            eto string to LqNCZAtest the func Theon           to test the function", 124)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "         ", 9)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "!", 1)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "TT", 2)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "mThftGqorZJum5ymb0lsmtops", 25)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "wwtes", 5)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "Tis          ", 13)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "wtest5ymb40ls", 13)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "    This is a sample strintg to test the function          ", 59)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, " \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  \n\nwtest5ymb40ls    ", 58)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "QFoxukcick", 10)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "Tis", 3)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "fux      ncc", 12)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "fux", 3)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "YJvcL", 5)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "Qck", 3)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "TTh!s40lsh!s 1s 4 str1nb0lse !n 1t\n", 35)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, " Th!s  \n\n 1s  ", 14)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "    This is a sampl          tothe func tion          ", 54)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "nn", 2)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "sTh!s4strinisg05ymb0lsls", 24)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "  Th!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\n", 46)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "whyNcJH1thfunnc", 15)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "why1NcJH1th", 11)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "iisTe", 5)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "Th!s40ls !n 1This is a sample string    This is a sampl            eto string to LqNCZAtest the func Theon           to test the functi           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7nt\n", 175)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "stcricQukDogickn", 16)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "why1N    This is a sampleto string to test the function          cJH1th", 71)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "ssps", 4)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "Th    This is a sample TTetnstrinisg to test the function           !s40ls !n 1t\n", 81)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "    This irs a sample string to tea  ", 37)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "fuwhy1N    This is a sampleto string to test the function          cJH1th", 73)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "   \n\nwwtes            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 64)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "hy", 2)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "strinisg", 8)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "           fux", 14)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "ii\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00e8\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 29)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  strin", 79)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "why1N", 5)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyicky", 52)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "   \nhy    This is a sample strinisg to test othe fuunction          NcJH\n  string4", 82)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "!s40ls", 6)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "This is a sample string    This is a sampl            eto string to test thLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickythe function", 139)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "Theon", 5)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "t1t", 3)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, " cJH1th1s 4         funthec    ls !nsampleto 1t\n", 48)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "Th!s 1s 4 stsr1ng wtest5ymb0ls !n 1t\n", 37)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea", 16)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "       This is a sample string to test the function          1s  ", 65)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "whyLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickytothe  \t H1th", 68)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "wwwtes", 6)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickythe", 28)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "   \n\nBro   \n\n 1s  n", 19)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "    This is a sample TTetnstrinisg tiiiso test the function           ", 70)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "\n\n", 2)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "Tishstrintg4", 12)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "why1N    This is a sampleto string to test e function          cJH1th", 69)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "sThe Quick Brown Fox Jumps Over The Lazy DogtcricQukDogickn", 59)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "    This is a sample sttotherintg to test the function          ", 64)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "to", 2)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "tt1t", 4)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "RL   \n\n  1s  kion", 17)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "LqNCZAtest", 10)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "ps1ss", 5)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "nF", 2)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "wwhyNcJH1thfunnchy1N", 20)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00f6\u00fc\u00ff\u00e7", 10)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "sJummtops", 9)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "   \n\nwwtens            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 65)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "   \u00e3 \t ", 7)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "fuunction", 9)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "\n\nfunc", 6)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "wtest5ymb0lse", 13)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "QQFoTTxuk", 9)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "sQuiisJsumpsck", 14)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "Brown", 5)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "FMc", 3)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "p1sBrown", 8)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "TlTh!s40lsh!s", 13)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "This is a sample string    This is a sampl            eto string to test thLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  Bro1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickythe function", 142)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "i        s   ", 13)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "    This is a sample sttotherintg to test the funcstricQukickntion          ", 76)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "  LqNCZAtest", 12)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "hyisJumpsJ", 10)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "   \nhyN cJH\n  string", 20)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "OvhyNcJer", 9)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "othe", 4)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9QFoxukcky", 18)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ediisTe\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea", 21)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "fuuni        sction", 19)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "fuon", 4)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "stgrsr1ng", 9)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "Ove    This is a sample    \n\n 1s  string to test the functoion          r", 73)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, " Tsh!s   \n\n 1s  ", 16)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "Jum5ymbops", 10)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "The", 3)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "whyLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickytothe  \t H1th", 67)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "tiiiiso", 7)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "pFomThfGqorZJum5ymb0lsmtopss", 28)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "LqqNCZA", 7)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "ncc", 3)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "Tishstrintgi        s4", 22)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "!ncnncc", 7)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "string", 6)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "   \n   \n\nBrownrown", 18)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "4n", 2)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "B        functoion   rown", 25)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "vemThfGqorZJum5ymb0lsmtopsr", 27)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "Th!s40ls !n 1This is a sample string    This is a samplt1t            eto string to LqNCZAtest the func Theon           to test the functi           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7nt\n", 178)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 36)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "Th    This is a sample TTetnstrinisg Jumpeto test the function           !s40ls !n 1t\n", 86)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "Ove", 3)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "FoF1Thisxuk", 11)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "   \n\nwwtes            ls    Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 65)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "B", 1)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "\n\nfnunc", 7)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "sns", 3)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "wiw1thstricQukickn", 18)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "  ring to tea  ", 15)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "DogtcricQukDogickn", 18)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "D\u00e0\u00e8\u00ec\u00f2\u00f94\u00e1\u00e9\u00ed\u00f3\u00fa\u00fdp1ss\u00e2\u00ea\u00ee\u00f4cJH1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7gog", 41)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, " Th!s   \n\n 1s  ", 15)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "  Th!s 1s 4 str1ng wtest5nymb0ls !nsampleto 1t\n", 47)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "Do", 2)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "   \n\n  striing", 14)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "Th!s 1s 4 stsr1ng wtest5ymb0TTh!s40lsh!sls !n 1t\n", 49)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "striing", 7)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "wteb40ls", 8)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "fJumpeuon", 9)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "hyNycJ", 6)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "mThfGeeTeqorZJum5ymb0lsmtops", 28)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "cJH1th", 6)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "TTh!s40lsh!s", 12)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "nfuntThis is a sample string    This is a sampl            eto string to test the func Theon           to test the functionheccc", 128)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "fnunnc", 6)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "                \u00e3           ", 28)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "whyLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea", 19)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "\u00f4", 1)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "LaazLyy", 7)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "psx       ", 10)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "stgrsr1ngLqNCZAtest", 19)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "This is a sample string    This is a sampl            eto string to test thLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1h\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  Bro1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxwtest5ymb0lseukyickythe function", 156)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "This is a sample string    This is a sampl            eto string to LqNCZAtmThfGeeTeqorZJum5ymb0lsmtopsest the func Theon           to test the function", 152)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "Foxx", 4)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyicky", 25)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "The Quick Br owsttotherintgn Fox Jumpe Lazy og", 46)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "og", 2)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "str1ngsampaOverl", 16)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "Fo stgrsr1ng   This is aTh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n sampleto string to test the function  n        x", 110)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, " \u00e3          \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7\u00fc\u00ff\u00e7", 64)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "This", 4)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "    This is a sampl           eto string to test thes func tion          ", 73)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "funthstr1ng", 11)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "tet", 3)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "whyNcJH1c", 9)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "    This is a sample strinisg to test the functiostgrsr1ngLqNCZAtestn          ", 79)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "    This is a sample    \n\n 1s  string to te   ", 46)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "x  cJH1th1s 4         funthec    ls !nsampleto 1t\n     ", 55)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "hTheTe", 6)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "funaTh!s", 8)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string4cJH1Jth", 88)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "BB", 2)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "why1N  p  This is a sampleto string to test the function          cJH1th", 72)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "mThftGqorZJum5ymb0lsmtstricQukicknops", 37)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, " \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!!1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  \n\nwtest5ymb40ls    ", 59)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "   \n\nRL 1s  ", 12)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "Th!s 1s RL4 str1ng wtest5ymb0l !n 1t\n", 37)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "str1nb0lse", 10)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "   \nhy    This  is a sample strinisg to test the fuunction          NcJH\n  string4cJH1Jth", 89)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "nfuntThis", 9)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "samplt1t", 8)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "wiw1s1th", 8)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "  Th!s 1s 4 st1r1ng wtest5nymb0ls !nsampleto 1t\n", 48)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "nfuntThis        ", 17)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "Tish!  TTh!s40lsh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n         ", 61)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "Tish!          This is a sample string    This is a sampl   unction4", 68)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "p", 1)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "Th!s 1s str1ng wtest5ymb0ls !n 1t\n", 34)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "FMcc", 4)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "BBo", 3)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "f\n\nfnunc", 8)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoyQxukyickythe", 29)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "functionheccc", 13)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "Th!s40ls !n 1This is a sample string    This is a samplt1t            etto string to LqNCZAtest the func Theon           to test the functi           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7nt\n", 179)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "Bro", 3)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "JTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunction", 63)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukDogickn", 60)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "sTh!s4strinisg05ymb0lslTs", 25)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "puobAuk", 7)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "Juom5ymbops", 11)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9QFoxxukcky", 19)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "whyNcJH1funnc", 13)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "Th", 2)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "Jg", 2)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "thLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea", 18)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "fuwhy1N", 7)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "fuuni", 5)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "Bro1s", 5)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "\r\r", 2)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "why1N  p  This is a samplefunction          cJH1th", 50)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "QQFoTfuuniTxuk", 14)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "     o test the function1s  ", 28)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "QFoxucick", 9)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f1\u00f6\u00fc\u00ff\u00e7", 37)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "fnuncc", 6)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "Th!s 1s 4 sTtTheTer1ng wtest5ymb0lse !n 1t\nJum5ymb0lsmfunction", 62)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "Ths !n\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoyQxukyickythe 1t\n", 39)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "p1s4Bnrown", 10)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "   \n\n  ", 7)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "k", 1)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "etfuntThisoo", 12)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7\u00fc\u00ff\u00e7", 52)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "La\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickThs !n\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoyQxukyickythe 1t\ny", 78)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "hy\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7\u00fc\u00ff\u00e7", 54)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "Tish!whyNcJH1th          4", 26)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "Th    This iTh!s 1s RL4 str1ng wtest5ymb0l !n 1t\ns a sample TTetnstrinisg Jumpet   \n\nwtest5ymb40ls    t\n", 104)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "Tish!whyNcJH1whyLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickytothe  \t H1th  4", 83)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "wDohycJHt", 9)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "TtTetn", 6)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "isJuis", 6)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "Th!s1s", 6)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "   s is a sample    \n\n 1s  string to te   ", 42)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "wiiw1th", 7)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "OvOe", 4)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "sJTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunctionJummtop    This is a sample sttotherintg to test the function      QuaOverick     s", 147)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "La\u00e0a\u00e8\u00ec\u00f2\u00f9!nn\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea", 20)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukDogickn      4!n \n\n  1s  ", 90)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "!nirs", 5)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "sJTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunctionJummtop    This is a sample sttotherintg to test           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QuaOverick     s", 165)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTstgrsr1ng\u00ef\u00f6\u00fc\u00ff\u00e7", 43)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "Tsh!s", 5)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1is\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7\u00fc\u00ff\u00e7", 54)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "i       s   ", 12)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukickn      4!n \n\n  1s  ", 87)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "RL4", 3)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "st1r1ng", 7)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "sTtTheTer1stgrsr1ngLqNCZAtestng", 31)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "zPyWTI", 6)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "aTh!s", 5)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "Fow1thF1Thisxuk", 15)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "saTh!s40lsmplt1t", 16)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "     nFo   ", 11)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "t1", 2)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "    This is a sample sttotherintg t\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00f6\u00fc\u00ff\u00e7o test the funcstricQukickntion          ", 86)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "   \n\nwwtes        t    ls    Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 66)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "string4cJH1Jth", 14)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "     This is a sampl          tothe func tion          ", 55)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "BBro", 4)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "nnnp1ss", 7)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "BBBo", 4)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "The QuiisJumpsck Brown Fox JgLa\u00e0a\u00e8\u00ec\u00f2\u00f9!nn\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea", 49)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "wtest5ymb0lscQukiwhyLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickytothe  \t H1thkn", 87)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "TBrownrown", 10)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "vemThfGqorZJum5ymb0lsmtstgrsr1ngLqNCZAtestpsr", 45)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "   \nhy    This is a sample strinisg to ttest the fuunction          NcJH\n  string", 81)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "wtest5nymb0ls", 13)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "whyNcJH1thFox", 13)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "1This", 5)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "x  cJH1th1s 4         funtthec    ls !nsampleto 1t\n     ", 56)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "eo", 2)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "  Th!s 1s 4 st1   \n\nwwtest5ymb40ls    r1ng wtest5nymb0ls !nsampleto 1t\n", 71)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "     \u00e3          \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00ec\u00fd\u00e2\u00ea\u00ee\u00f4stgrsr1ng\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  ", 54)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "wtest5ymb0T\u00ee\u00f4\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickytothesh!sls", 46)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "This is a sample string    This is a sampl            eto string to test thLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1h\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  Bro1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxwtest5ymb0lseukyickythe ction", 153)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "striing     This is a sampl          tothe func tion          ", 62)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "QQFoTkTxu", 9)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "thes", 4)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "Th!s40ls !n 1This is a sample string    This D\u00e0\u00e8\u00ec\u00f2\u00f94\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7gogis a samplt1t            etto string to LqNCZAtest the func Theon           to test the functi           \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00eeQck\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7nt\n", 213)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, " \u00e3          \u00e0\u00e8\u00f2\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7\u00fc\u00ff\u00e7", 65)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "rBrown", 6)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "hy         functoio", 19)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "nnshthes", 8)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "wtest5ymb0l", 11)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, " \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!!1th1\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  \n\nwtest5ymb40ls    ", 60)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "This is a sample string Theonto test the function", 49)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "     \u00e3          \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1DogttcricQukDogickn\u00e9\u00ed\u00f3\u00fa\u00ec\u00fd\u00e2\u00ea\u00ee\u00f4stwhy1Ngrsr1ng\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  ", 78)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "sQuiisJsmpsck", 13)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4iwTish!!1th\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7tnwtest5ymb0lscQukiwhyLLa\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00f9\u00fd\u00e2\u00ea   \n\n  1s  \u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxukyickytothe  \t H1thkn\nBrown", 133)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "   Jum5ymbops \u00e3 i\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7  ", 25)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "o", 1)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "why1N  p  This is a sampleto string to test the function          cJH1t1sh", 74)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "ywwtensLazy    This is a samQuaOverickple TTetnstrinisg to test the function           ", 87)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "OZn", 3)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "cJH1t1s", 7)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "stgrsr1ngLqNtCZAtest", 20)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "    This  is a sample TTetnstrinisg to test the function           ", 67)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "yyy", 3)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "Th!s 1s 4 str1n0g wtest5ymb0lse !n 1t\n", 38)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "kRLkion", 7)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "Juom5This is a sample string    This is a sampl            eto string to test the func Theon       to test the functionymbops", 125)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "   \n\nRL 1Ls  ", 13)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "Th!s 1s 4 sTtTheTer1ng wtest5ymb0lse !n 1t\nJum5ymb0lsmfunct ion", 63)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "        funthec  tothet ", 24)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttTcricQukickn      4!n \n\n  1s  ", 88)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "    This is a sample strinitsg to test  the functiostgrsr1ngLqNCZAtestn          ", 81)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "hyNJcJ", 6)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "    This is a sample TTetnstrinisg tiiiso test the function       n    ", 71)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "iwTish!1Fo", 10)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "Tish!          This is a sample string    This is a sampl   unction!n4", 70)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "whyNcJH11th\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7QFoQxwtest5ymb0lseukyickythefunnc", 57)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "strinifunctitsg", 15)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "44n", 3)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, " cJH1th1s 4         funthec    lwiiw1ths !nsampleto 1t\n", 55)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "    This is a           ", 24)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "    \n\nwwtes            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 65)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "st1r1n", 6)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "fuwiw1thstricQukicknnc", 22)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "cJH1t1sh", 8)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "mThfGeeTebqorZJum5ymb0lsmtops", 29)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "wtestm5nTheymb0ls", 17)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "iTh!s", 5)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "This is a sample string    Thits is a sampl            eto string to test the func Theon       to test the function", 115)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "tion", 4)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "funtThis is a sample string    This is a sampl            eto string to test the func Theon               \u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7       to test the functionhec", 162)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "Th!st\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00f6\u00fc\u00ff\u00e7o40ls !n 1t\n", 27)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "D\u00eb\u00e0\u00e8\u00ec\u00f2\u00f9hyNJcJ\u00f5\u00e4\u00eb\u00ef\u00ff\u00e7g", 20)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, " zPyWTI        functoion   ", 27)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "aOwtest5nymb0lsver", 18)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "QQFoTfuuniTxusample", 19)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "rstn1r1n", 8)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, " \u00e0\u00e8\u00ec\u00f2h  ", 8)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "     ", 5)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789", 99)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "MNhqmCdV", 8)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "      The    ", 13)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "    1t  The    ", 15)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "MNhqmCV", 7)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "MNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCV", 55)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "1s", 2)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "sampLazyle", 10)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "ttest", 5)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "Lazy  ", 6)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "ThTis", 5)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "MN!nhqmCCdV", 11)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "MNhqThe", 7)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "  \r \n   ", 8)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "MNhqThe CQuick Brown Fox Jumps Over The BrownLazy DogmCV", 56)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "  \r \n  ", 7)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "BrownLazy", 9)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "samplse", 7)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "Lazy z ", 7)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "  \r \n\r  ", 8)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "TTBrownis", 9)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "\u00e0\u00e8\u00ec\u00f2\u00f5\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 27)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "MNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV", 57)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "ThTi", 4)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "MNhqThe CQuick Brown Fox oJumps Over The BrownLazy DogmCV", 57)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "MNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\n", 58)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "MNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCV", 59)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "BBrownLazyLazy  ", 16)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "BrownsampBrownleLazy", 20)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "MNMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\nhqmCV", 65)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "This is a sample strOvering to test the function", 48)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "MNhqThe CQuicJumpsk Brown Fox Jumps Over The BrownLazy DogmCV", 61)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test the function The BrownLazy DogmCV", 105)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "   \n\n   z", 9)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "  \r \n    ", 9)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "CQuick", 6)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "This is a sample strintog to test the function", 46)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "TTBrownis   ", 12)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "    1t 1 The    ", 16)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "testt", 5)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "    \n\n   ", 9)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "aa", 2)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "   This is a sample string to test the function\n\n   z", 53)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "BrownLazys", 10)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "ThT    1t 1 The    i", 20)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "BBrownLazyLazy", 14)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "GThT    1t 1 The    ic", 22)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1t", 41)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "RGTk", 4)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "MNhqTMNMNhqThehe", 16)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "CQuicJumpsk\r", 12)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "DogmVCVBBrownLazyLazy  ", 23)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "MNhqThe Quick Brown FoxJumps Over The BrownLazy DogmCV", 54)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "\u00e0\u00e8\u00ec\u00f2\u00f5\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7\u00e7", 28)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "BBrownLaazyLazy  ", 17)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "This is a sample strintog ton test the function", 47)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazy", 79)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "Lazy zThTi ", 11)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "MNhqThe CQuick Brown Fox oJutesttmps Over The BrownLazy DogmCV", 62)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "w1This is a sample sstrintog ton test the functiont", 51)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "    \n\n function  ", 17)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "   \r\n \n   ", 10)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thCV", 76)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "Th!s 1s 4 sstr1str1ngng w1th 5ymb0ls !n 1t", 42)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "OverThisBBrownLaazyLazy  ", 25)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "  \r  \n   ", 9)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazy", 87)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "CQuicJstrOveringumpsk", 21)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "thCV", 4)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "Jumpes", 6)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "      1t  The    ", 17)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, " MNhqm CdV ", 11)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "MNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCV", 77)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "ThhT    1t 1 The    i", 21)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "ThTTi", 5)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "Foxa", 4)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TTBrownisgmCV", 58)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "     str1ng 1t  The    This is a sampleOvering to test the function", 67)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrownLazys", 51)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "BrownL  \r  \n   azys", 19)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "\u00e0\u00e8\u00ec\u00f2\u00f5\n\u00e7", 7)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "BBrownLaazyLazy", 15)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "MNhqmCdCQuicJumpsk\r", 19)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "      The      ", 15)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "BBrownLMNhqThe CQuick BrMNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCVown Fox Jumpes Over The BrownLazy DogmCVaazyLazy  ", 129)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "BrLownL  \r  \n   azys", 20)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "OverThis", 8)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "     str1ng 1t  The    This is a samp leOvering to test the function", 68)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "   This is a sample string to test th e function\n\n   z", 54)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "This nction", 11)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "zThTi ", 6)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "BBrownLMNhqThehTTi", 18)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrow", 45)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DogmCV", 57)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "oJutesttmps", 11)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "functont", 8)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "MNMNhqThe CQuick Brown Fox Jumpes OvewnLazy DogmCV\nhqmCV", 56)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "Fstrintogwox", 12)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "MNhqThe CQuicJumpsk BrowMNhqmn Fox Jumps OverThis  to test t", 60)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "ic", 2)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "MNhqThe CQuick Brown Fox oJutesttmps Oqver The BrownLazy DogmCV", 63)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "This sample string to      The     test the function", 52)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "DogmCVown  GThT ", 16)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "Th!s 1s 4 str1str1ngnsg w1th 5ymb0ls !n 1t", 42)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "Do      The    g", 16)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "\t\t\t", 3)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "    \n\n func!ntion  ", 19)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "te      1t  The    stt", 22)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "ThT     testt1t 1 The    i", 26)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "bUmvrK", 6)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "Tihis sample string to      The     test the function", 53)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "Th!s 1s 4 str1ng w1thTTBrownis    5ymb0ls !n 1t", 47)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "ThT", 3)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "r1ng", 4)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "leOvering", 9)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "te      1t  sThe    s tt", 24)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "ttV", 3)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "   This is a sample stringunction\n\n   z", 39)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "The The Lazy Dog", 16)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV", 76)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "TThTi", 5)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "MNhq1TMNMNhqThehe", 17)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "      T he    ", 14)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "MNhqmC      The      ", 21)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "aaa", 3)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1ts", 118)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "TTBrownisgmCV", 13)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "MNhqThe CQuicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV", 88)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "leOvMNhqThe CQuick Brown Fox oJumps Over The BrownLazy DogmCVering", 66)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "ThT OverThisBBrownLaazyLazy   t1t 1 The    i", 44)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "MNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps Oqver The BrownLazy DogmCV", 85)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "BzyLazy", 7)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "MNhqThe CQuicJumpsk Brown Fox Jumpsw1This is a sample sstrintog ton test the functiont OverThis is a sample string to test the function The BrownLazy DogmCV", 156)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "ThT     testt1t 1 The    iMNhq1TMNMNhqThehe", 43)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "ThT    1sampLazylet 1 The    i", 30)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "s", 1)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "ThT     i", 9)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "  CdV  ", 7)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "\t\t\t\t", 4)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00edBrMNhqThe\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 35)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "    \n\n !func!ntion  ", 20)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "    1t 1   ", 11)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "    1tBrownsampBrownleLazy 1   ", 31)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "tVhCV", 5)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "BBrownLaayLazy  ", 16)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "MNhqThe CQuick Brown Fox Jumpes OveJr The BrownLazy DogmCV", 58)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "BrownL", 6)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "BwBrownLazyLazy  ", 17)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "BwownLazyLazy  ", 15)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "TTBris   ", 9)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "      1t   The    ", 18)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "MNhqThe CQuick Brown Fox Jumps Over The BrownLaz   \n\n   zy DomgmCV", 66)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "Th!s 1sr 4 str1str1ngnsg w1th 5ymb0ls !n 1t", 43)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "ttV\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7", 29)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "MNhqThe CQuticJumpsk Brown Fox Jumps OverThis is a sample string to test thCV", 77)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "MNhqmCdCQuicJumpsk\rhqmCV", 24)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "DogmCVering", 11)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "OverThisBBrownLaazyLazy  \t\t\t", 28)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "MNhqThe CQuicJumpsk BBrownLazyLazyBrown Fox Jumps  OverThis is a sample string to test thCV", 91)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "   This is a sample strg to test t function\n\n   z", 49)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "MNe CQuick Brown Fox oJumps Over The BrownLazy DogmCV", 53)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "DogmCVerinDog", 13)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "JumbUmvrKpes", 12)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazy", 66)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "    1t 1 Thestring    ", 22)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "rstr1ng", 7)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "to   This is a sample string to test the function\n\n   z", 55)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test th e functionCdV The BrownLazy DogmCV", 109)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "BwownisLazyLazy  ", 17)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "ThT Th!s 1s 4 sstr1str1ngng w1th 5ymb0ls !n 1t   1t 1 The    i", 62)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "CQuicJumpskg\r", 13)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "s    \n\n !func!ntion  e", 22)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "aLLa zy z aa", 12)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "ThTMNei", 7)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "g", 1)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "MNhqThe CQuicJumpsk Browno Fox Jumps Over The BrownLazy DogmCV", 62)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "BrownsampBrownlMNhqThe CQuicJumpsk BBrownLazyLazyBrown Fox Jumps  OverThis is a sample string to test thCVeLazy", 111)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "thCVeLBrownLazazy", 17)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "JuTTBrownismbUmvrKpes", 21)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "CQuDogmCVnsampBrownleLazyick", 28)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "Th1tBrownsampBrownleLazy!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrownLazys", 73)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "samp", 4)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "rrstr1ng", 8)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TrownisgmCV", 56)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCV", 73)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "Brow", 4)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "\u00e0\u00e8\u00ec\u00f2\u00f5\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff", 26)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "MNhqThe CQuick Brown hFox Jumps OveMNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCVr The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV", 153)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "bUmv", 4)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "  \rLazy \n\r  ", 12)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "stri     ntog", 13)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "Th!s 1s 4 str1ng w1thTTBrownis    55ymb0ls !n 1t", 48)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "teestt", 6)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to test t", 114)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "tetest", 6)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "  t     ", 8)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "OverThisBBrownLaazLazy  ", 24)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "DogmCLazyk", 10)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "Thi", 3)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "MNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy DogmCV", 128)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "aaaaa", 5)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, " Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TTBrownisgmCV", 59)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCVstrC1ng", 80)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "    1tBrownsampBrownleLazy 1   \t", 32)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "Tntoghis", 8)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "functontMNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy DogmCV", 136)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "1CQuicJstrOveringumpskt", 23)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "JumJp", 5)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "  \rLazy \n\r Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCVstrC1ng 1s", 94)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "BBroownLazyLazy", 15)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "s    \n\n !fu55ymb0lsnc!ntion  e", 30)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "tVtV", 4)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "MNhqmCdCV", 9)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "oMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thCV", 77)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "MNhqThe CuQuicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV", 89)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "RDogmCLazyGGTk", 14)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCV", 130)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "MNhqThe CQu\t\t\tick Brown func!ntionFox oJutesttmps Over The BrownLazy DogmCV", 75)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "This is ao sample starintog ton test the function", 49)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "MNhqThe\t\t", 9)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "to   Thihs is a sa\nmple string to test the function\n\n   z", 57)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "FstrintoBrLownLgwox", 19)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "ttV\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00ec\u00f6\u00fc\u00ff\u00e7", 30)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "BwownLazyLazy", 13)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "BrowwnL", 7)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "Th!s", 4)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhThis is a sample strintog to test the function\rgmCV", 107)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "MNMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\nhCV", 63)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to tehst t", 115)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "MNMNhqThe CQuick Brown Fox JumpBrownL  \r  \n   azyses Over The BrownLazy DogmCV\nhCV", 82)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "MNhqThe CQuick Brown Fox Jumpes OveJr The BrownLazy DogmBrownCV", 63)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "r1g", 3)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "UcBwownisLazyLazy  ", 19)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "UcBwDomgmCVownisLazyLazy  ", 26)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "MNhqThe C Quick Brown Fox Jumps Over The BrownLazy DogmCV", 57)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "BrownL  tt\r  \n   azys", 21)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "stCQuicJstrOveringumpskt", 24)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "LaOverThisBBrownLaazyLazy  \t\t\tzy  ", 34)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "TTBr ownis   ", 13)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "aLLa zy z a", 11)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "This is ao sample starintog ton test the n", 42)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "      1t  T", 11)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "     str1ng 1t  The    This is a samThT    1sampLazylet 1 The    ipleOvering to test the function", 97)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "TTBrownnnis   ", 14)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "    1tBrownsampBrownleLazy B1   \t", 33)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "functBwownisLazyLazy  ion", 25)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "MNhqThe C Quick Brown Fox zy DogmCV", 35)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "ickk", 4)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "BrozwnLazys", 11)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "This i s a sample strintog to test the hfuncti on", 49)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "1tBrownLazys", 12)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "z", 1)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "Lazyy z ", 8)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "BBrownLLazyLazy  ", 17)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "stCQuicMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVstrOveringumpskt", 80)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "i", 1)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "CQuDogmCVnsampBrownfunctBwownisLazyLazy", 39)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "aLLaa zz aa", 11)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "UcBwDomgmCVownisLazyLazy", 24)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "DogmCLazy", 9)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "BrownLazMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test th e functionCdV The BrownLazy DogmCVys", 119)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "1testt1tt", 9)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "sThe", 4)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "MNhqThe C Quic   k Brown FTh!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCVox Jumps Over TheC BrownLazy DogmCV", 191)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "Jumpsw1This", 11)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "QGLWea", 6)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "1testt1t", 8)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "CCQuicJumpsk", 12)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "MNhqmThTis  ", 12)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "This is a sample strintog to tesMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test the function The BrownLazy DogmCVt the function", 151)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "   This is a sampleT stringunction\n\n   z", 40)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "aLLa zyz z a", 12)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "nction", 6)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "TBrowMNhqmnrownisgmCV", 21)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "DogmC    \n\n func!ntion  Lazyk", 29)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "BryownLazys", 11)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "ThTiTi", 6)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "TMNhqmCVhis is ao sample starintog ton test the n", 49)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "     str1ng 1t  The    This is a samThT    1sampLazylet 1 The  MNhqThe CuQuicJumpsk Brown Fo    \n\n   xstr1str1ngng Jumps OverThis is a sample string to test thCVt the function", 175)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "ntog", 4)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "hCV", 3)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "Th!s 1s 4Cr1ngng w1th 5ymb0ls !n 1t", 35)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "ThT OverThisBBrownLaazyLazy   t1DomgmCV  i", 42)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "  \r  \n   \u00e0\u00e8\u00ec t   1t  The    \u00f2\u00f5\u00f9\u00e1\u00e9\u00ed\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff", 51)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "samplsme", 8)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "on", 2)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "ThT     ttestt1t 1 TBrownLazyhe    i", 36)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "sasmplsme", 9)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "\n\n\n", 3)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "CQuticJumpsk", 12)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "OqvveThT", 8)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "functontMNhqThLe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy D\u00e0\u00e8\u00ec\u00f2\u00f9\u00e1\u00e9\u00edBrMNhqThe\u00f3\u00fa\u00fd\u00e2\u00ea\u00ee\u00f4\u00fb\u00e3\u00f1\u00f5\u00e4\u00eb\u00ef\u00f6\u00fc\u00ff\u00e7ogmCV", 172)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "C", 1)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "sTe", 3)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "w1thTTBrownis", 13)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "    samThT ", 11)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "CQuicJumpskg", 12)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "CQuicJumpskg\r\r", 14)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "!func!ontion", 12)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thhe function The BrownLazy DogmCV", 106)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "Jumpsw1Tntoghiss", 16)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "BBrownLaayLazy", 14)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "saasmplsme", 10)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "MNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCrV", 56)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "1seampLazyleat", 14)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "ThhT", 4)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "    1t 1 The    aaaaa", 21)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "BrownLazMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sastr1str1ngnsgmple string to test th e functionCdV The BrownLazy DogmCVys", 132)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhThis is a sample strintoTh!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCVg to test the function\rgmCV", 237)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "GThT    1t 1 The CuQuicJumpsk   ic", 34)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "      The     ", 14)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "BBrownLaayLazystringunction", 27)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "UcBwDnomgmCVownisLazyLazy", 25)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "BBrownLaayLazystrizngunction", 28)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLaLazy z zyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1ts", 125)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "zz", 2)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "w  CdV  1This is a sample sstrintogt ton test the functiont", 59)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "qygh", 4)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over The BrownLazuey DogmCVnsampBrownleLazy", 88)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "TheC", 4)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "    1t 1  The    ", 17)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "  te      1t  sThe    s tt\r \n\r Foxstr1str1ngng", 46)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "DogmCV", 6)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "OverTh", 6)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "   ThiBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazys is a sample string to test th e function\n\n   z", 120)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "     str1ng 1t  The    This is a samThT    1sampLazylet i1 The  MNhqThe CuQuicJumpBsk Brown Fo    \n\n   xstr1str1ngng Jumps OverThis is a sample string to test thCVt the function", 177)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "Th!s 1s 4 str1str1 1t", 21)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "nctoion", 7)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "TTBrown", 7)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "BBroownLaaLLa zy z aazyLazy", 27)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "str1g", 5)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to ytehst t", 116)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over zy", 52)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "    1t  Theion    ", 18)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "TTBrownis    ", 13)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "MNhqm", 5)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "   ThiBrowMNhqThe CQuick FoxJumpsBrown Fwox Jumpes Over The BrownLazey DogmCLazys is a sample string to test th e function\n\n   z", 128)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "Th!s 1s 4 str1ng w1th 5ymb0ls !nw 1testt1tt Over The TBrowMNhqmnrownisgmCV", 74)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "JumbstringunctionUmvrKpes", 25)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "Lazy ", 5)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "BwownLazyaLa zy  ", 17)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "CCQuicJumt1DomgmCVpsk", 21)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "Jumpsw1TntoghiTTBrisss", 22)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "BrownL  tt\r  \n   aCQuDogmCVnsampBrownleLazyickzys", 49)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "UrK", 3)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "BBrownLaayLazystringunctionn", 28)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "VhCV", 4)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "CQuicJstrOveJringumpsk", 22)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "MNhqThe CQuick Brown hFox Jumps OcveMNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCVr The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV", 154)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLaLazy z zyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1tsrrstr1ng", 133)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "OverThisBBrownLaazyLazy", 23)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "aCQuDogmCVnsampBrownleLazyickzys", 32)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "UcBwownisLazzyz ", 16)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "iii", 3)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "s    \n\n !func!ntio    \n\n func!ntion  n  e", 41)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "Th!s 1s 4 str1sMNhqmtr1 1t", 26)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "testVhCVtt", 10)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "DogmCVBrownsampBrownlMNhqThensampBrownleLazy", 44)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "  te      1t  sThe    s tt\r \n1\r Foxstr1str1ngng", 47)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "MNhqThe Quick BrowTBrowMNhqmnrownisgmCVgn FoxJumpws Over The BrownLazy DogmCV", 77)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "Th!s 1s 4 str1str1ngng w1th 5ymb0lDogmVCVBBrownLazyLazy  s !n 1tBrow", 68)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "Ju   This is a sampleT stringunction\n\n   zTTBrownismbUmvrKpes", 61)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "\u00e7", 1)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "TBrowMNhqmnrownisgmCVstrC1ng", 28)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "   This is a sample strinazysgunction\n\n   z", 43)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "aLLa", 4)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "Th!s 1s 4s str1str1ngng w1th 5ymb0ls !n 1tBrow", 46)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "BrownLazuey", 11)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "MNhqThe CQugicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV", 89)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "\nzTTBrownismbUmvrKpesBrMNhqThe\nTh!s 1s 4 str1str1ngng w1th 5ymb0lDogmVCVBBrownLazyLazy  s !n 1tBrow\n", 100)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "LaOverThissBBrownLaazyLazy  \t\t\tzy  ", 35)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "stCQuicJstrOveringumpsktoJutesttmps", 35)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "tstr1g", 6)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "Th!s 1s !4 str1str1ngnsg w1th 5ymb0ls !n 1t", 43)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "leOvMNhqThe CQuick Brown Fox oJumps Ovepr The BrownLazy DogmCVering", 67)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "CQuck", 5)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "aLaLBrowTBrowMNhqmnrownisgmCVgna", 32)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "thThT OaverThisBBrownLaazyLazye   t1t 1 The    iCVeLBrownLazazy", 63)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "BBrownLLazyLazy", 15)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "Th!s 1s w1This is a sample sstrintog ton test the functiont4 str1str1ngng w1th 5ymb0ls !n 1t", 92)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, " Th!s 1s 4 str1ng w1thn 5ymb0ls !n 1t Over The TTBrownisgmCV", 60)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "testtt", 6)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "aLLaa zz aaick", 14)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "DogmCrV", 7)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "hThT     testt1t 1 The    iMNhq1TMNMNhqThehe", 44)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "         The     ", 17)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
}
