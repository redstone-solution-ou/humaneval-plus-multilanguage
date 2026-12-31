package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, strs []string, want string, wantOK bool) {
	t.Helper()
	got, ok := Longest(strs)
	if got != want || ok != wantOK {
		t.Fatalf("case %d: got (%q, %t), expected (%q, %t)", c, got, ok, want, wantOK)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{}, "", false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"x", "y", "z"}, "x", true)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"x", "yyy", "zzzz", "www", "kkkk", "abc"}, "zzzz", true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"", "a", "aa", "aaa"}, "aaa", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"123456789", "1234", "12345", "123"}, "123456789", true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"a", "b", "aa", "bb"}, "aa", true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"dog", "cat", "horse", "cow"}, "horse", true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"apple", "banana", "pear"}, "banana", true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"123", "12", "1234", "1", "12345"}, "12345", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"aa", "bb", "cc", "aaa", "bb", "cccc"}, "cccc", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"aaa", "aa", "a", "aaaa"}, "aaaa", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"a"}, "a", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"aa", "z", "p", "q"}, "aa", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "cc", "cccc"}, "cccc", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"dog", "cat", "horse", "cow", "q"}, "horse", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"", "a", "aa", "aaa", "aa"}, "aaa", true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"apple", "banana", "banna", "banana"}, "banana", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "cccc", "ccaaa"}, "ccaaa", true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"", "a", "cow", "aaa", "aa"}, "cow", true)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"aa", "z", "p", "qq"}, "aa", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"aa", "apple", "p", "qq", "apple"}, "apple", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"dog", "cat", "horse"}, "horse", true)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"apple", "banana", "pear", "horse", "pear"}, "banana", true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"aa", "bb", "cc", "aaa", "1233", "cccc", "cccc", "ccaaa"}, "ccaaa", true)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "cc", "cccc", "123"}, "cccc", true)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"", "a", "1234", "dog", "aa"}, "1234", true)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"aa", "apple", "p", "qq", "apple", "p"}, "apple", true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"cat", "horse"}, "horse", true)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"dog", "cat", "horse", "cow", "hore", "horse"}, "horse", true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{"aa", "apple", "p", "qq", "apple", "p", "p", "aa"}, "apple", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{"apple", "banana", "banna", "banana", "banana"}, "banana", true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{"apple", "banana", "pear", "horse", "pear", "apple"}, "banana", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{"aa", "z", "p", "qq", "aa", ""}, "aa", true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"aa", "cc", "aaa", "123", "cccc", "cc", "cccc", "123", "aa"}, "cccc", true)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"aa", "bb", "cc", "aaa", "bb", "cccc", "aa", "aa"}, "cccc", true)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"dog", "cat"}, "dog", true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"apple", "p", "qq", "apple", "p", "pear"}, "apple", true)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"aaa", "z", "p", "qq", "qqq"}, "aaa", true)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"", "a", "aa", "aaa", "aa", "a"}, "aaa", true)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"", "hore", "", "nWa", "aaa", "pear", "wRQ", "qq"}, "hore", true)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"", "a", "aaa", "aa", "a"}, "aaa", true)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "ccaaa", "ccaaa", "aa"}, "ccaaa", true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123"}, "cccc", true)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"odog", "catt"}, "odog", true)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"aa", "bb", "cc", "aaa", "bb", "cccc", "cccc"}, "cccc", true)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{"aa", "bb", "cc", "aaa", "bb", "cccc", "qaa", "aa"}, "cccc", true)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"dog", "a", "aa", "aaa", "aa", "a", "a"}, "dog", true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"apple", "banaana", "pear", "horse", "pear", "apple"}, "banaana", true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"", "a", "aaaa", "a"}, "aaaa", true)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"dopearg", "a", "aa", "aaa", "aa", "a", "a"}, "dopearg", true)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"", "a", "aaa"}, "aaa", true)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"dog", "cat", "horse", "cow", "cat"}, "horse", true)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"aaa", "aa", "a", "aaaa", "aa", "qq"}, "aaaa", true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{"aa", "bb", "cc", "aaa", "bb", "cccc", "aa", "aa", "aaa"}, "cccc", true)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"apple", "banana", "banna", "banana", "z"}, "banana", true)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"odog", "ctatt"}, "ctatt", true)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"apple", "banana", "pear", "horse", "pear", "odogpear", "pear"}, "odogpear", true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"", "a", "aa", "aaa", ""}, "aaa", true)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"", "a", "aaa", "aa", "a", "bba"}, "aaa", true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"cat", "horse", "horcate"}, "horcate", true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"aa", "p", "qq", "apple", "p"}, "apple", true)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"aa", "apple", "p", "qq", "apple", "pbanaana"}, "pbanaana", true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"apple", "banana", "banna", "banana", "z", "babbnna"}, "babbnna", true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"horse"}, "horse", true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"dog", "a", "aaa", "aa", "a", "a"}, "dog", true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"aa", "apple", "p", "qq", "apple", "p", "aa", "alpple"}, "alpple", true)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"apple", "banaa", "pear"}, "apple", true)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"apple", "banana", "pear", "pear", "apple"}, "banana", true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "ccaaa", "ccaaa", "aa", "ccaabanaanaa"}, "ccaabanaanaa", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"1", "a", "cow", "aaa", "aa", "a"}, "cow", true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"apple", "banana", "horse", "pear"}, "banana", true)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"p", "cat", "horse", "cow"}, "horse", true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"dog", "cat", "horse", "cow", "cat", "cat"}, "horse", true)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"dog", "cat", "hrorse", "cow", "q"}, "hrorse", true)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"odog", "catt", "catt"}, "odog", true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"apple", "banaa", "pear", "abanaa"}, "abanaa", true)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{"dog", "cat", "horse", "w", "q"}, "horse", true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"apple", "pear", "horse", "pear", "apple"}, "apple", true)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{"aa", "apple", "p", "qq", "apple", "aa"}, "apple", true)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{"apple", "banana", "banna", "zbanna"}, "banana", true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"a", "a"}, "a", true)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"1", "a", "cow", "aaa", "aa", "a", "11234564789", "babbnnaa"}, "11234564789", true)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"apple", "banana", "pear", "banaana", "apple"}, "banaana", true)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{"123", "12", "1234", "1", "12345", "123"}, "12345", true)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"aa", "apple", "p", "qq", "apple", "p", "ppp"}, "apple", true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123", "12345"}, "12345", true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"apple", "banana", "pear", "ppphorse", "pear", "odogpear", "pear"}, "ppphorse", true)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"1", "a", "bannacow", "aaa", "aa", "a"}, "bannacow", true)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"1", "a", "bannaccow", "aaa", "aa", "a"}, "bannaccow", true)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"aa", "apple", "p", "qq", "apple", "p", "apple"}, "apple", true)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"apple", "banana", "zbanna"}, "banana", true)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"apple", "banana"}, "banana", true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123", "12345", "cccc", "3123"}, "12345", true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"banana", "pear", "banaana", "apple"}, "banaana", true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"odog", "ctatat"}, "ctatat", true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"apple", "banaa", "pear", "apple"}, "apple", true)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"", "        ", "   ", "     ", "\t", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{"abc", "defghijklmnop", "", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"  a  ", "bb", "ccc"}, "  a  ", true)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"hello", "HOW", "are", "yOu", "DOiNG", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"abc", "defghijklmnop", "eeeeeeeeee", "", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "          ", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "          ", true)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"abc", "defghijklmnop", "", "qr", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"abc", "defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"abc", "defghijklmnop", "eeeeeeeeee", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\u043f\u0440\u0438\u0432\u0435\u0442,", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"bc", "defghijklmnop", "eeeeeeeeee", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"", "        ", "   ", "     ", "\t", "   "}, "        ", true)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{"abc", "defghijklmnop", "eeeeeeeeee", "\u0153"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"hello", "HOW", "aare", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "\u0153"}, "eeeeeeeeeeabc", true)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"1", "22", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"\u0153defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\u0153"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"", "        ", "   ", "  Grrape   ", "\t", "   \t"}, "  Grrape   ", true)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"1", "22", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"bc", "defghijklmnop", " ", "Fig", "defghip", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"666666abc", "defghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"  a  ", "bb"}, "  a  ", true)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{"hello", "HOW", "are", "yOu", "DOiNG", "tODAY?", "yOu", "DOiNG"}, "tODAY?", true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "", "qr"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"\u043f\u0440\u0438\u0432\u0435\u0442,", "defghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"1", "22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "999999999", "22"}, "9999999999", true)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"defghijklmnop", "", "qr", "defghijklmnop", "yOu"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"abc", "eeeeeeeeee", "", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{"", "bun\u0103 ziua", "          ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua"}, "          ", true)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"hello", "HOW", "uyOuggggggggMangoggggg", "are", "uyOu", "DOiNG", "tODAY?", "DOiNG"}, "uyOuggggggggMangoggggg", true)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"", "bun\u0103 ziua", "          ", " ", "55555\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua"}, "          ", true)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"", "\u25ef\u25ef\u25ef", "          ", " ", "\U0001f600", "         "}, "          ", true)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"", "        ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Grrape   ", "\t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{"defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"eeeeeeeeeee", "bc", "defghijklmnop", "eeeeeeeeee", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange", "Apple"}, "Blueberry", true)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{"abc", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442,", "qr", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", ""}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"HOW", "are", "yOu", "DOiNG", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"defghijkllmnop", "abc", "defghijklmnop", "", "hello", "r", "defghijklmnop", "bb", "defghijklmnop", "defghijklmnop"}, "defghijkllmnop", true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{" ", "", "        ", "  Grrape   ", "\t", "   \t"}, "  Grrape   ", true)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u0153", "eeeeeeeeeee", "defghijklmnop"}, "defghijklminop", true)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"hello", "HOW", "uyOuggggggggMangoggggg", "are", "Helbblo", "uyOu", "DOiNG", "tODAY?", "DOiNG"}, "uyOuggggggggMangoggggg", true)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"hello", "areHOW", "are", "yOu", "DOiNG", "tODAY?"}, "areHOW", true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{"Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"", "        ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Grrape   ", "\t", "   \t", "\t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "Durian"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"", "\u25ef\u25ef\u25ef", " ", "", "         "}, "         ", true)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"Apple", "Cherrry", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"}, "defghijklminop", true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"Apple", "Banana", "Blueberry", "Cherry", "Dur", "Fig", "Grape", "Lemon", "Mango", "Orange", "Grape"}, "Blueberry", true)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"   ", "", "        ", "   ", "\t", "   "}, "        ", true)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{"defghijklmnop", "", "hhhhhhhhhhhhhhhhhello", "r", "defghijklmnop", "defghijklmnop"}, "hhhhhhhhhhhhhhhhhello", true)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"aaaa", "bbbbbb", "cccccccc", "ffffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"", "        ", "   ", "     ", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"\u0153defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\u0153", "eeeeeeeeee"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440cccccccc\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{"Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Durian", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Orange"}, "hhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []string{"bc", "areHOW", "defghijklmnop", " ", "Fig", "defghip", "HOW", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"cccc\u043f\u0440\u0438\u0432\u0435\u0442,cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []string{"defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []string{"d\u0153defghijklmnopep", "\u0153defghijklmnop", "abc", "dep", "defghijklmnop", "eeeeeeeeee", "\u0153"}, "d\u0153defghijklmnopep", true)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []string{"HOW", "are", "yOu", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []string{"\u25ef\u00df\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", "Hola,Mango", " "}, "Hola,Mango", true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []string{"", "        ", "\u25ef\u25ef\u25ef", "   ", "     ", "\t", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []string{"bc", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []string{"aaaa", "bbbbbb", "cccccccc", "aaaaa", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"aaaaa", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "iiiiiiiiiiiiiiiiiii"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"cccc\u043f\u0440\u0438\u0432\u0435\u0442,cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "\u0153", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "MangoCherrry", "Orange"}, "MangoCherrry", true)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []string{"Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []string{"defop\u00df", "", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff"}, "defop\u00df", true)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []string{"\u00e6", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "bun\u0103 ziuddddddddda", " ", "  ", "Durian"}, "bun\u0103 ziuddddddddda", true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Grrape   ", "\t", "   \t", "\t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []string{"1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []string{"abc", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", "qr", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", true)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []string{"   ", "", "        ", "   ", "88888888\t", "   ", "   "}, "88888888\t", true)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []string{"Apple", "Banana", "lo,", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"}, "defghijklminop", true)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []string{"   ", "", "        ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "   ", "88888888\t", "   ", "   "}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []string{"Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Banana"}, "hhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []string{"defghijklmnop", "eeeeeeeeee", "qr", "defghkijklmnop", "yOu"}, "defghkijklmnop", true)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []string{"hello", "HOW", "tODAY\u043f\u0440\u0438\u0432\u0435\u0442,D?", "aare", "tODAY?"}, "tODAY\u043f\u0440\u0438\u0432\u0435\u0442,D?", true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []string{"  ", "\u25ef\u00df\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", " "}, "\u25ef\u00df\u25ef\u25ef", true)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []string{" ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []string{"Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Durian", "Graape", "Kiwii", "Lemon", "Mango", "Orange"}, "hhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []string{"abc", "defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []string{"666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []string{"areHOW  a  ", "bb", "ccc"}, "areHOW  a  ", true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []string{"eeeeeeeeeeabc", "abc", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnpop", "eeeeeeeeee", "defop", "\u0153"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"bc", "defghijmklmnop", "eeeeeeeeee", ""}, "defghijmklmnop", true)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []string{"  a  ", "hello", "HOW", "uyOuggggggggMangoggggg", "are", "uyOu", "DOiNG", "tODAY?", "DOiNG"}, "uyOuggggggggMangoggggg", true)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []string{"666666abc", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []string{"abc", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\u25ef\u25ef", "defghijklmnop", "defghijklmnop"}, "defghijkilmnop", true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []string{"666666", "\u00e6", "ccc"}, "666666", true)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []string{"d\u0153defghijklmnopep", "abc", "dep", "bun\u0103 ziua", "eeeeeeeeee", "\u0153"}, "d\u0153defghijklmnopep", true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []string{"abc", "defghijklmnop", "", "\u3053\u3093\u306b\u3061\u306f,", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", "defghijkllmnop", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "defghijkllmnop", true)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []string{"areHOW  a  ", "MangoCherrry", "ccc"}, "MangoCherrry", true)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []string{"fghijklmnop", "defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []string{"abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u0153", "eeeeeeeeeee", "defghijklmnop"}, "defghijklminop", true)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []string{"1", "22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "22"}, "9999999999", true)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []string{"666666", "\u00e6", "666666"}, "666666", true)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []string{"  a  ", "bb", "ccc", "bb", "bb"}, "  a  ", true)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []string{"HOW", "yOu", "DOiNG", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []string{"defghijmklmnop", "", "bun\u0103 ziua", "          ", " ", "55555\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua", "55555\U0001f600\U0001f600\U0001f600"}, "defghijmklmnop", true)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []string{"abc", "defghijklmnop", "hello", "", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []string{"HOW", " ", "DOiNG"}, "DOiNG", true)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []string{"abc", "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", "qr", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", true)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []string{"abc", "Blueberry", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\u25ef\u25ef", "defghijklmnop", "defghijklmnop"}, "defghijkilmnop", true)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []string{"666666abc", "defghijklmnop", "", "666666bc", "defghijklmnop", "66666abc", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []string{"\u25ef\u00df\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", "\u0153", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", " "}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "dep", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []string{"666666", "\u00e6", "ccc", "666666"}, "666666", true)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"defop\u00df", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "Durian"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []string{"defghijklmnop", "", "hello", "r", "defghijklmnop", "Helolo,", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []string{"eeeeeeeeeeabc", "abc", "eeeeeeeeee", "defop", "\u0153"}, "eeeeeeeeeeabc", true)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []string{"1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []string{"defg  klmnop", "defghijklmnop", "fghijklmnopyOu", "", "a", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []string{"666666abc", "qqr", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []string{"defghijklmnop", "", "r", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []string{"", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u00df", "\u00d8", "", "\u0153", "\uf8ff"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []string{"abc", "defghijklmnop", "abcHelolo,", "qr", "abbc", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []string{"Apple", "Banana", "Blueberry", "Cherry", "Dur", "Grape", "Lemon", "Mango", "Orange", "Grape"}, "Blueberry", true)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "          ", "7777777", " ", "\U0001f600\U0001f600\U0001f600", "         ", "          "}, "          ", true)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []string{"\u25ef\u25ef\u25ef", "defghijkilmnopbun\u0103 ziua", "defghijkllmnop", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "defghijkilmnopbun\u0103 ziua", true)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []string{"hello", "tODAY\u043f\u0440\u0438\u0432\u0435\u0442,D?", "aare", "tODAY\t?"}, "tODAY\u043f\u0440\u0438\u0432\u0435\u0442,D?", true)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mangodefghijkilmnopbun\u0103 ziua \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mangodefghijkilmnopbun\u0103 ziua \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mangodefghijkilmnopbun\u0103 ziua \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"aaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"cccc\u043f\u0440\u0438\u0432\u0435\u0442,cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "areHOWfffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"abc", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", "abcc", "qr", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", true)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []string{"d\u0153defghijklmnopep", "abc", "bun\u0103 ziua", "eeeeeeeeee", "\u0153"}, "d\u0153defghijklmnopep", true)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr", "abc"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []string{"abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "", "eeeeeeeeeHello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442ee", "defghijklmnop"}, "eeeeeeeeeHello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442ee", true)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []string{"", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []string{"HOW", "", "bun\u0103 ziua", "          ", " ", "\U0001f600\U0001f600\U0001f600", "bun\u0103 ziua"}, "          ", true)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []string{"tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []string{"", "        ", "\u25ef\u25ef\u25ef", "   ", "     ", "\t"}, "        ", true)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []string{"Banana", "Blueberry", "Cherry", "Dun", "Fig", "Grape", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []string{"  a  ", "bb", "defop", "ccc", "bb", "bb", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "bb"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []string{"aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []string{"", "bun\u0103 ziua", "          ", " ", "\U0001f600\U0001f600\U0001f600", "bun\u0103 ziua"}, "          ", true)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, aaaaelbblo", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "\u043f\u0440defkghijklmnop\u0438\u0432\u0435\u0442, aaaaelbblo", "yOu", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []string{"  a  ", "bb", "Lemon"}, "  a  ", true)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "", "bun\u0103 ziua"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{" ", "", "        ", "\u25ef\u25ef\u25ef", "  Grrape   ", "\t", "   \t", "  Grrape   "}, "  Grrape   ", true)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffffffffff", "ggggggggggggg", "ggggggggManggoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "ggggggggManggoggggg", true)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []string{"abc", "Blueberry", "defghijklmnop", "Helbblo", "hhhhhhhhhhhhhhh", "hello", "r", "defghijkilmnop", "\u25ef\u25ef", "defghijklmnop", "defghijklmnop"}, "hhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []string{"abc", "defgdefghijkilmnopbun\u0103 ziuahijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "defghijklmino", "\u0153", "eeeeeeeeeee", "defghijklmnop"}, "defgdefghijkilmnopbun\u0103 ziuahijklmnop", true)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []string{"abc", "bun\u0103 ziua", "eeeeeeeeee", "\u0153"}, "eeeeeeeeee", true)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "tODAY", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []string{"\u25ef\u00df\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", "\u0153ggggggggggggg", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []string{"hello", "HOW", "uyOuggggggggMangoggggg", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"}, "uyOuggggggggMangoggggg", true)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []string{"Apple", "Banana", "lo,", "Blueberryy", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"}, "defghijklminop", true)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []string{"abc", "", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []string{"abc", "defghijklmnop", "\t", "eeeeeeeeee", "\u0153"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []string{"\u0153defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\u0153", "eeeeeeeeee", "defghijklmnop"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []string{"666666abc", "defghijklmnop", "", "defkghijklmnop", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop"}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []string{"eeeeeeeeeee", "bc", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", ""}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr", "qr"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"defop\u00df", "", "", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff"}, "defop\u00df", true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []string{"abc", "defghijklmnop", "eeeeeeeeee", "", "eeeeeeeeee"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []string{"bc", "defghijklmnop", "eeeeeeeeee", "eeeeeeee", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []string{"eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u0153", "eeeeeeeeeee", "defghijklmnop", "defghijklmnop"}, "defghijklminop", true)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []string{"22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "defghip", "999999999", "22"}, "9999999999", true)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []string{"aaaaa", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "iiiiiiiiiiiiiiiiiii"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []string{"aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "cccccccc", "ddddddddd"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []string{" ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t", "   \t"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "rape"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []string{"\t", "eeeeeeeeeee", "bbbc", "defghijklmnop", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []string{"HOW", "are", "yOu", "tODAY?", "yOu"}, "tODAY?", true)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []string{"1", "22", "4444", "55  a  555", "666666", "7777777", "88888888", "999999999", "10000000000", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []string{"\u25ef\u25ef\u25efApple", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []string{"defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "abc", "defghijklAvocadomnop"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"hello", "uyOuggggggggMangoggggg", "DiOiNG", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"}, "uyOuggggggggMangoggggg", true)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []string{"\u0153defghijklmnop", "abc", "defghijklmnop", "          ", "\u0153"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []string{"", "hello", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []string{"", "\u25ef\u25ef\u25ef", "", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []string{"abc", "bun\u0103 zd\u0153defghijklmnopepiua", "eeeeeeeeee", "\u0153"}, "bun\u0103 zd\u0153defghijklmnopepiua", true)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []string{"HOW", "are", "yOu", "ziua", "tODAY?", "yOu", "are"}, "tODAY?", true)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"abc", "defghijklmnop", "eeeeeeeeee", "aaaaa", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []string{"1", "22", "4444", "55555", "666666", "7777777", "77777777", "88888888", "999999999", "10000000000", "22", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []string{"1", "22", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "22", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []string{"\u25ef\u25ef\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "", " ", ""}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []string{"aaaa", "bbbbbb", "cccccccc", "Grape", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []string{"abc", "defghijklmnop", "Hel", "eeeeeeeeee", "\u0153"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []string{"eeeeeeeeeee", "bc", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", "", ""}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua          ", "bun\u0103 ziua", ""}, "bun\u0103 ziua          ", true)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []string{"HW", "HOW", " ", "DOiNG"}, "DOiNG", true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\u043f\u0440\u0438\u0432\u0435\u0442,", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "ggggggggggabccggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"  a  ", "bb", "defop", "ccc", "bbb", "bb", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "bb"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "", "bun\u0103 ziua", "bun\u0103 ziua"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []string{"666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"areHOW  a  ", "MangoCherrry", "ccddddddddd", "ccc"}, "MangoCherrry", true)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600", "         ", ""}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []string{"defghijklmnop", "", "r", "defghijklmnop", "Helolo,", "dHelloBonjour,efghijklmnop"}, "dHelloBonjour,efghijklmnop", true)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []string{"defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "defghijklomnop", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []string{" ", "", "        ", "  Grrape   ", "\u00df", "   \t", " ", " "}, "  Grrape   ", true)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []string{"Banana", "Blueberry", "Chrerry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "555", "   \t", "   \t", "", "\t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []string{"uyOu", "bc", "areHOW", "defghijklmnop", " ", "Fig", "defghip", "HOWW", "HOW", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []string{"tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar", "eeeeeeeeee"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []string{"\u25ef\u25ef\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "", " ", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []string{"", "Hola,", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "rape"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []string{"  a  ", "bb", "HW", "ccc"}, "  a  ", true)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []string{"", "\u25ef\u25ef\u25ef", "", "         ", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []string{"   \t", "  ", "\U0001f600", "", "\u25ef\u25ef\u25ef", " "}, "   \t", true)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []string{"HOW", "\u3053\u3093\u306b\u3061\u306f,", "yOu", "tODAY?"}, "\u3053\u3093\u306b\u3061\u306f,", true)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "aaaa"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"\u25ef\u00df\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u0153", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", " "}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []string{"1", "4444", "55555", "7777777", "999999999", "10000000000", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []string{"1", "4444", "55555", "666666", "77777777", "999cccccccc999999", "10000000000", "22"}, "999cccccccc999999", true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []string{"", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef\u25ef", "", "         ", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []string{"bc", "defghijklmnop", "hhhhhhhhhhhhhhhhhello", "eeeeeeeeee", ""}, "hhhhhhhhhhhhhhhhhello", true)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []string{"abc", "bbbc", "", "\u3053\u3093\u306b\u3061\u306f,", "Hola,Mango", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []string{"", "\u25ef\u25ef\u25ef", "", "         ", "         ", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []string{"Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola\u00f6\u00e4\u00fc, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Helloa, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola\u00f6\u00e4\u00fc, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []string{"Apple", "Avocado", "Graape", "Banana", "Blueberry", "defop\u00df", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "MangoCherrry", "Orange"}, "MangoCherrry", true)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []string{"aaaa", "bggggggggManggogggggbbb", "cccccccc", "Grape", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "cccccccc"}, "bggggggggManggogggggbbb", true)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []string{"bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []string{"\u3053\u3093\u306b\u3061\u306f,", "yOu", "aaaa", "aaaa ", "yOu"}, "\u3053\u3093\u306b\u3061\u306f,", true)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\u043f\u0440\u0438\u0432\u0435\u0442,", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "ggggggggggabccggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"defop\u00df", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff"}, "defop\u00df", true)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []string{"d\u0153defghijklmnopep", "Dun", "abc", "dep", "bun\u0103 ziua", "eeeeeeeeee", "\u0153"}, "d\u0153defghijklmnopep", true)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "999999999", "", "qr", "abc"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []string{"1", "4444", "55555", "666666", "7777777", "Hello", "999999999", "10000000000", "22", "9999999999", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"abc", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", "abcc", "qr", "defghijklmnop", "qr"}, "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", true)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuahijklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []string{"abc", "\t", "eeeeeeeeee", "\u0153"}, "eeeeeeeeee", true)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "         "}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"abc", "1", "defghijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", "abcc", "qr", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442,999999999", true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []string{"\u043f\u0440\u0438\u0432\u0435\u0442", "  a  ", "bb"}, "\u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []string{"666666abc", "defghijklmnop", "", "666666bc", "qr", "66666abc", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []string{"666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnbun\u0103 zd\u0153defghijklmnopepiuaop"}, "defghijklmnbun\u0103 zd\u0153defghijklmnopepiuaop", true)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []string{"10000000000", " ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t", "   \t"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff", ""}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []string{"22", "333", "4444", "55555", "666666", "777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []string{"\u25ef\u00df\u25ef\u25ef", "", "\u25ef\u25ef\u25ef", "\u0153ggggggggggggg"}, "\u0153ggggggggggggg", true)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "eeeeeeeeeee", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "defgdefghijkilmnopbun\u0103 ziuahijklmnop", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "eeeeeeeeee"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []string{"defghijklmnop", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "defkghijklmnop", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop", "defkghijklmnop"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []string{"666666abc", "defghijklmnop", "", "defkghijklmnop", "666666bc", "defghijklmnop", "66666abc", "bbbc", "defghijklmnop"}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []string{"aabc", "defghijklmnop", "abcHelolo,", "ziuddddddddda", "qr", "abbc", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuahijklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t", "\t", "", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []string{"Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola\u00f6\u00e4\u00fc, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola\u00f6\u00e4r\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Helloa, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola\u00f6\u00e4\u00fc, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []string{"Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange", "Avocado"}, "Blueberry", true)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhhh", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []string{"", "Hola,", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " \u043f\u0440\u0438\u0432\u0435\u0442,", " ", "\U0001f600\U0001f600\U0001f600", "         ", "rape"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []string{"hello", "HOW", "bun\u0103 ziuaaare", "tODAY?"}, "bun\u0103 ziuaaare", true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []string{"abc", "defghijklmnop", "eeeeee\u043f\u0440defkghijklmnop\u0438\u0432\u0435\u0442,eeee", "", "qr"}, "eeeeee\u043f\u0440defkghijklmnop\u0438\u0432\u0435\u0442,eeee", true)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []string{"defop\u00df", "\u00fc\u00f6\u00e4\u00fc", "\u00df", "\u00e6", "\u0153", "\uf8ff"}, "defop\u00df", true)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []string{"\u0153defghijklmnop", "abc", "          ", "\u0153"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []string{"abc", "Blueberry", "fffffffffff", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\u25ef\u25ef", "defghijklmnop", "defghijklmnop"}, "defghijkilmnop", true)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []string{"Hello, Hlola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "dep", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []string{"aaaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "iiiiiiiiiiiiiiiiiii"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "bun\u0103 ziua", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []string{"eeeeeeeeeee", "bc", "defghijklmnop", "eeeeeeeeee", "", "eeeeeeeeeee"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []string{"acbc", "eeeeeeeeee", "Orange", "", "OranUNQHge", "qr", "qr"}, "eeeeeeeeee", true)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []string{"bbbc", "", "\u3053\u3093\u306b\u3061\u306f,", "Hola,Mango", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{"abc", "\t", "defghijklAvocadomnop", "eeeeeeeeee", "eeeeeeeee", "", "adefghijklmino", "qr"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []string{"eeeeeeeeeee", "bc", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", ""}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, \u3061\u306f, Hello", true)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []string{"bb", "HW", "ccc"}, "ccc", true)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []string{"hello", "HOW", "are", "yOu", "DOiNG", "tODAY?", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []string{"aaaa", "bbbbbb", "Cherry", "aaa", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "aaaa"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []string{"abc", "defgdefghijkilmnopbun\u0103 ziuahijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "eeeeeeeee", "defghijklmino", "\u0153", "eeeeeeeeeee", "defghiljklmnop"}, "defgdefghijkilmnopbun\u0103 ziuahijklmnop", true)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []string{"bc", "\u25ef\u25ef\u25ef", "ziuahijklmnop", "bun\u0103 ziua", " ", "         "}, "ziuahijklmnop", true)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "a  ziuahijklmnop \tbc", "", "qr", "abc"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []string{"\u0153defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []string{"", "DiOiNG", "        ", "\u25ef\u25ef\u25ef", "   ", "     ", "     ", "\t", "   \t", "        "}, "        ", true)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []string{"Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "eeeeeeeeee", "Orange"}, "defghijklminop", true)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []string{"Apple", "Avocado", "Graape", "Banana", "Blueberry", "defop\u00df", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "eqqre", "MangoCherrry", "Orange"}, "MangoCherrry", true)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []string{"bc", "eeeeeeeeee", ""}, "eeeeeeeeee", true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []string{"Cherrry", "666666abc", "defghijklmnop", "", "ggggggggggggg", "defghijklmnop", "66666abc", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []string{"eeeeeeeeeeabc", "abc", "999999999", "defop", "\u0153", "eeeeeeeeee"}, "eeeeeeeeeeabc", true)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []string{"aaaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggM\u00dfangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "ggggggggM\u00dfangoggggg", true)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []string{"urian", "Apple", "Banana", "lo,", "Blueberryy", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"}, "defghijklminop", true)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []string{"defghijkllmnop", "abc", "defghijklmnop", "", "hello", "Orange", "defghijklmnop", "bb", "defghijklmnop", "defghijklmnop"}, "defghijkllmnop", true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []string{"\u25ef\u00df\u25ef\u25ef", "\u25ef\u25ef\u25ef", "aaaaelbblo", " "}, "aaaaelbblo", true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"abc", "eeeeeeeedefgdefghijkilmnopbun\u0103ee", "", "qr"}, "eeeeeeeedefgdefghijkilmnopbun\u0103ee", true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"defghijdefghijklmnpopklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []string{"Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "tODAY\u043f\u0440\u0438\u0432\u0435\u0442,D?", "Mango", "Orange", "Apple"}, "tODAY\u043f\u0440\u0438\u0432\u0435\u0442,D?", true)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []string{"22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "22", "666666"}, "9999999999", true)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []string{"aaaaa", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "  ", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []string{"", "\u25ef\u25ef\u25ef", "", "         ", "         ", "\u25ef\u25ef\u25ef\u25ef", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []string{"\u25ef\u00df\u25ef\u25ef", "bbbc", "\u25ef\u25ef\u25ef", "aaaaelbblo", " "}, "aaaaelbblo", true)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []string{"hello", "HOW", "are", "yOu", "DOiNG", "tO?", "HOW"}, "hello", true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []string{"aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Cherrry", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []string{"acbc", "eeeeeeeeee", "", "OranUNQHge", "qr", "qr", "eeeeeeeeee"}, "eeeeeeeeee", true)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []string{"", "        ", "\u25ef\u25ef\u25ef", "   ", "     ", "\t", ""}, "        ", true)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []string{"bc", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "Hlola,", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []string{"abc", "defghijklmnop", "abcc", "qr", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []string{"666666abc", "defkghijklmnop", "", "defghijklmnop", "defghijklmnop"}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []string{"666666abc", "", "defghijklmnop", "66666abc", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []string{"1", "22", "4444", "9999999999", "55555", "6999cccccccc99999966666", "7777777", "88888888", "999999999", "222", "22"}, "6999cccccccc99999966666", true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua          ", "bun\u0103 ziua", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"abc", "defghijklmnop", "", "qr", "defghijklmndop"}, "defghijklmndop", true)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []string{"666666abc", "qqr", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop", "", ""}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []string{"cccc", "areHOW  a  ", "bb", "ccc"}, "areHOW  a  ", true)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []string{"defghijklmnop", "", "y", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []string{"", "        ", "\u25ef\u25ef\u25ef", "   ", "     ", "\t", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "", "\u25ef\u25ef\u25ef"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []string{"666666", "666666", "666666"}, "666666", true)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "rape", "bun\u0103 ziua"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []string{"666666abc", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "         ", "\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []string{"HOW", "bun\u0103 zd\u0153defghijklmnopepiua", "bun\u0103 ziua", "          ", " ", "\U0001f600\U0001f600\U0001f600", "bun\u0103 ziua"}, "bun\u0103 zd\u0153defghijklmnopepiua", true)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "55  a  555", "", "qr", "abc"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []string{"Blueberryy", "\u25ef\u00df\u25ef\u25ef", "defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "         ", "4444"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []string{"aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "gggggggggggggg", "Cherrry", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "Chrerry", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"}, "ggggggggMangoggggg", true)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []string{"\u25ef\u25ef\u25efaabc", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "defghijkllmnop", " ", "\U0001f600\U0001f600\U0001f600\U0001f600", "         "}, "defghijkllmnop", true)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []string{"", "dep", "", "         ", "         ", "         ", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []string{"hello", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []string{"", "Kiwi", "\u25ef\u25ef\u25ef", "", "          ", "         ", "         "}, "          ", true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []string{"eeeeeeeee", "defghijklmnop", "eeeeeeeeee", "", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []string{"defghijmklmnop", "", "bun\u0103 ziua", "          ", " ", "88888888", "         ", "bun\u0103 ziua", "55555\U0001f600\U0001f600\U0001f600"}, "defghijmklmnop", true)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhhh", "ggggggggggggg", "hhhhhhhhhhhhhhhbun\u0103 ziuaaareh", "hhhhhhhhhhhhhhhhh"}, "hhhhhhhhhhhhhhhbun\u0103 ziuaaareh", true)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []string{"defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []string{"acbc", "eeeeeeeeee", "Orange", "", "OranUNQHge", "qr", "qr", "acbc"}, "eeeeeeeeee", true)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []string{"bc", "hhhhhhhhhhhhhhhhhhello", "eeeeeeee", "hhhhhhhhhhhhhhhhhello", "eeeeeeeeee", ""}, "hhhhhhhhhhhhhhhhhhello", true)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []string{"        ", "   ", "     ", "\t", "   "}, "        ", true)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Ho1la, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []string{"\u25ef\u00df\u25ef\u25ef", "\u25ef\u25ef\u25ef", "aaaaelbblo"}, "aaaaelbblo", true)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []string{"  a  ", "bb", "  a  ", "  a  "}, "  a  ", true)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []string{"   ", "", "        ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "   ", "88888888\t", "   ", "   ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "        "}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []string{"\u0153defghijklmnbun\u0103 zd\u0153defghijklmnopepiuaopdefghijklmnop", "abc", "defghijklmnop"}, "\u0153defghijklmnbun\u0103 zd\u0153defghijklmnopepiuaopdefghijklmnop", true)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []string{"Apple", "Banana", "Blueberry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []string{"hello", "HOW", "tziuahijklmnopODAY?", "yOu", "DOiNG", "tO?", "HOW"}, "tziuahijklmnopODAY?", true)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []string{"defghijklmnop", "", "hello", "r", "hhello", "defghijklmnop", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f,e Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []string{"Orange       ", "", "bun\u0103 ziua", "          ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua"}, "Orange       ", true)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghlijklmnop", "defghijklmnop", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []string{"defghijklmnop", "", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "yOu", "defghijklmnop"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []string{"HOdefgW", "are", "yOu", "DOiNG", "tODAY?"}, "HOdefgW", true)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0438\u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []string{"abc", "bbbc", "", "\u3053\u3093\u306b\u3061\u306f,", "Hola,Mango", "defghijklmnop", "defghijklmnop", "defghijklmnop", ""}, "defghijklmnop", true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []string{"bc", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "Hlola,", "         ", "\U0001f600\U0001f600\U0001f600"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []string{"\u0153defghijklmnop", "abc", "\u0153"}, "\u0153defghijklmnop", true)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []string{"", "\u25ef\u25ef\u25ef", "", "         ", "\u25ef\u25ef\u25ef\u25ef", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []string{"aaaaa", "aaaa", "bbbbbb", "cccccccc", "deeeeeeeeeeabcdddddddd", "eeeeeeeeee", "fffffffffff", "iiiiiiiiiiiiiiiiiii"}, "deeeeeeeeeeabcdddddddd", true)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []string{"adefghijklm\u043f\u0440\u0438\u0432\u0435\u0442eeino", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"}, "adefghijklm\u043f\u0440\u0438\u0432\u0435\u0442eeino", true)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []string{"defop\u00df", "\u00fc\u00f6\u00e4\u00fc", "\u00df", "gggggggggggggg", "defghijkilmnopbun\u0103 ziua", "\u0153", "\uf8ff"}, "defghijkilmnopbun\u0103 ziua", true)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "          ", "7777777", " ", "         ", "          "}, "          ", true)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "         ", "bun\u0103 ziua", "         "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []string{"  a  ", "bb", "defop", "ccc", "bb", "bb", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "bb", "defop"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []string{"1", "22", "4444", "9999999999", "55555", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "7777777", "88888888", "22"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []string{"  a  ", "qr  a  ", "bb"}, "qr  a  ", true)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []string{"abc", "eeeeeeeeee", "defghijklminop", "eeeeeeeee", "defghijklmino", "\u0153", "eeeeeeeeeee", "defghiljklmnop", "defghiljklmnop"}, "defghijklminop", true)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []string{"", "\u25ef\u25efBlueberry\u25ef", "\u25ef\u25ef\u25ef", "", "         ", "\u25ef\u25ef\u25ef\u25ef", "         ", "         ", "         "}, "\u25ef\u25efBlueberry\u25ef", true)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []string{" ", "Hola,Mango", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []string{"abc", "defghijklAvocadomnop", "eeeeeeeeee", "", "qr", "defghijklAvocadomnop"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []string{"aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "cccccccc", "ddddddddd"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "    \u0153defghijklmnop", "bun\u0103 ziua", "         "}, "    \u0153defghijklmnop", true)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []string{" ", "Hola,Mango", "r", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []string{"", "\u25ef\u25ef\u25ef", "\U0001f600\U0001f600\U0001f600", "         ", ""}, "         ", true)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []string{"\u25ef\u00df\u25ef\u25ef", "bbbc", "\u25ef\u25ef\u25ef", "aaaaaelbblo", " "}, "aaaaaelbblo", true)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []string{"defghijklmnop", "defghihhhhhhhhhhhhhhhjklmnop", "", "y", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defghijklmnop", "yOu", "yOu"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []string{"666666abc", "defghijklmnbun\u0103", "defkghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklmnbun\u0103", true)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []string{"areHOW  a  ", "qRqCuk", "tODAY", "ccc", "bb"}, "areHOW  a  ", true)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []string{"", "\u25ef\u25ef\u25ef", "", "         ", "\u25ef\u25ef\u25ef\u25ef", "       ", "         ", "         "}, "         ", true)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []string{"tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar", "eeeeeeeeee", "eeeeeeeeee"}, "defghijklAvocadomnop", true)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "\t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []string{"", "\u25ef\u25efdefghijklmnbun\u0103 zd\u0153defghijklmnopepiuaop", "bun\u0103 ziua", " ", "Durian"}, "\u25ef\u25efdefghijklmnbun\u0103 zd\u0153defghijklmnopepiuaop", true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306bIAtbeuO\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306bIAtbeuO\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []string{"hhhhhhhhhhhhh\u043f\u0440cccccccc\u0438\u0432\u0435\u0442hhh", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "areHOWfffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"}, "hhhhhhhhhhhhh\u043f\u0440cccccccc\u0438\u0432\u0435\u0442hhh", true)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []string{"", "\u25ef\u25ef\u25ef", " ", "\u3053\u3093\u306bIAtbeuO\u3061\u306f,", "", "         "}, "\u3053\u3093\u306bIAtbeuO\u3061\u306f,", true)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []string{"defghijklmnop", "defghihhhhhhhhhhhhhhhjklmnop", "", "y", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f,\u3061 Helbblo", "defghijklmnop", "yOu", "yOu", "y"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f,\u3061 Helbblo", true)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []string{"defghijklmnop", "Blueberry", "\u043f\u0440\u0438\u0432\u0435\u0442, aaaaelbblo", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "qRqCuk", "\u043f\u0440defkghijklmnop\u0438\u0432\u0435\u0442, aaaaelbblo", "yOu", "yOu", "qRqCuk"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []string{"eeeeeeeeeeabc", "abc", "999999999", "\u0153", "eeeeeeeeee"}, "eeeeeeeeeeabc", true)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []string{"\u25ef\u25ef\u25ef", "bun\u0103 ziua", "bun\u0103 ggggggggManggoggggg", " ", "         "}, "bun\u0103 ggggggggManggoggggg", true)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Helolo, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []string{"666666abc", "defghijklmnop", "", "6c6666abc", "defkghijklmnop", "666666bc", "defghijklmnop", "66666abc", "bbbc", "defghijklmnop"}, "defkghijklmnop", true)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []string{"defghijklmnop", "", "hello", "r", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []string{"eeeeeeeeeeabc", "abc", "eeeeeeeeee", "defop", "\u0153", "\u0153", "\u0153"}, "eeeeeeeeeeabc", true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []string{"666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "q", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "tODAY", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "fghijklmnopyOu", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hel        lo, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []string{"defghijklmnop", "", "r", "defghijklmnop", "Helolo,", "dHelloBonjour,efghijklmnop", "defghijklmnop", "defghijklmnop"}, "dHelloBonjour,efghijklmnop", true)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []string{"\u25ef\u00df\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u0153gggggggggggagg", "\u25ef\u25ef\u25ef"}, "\u0153gggggggggggagg", true)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []string{"\u00e6", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u00e6"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []string{"HOW", "\u3053\u3093\u306b\u3061\u306f,", "tODAY?"}, "\u3053\u3093\u306b\u3061\u306f,", true)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []string{"", "Hola,", "hhhhhhhhhhhhhhh", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "rape"}, "hhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []string{"acbc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "qr", "qr", "eeeeeeeeee"}, "ggggggggManggoggggg", true)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []string{"HOW", "are", "yOu", "DOiNG"}, "DOiNG", true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []string{"hello", "HOW", "yOu", "DOiNG", "tODAY?", "yOu", "DOiNG"}, "tODAY?", true)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []string{"\u043f\u0440defkghijklmnop\u0438\u0432\u0435\u0442,", "", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600"}, "\u043f\u0440defkghijklmnop\u0438\u0432\u0435\u0442,", true)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []string{"", "bun\u0103 ziua", "          ", " Orange", "\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua"}, "          ", true)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []string{"Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange", "Durianddddddddd", "Avocado", "Grape"}, "Durianddddddddd", true)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []string{"        ", "   ", "     ", "\t\t", "   "}, "        ", true)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []string{"", "bun\u0103 ziua", "          ", " ", "55555\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua", "bun\u0103 ziua"}, "          ", true)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "HelloBonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []string{"9999999999", "areHOW  a  ", "bb", "ccc"}, "areHOW  a  ", true)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []string{"d\u0153defghijklmnopep", "abc", "dep", "bun\u0103 ziua", "eeeeeeeeee", "eeeeeeeeeHello,", "\u0153"}, "d\u0153defghijklmnopep", true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []string{"defghijmklmnop", "", "bun\u0103 ziua", "        \u043f\u0440\u0438\u0432\u0435\u0442, ", "          ", " ", "55555\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua", " "}, "        \u043f\u0440\u0438\u0432\u0435\u0442, ", true)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola,Mango \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []string{"", "\u25ef\u25ef\u25ef", "          ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "", "          "}, "          ", true)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []string{"aaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []string{"Apple", "Banana", "Blueberry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []string{"fIdBykS", "MangoCherrry", "ccddddddddd", "ccc", "ccc"}, "MangoCherrry", true)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []string{"aaaa", "bbbbbb", "Cherry", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []string{"acbc", "6c6666abc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "qr", "qr", "eeeeeeeeee"}, "ggggggggManggoggggg", true)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []string{"666666abc", "ndefghijklmnop", "defghijklmnbun\u0103", "defkghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklmnbun\u0103", true)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []string{"hello", "HOW", "uyOuggggggggMangoggggg", "defghijklmnbun\u0103", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"}, "uyOuggggggggMangoggggg", true)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []string{"eeeeeeeeeeabc", " \u043f\u0440\u0438\u0432\u0435\u0442,abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u0153", "eeeeeeeeeee", "defghijklmnop"}, "defghijklminop", true)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []string{"", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "555", "   \t", "   \t", "", "\t", "\t", "", "   \t"}, "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Helbblo", true)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []string{"bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "222", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []string{"defghijklomnop", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []string{"acbc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "zd\u0153defghijklmnopepiuaopdefghijklmnopqr", "qr", "eeeeeeeeee"}, "zd\u0153defghijklmnopepiuaopdefghijklmnopqr", true)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []string{"bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "9999999999", "222", "22"}, "10000000000", true)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []string{"\u3053\u3093\u306b\u3061\u306f\u306f,", "\u3053\u3093\u306b\u3061\u306f,", "tODAY?", "\u3053\u3093\u306b\u3061\u306f\u306f,"}, "\u3053\u3093\u306b\u3061\u306f\u306f,", true)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []string{"", "        ", "   ", "  Grrape   ", "\t", "            ", "   \t", "   "}, "            ", true)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []string{"defghijklmnop", "defghijklHola\u00f6\u00e4r\u0438\u0432\u0435\u0442mnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"}, "defghijklHola\u00f6\u00e4r\u0438\u0432\u0435\u0442mnop", true)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []string{"a", "bb", "ccc", "ddd"}, "ccc", true)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []string{"abc"}, "abc", true)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []string{"x", "y", "z", ""}, "x", true)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []string{"  a  ", "  a  "}, "  a  ", true)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "Bonjour,", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []string{"ccc"}, "ccc", true)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []string{"", "        ", "    \t", "   ", "     ", "\t", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []string{"", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []string{"abc", "defghijklmnop", "Apple", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []string{"iiiiiiiiiiiiiiiiiii", "  a  ", "bb", "ccc", "bb", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []string{"", "\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "         ", true)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []string{"   ", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []string{"", "   ", "   ", "     ", "\t", "   \t"}, "     ", true)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "7777777"}, "10000000000", true)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []string{"   ", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []string{"ccc", "ccc"}, "ccc", true)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []string{"iiiiiiiiiiiiiiiiiii", "Banana", "10000000000", "bb", "ccc", "bb", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []string{"   ", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"}, "10000000000", true)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []string{" ", "   ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "         ", true)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []string{"1", "22", "333", "4444", "555555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"}, "10000000000", true)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []string{"qeeeeeeeeee", "a\u0153bc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []string{"   ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef"}, "         ", true)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Hola, Beeeeeeeeeeonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442"}, "Hello, Hola, Beeeeeeeeeeonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999"}, "999999999", true)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []string{"bb", "ccc"}, "ccc", true)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []string{"abc", "fffffffffff", "Apple", "\u00d8", "qr", "qr", "fffffffffff"}, "fffffffffff", true)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []string{"qeeeeeeeeee", "abc", "qeeeeeeeeee", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []string{"Aplple", "Avocado", "Banana", "Blueberry", "Cherry", "Lemon\u0153", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []string{"aziuabc", "fffffffffff", "Apple", "\u00d8", "qr", "qr", "fffffffffff"}, "fffffffffff", true)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []string{"hello", "chellocc", "ccc", "ccc", "ccc"}, "chellocc", true)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "fffffffffff", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "fffffffffff", true)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []string{"hello", "HOW", "are", "yOu", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "333"}, "10000000000", true)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []string{"", "   ", "   ", "     ", "\t", "   \t", ""}, "     ", true)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []string{" ", "", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "         ", true)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []string{"", "\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         ", " "}, "         ", true)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []string{"   ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "tODAY?"}, "         ", true)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []string{"", "bun\u0103 ziua", "\u25ef\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []string{"", "        ", "    \t", "   ", "     "}, "        ", true)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "333", "4444", "55555", "66666\u00d8", "7777777", "88888888", "999999999", "10000000000", "1", "2"}, "10000000000", true)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []string{"bbccc"}, "bbccc", true)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Applle", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "bb", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []string{"Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []string{"are", "bb", "ccc"}, "are", true)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []string{"\u00df", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []string{"Apple", "MMango", "Avocado", "Blueberry", "Cyherry", "\u25ef\u25ef\u25ef\u25ef", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"}, "Blueberry", true)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "1"}, "999999999", true)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "999999999"}, "999999999", true)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []string{"szgkhWMLx", "zRFADUSNC\u25ef", "JNGmHOkr", "PxKKem", "\u00e6", "qEK", "TyUNzlo", "4444", "NEs", "TSNvGfDd"}, "zRFADUSNC\u25ef", true)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []string{"", "\u25ef\u25ef\u25ef", "  ", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "         ", true)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "ccc", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []string{"szgkhWMLx", "zRFADUSNC\u25ef", "TSNvGfyOuDd", "JNGmHOkr", "PxKKem", "\u00e6", "qEK", "TyUNzlo", "4444", "NEs", "TSNvGfDd", "szgkhWMLx"}, "TSNvGfyOuDd", true)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []string{"", "        ", "     ", "22", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []string{"defghijklmnop", "Apple"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []string{"1", "22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "hhhhhhhhhhhhhhhh122", "4444", "\u25ef", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""}, "hhhhhhhhhhhhhhhh122", true)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "szgkhWMLx", "Kiwi", "Lemon", "Mango", "Orange"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []string{"defghijklmnop", "\u25ef\u25ef\u25ef", "  ", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "defghijklmnop", true)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []string{"  a   "}, "  a   ", true)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []string{"", "Bonjour,", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff"}, "Bonjour,", true)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "        ", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []string{"\u043f\u0440\u0438\u0432\u0435\u0442", "1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "888888888", "55555", "666666", "77777", "88888888", "999999999", "999999999", ""}, "888888888", true)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []string{"chellocc", "ccc", "ccc", "ccc", "ccc"}, "chellocc", true)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "55555         ", "\u25ef\u25ef\u25ef"}, "55555         ", true)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []string{"1", "22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000", "22", "7777777"}, "10000000000", true)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "7777777", "88888888", "999999999", "10000000000", "1", "2"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "333", "4444", "55555", "666666", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []string{"1", "", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999"}, "6Aplple66666", true)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "ccc", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []string{"Apple", "bbccc"}, "Apple", true)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []string{"\u00df", "\u25ef", "\u00df", "\u00d8", "\u0153", "\uf8ff"}, "\u00df", true)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []string{"\u00df", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "szgkhWMLx"}, "szgkhWMLx", true)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []string{"Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Mango", "Avocado"}, "Blueberry", true)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"}, "Blueberry", true)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []string{"defghijklmnop", "kdefghijklmnop", "Apple", "kdefghijklmnop"}, "kdefghijklmnop", true)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []string{"9999\u25ef\u25ef\u25ef\u25ef99999", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"}, "9999\u25ef\u25ef\u25ef\u25ef99999", true)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "Bonjour,", "       ", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "        ", "qr", "tODAY?", "qr", "Bonjour,"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "F", "Grape", "Kiwi", "333", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []string{"\u00df", "\u00f6\u00e4\u00fcchellocc", "\u00df", "\u00d8", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fcchellocc", true)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []string{"  a   ", "  a   "}, "  a   ", true)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []string{"cccc", "ccc", "ccc"}, "cccc", true)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []string{"Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grap\u3053\u3093\u306b\u3061\u306f,", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "qEK", "         ", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []string{"", "        ", "    \t", "   ", "     ", "    \t"}, "        ", true)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []string{"\u00df", "\u25ef", "\u00d8", "\u0153", "\uf8ff"}, "\u00df", true)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []string{"1", "22", "333", "4444", "666666", "7777777", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []string{"   ", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "7777777", "88888888", "99999999", "10000000000", "1", "2", "2", "4444"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "77777", "qr", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []string{"   ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "tODAY?", "tODAY?"}, "         ", true)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []string{"qeeeeeeeeee", "a\u0153bc", "qeeeeHola,eee", "defghijklmnop", "hello", "Bonjour,", "", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []string{"", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", ""}, "6Aplple66666", true)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "bbbbbb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []string{"", "        ", "    \t", "   ", "\t", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []string{"1", "22", "333", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []string{"abc", "dBlueberryefghijklmnop", "", "qr", "Grap\u3053\u3093\u306b\u3061\u306f,"}, "dBlueberryefghijklmnop", true)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "999999999", "Bonjour,", "        ", "qr", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []string{"Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []string{"cccc", "ccKiwic", "ccc", "ccc"}, "ccKiwic", true)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "333", "4444", "55555", "66666\u00d8", "7777777", "88888888", "999999999", "10000000000", "1", "2"}, "10000000000", true)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []string{"bbbbbb", "cccccccc", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Liiiiiiiiiiiiiiiiiiiemon", "Grap\u3053\u3093\u306b\u3061\u306f,", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []string{"\uf8ff6Aplple66666", "\u00df", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff"}, "\uf8ff6Aplple66666", true)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []string{"bbbbbb", "cccccccc", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Liiiiiiiiiiiiiiiiiiiemon", "Grap\u3053\u3093\u306b\u3061\u306f,", "iiiiiiiiiiiiiiiiiiiAvocado", "hhhhhhhhhhhhhhhh", "4444", "hhhhhhhhhhhhhhhh"}, "iiiiiiiiiiiiiiiiiiiAvocado", true)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []string{"Apple", "abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []string{"", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "9999999999", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", ""}, "6Aplple66666", true)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []string{"9999999999", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []string{"Avocado", "Banana", "Blueberry", "ziua", "Duriaccccccccn", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn", "Grape"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []string{"abc", "defghijklmnop", "Apple", " ", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []string{"Apple", "Avocado", "Hello", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Kiwi"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []string{"", "bun\u0103 ziua", " ", "         ", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "\u043f\u0440\u0438\u0432\u0435\u0442,"}, "10000000000", true)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []string{"", "MMango", "     ", "22", "   \t"}, "MMango", true)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []string{"", "        ", "     ", "22", "   \t", ""}, "        ", true)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []string{"ccc", "cc"}, "ccc", true)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []string{"1", "", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", "999999999"}, "6Aplple66666", true)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "Bonjour,", "qeeeeeeeee", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []string{"hello", "HOW", "\U0001f600\U0001f600\U0001f600", "are", "yOu", "DOiNG", "tODAY?"}, "tODAY?", true)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []string{"defghijklmnop", "  ", " ", "\U0001f600\U0001f600\U0001f600", "         ", " "}, "defghijklmnop", true)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []string{"NEs", "iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "bb", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "ccc", "ccc"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []string{"1", "22", "3333", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "666666", "333"}, "10000000000", true)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []string{"Avocado", "Banana", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []string{"", "\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         ", ""}, "         ", true)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Duriaccccccccn"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []string{"aziuabc", "fffffffffff", "Apple", "\u00d8", "qqr", "qr", "fffffffffff", "fffffffffff"}, "fffffffffff", true)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "ccc", "cccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []string{"Apple", "Avocado", "Orangne", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "333", "4444", "55555", "666666", "88888888", "999999999", "10000000000", "88888888"}, "10000000000", true)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "999999999", "\u043f\u0440\u0438\u0432\u0435\u0442,"}, "999999999", true)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440bun\u0103 ziua\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440bun\u0103 ziua\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []string{"abc", "defghijklmnop", "Appple", " ", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "4444"}, "10000000000", true)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []string{"iiiiiiiiiiiiiiiiiii", "Banana", "10000000000", "bb", "ccc", "bb", "bb", "10000000000"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "AvoJNGmHOkrdo", "Avocado"}, "AvoJNGmHOkrdo", true)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []string{"   ", " ", "Appl", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef"}, "         ", true)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []string{"", "Bonjour,", "\u00f6\u00e4\u00fc", "\u00df", "Bonj", "\u00d8", "\u0153", "\uf8ff"}, "Bonjour,", true)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Orange", "Mango", "Avocado"}, "Blueberry", true)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []string{"Apple", "abc", "defghijklmnop", "Bonjour,", "", "hhhhhhhhhhhhhhhh", "Bonjour,", "Bonjour,"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "77771227", "55555", "666666", "77777", "88888888", "999999999"}, "999999999", true)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []string{"", "bun\u0103 ziua", "\u25ef\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "\U0001f600\U0001f600\U0001f600"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "999999999", "Bonjour,", "        ", "qr", "qr", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []string{"a", "        ", "    \t", "   ", "     "}, "        ", true)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []string{"  a  ", "  a  ", "  a  "}, "  a  ", true)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "Bonjour,", "qeeeeeeeee", "Bonjour,", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []string{"", "bun\u0103 ziua", "\u25ef\u25ef\u25ef\u25ef", " ", "\u043f\u0440\u0438NEs\u0432\u0435\u0442", "\U0001f600\U0001f600\U0001f600", "         ", "bun\u0103 ziua"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []string{"Apple"}, "Apple", true)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []string{"55555", "Apple", "bbccc", "bbccc"}, "55555", true)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "Banana"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []string{"iiiiiiiiiiiiiiiiiii", "        ", "10000000000", "bb", "\u25ef", "ccc", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "3333", "4444", "55555", "66666\u00d8", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1", "999999999"}, "10000000000", true)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []string{"defghijklmnop", "  ", " ", "\U0001f600\U0001f600\U0001f600", "         ", " ", "\U0001f600\U0001f600\U0001f600"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []string{"aziuabc", "fffffffffff", "122", "\u00d8", "qqr", "", "qr", "fffffffffff", "fffffffffff", "fffffffffff", "qqr"}, "fffffffffff", true)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "66qeeeeeeeee6666", "333"}, "66qeeeeeeeee6666", true)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []string{"1", "22", "333", "66666Durian6", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "7777777"}, "66666Durian6", true)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\u043f\u0440\u0432\u0435\u0442,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []string{"ccccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "ccc", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "", "4444", "55555", "666666", "77777", "88888888", "999999999", "1"}, "999999999", true)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []string{"22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []string{"", "\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "    \t"}, "    \t", true)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []string{" ", "", " ", "\U0001f600\U0001f600\U0001f600", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "\U0001f600\U0001f600\U0001f600", true)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []string{"1", "22", "333", "4444", "555555", "666666", "7777777", "iiiiiiiiiiiiiiiiiii", "TyUNzlo", "10000000000", "666666", "7777777"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []string{"1", "22", "333", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "9999999999", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []string{"Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grachelloccpe", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb", "bbbbbb"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []string{"   ", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []string{"defghijklmnop", "  ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "Appple", " "}, "defghijklmnop", true)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []string{"c\u00e6ccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "ccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []string{"\u25ef66666\u00d8\u25ef\u25ef", "   ", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?"}, "\u25ef66666\u00d8\u25ef\u25ef", true)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []string{"\u00df", "\u25ef", "\u00df", "\u00df\u00df", "\u00d8", "\uf8ff"}, "\u00df\u00df", true)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,"}, "BonAvoJNGmHOkrdojour,", true)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []string{"MMango", "Durian", "     ", "22", "   \t", "22"}, "MMango", true)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []string{"", "\u25ef\u25ef\u25ef", "\U0001f600\U0001f600\U0001f600", "         ", "", ""}, "         ", true)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []string{"", "        ", "     ", "22", "9999\u25ef\u25ef\u25ef\u25ef99999"}, "9999\u25ef\u25ef\u25ef\u25ef99999", true)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "66qeeehelloeeeeee6666", "333"}, "66qeeehelloeeeeee6666", true)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u044077771227\u0438NEs\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola,H \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u044077771227\u0438NEs\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\u043f\u0440\u0432\u0435\u0442,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\u043f\u0440\u0432\u0435\u0442,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Avocado"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []string{"Or", "  a  ", "bb", "ccc", "bb", "bb", "bb", "bb"}, "  a  ", true)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff", "\u0153"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []string{"Aplple", "Avocado", "Banana", "Blueberry", "Lemon\u0153", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"}, "Blueberry", true)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []string{"", "bun\u0103 ziua", "\u25ef\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         ", " "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []string{"1", "", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", "999999999"}, "6Aplple66666", true)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "GraziGraziuapeuape", "Duriaccccccccn", "Fig", "\u043f\u0440\u0432\u0435\u0442,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "Avocado", "666666", "66qeeehelloeeeeee6666", "333"}, "66qeeehelloeeeeee6666", true)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777", "666666", "1"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []string{"abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "4444", "1"}, "10000000000", true)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []string{"Or", "  a  ", "bb", "ccc", "bb", "bb", "bb", "99999abc", "bb", "bb"}, "99999abc", true)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff", "\u0153", "\u0153"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff", ""}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []string{"         ", "", "        ", "    \t", "   ", "     ", "\t", "   \t"}, "         ", true)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "7777777", "88888888", "99999999", "10000000000", "\u043f\u0440qeeeeeeeee\u0438\u0432\u0435\u0442,", "1", "2", "2", "4444"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6\u25ef", "\u0153", "\uf8ff", "\u00d8"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "Banan"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "F", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"}, "Blueberry", true)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []string{"9999999999", "1", "22", "333", "4444", "55555", "4", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []string{"Appl", "Avocado", "cccccccc", "Banana", "Cyherry", "Blueberr\u043f\u0440\u0438\u0432\u0435\u0442y", "Duriaccccccccn", "Grachelloccpe", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Blueberr\u043f\u0440\u0438\u0432\u0435\u0442y", true)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []string{"9999999999", "1", "22", "333", "4444", "4", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []string{"44", "1", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "55555", "6Aplple66666", "77777", "999999999", "999999999", "6Aplple66666"}, "6Aplple66666", true)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []string{"ccccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "888888888", "ccc", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []string{"abc", "defghijklmnop", "Bonjour,", "", "qeeeeHola,eee", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Appple", "Bonjour,", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []string{"Hola,H", "1", "22", "333", "4444", "555555", "666666", "7777777", "88888888", "\u00df", "bbccc", "666666", "555555"}, "88888888", true)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "333", "4444", "55555", "66666\u00d8", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1"}, "10000000000", true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []string{"  a  ", "bb", "ccc", "bb", "bb", "bb", "bb"}, "  a  ", true)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Mango"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyhry", "Durian", "fffffffffff", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Blueberry"}, "fffffffffff", true)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "DuriaccccccccnHello,", "Duriaccccccccn", "Fig", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "DuriaccccccccnHello,", true)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "iiiiiiiiiiiiiii", "10000000000", "bb", "\u25ef", "ccc", "bb", "bb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []string{"tODAY?", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []string{"are", "bb", "cccc", "ccc"}, "cccc", true)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []string{"are", "", "Bonjour,", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "Graziuape", "\uf8ff"}, "Graziuape", true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []string{"Apple", "Avocao", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"}, "Blueberry", true)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []string{"44", "qeeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "qr", "Bonjour,"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,", "qr"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\u25ef", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""}, "hhhhhhhhhhhhhhhh122", true)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []string{"cccc", "ccKiwic", "ccc"}, "ccKiwic", true)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []string{"   ", "bun\u0103 ziua", " ", "   ", "         ", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []string{"  a  ", "bb", "ccc", "  a  ", "bb"}, "  a  ", true)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []string{"ccccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "ccc", "ccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []string{"", "        ", "   ", "     ", "\t"}, "        ", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "hhhhhhhhhhhhhhhh122", "44444", "\u25ef", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", "", "77777"}, "hhhhhhhhhhhhhhhh122", true)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "iiiiiiiiiiiiiii", "10000000000", "bb", "\u25ef", "ccc", "bb", "b"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []string{" ", "   ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", " "}, "         ", true)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []string{"DOiNG", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "55555         ", "\u25ef\u25ef\u25ef"}, "55555         ", true)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []string{"1", "22", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"}, "10000000000", true)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []string{"  a  ", "bb", "ccc", "bb", "bb", "bb"}, "  a  ", true)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []string{"", "Bonjour,", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff", "\u00d8"}, "Bonjour,", true)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []string{"qeeeeeeeeee", "abc", "BonAvoJNGmH,Okrdojour,", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,", "qeeeeeeeeee"}, "BonAvoJNGmH,Okrdojour,", true)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []string{"defghijklmnop", "  ", " ", "\U0001f600\U0001f600\U0001f600", "         "}, "defghijklmnop", true)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "77771227", "55555", "666666", "77777", "88888888"}, "77771227", true)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []string{"cccc", "TSNvGfDd", "ccKiwic", "ccc"}, "TSNvGfDd", true)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []string{"1", "22", "333", "77777", "4444", "666666", "777a\u0153bc777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []string{"    ", "bun\u0103 ziua", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []string{"", "Bonjour,", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153"}, "Bonjour,", true)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []string{"aaaa", "bbbbbb", "ccccccccc", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "bbbbbb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []string{"", "bun\u0103 ziua", "\u25ef\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "55555", "         ", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []string{"Apple", "abc", "defghijklmnop", "Bonjour,", "", "Bonjour,", "Bonjour,"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []string{"1", "22", "333", "4444", "55555", "666666", "7777b777", "88888888", "999999999", "10000000000", "666666", "333", "1"}, "10000000000", true)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []string{"ccccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "888888888", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []string{"1", "", "\u043f\u0440\u0432\u0435\u0442,", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "4444", "iiiiiiiiiiiiiiiiiiiAvocado", "6Aplple66666", "77777", "88888888", " 999999999", "999999999", "999999999"}, "iiiiiiiiiiiiiiiiiiiAvocado", true)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []string{"qeeeeeeeeee", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []string{"1", "9999999999", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\u25ef", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""}, "hhhhhhhhhhhhhhhh122", true)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []string{"", "BonjourDuriaccccccccn,", "bun\u0103 ziua", " ", "         ", "\u25ef\u25ef\u25ef"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []string{"1", "\u043f\u0440\u0438\u0432\u0442\u0435\u0442,", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "4444", "1"}, "10000000000", true)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []string{"   ", "bun\u0103 ziua", " ", "   ", " a", "         ", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "333", "4444", "55555", "66666\u00d8", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1", "7777777"}, "10000000000", true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "Mango", "Orange"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []string{"55", "Apple", "bbccc", "bbccc"}, "Apple", true)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"}, "Blueberry", true)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []string{"Or", "  a  ", "bb", "ccc", "bb", "bb", "Beeeeeeeeeeonjour,", "bb"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []string{"Apple", "MMango", "Avocado", "Banana", "Cyherry", "Duriaccccccccn", "Fig", "\u043f\u0440\u0432\u0435\u0442,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "11", "88888888", "7777777"}, "88888888", true)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []string{"   ", "bun\u0103 ziua", " ", "       ", " a", "         ", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "22", "33", "444", "66qeeeeeeeee6666", "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "7777777", "88888888", "99999999", "10000000000", "1", "2", "2", "4444"}, "Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u00e6", "\u0153", "\uf8ff", "\u00f6\u00e4\u00fc"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []string{"Or", "  a  ", "ccc", "bb", "bb", "99999999", "bb"}, "99999999", true)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "bbCherry"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []string{"Avocado", "Banan\u043f\u0440\u0432\u0435\u0442,a", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []string{"Avocado", "Banan\u043f\u0440\u0432\u0435\u0442,a", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre", "Banan\u043f\u0440\u0432\u0435\u0442,a"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777", "666666", "7755777", "1", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []string{"Apple", "Avocado", "Blueberry", "Durian", "\u25ef\u25ef\u25ef\u25ef", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"}, "Blueberry", true)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []string{"1", "\u043f\u0440\u0438\u0432\u0435\u0442,", "122", "333", "4444", "11", "55555", "666666", "   ", "7777777", "88888888", "999999999", "10000000000", "\u043f\u0440\u0438\u0432\u0435\u0442,"}, "10000000000", true)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []string{"22", "333", "\u043f\u0440bun\u0103", "666666", "7777777", "88888888", "999999999", "10000000000", "88888888"}, "10000000000", true)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "GraziGraziuapeuape", "Duriaccccccccn", "Fig", "\u043f\u0440\u0432\u0435\u0442,", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana", "Avocado"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []string{"", "\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "   ", "", ""}, "\u25ef\u25ef\u25ef", true)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []string{"qeeeeeeeeeee", "qeeeeeeeeee", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "Mango", "Orange", "44Orange"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", " a", "10000000000", "22", "7777777"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb", "bbbbbb", "eeeeeeeeee"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []string{"cccc", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440bun\u0103 ziua\u0432\u0435\u0442", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola, \u043f\u0440bun\u0103 ziua\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Orange", "Mango", "Avocado", "Cyherry"}, "Blueberry", true)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "\U0001f600\U0001f600\U0001f600", "iiiiiiiiiiiiiiiiiii", "bbbbbbb", "eeeeeeeeee"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []string{"abc", "defghijklmnop", " ", "qr", " "}, "defghijklmnop", true)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Kiwi", "Applle", "Lemon", "Mango", "Orange", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []string{"", "bun\u0103 ziua", " ", "         ", "\u25ef\u25ef\u25ef", " "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []string{"  a    "}, "  a    ", true)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []string{"  a  ", "bb", "ccc", "kdefghijklmnop", "  a  ", "bb"}, "kdefghijklmnop", true)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []string{"\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "cccc", "ccc", "ccc", "ccc"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []string{"cccc", "ccKiwic", "ccc", "ccc", "ccc"}, "ccKiwic", true)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []string{"defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []string{"6666666", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "11", "88888888", "7777777"}, "88888888", true)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []string{"Aplple", "Avocado", "Banana", "Blueberry", "Cherry", "Lemon\u0153", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Grape"}, "Blueberry", true)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []string{"tODAY?", "\uf8ff6Aplple66666", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []string{"", "MMango", "     ", "22", ""}, "MMango", true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []string{"Apple", "bbccc", "bbccc", "bbccc"}, "Apple", true)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []string{"1", "9999999999", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "hhHello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u044077771227\u0438NEs\u0432\u0435\u0442hhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\u25ef", "999999bbbbbb999", "666666", "77777", "88888888", "999999999"}, "hhHello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u044077771227\u0438NEs\u0432\u0435\u0442hhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []string{"qeeeeeeeeee", "a\u0153bc", "qeeeeHola,eee", "         qr", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"}, "qeeeeHola,eee", true)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []string{"\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "    \t"}, "    \t", true)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []string{" ", "", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u043f\u0440\u0438\u0432\u0435\u0442,", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", "\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef"}, "         ", true)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u25ef", "ccc", "bb", "bbb"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []string{" ", "   ", "  ", "         ", "\u25ef\u25ef\u25ef", "\u25ef", "\u25ef\u25ef\u25ef", "\u25ef\u25ef\u25ef", " "}, "         ", true)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []string{"iiiiiiiiiiiiiiiiiii", "Mango", "Appple", "10000000000", "bb", "\u25ef", "ccc", "bbCherry"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []string{"Hello, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442555555", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello", "\u0eaa\u0eb0\u0e9a\u0eb2\u0e8d\u0e94\u0eb5, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438\u0432\u0435\u0442"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442555555", true)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []string{"qeeeeeeeeee", "abc", "BonAvoJNGmH,Okrdojour,", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOFkrdojour,", "qeeeeeeeeee", "qeeeeeeeeee"}, "BonAvoJNGmH,Okrdojour,", true)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []string{"", "bun\u0103 ziua", "", "\u25ef\u25ef\u25ef\u25ef", " ", "\U0001f600\U0001f600\U0001f600", "         ", " "}, "bun\u0103 ziua", true)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []string{"Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "ggggggggggggg"}, "Liiiiiiiiiiiiiiiiiiiemon", true)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []string{"Durian", "ccc"}, "Durian", true)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []string{"abc", "defghijklmnop", "Bonjour,", "", "BonjourDuriaccccccccn,", "qeeeeHola,eee", "Bonjour,"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []string{"ziua", "  a  ", "bb", "ccc", "bb", "bb", "Beeeeeeeeeeonjour,", "bb"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado", "Mango"}, "Blueberry", true)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []string{"1", "22", "333", "4444", "55555", "666666", "7777777", "66Avocao", "88888888", "aaaa", "10000000000", "666666", "66qeeehelloeeeeee6666", "333"}, "66qeeehelloeeeeee6666", true)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []string{"Apple", "Avocado", "Orangne", "Banana", "Blueberry", "qeeeeeeeee", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn", "Kiwi"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []string{"22", "333", "44444", "555555", "666666", "7777777", "88888888", "999999999", "666666"}, "999999999", true)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []string{"Avocado", "Banan\u043f\u0440\u0432\u0435\u0442,a", "Avocado", "NDOiNG", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cyhry", "Durian", "fffffffffff", "Grape", "Kiwi", "Lemon", "Mango", "Oranege", "Blueberry"}, "fffffffffff", true)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []string{"", "    \t", "   ", "     ", "\t", "   \t"}, "    \t", true)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []string{"   ", " ", "\U0001f600\U0001f600\U0001f600", "         ", "\u25ef\u25ef\u25ef", "tODAY?", "\U0001f600\U0001f600\U0001f600", "\u25ef\u25ef\u25ef", "tODAY?"}, "         ", true)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []string{"ziua", "  a  ", "bb", "ccc", "bb", "bb", "B9999999999eeeeeeonjour,", "bb"}, "B9999999999eeeeeeonjour,", true)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "9999\u25ef\u25ef\u25ef\u25ef99999", "7777777", "666666", "1"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []string{"1", "\u043f\u0440\u0438\u0432\u0442\u0435\u0442,", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "44444", "4444", "1", "7777777"}, "10000000000", true)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []string{"", "\u00f6\u00e4\u00fc", "\u00df", "\u00d8", "\u0153", "\uf8ff", "", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []string{"qeeeeeeeeee", "defghijklmnop", "", "qr", "qr", "defghijklmnop"}, "defghijklmnop", true)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []string{"1", "", "\u043f\u0440\u0438\u0432\u0435\u0442,", "", "4444", "55555", "666666", "77777", "88888888", "999999999", "1", "88888888"}, "999999999", true)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []string{"", "        ", "    \t", "   ", "\t55", "\t", "   \t"}, "        ", true)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []string{"Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u044077771227\u0438NEs\u0432\u0435\u0442", "\u3053\u3093\u306b\u3061\u306f, Bonjour,u Hello, Hola,H \u043f\u0440\u0438\u0432\u0435\u0442", "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u0440\u0438NEs\u0432\u0435\u0442", "\u043f\u0440\u0438\u0432\u0435\u0442, Hola, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hello"}, "Hello, Bonjour, \u3053\u3093\u306b\u3061\u306f, Hola, \u043f\u044077771227\u0438NEs\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []string{"", "\u00f6\u00e4\u00fc", "", "\u00d8", "\u0153", "\uf8ff", "", "\u0153", "\uf8ff"}, "\u00f6\u00e4\u00fc", true)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []string{"qeeeeeeeeee", "abc", "qeeeeHola,eee", "Beeeeeeeeeeonjour,", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,"}, "BonAvoJNGmHOkrdojour,", true)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []string{"Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Cyhry", "Kiwi", "Lemon", "Mango", "Orange", "Avocado", "Mango"}, "Blueberry", true)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []string{"iiiiiiiiiiiiiiiiiii", "  a  ", "bb", "ccc", "bb", "bb", "ccc"}, "iiiiiiiiiiiiiiiiiii", true)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []string{"\uf8ff6Aplple66666", "\u00df", "\u00f6\u00e4\u00fc", "\u00d8", "\u0153", "\uf8ff"}, "\uf8ff6Aplple66666", true)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []string{"", " ", "         ", "\u25ef\u25ef\u25ef"}, "         ", true)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []string{"Apple", "abc", "defghijklmnop", "Bonjour,", "hhhhhhhhhhhhhhhh", "Bonjour,", "Bonjour,"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []string{"are", "bb", "ccc", "ccc"}, "are", true)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []string{"", "\u25ef\u25ef\u25ef", "bun\u0103 ziua", " ", "\U0001f600\U0001f600\U0001f600", "55555         "}, "55555         ", true)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []string{"Avocado", "Banana", "Blueberry", "ziua", "Duriaccccccccn", "Avocadqro", "Grape", "Kiwi", "DOiNG", "55555", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn", "Grape"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []string{"Hello", "dBlueberryefghijklmnop", "", "qr", "Grap\u3053\u3093\u306b\u3061\u306f,"}, "dBlueberryefghijklmnop", true)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []string{"Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"}, "Duriaccccccccn", true)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []string{"Apple", "Appple", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "Mango", "Orange", "44Orange", "Durian"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []string{"qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "DOiNG", "Bonjour,"}, "BonjourDuriaccccccccn,", true)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []string{"aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh"}, "hhhhhhhhhhhhhhhh", true)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []string{"Apple", "Avocado", "Banana", "555555", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "bQYg", "Kiwi", "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", "Mango", "Orange", "44Orange"}, "\u3053\u3093\u306b\u3061\u306f, Bonjour, Hello, Hola, \u043f\u0440\u0438\u0432\u0435\u0442", true)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []string{"22", "33         3", "44444", "666666", "7777777", "88888888", "999999999", "666666"}, "33         3", true)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []string{"1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "666666", "1"}, "Beeeeeeeeeeonjour,", true)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []string{"ccfffffffffff", "  a  ", "bb", "ccc", "kdefghijklmnop", "  a  ", "bb"}, "kdefghijklmnop", true)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
}
