package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, txt string, expected any) {
	t.Helper()
	result := SplitWords(txt)
	ok := false
	switch want := expected.(type) {
	case []string:
		got, isWords := result.([]string)
		ok = isWords && slices.Equal(got, want)
	case int:
		got, isCount := result.(int)
		ok = isCount && got == want
	}
	if !ok {
		t.Fatalf("case %d: SplitWords(%q) = %#v, expected %#v", c, txt, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Hello world!", []string{"Hello", "world!"})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "Hello,world!", []string{"Hello", "world!"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "Hello world,!", []string{"Hello", "world,!"})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "Hello,Hello,world !", []string{"Hello,Hello,world", "!"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "abcdef", int(3))
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "aaabb", int(2))
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "aaaBb", int(1))
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "", int(0))
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "Hello?", int(2))
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "abc deg", []string{"abc", "deg"})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "aaa,bbb", []string{"aaa", "bbb"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "Hello World!", []string{"Hello", "World!"})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "123,456", []string{"123", "456"})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "abc123", int(1))
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "Hello , world !", []string{"Hello", ",", "world", "!"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "apple, banana, orange, grapefruit", []string{"apple,", "banana,", "orange,", "grapefruit"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "1234", int(0))
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "HELLO WORLD", []string{"HELLO", "WORLD"})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "aabc123", int(1))
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "Hellabc123o , world !", []string{"Hellabc123o", ",", "world", "!"})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "HELLOHELLO WORLD WOORLD", []string{"HELLOHELLO", "WORLD", "WOORLD"})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "g", int(0))
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "aaabc123", int(1))
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "Hello ,Hello? world !", []string{"Hello", ",Hello?", "world", "!"})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "Hello dWorlld!", []string{"Hello", "dWorlld!"})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "Hello WdWorlld!", []string{"Hello", "WdWorlld!"})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "abc de", []string{"abc", "de"})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "aabc123Hello World!", []string{"aabc123Hello", "World!"})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "abcd de", []string{"abcd", "de"})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "2aaabc123", int(1))
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "abcHELLOHELLO WOORLD WOORLD de", []string{"abcHELLOHELLO", "WOORLD", "WOORLD", "de"})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "abcHello World! deg", []string{"abcHello", "World!", "deg"})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "NDcwhK", int(1))
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "abca123", int(1))
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "abcHELLOHELLO WRLD de", []string{"abcHELLOHELLO", "WRLD", "de"})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "Helalabc123o , world !", []string{"Helalabc123o", ",", "world", "!"})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "dabcd de", []string{"dabcd", "de"})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "ab cd deg", []string{"ab", "cd", "deg"})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "abcHELLOHELLO WRabcHELLOHELLO WOORLD WOORLD deLD de", []string{"abcHELLOHELLO", "WRabcHELLOHELLO", "WOORLD", "WOORLD", "deLD", "de"})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "NDcwK", int(0))
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "Hello ,Hello? rld !", []string{"Hello", ",Hello?", "rld", "!"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "Hello , world Hello , world !!", []string{"Hello", ",", "world", "Hello", ",", "world", "!!"})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "Helalabc123o , bworld !", []string{"Helalabc123o", ",", "bworld", "!"})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "HELLOHello , world !HELLO WORLD WOOLRLD", []string{"HELLOHello", ",", "world", "!HELLO", "WORLD", "WOOLRLD"})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "abcabc a123", []string{"abcabc", "a123"})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "abcHello , deworabcd dded a123", []string{"abcHello", ",", "deworabcd", "dded", "a123"})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "Hello ,Helaabc123lo? rld  !", []string{"Hello", ",Helaabc123lo?", "rld", "!"})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "ababc123", int(2))
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "12344", int(0))
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "H!ello WdWorlld!", []string{"H!ello", "WdWorlld!"})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "Heab cd deglled 1234", []string{"Heab", "cd", "deglled", "1234"})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "aaabc123aabc123Hello World!", []string{"aaabc123aabc123Hello", "World!"})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "dabcd aaabc123aabc123Hello World!e", []string{"dabcd", "aaabc123aabc123Hello", "World!e"})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "oHelldHelled !", []string{"oHelldHelled", "!"})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "abc g", []string{"abc", "g"})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "Hello ,Hello? rlaabc123c d !", []string{"Hello", ",Hello?", "rlaabc123c", "d", "!"})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "abcHELLOHELLO WRLLD dee", []string{"abcHELLOHELLO", "WRLLD", "dee"})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "abce deg", []string{"abce", "deg"})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "Hello , worHelled ld !", []string{"Hello", ",", "worHelled", "ld", "!"})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "aaa3bc123", int(1))
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "Helalabc123o , bworldNDcwhK!", []string{"Helalabc123o", ",", "bworldNDcwhK!"})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "aabc12abc1233", int(2))
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "ab cd degab cd deg", []string{"ab", "cd", "degab", "cd", "deg"})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "Hello , world HellHello , eworabcd deHello2aaabc123 , world !d o , world !!", []string{"Hello", ",", "world", "HellHello", ",", "eworabcd", "deHello2aaabc123", ",", "world", "!d", "o", ",", "world", "!!"})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "ab cdg deg", []string{"ab", "cdg", "deg"})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "aObcLHELLOHELLO WRLD de", []string{"aObcLHELLOHELLO", "WRLD", "de"})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "aObcLHELLOHELLOHELLO WORLD WOORLDHELLO WRLD de", []string{"aObcLHELLOHELLOHELLO", "WORLD", "WOORLDHELLO", "WRLD", "de"})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "HelloHello ,Helaabc123lo? rld  ! ,Hello? world Hello ,Hello? rlaabc123c d !!", []string{"HelloHello", ",Helaabc123lo?", "rld", "!", ",Hello?", "world", "Hello", ",Hello?", "rlaabc123c", "d", "!!"})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "Heab cabcHello World! degd deglled 1234", []string{"Heab", "cabcHello", "World!", "degd", "deglled", "1234"})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "14", int(0))
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "zAMobwxrx", int(5))
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "HHelblo ,Helaabc123lo? rl", []string{"HHelblo", ",Helaabc123lo?", "rl"})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "HELLOD", int(0))
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "ab cd cdeg", []string{"ab", "cd", "cdeg"})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "abcHello Worlld! deg", []string{"abcHello", "Worlld!", "deg"})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "abcHello , deworabcd dHello , worHelled ld !ded a123", []string{"abcHello", ",", "deworabcd", "dHello", ",", "worHelled", "ld", "!ded", "a123"})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "ab cdg deg12344", []string{"ab", "cdg", "deg12344"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "gg", int(0))
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "aaa,bb", []string{"aaa", "bb"})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "Hello , woapple, banana, orange, grapefruitrld Hello , world !!", []string{"Hello", ",", "woapple,", "banana,", "orange,", "grapefruitrld", "Hello", ",", "world", "!!"})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "zAMorx", int(3))
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "Hello , world HellHello ,d !d o , world !!", []string{"Hello", ",", "world", "HellHello", ",d", "!d", "o", ",", "world", "!!"})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "HOHello , world !HELLO WORLD WOOLRLD", []string{"HOHello", ",", "world", "!HELLO", "WORLD", "WOOLRLD"})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "NHello , world Hello , world !!DcwhK", []string{"NHello", ",", "world", "Hello", ",", "world", "!!DcwhK"})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "Hello ,Hello? waaa,bborld !", []string{"Hello", ",Hello?", "waaa,bborld", "!"})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "HHelblo ,Helaabc123lo? rlabcHello Worlld! deg", []string{"HHelblo", ",Helaabc123lo?", "rlabcHello", "Worlld!", "deg"})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "Hello , w orld Hello , world !!", []string{"Hello", ",", "w", "orld", "Hello", ",", "world", "!!"})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "aObcLOHELLO HELLOHELLO WORLD WOORLDHELLO WRLaabc123D de", []string{"aObcLOHELLO", "HELLOHELLO", "WORLD", "WOORLDHELLO", "WRLaabc123D", "de"})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "oHeHlldHelled !", []string{"oHeHlldHelled", "!"})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "dabcd aaabc123aabab cdg deg12344c123Hello World!e", []string{"dabcd", "aaabc123aabab", "cdg", "deg12344c123Hello", "World!e"})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "aaab cdg deg12344a,bbb", []string{"aaab", "cdg", "deg12344a,bbb"})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "NDcwhwK", int(1))
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "ab ecd degab cd deg", []string{"ab", "ecd", "degab", "cd", "deg"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "Testing with spaces, commas and odd-order lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spaces,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "Testing error handling when None is passed as the input parameter", []string{"Testing", "error", "handling", "when", "None", "is", "passed", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "This text contains no whitespaces but has commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "This also has no whitespaces, but only has commas like, this, and, that, so we should split on commas", []string{"This", "also", "has", "no", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "A normal sentence with whitespaces and no commas", []string{"A", "normal", "sentence", "with", "whitespaces", "and", "no", "commas"})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "ABCDEFG", int(0))
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "k", int(0))
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "A normal sentence with whitespaces and noommas", []string{"A", "normal", "sentence", "with", "whitespaces", "and", "noommas"})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "should", int(3))
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "eZWOsSCmTx", int(1))
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "so", int(0))
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "Testing erros the input parameter", []string{"Testing", "erros", "the", "input", "parameter"})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "supercalifragilisticexpialidocious64", int(11))
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "kk", int(0))
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "wOWbbX", int(2))
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "normal", int(3))
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "v!mll!d", int(4))
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "handling", int(5))
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "only", int(2))
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "supercalifragilisticexpiali12345,67890cious", []string{"supercalifragilisticexpiali12345", "67890cious"})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "like", int(1))
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "errsos", int(2))
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "Testing with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-order lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spacsupercalifragilisticexpiali12345,67890ciouses,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "A mix of spaces and commas like this,should split as,words,and numbersthhis, like 12345,678900", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbersthhis,", "like", "12345,678900"})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "A mix of antidisestatheblishmentarianism,0", []string{"A", "mix", "of", "antidisestatheblishmentarianism,0"})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "A mix of spaces and commas like this,should split as,word s,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "A mix of spaces and commas like thids,should split as,word s,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "thids,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "commas,a", []string{"commas", "a"})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "as,words,,a", []string{"as", "words", "a"})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "trrf.vph", int(7))
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "this,should", []string{"this", "should"})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "sentence", int(3))
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "such", int(1))
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "None", int(1))
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "jp", int(2))
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccificateion, supercalifragilisticexpialidolcious", []string{"A", "nice", "luist", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccificateion,", "supercalifragilisticexpialidolcious"})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "jpnormal", int(5))
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "A mix of spacesk and commas like this,should split as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spacesk", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "of", int(1))
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "A normal sentence with whitespacpes and noommas", []string{"A", "normal", "sentence", "with", "whitespacpes", "and", "noommas"})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "onlyed!vhllxblxyqv", int(12))
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,k", []string{"dz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "k"})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsiilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "Testing", int(2))
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "text", int(3))
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "supercalifragilisticexpiali12345,67890ciousA normal sentence with whitespaces and noommas", []string{"supercalifragilisticexpiali12345,67890ciousA", "normal", "sentence", "with", "whitespaces", "and", "noommas"})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "A mix of spacesk and cohould split as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "o", int(0))
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "seisntence", int(3))
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "commas", int(0))
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "A", int(0))
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "aUTtCDfe", int(2))
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "Tesrameter", int(3))
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "onlyedjp!vhllxblxyqv", int(14))
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "jwzfxwpfxyqkiaUTtCDfe", int(9))
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "normabitl", int(5))
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "pniceasssantidisestatheblishmentarianism,0ed", []string{"pniceasssantidisestatheblishmentarianism", "0ed"})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "A normal sentences with whitespaces and noommas", []string{"A", "normal", "sentences", "with", "whitespaces", "and", "noommas"})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "Sep", int(1))
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "supercalifragilisticexpiali1esd;2345,67890cious", []string{"supercalifragilisticexpiali1esd;2345", "67890cious"})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "aUTtCaeDfe", int(2))
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "aalalsoso", int(2))
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "whitespacpes", int(4))
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "with", int(2))
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "ek!m,rkk", []string{"ek!m", "rkk"})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "onlyed!lowercasevhllxblxyqv", int(14))
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "A mix of spacesk and cohould split as,words,and numbers,67890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers,67890"})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "A nice list of words lipneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "lipneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "spaces", int(1))
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "on", int(1))
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "llike", int(2))
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "supercalifragilistiicexpiali1esd;2345,67890cious", []string{"supercalifragilistiicexpiali1esd;2345", "67890cious"})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "passed", int(2))
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "sentences", int(3))
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "A nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "A normal sentence w3.9.7ith whitespaces and noommas", []string{"A", "normal", "sentence", "w3.9.7ith", "whitespaces", "and", "noommas"})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,commasing", []string{"hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasing"})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "bA", int(1))
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "A niA normal sentence with whitespaces and noommasce list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "niA", "normal", "sentence", "with", "whitespaces", "and", "noommasce", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "noommas", int(1))
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "luiist", int(2))
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "hjklpzryebaproyqtmq.", int(10))
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "sh(defaultas,words,and,oulsupercalifragilisticexpiali1esd;2345,67890ciousd", []string{"sh(defaultas", "words", "and", "oulsupercalifragilisticexpiali1esd;2345", "67890ciousd"})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "hsUoS", int(1))
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "input", int(3))
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "A normal hsUoSsentence with whitespacpes and noommas", []string{"A", "normal", "hsUoSsentence", "with", "whitespacpes", "and", "noommas"})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "noommasce", int(1))
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "A mix of spacesk and cohould split as,words,and numbers,67890th", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers,67890th"})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "sspaces", int(1))
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "Testing error handling when None is prassed as the input parameter", []string{"Testing", "error", "handling", "when", "None", "is", "prassed", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "also", int(1))
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbersthhis, \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbersthhis,"})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "A normal sentence with whtitespaces and no commas", []string{"A", "normal", "sentence", "with", "whtitespaces", "and", "no", "commas"})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "mix", int(1))
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "A mix of spacesk and cohould split as,words,and numbers,u67890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,and", "numbers,u67890"})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "iunput", int(3))
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "A mix of spacesk and cohould split as,hjklpwords,and numbers,67890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,67890"})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "oweA", int(0))
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890text", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890text"})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.191v6 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.191v6", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "mplizuvx;pz", int(7))
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "supercalifragilisticexpialidolcious", int(12))
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "GSG", int(0))
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "es", int(0))
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "A nice list of words like antidisestabclishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestabclishmentarianism,", "pneumonoultramicroscopicsiilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "A mix of spacesk and cohould split as,hjklpwords,and numbers,6A normal sentence with whtitespaces and no commas7890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,6A", "normal", "sentence", "with", "whtitespaces", "and", "no", "commas7890"})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "supercalifragilisticexpialidocus64", int(11))
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "Nonee!m,r", []string{"Nonee!m", "r"})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "supercalifragilisticexpiali1esd;2345,67890cioubits", []string{"supercalifragilisticexpiali1esd;2345", "67890cioubits"})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "antThis", int(3))
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "no", int(1))
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "A mix of spaces and commas like this,shoulld split as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "(AMD64)supercalifragilisticexpiali1esd;2345,67890cioubits]", []string{"(AMD64)supercalifragilisticexpiali1esd;2345", "67890cioubits]"})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "sentencne", int(4))
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "aalso", int(1))
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "d", int(1))
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "onlyedjp!vspacesxblxyqv", int(12))
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "26", int(0))
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "As mix of antidisestatheblishmentarianism,0", []string{"As", "mix", "of", "antidisestatheblishmentarianism,0"})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "floccinaucinihilipilificateion,p", []string{"floccinaucinihilipilificateion", "p"})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,phanhdlAidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,phanhdlAidocious"})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "wen", int(1))
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "This text contains no whitespaces but has commas,a period, and  odd-orspacesc,der lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-orspacesc,der", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "antidisestatheblishmentarianism,0", []string{"antidisestatheblishmentarianism", "0"})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "lowercasek", int(2))
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "luist", int(2))
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidthxdkazwhvui,ocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidthxdkazwhvui,ocious"})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "spacesc,supercalifragilisticexpialidocious", []string{"spacesc", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "floccinaucinihiilion,p", []string{"floccinaucinihiilion", "p"})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "A mix of spaces and commas like this,shoulld split as,words,ers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,ers", "like", "12345,67890"})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateion,phanhdlAidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonousltramicroscopicsilicovolcanoconsniosis,", "floccinaucinihilipilificateion,phanhdlAidocious"})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "A mix of spaces and commas like this,should split as,words,and n,umbersthhis, like 12345,678900", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "n,umbersthhis,", "like", "12345,678900"})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "noommamms", int(1))
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "eA", int(0))
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "niA", int(1))
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "jwzfxwpfxyqkiaUTtCkDfe", int(9))
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "A mix of spacesk and cohould split as,ds,and numbers,6A normal sentence with whtitespaces and no commas7890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "normal", "sentence", "with", "whtitespaces", "and", "no", "commas7890"})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "08:14:53)", int(0))
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "jgKFmqluVX", int(2))
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "anti", int(2))
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "jnormal", int(4))
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "ants", int(2))
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "comA normal hsUoSsentence with whitespacpes and noommasmas,a", []string{"comA", "normal", "hsUoSsentence", "with", "whitespacpes", "and", "noommasmas,a"})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "As", int(0))
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "onlyed!vhllxblxycomA normal hsUoSsentence with whitespacpes and noommasmas,aqvv", []string{"onlyed!vhllxblxycomA", "normal", "hsUoSsentence", "with", "whitespacpes", "and", "noommasmas,aqvv"})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "sentencnne", int(5))
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "Testing error handling when None is prasseed as the input parasentencnnemeter", []string{"Testing", "error", "handling", "when", "None", "is", "prasseed", "as", "the", "input", "parasentencnnemeter"})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasing", []string{"hanhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasing"})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "A nice list of words laucinihilipilificateion, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "laucinihilipilificateion,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "hanhdlA normilal sentence with whitespaces and no floccinaucinihilipilificateion,commasing", []string{"hanhdlA", "normilal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasing"})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "we", int(0))
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "aUTtCDe", int(1))
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "fFQFb", int(2))
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "supercalifragilisticexpi ali12345,67890ciousA normal sentence with whitespaces and noommas", []string{"supercalifragilisticexpi", "ali12345,67890ciousA", "normal", "sentence", "with", "whitespaces", "and", "noommas"})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "commasA mix of spaces and commas like this,shoulld split as,words,ers like 12345,67890,a", []string{"commasA", "mix", "of", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,ers", "like", "12345,67890,a"})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "tetxt", int(4))
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "wiiwth", int(2))
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "aajwzfxwpfxyqkiaUTtCDfelso", int(10))
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "andTesting with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-order lowercase letters like a, bdf, hjklp", []string{"andTesting", "with", "spacsupercalifragilisticexpiali12345,67890ciouses,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "luiiust", int(2))
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "nlbormal", int(5))
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "parameter", int(4))
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "noommamsms", int(1))
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "antidianism,0", []string{"antidianism", "0"})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "words", int(2))
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "antidim,0", []string{"antidim", "0"})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "o3.9.7nTesrameterly", int(5))
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "[MSC", int(0))
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "08:1:53)", int(0))
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "this,ishouldno", []string{"this", "ishouldno"})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "normaaal", int(3))
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingf", []string{"hanhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingf"})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "v!mll!md", int(4))
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "whtitespaces", int(4))
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "A nice list of words like antidisestablishmentarianism, pneumonoultr amicroscopicsilicovolcanoconsiosis, floificateion,phanhdlAidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultr", "amicroscopicsilicovolcanoconsiosis,", "floificateion,phanhdlAidocious"})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosing", []string{"hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,cosing"})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "A nice list of words laucinihilipilificateion, supercalifragilisiticexpialidocious", []string{"A", "nice", "list", "of", "words", "laucinihilipilificateion,", "supercalifragilisiticexpialidocious"})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "sentencesas,words,and", []string{"sentencesas", "words", "and"})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "(AMD64)supercalifragilisticexpiali1esd;2345,67x890cioubits]", []string{"(AMD64)supercalifragilisticexpiali1esd;2345", "67x890cioubits]"})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "supercalifragilisticexpiali12345,67890ciousA", []string{"supercalifragilisticexpiali12345", "67890ciousA"})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "ttetxt", int(5))
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "floccinaucinihilnipilificateion,commasing", []string{"floccinaucinihilnipilificateion", "commasing"})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "aUTtCaeDf12345,6antThis7890texte", []string{"aUTtCaeDf12345", "6antThis7890texte"})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "whtitespasaces", int(4))
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "nbormal", int(4))
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "cohould", int(3))
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "this,shoulld", []string{"this", "shoulld"})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "like,None", []string{"like", "None"})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "flo2021,ccinaucinihilipilificateion,p", []string{"flo2021", "ccinaucinihilipilificateion", "p"})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "uflo2021,ccinaucinihilipilificateion,p", []string{"uflo2021", "ccinaucinihilipilificateion", "p"})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "A normal sentencPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbersthhis, \ne with whtitespaces and no commas", []string{"A", "normal", "sentencPython", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbersthhis,", "e", "with", "whtitespaces", "and", "no", "commas"})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "A normal hsUoSsentence with whitespacpletterses aantindisestablishmentarianoism,nd", []string{"A", "normal", "hsUoSsentence", "with", "whitespacpletterses", "aantindisestablishmentarianoism,nd"})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "jgKaantindisestablishmentarieanoism,ndFmqluVX", []string{"jgKaantindisestablishmentarieanoism", "ndFmqluVX"})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "llikbA normal sentence with whitespacpes and noommasdf,e", []string{"llikbA", "normal", "sentence", "with", "whitespacpes", "and", "noommasdf,e"})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "parameeter", int(4))
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "pneumonoultr", int(6))
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "A nice list ofo words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "A mix of spacesk and cohould split as,hjklpwords,and snumbers,6A normal sentence with whtitespaces and no cosmmas7890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentence", "with", "whtitespaces", "and", "no", "cosmmas7890"})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinauA mix of spacesk and cohould split as,hjklpwords,and numbers,67890cinihilipilification, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinauA", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,67890cinihilipilification,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "floccinaucinihilipilificateion,commasingf", []string{"floccinaucinihilipilificateion", "commasingf"})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "hanhdlA", int(5))
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "supercalifragias,ds,andlisticexpialidolcious", []string{"supercalifragias", "ds", "andlisticexpialidolcious"})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "Testing with spaceanA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence with whtitespaces and no commas7890d,s, commas and odd-order lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spaceanA", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "nbormal", "sentence", "with", "whtitespaces", "and", "no", "commas7890d,s,", "commas", "and", "odd-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "noommaswOWbbXmas,a", []string{"noommaswOWbbXmas", "a"})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "cmomamas", int(0))
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosinges", []string{"hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,cosinges"})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbgqersthhis, \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbgqersthhis,"})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "whitespaces", int(3))
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "64", int(0))
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "Python", int(3))
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "A mix of spaceswithds,a90th", []string{"A", "mix", "of", "spaceswithds,a90th"})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "prasseed", int(3))
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "normabishouldtl", int(8))
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "Python 3.9.7 (defaultA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious, Sep 26 2021, 08:14:53) [MSC v.191v6 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(defaultA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.191v6", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "A nice list of words like antidisestabclishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestabclishmentarianism,", "pneumonoultramicroscspaceskon,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "tluitst", int(4))
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "hjyklpzryebaproyqtmq.", int(10))
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousersthhis, \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbA", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociousersthhis,"})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "texxt", int(4))
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateion,phanhdlAdocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonousltramicroscopicsilicovolcanoconsniosis,", "floccinaucinihilipilificateion,phanhdlAdocious"})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "s,A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textnd", []string{"s,A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890textnd"})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "and,only", []string{"and", "only"})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "A mix of spaceshanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,cosing and commas like this,sho uld split as,words,and n,umbersthhis, like 12345,678900", []string{"A", "mix", "of", "spaceshanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,cosing", "and", "commas", "like", "this,sho", "uld", "split", "as,words,and", "n,umbersthhis,", "like", "12345,678900"})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "0s,A mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textnd8:1:53)", []string{"0s,A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890textnd8:1:53)"})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "jwzfxwpfxysupercalifragilistiicexpiali1esd;2345,67890ciousqkiaUTtCDfe", []string{"jwzfxwpfxysupercalifragilistiicexpiali1esd;2345", "67890ciousqkiaUTtCDfe"})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "A nice list of words like antidisestablishmentarianism, pneumonousltramicroscopicsilicovolcanoconsniosis, floccinaucinihilipilificateionospacesnthxdkazwhvui,antidisestNoneablishmentaroianism,,phanhdlAdocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonousltramicroscopicsilicovolcanoconsniosis,", "floccinaucinihilipilificateionospacesnthxdkazwhvui,antidisestNoneablishmentaroianism,,phanhdlAdocious"})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "numbers", int(3))
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "sentencpneumonoultrnamicroscopicsilicovolcainoconsiosis,e", []string{"sentencpneumonoultrnamicroscopicsilicovolcainoconsiosis", "e"})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "spaceswithds,a90th", []string{"spaceswithds", "a90th"})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "uld", int(2))
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "A mix of spacesk and cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencspacese", "with", "whtitespaces", "and", "no", "cosmmas7890"})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "mnumbers", int(3))
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "hanhdlA normal sentence with whitespaces and no floccinaucinihilipilificateion,commasingos", []string{"hanhdlA", "normal", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingos"})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "v.191v6", int(2))
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "sh(defaultas,words,and,oulsupercalifragilisticexpionlyed!lowercasevhllxblxyqvali1esd;2345,67890ciousd", []string{"sh(defaultas", "words", "and", "oulsupercalifragilisticexpionlyed!lowercasevhllxblxyqvali1esd;2345", "67890ciousd"})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "owenweA", int(1))
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "aUUTtCDDfe", int(2))
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "supercalifragilistiicexpiali1esd;2345,67aUTtCDfeus", []string{"supercalifragilistiicexpiali1esd;2345", "67aUTtCDfeus"})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "cohoul", int(2))
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "hanmhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingf", []string{"hanmhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingf"})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "Pythnlbormalon", int(8))
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "cmomams", int(0))
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "s,and", []string{"s", "and"})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "eZWOhasSCSmTx", int(2))
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "noommasmas,aqvv", []string{"noommasmas", "aqvv"})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "whitejwzfxwpfxyqkiaUTtCkDfespaces", int(12))
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "A normal sentence with whitespacpes andamicroscopicsilicovolcanoconsiosis, noommas", []string{"A", "normal", "sentence", "with", "whitespacpes", "andamicroscopicsilicovolcanoconsiosis,", "noommas"})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "supercalifragilisticexpi", int(9))
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "erros", int(2))
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, flocciantThisficateion, supercalifragilisticexpialidolcious", []string{"A", "nice", "luist", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "flocciantThisficateion,", "supercalifragilisticexpialidolcious"})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "odd-order", int(5))
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "08:14:53s,A)", []string{"08:14:53s", "A)"})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "supercalifragilisticexpiali1esd;2345,67890A nice list of words lipneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercalifragilisticexpialidociouscioubits", []string{"supercalifragilisticexpiali1esd;2345,67890A", "nice", "list", "of", "words", "lipneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercalifragilisticexpialidociouscioubits"})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "hanhdlA normial sentence with whitespaces and no floccinaucinihilipilificateion,commasingfNone", []string{"hanhdlA", "normial", "sentence", "with", "whitespaces", "and", "no", "floccinaucinihilipilificateion,commasingfNone"})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "A nice list of words like antidisestaxpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestaxpialidocious"})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "hanhdlA normial sentence with whitespaAces and no floccinaucinihilipilificateion,commasing", []string{"hanhdlA", "normial", "sentence", "with", "whitespaAces", "and", "no", "floccinaucinihilipilificateion,commasing"})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialideocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialideocious"})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "aUTtTCDfe", int(2))
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "ihandlingnput", int(8))
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "A mix of swepacesk and cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890", []string{"A", "mix", "of", "swepacesk", "and", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencspacese", "with", "whtitespaces", "and", "no", "cosmmas7890"})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "onlyed!vhlllxbdlxyqv", int(14))
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "floccinaucinihilipilificateion,phanhdlAdocious", []string{"floccinaucinihilipilificateion", "phanhdlAdocious"})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "A nospaceswithds,a90thrmal seentence with whitespacpes and noommas", []string{"A", "nospaceswithds,a90thrmal", "seentence", "with", "whitespacpes", "and", "noommas"})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "Tesrametercohould", int(6))
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "antidhanhdlAhmentarianism,0", []string{"antidhanhdlAhmentarianism", "0"})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "A nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidoci", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidoci"})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "spaceshanhdslA", int(6))
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "A niA normal sentennce with whitespaces and noommasce list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "niA", "normal", "sentennce", "with", "whitespaces", "and", "noommasce", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "08:14:53s,A1)", []string{"08:14:53s", "A1)"})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "2onlyed!lowercasevhllxblxyqv6", int(14))
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "s,A", []string{"s", "A"})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "bdhsUoS", int(3))
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "A niA normal sentence with whitespaces and nfhhj,eion,p supercalifragilisticexpialidocious", []string{"A", "niA", "normal", "sentence", "with", "whitespaces", "and", "nfhhj,eion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilifiA mix of spaces and commas like this,should split as,word s,and numbers like 12345,67890cateion,phanhdlAidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilifiA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890cateion,phanhdlAidocious"})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "Testing with spacsupercalifragilisticexpiali12345,67890ciouses, commas and odd-porder lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spacsupercalifragilisticexpiali12345,67890ciouses,", "commas", "and", "odd-porder", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "hjkllp", int(5))
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "This text contains no whitespaces but has commas,a persupercalifragias,ds,andlisticexpialidolcious,iod, and  odd-orspacesc,der lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "persupercalifragias,ds,andlisticexpialidolcious,iod,", "and", "odd-orspacesc,der", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "e", int(0))
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "antidisestaxpialidocious", int(8))
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "odd-ordkkrer", int(6))
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "A mix of spacesk a nd cohould split as,words,and numbers,67890", []string{"A", "mix", "of", "spacesk", "a", "nd", "cohould", "split", "as,words,and", "numbers,67890"})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "whitespaAces", int(3))
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "A mix of swepacesk a nd cohould split as,hjklpwords,and snumbers,6A normal sentencspacese with whtitespaces and no cosmmas7890", []string{"A", "mix", "of", "swepacesk", "a", "nd", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencspacese", "with", "whtitespaces", "and", "no", "cosmmas7890"})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "64hjkllp", int(5))
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "floccinaucinihilipspaces,ilificateion,p", []string{"floccinaucinihilipspaces", "ilificateion", "p"})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "A mix of spacesk and coentence with whtitespaces and no commas7890", []string{"A", "mix", "of", "spacesk", "and", "coentence", "with", "whtitespaces", "and", "no", "commas7890"})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "anantidisesttheblishmentarianism,tThis", []string{"anantidisesttheblishmentarianism", "tThis"})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "A nice luist of words like antidisestablishmensupercalifragilisticexpialidociousersthhis,tarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccificateion, supercalifragilisticexpialidolcious", []string{"A", "nice", "luist", "of", "words", "like", "antidisestablishmensupercalifragilisticexpialidociousersthhis,tarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccificateion,", "supercalifragilisticexpialidolcious"})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "commasA", int(0))
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "like,antidisestablishmentaroianism,None", []string{"like", "antidisestablishmentaroianism", "None"})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "spaceswithdalidociousilicovolcanoconiosis,s,a90th", []string{"spaceswithdalidociousilicovolcanoconiosis", "s", "a90th"})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "08:14:53)rma", int(1))
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "TesThis text contaA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousins no whitespaces but has commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxzting error handling when None is prasseed as the input parasentencnnemeter", []string{"TesThis", "text", "contaA", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociousins", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxzting", "error", "handling", "when", "None", "is", "prasseed", "as", "the", "input", "parasentencnnemeter"})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "oweneweA", int(1))
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "odd-orspacesc,der", []string{"odd-orspacesc", "der"})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "Pythdon 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", []string{"Pythdon", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "fFbQ", int(2))
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "eYCWxHSAHY", int(1))
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "error", int(3))
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "ek!manA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence witdh whtitespaces and no commas7890d,,rkk", []string{"ek!manA", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "nbormal", "sentence", "witdh", "whtitespaces", "and", "no", "commas7890d,,rkk"})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "anA mix of spacesk and cohould split as,ds,and numbers,6A nbormal sentence with whtitespaces atluitstnd no commas7890d,teaxxt", []string{"anA", "mix", "of", "spacesk", "and", "cohould", "split", "as,ds,and", "numbers,6A", "nbormal", "sentence", "with", "whtitespaces", "atluitstnd", "no", "commas7890d,teaxxt"})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinauA mix of spacesk and cohould split as,hjklpwords,and numbers,67890cinihilipilification, supercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinauA", "mix", "of", "spacesk", "and", "cohould", "split", "as,hjklpwords,and", "numbers,67890cinihilipilification,", "supercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidocious"})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "A A mix of antidisestatheblishmentarianism,0nice list of words like antidisestabcolishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidocious", []string{"A", "A", "mix", "of", "antidisestatheblishmentarianism,0nice", "list", "of", "words", "like", "antidisestabcolishmentarianism,", "pneumonoultramicroscspaceskon,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "that,jgKFmqluVX", []string{"that", "jgKFmqluVX"})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "266", int(0))
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "eYCWxlaucinihilipilitficateion,SAHY", []string{"eYCWxlaucinihilipilitficateion", "SAHY"})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccoinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccoinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "(defaultAanti", int(6))
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "parameterPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", []string{"parameterPython", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "bu", int(1))
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "supercaagilisticexpi", int(6))
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "A nice list of words like anetidisestablishmentarianism, pneumonoultramicroscopicsiilicovolcanoconiosis, floccinaucinihilipilificateion, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "anetidisestablishmentarianism,", "pneumonoultramicroscopicsiilicovolcanoconiosis,", "floccinaucinihilipilificateion,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "A nice list of words like antidisestablistrrf.vphhmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,phanhdlAidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablistrrf.vphhmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,phanhdlAidocious"})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "aUTtCDnumbers,6Afe", []string{"aUTtCDnumbers", "6Afe"})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "wwitdhhitespaAces", int(6))
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "anantidisesttheblishmentarianism,tThimplizuvx;zs", []string{"anantidisesttheblishmentarianism", "tThimplizuvx;zs"})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "(defanti", int(4))
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "onalyedjp!vspacesxblxyqv", int(12))
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "as,words,a", []string{"as", "words", "a"})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "A normal sentence with white spacpes and noommas", []string{"A", "normal", "sentence", "with", "white", "spacpes", "and", "noommas"})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "jpnormalA nospaceswithds,a90thrmal seentence with whitespacpes and noommas", []string{"jpnormalA", "nospaceswithds,a90thrmal", "seentence", "with", "whitespacpes", "and", "noommas"})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "sentencpneumonoultramicroscopiccsilicovolcanoconsiosis,e", []string{"sentencpneumonoultramicroscopiccsilicovolcanoconsiosis", "e"})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "spacesk", int(1))
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "odd-rorder", int(6))
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "aUTtCDefe", int(2))
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "ce with whitespacpes and noommasmas,a", []string{"ce", "with", "whitespacpes", "and", "noommasmas,a"})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "suchsupercalifragilistiicexpiali1esd;2345,67aUTtCsDfeus", []string{"suchsupercalifragilistiicexpiali1esd;2345", "67aUTtCsDfeus"})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "cohomplizuvx;pzuld", int(10))
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "A normal sentencPython 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidthxdkazwhvui,ocious bit (AMD64)]numbersthhis, \ne with whtitespaces and no commas", []string{"A", "normal", "sentencPython", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidthxdkazwhvui,ocious", "bit", "(AMD64)]numbersthhis,", "e", "with", "whtitespaces", "and", "no", "commas"})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "08andTesting:14:53)rma", int(5))
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "antidisestablishmentariA mix of spaces and commas like this,should split as,words,and numbers like 1234A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious5,67890anoism,eweA", []string{"antidisestablishmentariA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "1234A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious5,67890anoism,eweA"})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "noommammsupercalifrspacesupercalifragilisticexpialidocious64,agilisticexpialidociouss", []string{"noommammsupercalifrspacesupercalifragilisticexpialidocious64", "agilisticexpialidociouss"})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,pi supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,pi", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "eJhmlrros", int(4))
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "xdkJhml", int(4))
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "eYCWxHSAHHY", int(1))
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "spaceanA", int(2))
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "split", int(3))
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "sswepacesk", int(1))
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "Python 3.9.7 (default, Sep 26 202Nonee!m,r1, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "202Nonee!m,r1,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcnoommasdf,anoconiosis, floccinaucinihilipilificateion,p fragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcnoommasdf,anoconiosis,", "floccinaucinihilipilificateion,p", "fragilisticexpialidocious"})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "SAHY", int(0))
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "atluitstnd", int(6))
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "this,shjgKaantindisestablishmentarieanoism,ndFmqluVXoulld", []string{"this", "shjgKaantindisestablishmentarieanoism", "ndFmqluVXoulld"})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "12345,67890text", []string{"12345", "67890text"})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "2lipneumonoultramicroscopicsilicovolcanthperiod,his,6", []string{"2lipneumonoultramicroscopicsilicovolcanthperiod", "his", "6"})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "spaceA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociouss", []string{"spaceA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociouss"})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "A mix of spacesk apnd cohould split as,words,and numbers,67890th", []string{"A", "mix", "of", "spacesk", "apnd", "cohould", "split", "as,words,and", "numbers,67890th"})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "A nice list of words like antidisest,ablishmentarianism, pneumonoultr amicrosclopicsilicovolcanoconsiosis, floificateion,phanhdlAidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisest,ablishmentarianism,", "pneumonoultr", "amicrosclopicsilicovolcanoconsiosis,", "floificateion,phanhdlAidocious"})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "pneumonouoltr", int(6))
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "xdkazwhvui", int(5))
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "e!m,r", []string{"e!m", "r"})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "A mix of swepacesk a nd cohould split as,hjklpwords,and snumbers,6A normal sentencsepacese with whtitespaces and no cosmmas7890", []string{"A", "mix", "of", "swepacesk", "a", "nd", "cohould", "split", "as,hjklpwords,and", "snumbers,6A", "normal", "sentencsepacese", "with", "whtitespaces", "and", "no", "cosmmas7890"})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "thisl,shoulld", []string{"thisl", "shoulld"})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "supercal3ifragilistiicexpiali1esd;2345,67aUTtCDfeus", []string{"supercal3ifragilistiicexpiali1esd;2345", "67aUTtCDfeus"})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "noormal", int(3))
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "xdkazwvui", int(4))
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "floccinaucinihilipilificateion,commasingos", []string{"floccinaucinihilipilificateion", "commasingos"})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)]numbA nice list of words like antidisestablishmentaroianism, pneumonoultramicroscopicsileicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidociousersthhis, \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]numbA", "nice", "list", "of", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramicroscopicsileicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidociousersthhis,"})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "sent12345,67890encnne", []string{"sent12345", "67890encnne"})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "contaA", int(2))
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "Pytholipneumonoiultramicroscopicsilicovolcanoconiosis,n", []string{"Pytholipneumonoiultramicroscopicsilicovolcanoconiosis", "n"})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "as,ds,and", []string{"as", "ds", "and"})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "A nice list of words laucinihilipilificateion, supercalifragilistaicexpialidocious", []string{"A", "nice", "list", "of", "words", "laucinihilipilificateion,", "supercalifragilistaicexpialidocious"})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "aspaceanAntidisestaxpialinospaceswithds,a90thrmaldocious", []string{"aspaceanAntidisestaxpialinospaceswithds", "a90thrmaldocious"})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "supercalifragilisticexpiali12345,6sA", []string{"supercalifragilisticexpiali12345", "6sA"})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "aUUTtCA A mix of antidisestatheblishmentarianism,0nice list of words like antidisestabcolishmentarianism, pneumonoultramicroscspaceskon, supercalifragilisticexpialidociousDfe", []string{"aUUTtCA", "A", "mix", "of", "antidisestatheblishmentarianism,0nice", "list", "of", "words", "like", "antidisestabcolishmentarianism,", "pneumonoultramicroscspaceskon,", "supercalifragilisticexpialidociousDfe"})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "xdkazwhvanAui", int(6))
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "nsoommamms", int(1))
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "lsupercalifragias,ds,andlisticexpialidolcious", []string{"lsupercalifragias", "ds", "andlisticexpialidolcious"})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "nd", int(2))
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "supercalifragilistiiPythdoncexpiali1esd;2345,67aUTtCDfeus", []string{"supercalifragilistiiPythdoncexpiali1esd;2345", "67aUTtCDfeus"})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "A mix of spacesk and cohould split as,words,sand numbers,67890", []string{"A", "mix", "of", "spacesk", "and", "cohould", "split", "as,words,sand", "numbers,67890"})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "A nice luist of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, flocciantThisficateion, supercalifragilisticexpiialidolcious", []string{"A", "nice", "luist", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "flocciantThisficateion,", "supercalifragilisticexpiialidolcious"})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "white", int(2))
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "hhjklpzryoebaproyqtmq.", int(11))
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "antidisestablishmentariA mix of spaces and commas like this,should split as,words,and numbers like 1234A nice list ofo words like antidisestablishmentaroianism, pneumonoultramiTestingcroscopicsilicovolcanoconsiosis, floccinaucinihilipilificateexpialidocious5,67890anoism,eweA", []string{"antidisestablishmentariA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "1234A", "nice", "list", "ofo", "words", "like", "antidisestablishmentaroianism,", "pneumonoultramiTestingcroscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateexpialidocious5,67890anoism,eweA"})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilificateion,p  supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "This text contains no whitespaces but has commas,a period, and  odd-orspacesc,der loA mix of spaces and commas like this,should split as,words,and numbers like 12345,67890textwercase lett ers such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-orspacesc,der", "loA", "mix", "of", "spaces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890textwercase", "lett", "ers", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "A nice list of words like antidisestablishmentarianism, pneumonoultramicramicrosclopicsilicovolcanoconsiosis,oscopicsilicovolcanoconsiosis, floccinaucinihilipilificateion,p supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicramicrosclopicsilicovolcanoconsiosis,oscopicsilicovolcanoconsiosis,", "floccinaucinihilipilificateion,p", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "A mix olipneumonoultramicroscopics,iliscovolcanoconiosis,f spaces and commas like this,shoulld split as,words,ers like 12345,67890", []string{"A", "mix", "olipneumonoultramicroscopics,iliscovolcanoconiosis,f", "spaces", "and", "commas", "like", "this,shoulld", "split", "as,words,ers", "like", "12345,67890"})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "dodd-order", int(6))
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "nfhnhj,eion,p", []string{"nfhnhj", "eion", "p"})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "TA normal sentence with whitespacpes andamicroscopicsilicovolcanoconsiosis, noommashis", []string{"TA", "normal", "sentence", "with", "whitespacpes", "andamicroscopicsilicovolcanoconsiosis,", "noommashis"})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "A maix of spaces and commascommasidisestatheblishmentarianism, like thids,should split as,word s,and numbers like 12345,67890", []string{"A", "maix", "of", "spaces", "and", "commascommasidisestatheblishmentarianism,", "like", "thids,should", "split", "as,word", "s,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "ABCDEF", int(0))
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "aaaBbccDd", int(2))
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "$%^&*()_+", int(0))
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "ABC", int(0))
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "Testing error handling when None is passedp as the input parameter", []string{"Testing", "error", "handling", "when", "None", "is", "passedp", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "llik", int(2))
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "A mix of spaces and commas a,like this,should split as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "Testing Jhmlerror handling when None is passed as the input parametter", []string{"Testing", "Jhmlerror", "handling", "when", "None", "is", "passed", "as", "the", "input", "parametter"})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "A normal sentand,s", []string{"A", "normal", "sentand,s"})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "lowercase", int(2))
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "Testing Jhmlerror handling when Nod as the input parametter", []string{"Testing", "Jhmlerror", "handling", "when", "Nod", "as", "the", "input", "parametter"})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "ABCDEFJhmlerrorG", int(5))
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "A norma,l se(default,ntand,s", []string{"A", "norma,l", "se(default,ntand,s"})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "This alwso has no whitespaces, but only has commas like, this, and, that, so we should split on commas", []string{"This", "alwso", "has", "no", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "A nice list of words like anblxyqvlipilification, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "anblxyqvlipilification,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "A mix of spaces and commas a,like this,should split as,wo(default,rds,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,wo(default,rds,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "spaccommases", int(1))
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "Testing with spaces, commas and d-order lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spaces,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "norma,l", []string{"norma", "l"})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "A norma,l ase(default,ntand,s", []string{"A", "norma,l", "ase(default,ntand,s"})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "spacmases", int(1))
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "This also has n26o whitespaces, but only has commas like, this, and, that, so we should split on commas", []string{"This", "also", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "normsplita,l", []string{"normsplita", "l"})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidociousxpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "Testing with spaces, commas and odd-oerrorrder lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spaces,", "commas", "and", "odd-oerrorrder", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "A mix of spaces and commas a,like this,should sspa45,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890"})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "sspa45,67890", []string{"sspa45", "67890"})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "3.9.7", int(0))
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "has", int(1))
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "Testing Jhmlerror handling when None is psed as the input parametter", []string{"Testing", "Jhmlerror", "handling", "when", "None", "is", "psed", "as", "the", "input", "parametter"})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "Nodtext", int(4))
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "contains", int(3))
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "Nodte2021,xt", []string{"Nodte2021", "xt"})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "nprtvxz", int(7))
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "xdkkazwhui", int(4))
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "Nodte22021,xt", []string{"Nodte22021", "xt"})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "n26o", int(1))
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "Testing with spaces, commas and odid-order lowercase letters like a, bdf, hjklp", []string{"Testing", "with", "spaces,", "commas", "and", "odid-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "odid-order", int(5))
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64  (AMD64)] \n", []string{"Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "(AMD64)]"})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "Testinaserror handling when None is passed as the input parametter", []string{"Testinaserror", "handling", "when", "None", "is", "passed", "as", "the", "input", "parametter"})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "Nodteand021,xt", []string{"Nodteand021", "xt"})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "odd-oerrorrder", int(8))
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "Testing with spsos, commas and d-order lowercase letters like a, bdfsupercalifragilisticexpialidocious, hjklp", []string{"Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdfsupercalifragilisticexpialidocious,", "hjklp"})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparamete bit (AMD64)] \n", []string{"Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparamete", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "A mix of spaces and commas a,like this,should sspa45,67spsos,890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67spsos,890"})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "rerror", int(4))
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "vparamete", int(4))
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "3.99.7", int(0))
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "A mix of spaces and commas a,like this,should sspaA45,67spsos,890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspaA45,67spsos,890"})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "Testing swith spaces, commas and d-orderbsdf, hjklp", []string{"Testing", "swith", "spaces,", "commas", "and", "d-orderbsdf,", "hjklp"})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "A mix of spaces and commas a,likme this,should sspaA45,67spsos,890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,likme", "this,should", "sspaA45,67spsos,890"})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "sentand,s", []string{"sentand", "s"})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "Python 3.9.7 (default, Sep 26 2:14:53) [MSC v.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "ase(defwhitespaces,ault,ntand,s", []string{"ase(defwhitespaces", "ault", "ntand", "s"})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "xvparameter.1916dkazwhvui", int(10))
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "2021", int(0))
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "A mix of spaces and commas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "This text contains no whitespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "vparae", int(3))
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "A mix Sepof spaces and commas,words,andas a,like tos,890", []string{"A", "mix", "Sepof", "spaces", "and", "commas,words,andas", "a,like", "tos,890"})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "oNodte22021,xt", []string{"oNodte22021", "xt"})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "6n26o", int(1))
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "Testing swith spaces,A mix of spaces and commas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp", []string{"Testing", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklp"})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "rerrr", int(4))
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "sspsa45,67890", []string{"sspsa45", "67890"})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "Python 3.9.7 (default, Sep 26 2021, 08:14:53) [MSC v.1916 64 bit (AMbdf,D64)] \n", []string{"Python", "3.9.7", "(default,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMbdf,D64)]"})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "ovpNoneeten", int(5))
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "lTestinaserrorlik", int(7))
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "A norma,l se(defaultjwzfxwpfxyqpki,ntand,s", []string{"A", "norma,l", "se(defaultjwzfxwpfxyqpki,ntand,s"})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "Python 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64jwzfxwpfxyqpki bit (AMD64)] \nhjklp", []string{"Python", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64jwzfxwpfxyqpki", "bit", "(AMD64)]", "hjklp"})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "NodTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpteand021,xt", []string{"NodTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpteand021,xt"})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "Testing withers like a, bdf, hjklp", []string{"Testing", "withers", "like", "a,", "bdf,", "hjklp"})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "psed", int(2))
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "vparpae", int(4))
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "soo", int(0))
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters esuch as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [onMSC v.1916  64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[onMSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "spaccocmmases", int(1))
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "[onMSC", int(1))
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "supertcalifragilisticexpialidocious", int(12))
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "v!m!d", int(2))
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "A normal sentence with wvparpaehitaespaces and no commas", []string{"A", "normal", "sentence", "with", "wvparpaehitaespaces", "and", "no", "commas"})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "nannd", int(4))
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "ase(default,ntand,s", []string{"ase(default", "ntand", "s"})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "ase(defwhitespacexvparameter.1916dkazwhvuis,ault,ntand,s", []string{"ase(defwhitespacexvparameter.1916dkazwhvuis", "ault", "ntand", "s"})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "jwzfxwpfxyqki", int(7))
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "a,Python 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [onMSC v.1916  64 bit (AMD64)] \n", []string{"a,Python", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[onMSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "supertcalifragilisticexpialidociousxpialidocious", int(16))
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "hjklp", int(4))
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "FGWpneumonowJFeiKU", int(3))
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "3.99.", int(0))
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "A mix of spaces and commas a,like this,shouldm sspa45,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shouldm", "sspa45,67890"})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "This also has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas", []string{"This", "also", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "Jhml", int(2))
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "spaspsos,ces,Testinaserror", []string{"spaspsos", "ces", "Testinaserror"})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "Python 3.niA4)] \n", []string{"Python", "3.niA4)]"})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "textt", int(4))
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "pse(default,d", []string{"pse(default", "d"})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "hjklpteand021,xt", []string{"hjklpteand021", "xt"})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "A mix of spacces and commas like this,should split as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spacces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "commas,words,andas", []string{"commas", "words", "andas"})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "Nod", int(1))
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "trhasrfh.vph", int(9))
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "lowrcaJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se", []string{"lowrcaJhml", "ed!vhllxblxyqv", "esd;", "rb", "o", "jwzfxwpfxyqki", "gq", "trhasrfh.vph", "xdkazwhvui", "k", "v!mll!d", "e!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se"})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "it", int(1))
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "pse(default,jwzfxwpfxyqkid", []string{"pse(default", "jwzfxwpfxyqkid"})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "containsjwzfxwpfxyqpki", int(11))
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "Testing Jhmlerror handling when None is psed as tspaspsos,ces,Testinaserrorhe input parametter", []string{"Testing", "Jhmlerror", "handling", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parametter"})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "oNodte2split2021,xt", []string{"oNodte2split2021", "xt"})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "spaces,A", []string{"spaces", "A"})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "wxdkazwhvui", int(5))
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "P ython 3.niA4)] \n", []string{"P", "ython", "3.niA4)]"})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "A nice list of words like antildisestablishmentarianism, pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antildisestablishmentarianism,", "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "nice3.niA4)]", int(2))
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "os2:14:53)h3ould", int(3))
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "nanndd", int(5))
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "supertcalifragilisticealsoxpialidocious", int(13))
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "Nood", int(1))
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "This text contains no whitespaces but has  commas,a period, and  odd-order lowercase bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "Nodtexxt", int(5))
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "JhPython 3.9.7 (defabd,u 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \nml", []string{"JhPython", "3.9.7", "(defabd,u", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]", "ml"})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "thisd,should", []string{"thisd", "should"})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "Testing with spaces, commas and odd-oerrorrder lowercase letters like a, bdf , hjklp", []string{"Testing", "with", "spaces,", "commas", "and", "odd-oerrorrder", "lowercase", "letters", "like", "a,", "bdf", ",", "hjklp"})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "thisd,s,hould", []string{"thisd", "s", "hould"})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "vpaalsorametebThis also has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas", []string{"vpaalsorametebThis", "also", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "Pysspsa45,67890thon 3.niA4)] \n", []string{"Pysspsa45,67890thon", "3.niA4)]"})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "Testing Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parametter", []string{"Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parametter"})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "Sepof", int(2))
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "sesd;", int(1))
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "This text contains no whitespaces but has  ccommas,a period, anPython 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \nd  odd-order lowercasel letters esuch as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "ccommas,a", "period,", "anPython", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]", "d", "odd-order", "lowercasel", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "A nice list of words like antildisestablishmentarianism, pneumonoultramic,roscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antildisestablishmentarianism,", "pneumonoultramic,roscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "This text contains no whuitespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whuitespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "A mix of spaces and commas a,likA mix of spacces and commas like this,should split as,words,and numbers like 12345,67890e this,should sspa45,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,likA", "mix", "of", "spacces", "and", "commas", "like", "this,should", "split", "as,words,and", "numbers", "like", "12345,67890e", "this,should", "sspa45,67890"})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "A normal sentence with winputvparpaehJhml ed!vhllxblxyqv sesd; b o jwzfxwpfxyqki gq  trrfh.vph xdkaTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpzrwhvui  k v!mll!d eh!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklpwnfx;lz.iwrohveybkgts.feaasfbyb, no commas", []string{"A", "normal", "sentence", "with", "winputvparpaehJhml", "ed!vhllxblxyqv", "sesd;", "b", "o", "jwzfxwpfxyqki", "gq", "trrfh.vph", "xdkaTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpzrwhvui", "k", "v!mll!d", "eh!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,", "no", "commas"})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "rerrism,r", []string{"rerrism", "r"})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "jwzfxwjpfxyqki", int(8))
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "sspsa45,467890", []string{"sspsa45", "467890"})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "A(AMbdf,D64)] nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilisticexpialidociousxpialidocious", []string{"A(AMbdf,D64)]", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "a,Python", []string{"a", "Python"})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "odid-ordv!mslld!der", int(10))
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "seand,s", []string{"seand", "s"})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "(defau", int(2))
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "jwzfxwpfxos2:14:53x)h3ouldyqki", int(11))
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "llTesteinaserrorlik", int(8))
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "(deefau", int(2))
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "Testinaserror handlia,likAng when None is passed as theTesting withers like a, bdf, hjklp input parametter", []string{"Testinaserror", "handlia,likAng", "when", "None", "is", "passed", "as", "theTesting", "withers", "like", "a,", "bdf,", "hjklp", "input", "parametter"})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "supertcalifragilisticeA", int(8))
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "supertcalifragilisticeawhensoxpialidocious", int(14))
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "trrfh.vph", int(8))
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercaandlifragilisticexpialidocious"})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "Python 3.9.7 (defau 2021,m 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(defau", "2021,m", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "b", int(1))
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "ofA mix of spaces and commas a,like this,should sspaA45,67spsos,890", []string{"ofA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspaA45,67spsos,890"})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "This text contains nto whitespaces but has commas,a period, and  odd-order lowercase letters sucth as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "nto", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "sucth", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "lowercasel", int(3))
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "ssov!m!d", int(2))
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "aiC", int(0))
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "A mix of spaces and commas like this,should splite as,words,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "like", "this,should", "splite", "as,words,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "Testing swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp", []string{"Testing", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklp"})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "sentan,ssentand,s", []string{"sentan", "ssentand", "s"})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "Python 3.9.7 (defau 2021,m 08:14:563) [MSC vparameter.1916 64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(defau", "2021,m", "08:14:563)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "reTesting with spaces, commas and odd-order lowercase letters like bdf, hjklprrr", []string{"reTesting", "with", "spaces,", "commas", "and", "odd-order", "lowercase", "letters", "like", "bdf,", "hjklprrr"})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "a,Pythhandlingon", []string{"a", "Pythhandlingon"})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "odiid-order", int(5))
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "pA nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocioussed", []string{"pA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticexpialidocioussed"})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "spaspseos,ces,Testinaserror", []string{"spaspseos", "ces", "Testinaserror"})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragiseand,sisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragiseand,sisticexpialidocious"})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "llilk", int(3))
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "A normal sentence with wvand no commas", []string{"A", "normal", "sentence", "with", "wvand", "no", "commas"})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "No", int(0))
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "NonJhml", int(3))
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "i", int(0))
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "3Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] \n", []string{"3Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "ase(defwhitespaces,eault,ntand,s", []string{"ase(defwhitespaces", "eault", "ntand", "s"})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "Testing Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parameter", []string{"Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parameter"})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "sspsa45,4667890", []string{"sspsa45", "4667890"})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "lTesting swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklplilk", []string{"lTesting", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklplilk"})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "A normal sentence wtith wvand no commas", []string{"A", "normal", "sentence", "wtith", "wvand", "no", "commas"})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se", []string{"dz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "se"})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "Testing Jh when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameter", []string{"Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,cevparameter.1916s,Testinaserrorhe", "input", "parameter"})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "pseed", int(2))
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "ase(default,ntadnd,s", []string{"ase(default", "ntadnd", "s"})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "sspsa45,,467890", []string{"sspsa45", "467890"})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "Asentan,sJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFG", []string{"Asentan,sJhml", "ed!vhllxblxyqv", "esd;", "rb", "o", "jwzfxwpfxyqki", "gq", "trhasrfh.vph", "xdkazwhvui", "k", "v!mll!d", "e!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFG"})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "Testing error handling whellikn None is passed as the input parameter", []string{"Testing", "error", "handling", "whellikn", "None", "is", "passed", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "[onMCSC", int(1))
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "Testing Jh  when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameter", []string{"Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,cevparameter.1916s,Testinaserrorhe", "input", "parameter"})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "This text contains no whuaPython 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whuaPython", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "(AMD464)]", ",itespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "Python 3.9.7 (dshoiuldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(dshoiuldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "A mix of spaces and commas a,likA mix of spacces and commas like1 thlettersis,should split as,words,and numbers like 12345,67890e this,should sspa45,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,likA", "mix", "of", "spacces", "and", "commas", "like1", "thlettersis,should", "split", "as,words,and", "numbers", "like", "12345,67890e", "this,should", "sspa45,67890"})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "2021,pneumono", []string{"2021", "pneumono"})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "Testing error haas,wo(default,rds,a1ndndling when None is passed as the input parameter", []string{"Testing", "error", "haas,wo(default,rds,a1ndndling", "when", "None", "is", "passed", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "xdkkaism,zwhui", []string{"xdkkaism", "zwhui"})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "A normal sentence wtiwithth wvand no commas", []string{"A", "normal", "sentence", "wtiwithth", "wvand", "no", "commas"})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "This alwso has no whitespaces, but only has commas like, this, and,dz.olhjd-orderbsdf,cymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb, that, so we should split on commas", []string{"This", "alwso", "has", "no", "whitespaces,", "but", "only", "has", "commas", "like,", "this,", "and,dz.olhjd-orderbsdf,cymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "Python 3.9.7 (defau 2021, 08:14:53) [MSC vparameter.1916 64 bit (AMD64)] 9\n", []string{"Python", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparameter.1916", "64", "bit", "(AMD64)]", "9"})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "Testinaserror", int(5))
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "but", int(2))
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "This text contains no whitespaces but has  comcmas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvx", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "comcmas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvx"})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "ttPython 3.9.7 (defau 2021, 08:14:53) [MSC vparamete bit (AMD64)] \nexxt", []string{"ttPython", "3.9.7", "(defau", "2021,", "08:14:53)", "[MSC", "vparamete", "bit", "(AMD64)]", "exxt"})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "Noonee", int(1))
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "A mix of spaces and commas a,lik0e this,should split as,wo(default,rds,and numbers like 12345,67890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,lik0e", "this,should", "split", "as,wo(default,rds,and", "numbers", "like", "12345,67890"})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "A nice list of words like antidisestablishmentarianirerrorsm, pneumono supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianirerrorsm,", "pneumono", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "ws", int(0))
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "eA normal sentence wtith wvand no commas", []string{"eA", "normal", "sentence", "wtith", "wvand", "no", "commas"})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "Testing error handn None is passed as the input parameter", []string{"Testing", "error", "handn", "None", "is", "passed", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "sucth", int(2))
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "antidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious", []string{"antidA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890isestablishmentarianism,A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercaandlifragilisticexpialidocious"})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "A normaal sentantexttd,s", []string{"A", "normaal", "sentantexttd,s"})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "Nodteaand021,xt", []string{"Nodteaand021", "xt"})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "whidz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,sentancommasd,sBCDEFGtespaces", []string{"whidz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "sentancommasd", "sBCDEFGtespaces"})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "xdkkaism,zsupercalifragilisticexpialidociouswhui", []string{"xdkkaism", "zsupercalifragilisticexpialidociouswhui"})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "A nice list of words like antidisestablishmentarianism, pneumas,words,andono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucisnihilipilification, supertcalifragilisticexpialidociousxpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumas,words,andono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucisnihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "a,likA", []string{"a", "likA"})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "sspathis,shounormalld45,67890", []string{"sspathis", "shounormalld45", "67890"})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "hjkklpteand021,xt", []string{"hjkklpteand021", "xt"})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "A nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,m,r", []string{"pneumonoultramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis", "m", "r"})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "A nice list of wordlxyqvlipilification, supercalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "wordlxyqvlipilification,", "supercalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "[onMCSvparameter.1916C", int(6))
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "oNodtesplit2021,xt", []string{"oNodtesplit2021", "xt"})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "sspsa45,467s890", []string{"sspsa45", "467s890"})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "vpaalsorlso has n26o whitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so we should split on commas", []string{"vpaalsorlso", "has", "n26o", "whitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "we", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "This text contains no whitespaces but has  comcmas, a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvx", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "comcmas,", "a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvx"})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "xdkkazodid-ordv!mslld!derwhui", int(14))
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "odid-orderABCDEFG", int(5))
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "lTesting switlTesatinaserrorlikh spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1nd numbers like 12345,67890 commas and id-orderbsdf, hjklplilk", []string{"lTesting", "switlTesatinaserrorlikh", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "id-orderbsdf,", "hjklplilk"})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "vlike1!mll!d", int(5))
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "sspathis,shttPythonounormalld45,67890", []string{"sspathis", "shttPythonounormalld45", "67890"})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "noarma,l", []string{"noarma", "l"})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "vpaalsorlso has n26o wohitespaces, but only has commas liperiod,ke, thiantidisestablishmentarianism,s, and, that, so wei should split on commas", []string{"vpaalsorlso", "has", "n26o", "wohitespaces,", "but", "only", "has", "commas", "liperiod,ke,", "thiantidisestablishmentarianism,s,", "and,", "that,", "so", "wei", "should", "split", "on", "commas"})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "supertcalifreagilisticexpialidociousxpialidocious", int(16))
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "jwzfx14miis,m,x:53x)h3ouldyqki", []string{"jwzfx14miis", "m", "x:53x)h3ouldyqki"})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "ABCDEFJhmlFerrorG", int(5))
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "ase(efault,ntadnd,s", []string{"ase(efault", "ntadnd", "s"})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "switlTesatinaserrorlikh", int(9))
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "Testing error haas,wo(default,rds,a1ndndling when None is passed as the inoNodte22021,xtput parameter", []string{"Testing", "error", "haas,wo(default,rds,a1ndndling", "when", "None", "is", "passed", "as", "the", "inoNodte22021,xtput", "parameter"})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "Testing error handlipng whellikn None is passed as the input parameter", []string{"Testing", "error", "handlipng", "whellikn", "None", "is", "passed", "as", "the", "input", "parameter"})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "vparameter.1916", int(5))
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "This text contains no whitespaces but has  commas,a period, and  odd-order lowccommas,aercase letters esuch as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowccommas,aercase", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "thlettersis,should", []string{"thlettersis", "should"})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "hjklpteand021,xt1", []string{"hjklpteand021", "xt1"})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "(AMD464)]", int(0))
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "haas,wo(default,rds,a1ndndlingdz.olhjcymqpz,wnfx;lz.iwrohveybkgts.feaasfbyb,se", []string{"haas", "wo(default", "rds", "a1ndndlingdz.olhjcymqpz", "wnfx;lz.iwrohveybkgts.feaasfbyb", "se"})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "Asentan,sJhml", []string{"Asentan", "sJhml"})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "[oMnMSC", int(1))
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "2021wxdkaazwhvui", int(5))
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "ssucth", int(2))
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "Testing Jhmlerror handling when None is psed as the input  parametter", []string{"Testing", "Jhmlerror", "handling", "when", "None", "is", "psed", "as", "the", "input", "parametter"})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "rerrrism,r", []string{"rerrrism", "r"})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "This text contains no whuitespaces but has  commas,aa period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whuitespaces", "but", "has", "commas,aa", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "A nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticeA nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilistinice3.niA4)]cexpialidociousxpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticeA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilistinice3.niA4)]cexpialidociousxpialidocious"})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "rnice3.niiA4)]errr", int(6))
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "Testing Jhmlerror handling whes the input parametter", []string{"Testing", "Jhmlerror", "handling", "whes", "the", "input", "parametter"})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "ss4pa45,67890", []string{"ss4pa45", "67890"})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "A nice list of words like antridisestablishmens", []string{"A", "nice", "list", "of", "words", "like", "antridisestablishmens"})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "3.9ase(defwhitespaces,eault,ntand,s", []string{"3.9ase(defwhitespaces", "eault", "ntand", "s"})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "wvparpaehitaespaces", int(7))
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "This text contains no whuaPython 3.9.7 (dshouldefault, Sep 26 2021, 08:1reTesting4:53) [MSC v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whuaPython", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:1reTesting4:53)", "[MSC", "v.1916", "64", "(AMD464)]", ",itespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "3.99.antidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,A nice list of words like antidisestablishmentarianism, pneumonoultramicroscopicsilicovolcanoconiosis, floccinaucinihilipilification, supercaandlifragilisticexpialidocious7", []string{"3.99.antidA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890isestablishmentarianism,A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumonoultramicroscopicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supercaandlifragilisticexpialidocious7"})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "lTesting switlTesatinaserrorlikh spaces,A mix of spaces and commas aspaspseos,ces,Testinaserrorrderbsdf, hjklplilk", []string{"lTesting", "switlTesatinaserrorlikh", "spaces,A", "mix", "of", "spaces", "and", "commas", "aspaspseos,ces,Testinaserrorrderbsdf,", "hjklplilk"})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "ssssucth4pa45,67890", []string{"ssssucth4pa45", "67890"})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "lTesting swith spaces,A mix of spaces and commas a,like this,shounormalld split as,wo(default,rds,a1pA nice list of words like antidisestablishmentarianism, pneumono supertcalifragilisticexpialidocioussednd numbers like 12345,67890 commas and d-orderbsdf, hjklplilk", []string{"lTesting", "swith", "spaces,A", "mix", "of", "spaces", "and", "commas", "a,like", "this,shounormalld", "split", "as,wo(default,rds,a1pA", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumono", "supertcalifragilisticexpialidocioussednd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklplilk"})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "Testig", int(1))
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "lowccommas,aercase", []string{"lowccommas", "aercase"})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "Testing error handling when None is passed asameter", []string{"Testing", "error", "handling", "when", "None", "is", "passed", "asameter"})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "lowrcaJhml ed!vhllxblxyqv esd; rb o jwzfxwpfxyqki gq  trhasrfh.vph xdkazwhvui  k v!mll!d e!m,r  d zryebaproyhveybkgts.feaasfbyb,se", []string{"lowrcaJhml", "ed!vhllxblxyqv", "esd;", "rb", "o", "jwzfxwpfxyqki", "gq", "trhasrfh.vph", "xdkazwhvui", "k", "v!mll!d", "e!m,r", "d", "zryebaproyhveybkgts.feaasfbyb,se"})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "Testing withers like a, bdf, hlp", []string{"Testing", "withers", "like", "a,", "bdf,", "hlp"})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "vparramete", int(5))
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "mx", int(1))
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "dThis text contains no whitespaces but has  commas,a period, and  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "ABCDEFJhmmlFerrorG", int(5))
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "(AMDtrrf.vph464)]", int(7))
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "2021,pnepneumonoultramicroscopicsilicovolcanoconiosis,uo", []string{"2021", "pnepneumonoultramicroscopicsilicovolcanoconiosis", "uo"})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "This text contains no whuaPython 3.9.7 (dshouldefauspaccocmmaseslt, Sep 26 2021, 08:14:53) [MS C v.1916 64  (AMD464)] \n,itespaces but has  commas,a period, anad  odd-order lowercase letters such as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", "no", "whuaPython", "3.9.7", "(dshouldefauspaccocmmaseslt,", "Sep", "26", "2021,", "08:14:53)", "[MS", "C", "v.1916", "64", "(AMD464)]", ",itespaces", "but", "has", "commas,a", "period,", "anad", "odd-order", "lowercase", "letters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "supertcalifragiliusticexpialidocious", int(12))
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "itt", int(2))
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "Testing Jh when None is psed as tspaspsos,cevparameter.1916s,Testinaserrorhe input parameteir", []string{"Testing", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,cevparameter.1916s,Testinaserrorhe", "input", "parameteir"})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "jwzfx14miis,yqki", []string{"jwzfx14miis", "yqki"})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as bd, fhhj, and nprtvxz", []string{"dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-oretters", "such", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "vparpe", int(4))
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "wtiwithth", int(5))
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "Testing Jhmlerror handling when None is passed as the inpNodtexxtmetter", []string{"Testing", "Jhmlerror", "handling", "when", "None", "is", "passed", "as", "the", "inpNodtexxtmetter"})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "A nice list of words like antidisestablishmentairian floccinaucinihilipilification, supertcalifragilisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentairian", "floccinaucinihilipilification,", "supertcalifragilisticexpialidocious"})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "Testihlpng Jh when None is psed as tspaspsos,ces,Testinaserrorhe input parameter", []string{"Testihlpng", "Jh", "when", "None", "is", "psed", "as", "tspaspsos,ces,Testinaserrorhe", "input", "parameter"})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "3..99.", int(0))
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "A nice list of words like antildisestablishmentarianism, pneumonoulNodteaand021,xttramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis, floccinaucinihilipilification, supertcalifragilsisticexpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antildisestablishmentarianism,", "pneumonoulNodteaand021,xttramicroscopABCDEFJhmlerrorGicsilicovolcanoconiosis,", "floccinaucinihilipilification,", "supertcalifragilsisticexpialidocious"})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcalifragilisticexpialidociousd,s", []string{"ase(efault,ntadnA", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "supertcalifragilisticexpialidociousd,s"})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "A nice list of words like antidisestablishmentarianism, pneumas,words,andono supertcalifragilisticeA nice list of words li,ke antidisestablishmentarianism, pneumonoucltramicroflJhml ed!vhllxblxyqv sesd; b o jwzfxwpfxyqki gq  trrfh.vph xdkaTesting with spsos, commas and d-order lowercase letthandlingers like a, bdf, hjklpzrwhvui  k v!mll!d eh!m,r  d zryebaproyqtmq. mplizuvx;z dz.olhjcymqpz,Testing with spsos, commas and d-order lowercase letters like a, bdf, hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,occinaucinihilipilification,scopicsilicovolcanoconiosis, floccinaucisnihilipilification, supertcalifragilisticexpialidociousxpialidocious", []string{"A", "nice", "list", "of", "words", "like", "antidisestablishmentarianism,", "pneumas,words,andono", "supertcalifragilisticeA", "nice", "list", "of", "words", "li,ke", "antidisestablishmentarianism,", "pneumonoucltramicroflJhml", "ed!vhllxblxyqv", "sesd;", "b", "o", "jwzfxwpfxyqki", "gq", "trrfh.vph", "xdkaTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letthandlingers", "like", "a,", "bdf,", "hjklpzrwhvui", "k", "v!mll!d", "eh!m,r", "d", "zryebaproyqtmq.", "mplizuvx;z", "dz.olhjcymqpz,Testing", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpwnfx;lz.iwrohveybkgts.feaasfbyb,occinaucinihilipilification,scopicsilicovolcanoconiosis,", "floccinaucisnihilipilification,", "supertcalifragilisticexpialidociousxpialidocious"})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "ssspsa45,467s890upertcalifragiliusticexpialidocious", []string{"ssspsa45", "467s890upertcalifragiliusticexpialidocious"})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "this,shouTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpd", []string{"this,shouTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpd"})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "Testing switth spaces, commas and d-orderbsdf, hjklp", []string{"Testing", "switth", "spaces,", "commas", "and", "d-orderbsdf,", "hjklp"})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "This text contains ,em,rno whitespaces but has  ccommas,a period, anPython 3.9.7 (dshouldeffault, Sep 126 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \nd  odd-order lowercasel letters esuch as bd, fhhj, and nprtvxz", []string{"This", "text", "contains", ",em,rno", "whitespaces", "but", "has", "ccommas,a", "period,", "anPython", "3.9.7", "(dshouldeffault,", "Sep", "126", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]", "d", "odd-order", "lowercasel", "letters", "esuch", "as", "bd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "hjklplilk", int(6))
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "pneumonoultramicroswtiwiththcopABCDEFJhmlerrorGicsilicovolcanoconiosis,m,r", []string{"pneumonoultramicroswtiwiththcopABCDEFJhmlerrorGicsilicovolcanoconiosis", "m", "r"})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "nantidA mix of spaces and commas a,like this,should sspa45,67890isestablishmentarianism,26o", []string{"nantidA", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sspa45,67890isestablishmentarianism,26o"})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "like1", int(1))
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as Testing error handling when None is passed asameterbd, fhhj, and nprtvxz", []string{"dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-oretters", "such", "as", "Testing", "error", "handling", "when", "None", "is", "passed", "asameterbd,", "fhhj,", "and", "nprtvxz"})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "psTesting swith spaces, commas and d-orderbsdf, hjklpeed", []string{"psTesting", "swith", "spaces,", "commas", "and", "d-orderbsdf,", "hjklpeed"})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, s(dshoiuldefault,upertcalifragilisticexpialidociousd,s", []string{"ase(efault,ntadnA", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "s(dshoiuldefault,upertcalifragilisticexpialidociousd,s"})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "odd-oretters", int(6))
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "odid-ordv!moslld!dr", int(10))
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "ase(defwhitespacexvparams,ault,ntand,s", []string{"ase(defwhitespacexvparams", "ault", "ntand", "s"})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "Python 3.9.7 (dshouldefault, Sep 262 2021, 08:14:53) [MSC v.1916  64 bit (AMD64)] \n", []string{"Python", "3.9.7", "(dshouldefault,", "Sep", "262", "2021,", "08:14:53)", "[MSC", "v.1916", "64", "bit", "(AMD64)]"})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "A mix of spaces and commas a,like this,should sTesting Jhmlerror handling when Nod as the input parametterspa45,67spsos,890", []string{"A", "mix", "of", "spaces", "and", "commas", "a,like", "this,should", "sTesting", "Jhmlerror", "handling", "when", "Nod", "as", "the", "input", "parametterspa45,67spsos,890"})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "spaspseos,ces,Testinasthis,shouTesting with spsos, commas and d-order lowercase letters like a, bdf, hjklpderror", []string{"spaspseos,ces,Testinasthis,shouTesting", "with", "spsos,", "commas", "and", "d-order", "lowercase", "letters", "like", "a,", "bdf,", "hjklpderror"})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "Nodte2021,ase(defwhitespaces,eault,ntand,sxt", []string{"Nodte2021", "ase(defwhitespaces", "eault", "ntand", "sxt"})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "rerrrr", int(5))
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "[onM.1916C", int(1))
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "a,lilkA", []string{"a", "lilkA"})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "ssspsa45,467s8and90upertcalifragiliusticexpialidocious", []string{"ssspsa45", "467s8and90upertcalifragiliusticexpialidocious"})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "Testing swith spaces,A mix of spaces and co mmas a,like this,should split as,wo(default,rds,a1nd numbers like 12345,67890 commas and d-orderbsdf, hjklp", []string{"Testing", "swith", "spaces,A", "mix", "of", "spaces", "and", "co", "mmas", "a,like", "this,should", "split", "as,wo(default,rds,a1nd", "numbers", "like", "12345,67890", "commas", "and", "d-orderbsdf,", "hjklp"})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "NPython 3.9.7 (dshouldefault, Sep 26 2021, 08:14:53) [MSC v.1916  64jwzfxwpfxyqpki bit (AMD64)] \nhjklpoonee", []string{"NPython", "3.9.7", "(dshouldefault,", "Sep", "26", "2021,", "08:14:53)", "[MSC", "v.1916", "64jwzfxwpfxyqpki", "bit", "(AMD64)]", "hjklpoonee"})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "ase(efault,ntadnA nice list of words like antidisestablishmentarian floccinaucinihilipilification, supertcaliifragilisticexpialidociousd,s", []string{"ase(efault,ntadnA", "nice", "list", "of", "words", "like", "antidisestablishmentarian", "floccinaucinihilipilification,", "supertcaliifragilisticexpialidociousd,s"})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "dThis text contains no whitespaces but has  commas,a period, and  odd-oretters such as Testing error handling when None is passed asameterbd, fhhjrtvxz", []string{"dThis", "text", "contains", "no", "whitespaces", "but", "has", "commas,a", "period,", "and", "odd-oretters", "such", "as", "Testing", "error", "handling", "when", "None", "is", "passed", "asameterbd,", "fhhjrtvxz"})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
}
