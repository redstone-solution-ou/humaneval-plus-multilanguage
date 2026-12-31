package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, words []string, expected []string) {
	t.Helper()
	result := SortedListSum(words)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{"aa", "a", "aaa"}, []string{"aa"})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"school", "AI", "asdf", "b"}, []string{"AI", "asdf", "school"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{"d", "b", "c", "a"}, []string{})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"d", "dcba", "abcd", "a"}, []string{"abcd", "dcba"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"AI", "ai", "au"}, []string{"AI", "ai", "au"})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"a", "b", "b", "c", "c", "a"}, []string{})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"aaaa", "bbbb", "dd", "cc"}, []string{"cc", "dd", "aaaa", "bbbb"})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"programming", "python", "java", "ruby"}, []string{"java", "ruby", "python"})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"apple", "orange", "banana", "grapefruit"}, []string{"banana", "orange", "grapefruit"})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"abcd", "efgh", "ijkl", "mnop"}, []string{"abcd", "efgh", "ijkl", "mnop"})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"hello", "world", "this", "is", "a", "test"}, []string{"is", "test", "this"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"dog", "cat", "bird", "fish", "lizard"}, []string{"bird", "fish", "lizard"})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"aaaa", "bb", "cccc", "ddd"}, []string{"bb", "aaaa", "cccc"})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"the", "quick", "fox", "jumps", "over", "the", "lazy", "dog"}, []string{"lazy", "over"})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"python", "is", "a", "popular", "language"}, []string{"is", "python", "language"})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, []string{"this", "list", "has", "words", "of", "different", "lengths"}, []string{"of", "list", "this"})
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, []string{"racecar", "deified", "civic", "level", "rotor"}, []string{})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"bb", "cccc", "ddd"}, []string{"bb", "cccc"})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, []string{"efgh", "ijkl", "mnop"}, []string{"efgh", "ijkl", "mnop"})
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, []string{"popuolar", "python", "is", "", "popular", "language"}, []string{"", "is", "python", "language", "popuolar"})
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, []string{"hello", "world", "this", "jumpshello", "telizardst", "istest", "a", "test"}, []string{"test", "this", "istest", "jumpshello", "telizardst"})
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, []string{"abcdifferentd", "efgh", "ijkl", "mnop"}, []string{"efgh", "ijkl", "mnop"})
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, []string{"aajavaa", "fox", "cccc", "ddd"}, []string{"cccc"})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, []string{"programming", "python", "", "java", "ruby"}, []string{"", "java", "ruby", "python"})
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, []string{"aaaa", "bb", "cccc", "ccccc", "ddd"}, []string{"bb", "aaaa", "cccc"})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, []string{"popuolar", "lizardpython", "is", "", "popular", "jumps"}, []string{"", "is", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, []string{"popuolar", "is", "", "popular", "language"}, []string{"", "is", "language", "popuolar"})
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, []string{"poupular", "popuolar", "lizardpython", "is", "", "popular", "jumps"}, []string{"", "is", "popuolar", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"python", "is", "popular", "language", "language"}, []string{"is", "python", "language", "language"})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, []string{"aajavaa", "fox", "ddd", "fox"}, []string{})
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, []string{"programming", "python", "ruby"}, []string{"ruby", "python"})
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, []string{"bb", "cccc", "ddd", "ddd"}, []string{"bb", "cccc"})
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, []string{"poupular", "lizardpython", "is", "", "popular"}, []string{"", "is", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"poupular", "lizardpython", "is", "popular"}, []string{"is", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, []string{"this", "list", "halevels", "words", "of", "different", "lengths"}, []string{"of", "list", "this", "halevels"})
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, []string{"the", "quick", "hello", "fox", "jumps", "over", "the", "lazy", "dog"}, []string{"lazy", "over"})
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, []string{"aajavaa", "appleffoxox", "ddd", "fox", "aajavaa"}, []string{})
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, []string{"apple", "ojumpsnge", "banana", "bananna", "grapefruit"}, []string{"banana", "grapefruit"})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, []string{"dog", "cat", "bird", "fish", "lizard", "fish"}, []string{"bird", "fish", "fish", "lizard"})
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, []string{"popuolar", "python", "is", "hello"}, []string{"is", "python", "popuolar"})
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, []string{"hello", "st", "world", "this", "is", "a", "test", "this"}, []string{"is", "st", "test", "this", "this"})
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, []string{"aapple", "orange", "banana", "aapple", "banana"}, []string{"aapple", "aapple", "banana", "banana", "orange"})
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, []string{"hello", "world", "this", "jumpshello", "telizardst", "hetestllo", "istest", "a", "test", "a"}, []string{"test", "this", "istest", "jumpshello", "telizardst"})
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, []string{"aaaa", "bb", "cccc", "ccccc", "cccc", "ddd"}, []string{"bb", "aaaa", "cccc", "cccc"})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, []string{"aajaisaa", "ddd", "fox"}, []string{"aajaisaa"})
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, []string{"hlizardello", "hello", "world", "this", "has", "a", "test"}, []string{"test", "this"})
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, []string{"hello", "world", "this", "thiis", "jumpshello", "telizardst", "istest", "a", "test", "istest"}, []string{"test", "this", "istest", "istest", "jumpshello", "telizardst"})
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, []string{"hello", "world", "this", "thiis", "jumpshello", "telizardst", "istest", "a", "test"}, []string{"test", "this", "istest", "jumpshello", "telizardst"})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, []string{"python", "java", "ruby"}, []string{"java", "ruby", "python"})
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, []string{"banan", "orange", "banana", "aapple", "banana"}, []string{"aapple", "banana", "banana", "orange"})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, []string{"quick", "fox", "jumps", "over", "the", "lazy", "dog"}, []string{"lazy", "over"})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"bb", "a", "orange", "ddd", "ddd"}, []string{"bb", "orange"})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, []string{"poupular", "banan", "orange", "banana", "aapple", "banana"}, []string{"aapple", "banana", "banana", "orange", "poupular"})
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, []string{"abcd", "popuolar", "lizardpython", "is", "", "popular", "jumps"}, []string{"", "is", "abcd", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"aaaa", "bb", "cccc", "ccccc"}, []string{"bb", "aaaa", "cccc"})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, []string{"lizardplython", "abcd", "popuolar", "lizardpython", "is", "", "popular", "jumps"}, []string{"", "is", "abcd", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, []string{"aajavajumpshelloa", "appleffoxox", "ddd", "fox", "aajavaa"}, []string{})
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, []string{"abcd", "popuolar", "lizardpython", "is", "bananna", "popular", "jumps"}, []string{"is", "abcd", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, []string{"efgh", "ijkl", "mlizardplythonnop"}, []string{"efgh", "ijkl"})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, []string{"poupular", "lizardpython", "is", "", "popular", ""}, []string{"", "", "is", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, []string{"hello", "world", "this", "thiis", "jumpshello", "telizardst", "istest", "a", "test", "istest", "this"}, []string{"test", "this", "this", "istest", "istest", "jumpshello", "telizardst"})
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, []string{"poupular", "popuolar", "poupuar", "lizardpython", "is", "", "popular", "jumps"}, []string{"", "is", "popuolar", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, []string{"popuolar", "python", "is", "sis", "hello"}, []string{"is", "python", "popuolar"})
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, []string{"aaaa", "bb", "cccc", "ccccc", "bb"}, []string{"bb", "bb", "aaaa", "cccc"})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, []string{"racecar", "deified", "civic", "level", "rotor", "racecar"}, []string{})
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, []string{"programming", "python", "ruby", "programming"}, []string{"ruby", "python"})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"aaaa", "bb", "cccc", "ccccc", "ddd", "cccc", "ddd"}, []string{"bb", "aaaa", "cccc", "cccc"})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, []string{"popuolar", "lizardpython", "is", "", "popular", "jumps", "jumps"}, []string{"", "is", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, []string{"poupular", "appleffoxoxle", "banan", "orange", "banana", "aapple", "banana"}, []string{"aapple", "banana", "banana", "orange", "poupular"})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, []string{"abcdracecar", "efgh", "ijkl", "abdracecar", "mnop", "mnop", "mnop"}, []string{"efgh", "ijkl", "mnop", "mnop", "mnop", "abdracecar"})
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, []string{"poupular", "popuolar", "lizardpython", "is", "", "popular", "jumps", "is"}, []string{"", "is", "is", "popuolar", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, []string{"racecar", "cicvic", "deified", "civic", "level", "rotor", "civic"}, []string{"cicvic"})
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, []string{"aaaa", "bb", "cccc", "lengths", "ddd", "cccc", "ddd"}, []string{"bb", "aaaa", "cccc", "cccc"})
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, []string{"aajavaa", "aaajavaa", "cccc"}, []string{"cccc", "aaajavaa"})
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, []string{"cccccc", "aaaa", "cccc", "ccccc"}, []string{"aaaa", "cccc", "cccccc"})
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, []string{"hello", "world", "this", "a", "hello"}, []string{"this"})
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, []string{"aaaa", "bb", "cccc", "ccccc", "ddd", "cccc", "ddd", "bb"}, []string{"bb", "bb", "aaaa", "cccc", "cccc"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, []string{"aaaa", "bb", "cccc", "", "ccccc", "ddd"}, []string{"", "bb", "aaaa", "cccc"})
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, []string{"poupular", "world", "popuolar", "lizardpython", "abcdifferentd", "is", "", "popular", "jumps"}, []string{"", "is", "popuolar", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, []string{"the", "quick", "hello", "fox", "jumps", "over", "the", "lazy", "dog", "the"}, []string{"lazy", "over"})
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, []string{"poupular", "iss", "lizardpython", "is", "popular"}, []string{"is", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, []string{"abcd", "popuolar", "lizardpython", "is", "popuar", "", "popular", "jumps"}, []string{"", "is", "abcd", "popuar", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, []string{"banan", "orange", "banana", "aapple", "aapccccccple", "banana"}, []string{"aapple", "banana", "banana", "orange", "aapccccccple"})
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, []string{"python", "is", "aa", "a", "language", "aa", "a"}, []string{"aa", "aa", "is", "python", "language"})
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, []string{"abcdifferentd", "efgh", "ijkl", "mnrubyp"}, []string{"efgh", "ijkl"})
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, []string{"bbb", "aaaa", "bb", "cccc", "ccccc", "cccc", "ddd", "lizardpython", "ddd"}, []string{"bb", "aaaa", "cccc", "cccc", "lizardpython"})
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, []string{"efgh", "iijkl", "ijkl", "mnop"}, []string{"efgh", "ijkl", "mnop"})
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, []string{"poupular", "iss", "lizardpython", "poupulworldar", "is", "popular"}, []string{"is", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, []string{"banan", "banana", "aapple", "aapccccccple", "banana"}, []string{"aapple", "banana", "banana", "aapccccccple"})
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, []string{"the", "quick", "hello", "fox", "jumps", "over", "the", "lazy", "the", "fojavax", "the"}, []string{"lazy", "over"})
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, []string{"this", "racecarlengths", "list", "has", "words", "of", "different", "lengths", "has"}, []string{"of", "list", "this", "racecarlengths"})
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, []string{"aaaa", "cccccc", "bb", "cccc", "", "ccccc", "ddd"}, []string{"", "bb", "aaaa", "cccc", "cccccc"})
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, []string{"abcdifferentd", "abcdifferrentd", "effgh", "ijkl", "mnop"}, []string{"ijkl", "mnop", "abcdifferrentd"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, []string{"cccc", "appleffoxox", "aajavaa"}, []string{"cccc"})
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, []string{"popuolar", "python", "is", "sis", "hello", "hello"}, []string{"is", "python", "popuolar"})
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, []string{"aaaa", "b", "cccc", "ccccc", "ddd", "cccc", "ddd", "bb"}, []string{"bb", "aaaa", "cccc", "cccc"})
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, []string{"abcdifferentd", "efgh", "ijkl", "mnrubyp", "efgh"}, []string{"efgh", "efgh", "ijkl"})
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, []string{"cccccc", "aaaaa", "cccc", "ccccc", "aaaaa"}, []string{"cccc", "cccccc"})
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, []string{"python", "is", "l", "popular", "language", "language"}, []string{"is", "python", "language", "language"})
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, []string{"dog", "cat", "bird", "birdorange", "fish", "lizard", "fish"}, []string{"bird", "fish", "fish", "lizard", "birdorange"})
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, []string{"jumlistps", "popuolar", "lizardpython", "is", "", "popular", "jumps", "jumps"}, []string{"", "is", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"racecar", "deified", "civic", "level", "lizardplython", "rotor"}, []string{})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"jumlistps", "popuolar", "lizardpython", "is", "", "jumps", "jumps"}, []string{"", "is", "popuolar", "lizardpython"})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"poupular", "world", "popuolar", "lizardpython", "abcdifferentd", "is", "", "jumps"}, []string{"", "is", "popuolar", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"poupular", "popuolar", "lizardpython", "is", "", "popular", "jumps", "is", "is"}, []string{"", "is", "is", "is", "popuolar", "poupular", "lizardpython"})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"isappleffoxox", "python", "is", "a", "popular", "language"}, []string{"is", "python", "language"})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"poupular", "orange", "banana", "paapple", "banana", "paapple"}, []string{"banana", "banana", "orange", "poupular"})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"a", "bc", "def", "ghij", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"abcd", "efg", "hi", "jkl", "mno"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, []string{"abc", "def", "ghi", "jkl", "mno"}, []string{})
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, []string{"aaa", "aa", "a", "bbb", "bb", "b"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"apple", "banana", "cherry", "date", "grape", "kiwi", "lemon"}, []string{"date", "kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"aaaa", "bbb", "ccc", "dddd", "ee", "ffffff"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, []string{"Hello", "world", "Programming", "is", "awesome", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, []string{"aaa", "aa", "a", "bb", "b"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"aaa", "aa", "", "bb", "bb"}, []string{"", "aa", "bb", "bb"})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"abcd", "efg", "ccccc", "jkl", "mno"}, []string{"abcd"})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, []string{"a", "bc", "def", "ghij", "klmno", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, []string{"Hello", "world", "Programming", "is", "klmno", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"a", "ghj", "bc", "def", "ghij", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, []string{"a", "bc", "def", "klmnccccco", "ghij", "klmno"}, []string{"bc", "ghij", "klmnccccco"})
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, []string{"aa", "bc", "def", "klmnccccco", "ghij", "klmno"}, []string{"aa", "bc", "ghij", "klmnccccco"})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"aaa", "aa", "a", "bb", "b", "a"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"abcd", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno"}, []string{"abcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, []string{"apple", "banana", "cherry", "datdddd", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, []string{"Hello", "world", "Programming", "aaaa", "awesome", "Python"}, []string{"aaaa", "Python"})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, []string{"aa", "bc", "def", "klmnccccco", "klmno"}, []string{"aa", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, []string{"stu", "world", "Programming", "is", "awesome", "Programmaaaaing", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"a", "bc", "def", "ghij", "klmno", "sssssssklmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"Hello", "world", "Programming", "is", "klmno", "Python", "Programming"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"Hello", "world", "Programming", "is", "klmno", "aaa"}, []string{"is"})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, []string{"Hello", "Programming", "is", "awesome"}, []string{"is"})
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, []string{"Hello", "world", "Programming", "is", "klmno", "Python", "cccc", "Programming"}, []string{"is", "cccc", "Python"})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"a", "bc", "ddef", "klmnccccco", "gcccchij", "klmno"}, []string{"bc", "ddef", "gcccchij", "klmnccccco"})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, []string{"aaaa", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, []string{"aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc"}, []string{"ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, []string{"aa", "a", "bbbb", "bb", "b"}, []string{"aa", "bb", "bbbb"})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"hqri", "abcd", "efg", "hiee", "jkl", "mno"}, []string{"abcd", "hiee", "hqri"})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, []string{"sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Python"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, []string{"apple", "zzzzz", "banana", "cherry", "date", "grape", "kiwi", "lemon"}, []string{"date", "kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, []string{"aaaa", "bb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc"}, []string{"bb", "ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"aa", "bc", "def", "klmnccccco", "klmno", "bc"}, []string{"aa", "bc", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"Hello", "world", "zzzzz", "Programming", "is", "klmno", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, []string{"apple", "sssssss", "banana", "cherry", "date", "grape", "lemon"}, []string{"date", "banana", "cherry"})
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, []string{"aaa", "aa", "a", "bb", "b", "a", "a"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, []string{"a", "Python", "def", "ghij", "kiwi"}, []string{"ghij", "kiwi", "Python"})
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, []string{"a", "Python", "def", "ghij", "kiwi", "kiwi"}, []string{"ghij", "kiwi", "kiwi", "Python"})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, []string{"aa", "aaa", "bbbb", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, []string{"Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming"}, []string{"is", "date", "Python"})
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, []string{"Hello", "world", "Programming", "is", "", "Python"}, []string{"", "is", "Python"})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world"}, []string{"is", "date", "Python"})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "rrrrrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr"})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"Hello", "world", "is", "klmno", "Pythonklmno", "cccc", "klmno"}, []string{"is", "cccc"})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"abcd", "ccccc", "efg", "ccccc", "jkl", "mno"}, []string{"abcd"})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"aa", "a", "cccc", "bb", "b", "bbbb"}, []string{"aa", "bb", "bbbb", "cccc"})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, []string{"cccc", "abc", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, []string{"cccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr"})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, []string{"lemon", "aaaa", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, []string{"Hello", "world", "Programming", "is", "", "Pytthon"}, []string{"", "is"})
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, []string{"cccc", "ddd", "ee", "zzzz", "yy", "ddddate", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, []string{"cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, []string{"Hellddddd", "Hello", "worlld", "world", "Programming", "wdorld", "aaaa", "awesome", "Python", "awesome"}, []string{"aaaa", "Python", "wdorld", "worlld"})
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, []string{"awesddefome", "sttghju", "world", "wobcrld", "Programming", "is", "awesome", "Programmaaraaing", "Python"}, []string{"is", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, []string{"aaaa", "bbb", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"datdddd", "aaa", "aa", "", "bb", "bb"}, []string{"", "aa", "bb", "bb"})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"aa", "bc", "klmnccccco", "klmno"}, []string{"aa", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "jkl", "mno"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, []string{"stu", "world", "Progra", "ee", "awesome", "Programmaaaaing", "Python"}, []string{"ee", "Progra", "Python"})
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, []string{"a", "bc", "def", "ghijHello", "klmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "vwxy"})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, []string{"a", "bc", "yy", "def", "ghij", "klmno", "klmno", "ghij", "def"}, []string{"bc", "yy", "ghij", "ghij"})
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, []string{"cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "cccc"}, []string{"ee", "yy", "cccc", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, []string{"Hello", "woorld", "Programming", "is", "klmno", "nklmno", "Python", "Programming", "Hello"}, []string{"is", "Python", "nklmno", "woorld"})
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, []string{"dbananaef", "a", "Python", "def", "ghij", "kiwi", "kiwi"}, []string{"ghij", "kiwi", "kiwi", "Python"})
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, []string{"dbananaef", "a", "Python", "def", "ghij", "ikiwi", "kiwi"}, []string{"ghij", "kiwi", "Python"})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"stu", "world", "Programming", "is", "Programmaaaaing", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, []string{"a", "bcc", "def", "ghijHello", "bb", "pp", "qr", "stu", "vwxy"}, []string{"bb", "pp", "qr", "vwxy"})
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, []string{"cccc", "ddd", "ee", "yy", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"aa", "bc", "klmnccccco", "o", "klmno"}, []string{"aa", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, []string{"aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff"}, []string{"ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, []string{"Hello", "world", "Programming", "is", "", "Pytthon", "world"}, []string{"", "is"})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, []string{"cccc", "ddd", "yy", "xxxxx", "rrrrrr", "sssssss"}, []string{"yy", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, []string{"a", "ghj", "bc", "def", "gghij", "klmno", "def"}, []string{"bc"})
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, []string{"a", "def", "kiwi"}, []string{"kiwi"})
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, []string{"a", "bc", "def", "ghij", "o", "sssssssklmno", "p", "stu", "vwxy"}, []string{"bc", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, []string{"a", "bc", "def", "klmnccccco", "klmno"}, []string{"bc", "klmnccccco"})
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, []string{"cccc", "ee", "yy", "xxxxx", "rrrrrr", "sssssss", "sssssss"}, []string{"ee", "yy", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"apple", "banana", "cherry", "date", "grapre", "grape", "kiwi", "lemon"}, []string{"date", "kiwi", "banana", "cherry", "grapre"})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"sttu", "world", "Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "Python"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, []string{"aaa", "aa", "ikiwi", "bb", "b", "a"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, []string{"aaa", "bc", "def", "klmnccccco", "klmno", "bc"}, []string{"bc", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, []string{"aa", "bc", "klmnccccco", "o", "wobcrld"}, []string{"aa", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, []string{"cccc", "abc", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "sssssss"}, []string{"ee", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, []string{"stu", "prld", "Progra", "ee", "awesome", "Progmmaaaaing", "Python"}, []string{"ee", "prld", "Progra", "Python"})
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, []string{"cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "xxxxxx", "sssssss"}, []string{"ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr", "xxxxxx"})
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, []string{"cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "ddddat", "rrrrrr"})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, []string{"sttu", "world", "is", "awesome", "Programmaaraaing", "Python"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "rrrrrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr"})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"Hello", "rrraarrr", "zzzzz", "Programming", "is", "klmno", "Python"}, []string{"is", "Python", "rrraarrr"})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, []string{"a", "def", "klmnccccco", "klmno"}, []string{"klmnccccco"})
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, []string{"aa", "aaa", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "eeeeee"})
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, []string{"aa", "o", "bbbb", "bb", "b"}, []string{"aa", "bb", "bbbb"})
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, []string{"aa", "klmnccccco", "o", "cwobcrld"}, []string{"aa", "cwobcrld", "klmnccccco"})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, []string{"Hello", "world", "Progrprldamming", "is", "klmno", "Python", "cccc", "Programming"}, []string{"is", "cccc", "Python"})
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, []string{"stu", "Prograomming", "is", "awesome", "Programmaaaaing", "Python"}, []string{"is", "Python", "Prograomming"})
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, []string{"aa", "aaa", "bbbb", "ddddd", "eeeeee"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, []string{"aa", "aaa", "ccccc", "ddddd", "eeeeee", "aaa"}, []string{"aa", "eeeeee"})
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, []string{"yy", "sttu", "world", "is", "awesome", "Programmaaraaing", "Python", "world"}, []string{"is", "yy", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, []string{"cccc", "abc", "zzzz", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "sssssss"}, []string{"cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, []string{"Hello", "world", "Programming", "", "klmno", "aaa", "aaa"}, []string{""})
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, []string{"a", "Python", "def", "ghij", "kiwi", "kiwi", "def"}, []string{"ghij", "kiwi", "kiwi", "Python"})
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, []string{"klmno", "abcd", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno", "abcd"}, []string{"abcd", "abcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, []string{"Hello", "world", "is", "HeHellollo", "klmno", "Python", "Programming"}, []string{"is", "Python", "HeHellollo"})
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, []string{"a", "def", "klmnccccco", "klmno", "a"}, []string{"klmnccccco"})
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, []string{"sttu", "world", "Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "Python", "ikiwi"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, []string{"ddddd", "sttu", "world", "apple", "is", "awesome", "Programmaaraaing", "Python"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, []string{"world", "is", "", "Pytthon", "world"}, []string{"", "is"})
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, []string{"Hello", "world", "Programing", "is", "awesome", "Python"}, []string{"is", "Python", "Programing"})
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, []string{"a", "ee", "def", "ghij", "o", "sssssssklmno", "p", "stu", "vwxy"}, []string{"ee", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, []string{"abcd", "efg", "ccc", "hi", "jkl", "mno"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, []string{"Hello", "Porogramming", "is", "awesome"}, []string{"is", "Porogramming"})
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, []string{"vwxy", "world", "is", "klmno", "Pythonklmno", "cccc", "wdorld", "klmno"}, []string{"is", "cccc", "vwxy", "wdorld"})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, []string{"aaaa", "bbb", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc", "ccc"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, []string{"Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "Python"}, []string{"is", "date", "Python", "Python"})
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, []string{"cccc", "ddd", "ee", "yy", "ddddate", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, []string{"rrrrrr", "bc", "def", "ghij", "klmno", "mklmno"}, []string{"bc", "ghij", "mklmno", "rrrrrr"})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, []string{"hqri", "efg", "hiee", "jkl", "mno"}, []string{"hiee", "hqri"})
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, []string{"aaa", "ab", "a", "bbb", "bb", "b"}, []string{"ab", "bb"})
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, []string{"a", "def", "ghijHello", "klmno", "p", "qr", "stu", "vvwxy"}, []string{"qr"})
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, []string{"Hello", "world", "Programming", "is", "rrraarrr", "date", "Python", "Programming", "Programming"}, []string{"is", "date", "Python", "rrraarrr"})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, []string{"a", "Python", "vvwxy", "def", "kiwwi", "ghij", "kiwi"}, []string{"ghij", "kiwi", "Python"})
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, []string{"Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "Python", "world"}, []string{"is", "date", "Python", "Python"})
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, []string{"aa", "aaa", "awesome", "ccccc", "ddd", "ddddd"}, []string{"aa"})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, []string{"a", "bc", "def", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, []string{"a", "ghhj", "bc", "def", "gghij", "klmno", "def"}, []string{"bc", "ghhj"})
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, []string{"a", "bc", "def", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "stu", "vwxy", "kolmddddno"}, []string{"bc", "ghij", "vwxy", "kolmddddno", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, []string{"Hello", "rrraarrr", "zzzzz", "Programming", "is", "klmno", "cwobcrld"}, []string{"is", "cwobcrld", "rrraarrr"})
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, []string{"apple", "banana", "lemmon", "cherry", "datdddd", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana", "cherry", "lemmon"})
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, []string{"cccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, []string{"dddefef", "aa", "aaa", "bbbb", "ddddd", "ddef"}, []string{"aa", "bbbb", "ddef"})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "zzzz", "zzzz"}, []string{"ee", "yy", "cccc", "dddd", "zzzz", "zzzz", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, []string{"apple", "sssssss", "banana", "cherry", "date", "grape", "lemonn", "banana", "lemonn"}, []string{"date", "banana", "banana", "cherry", "lemonn", "lemonn"})
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, []string{"aa", "aa", "ccccc", "ddbananaefdd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "aa", "eeeeee", "ddbananaefdd"})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, []string{"a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, []string{"a", "bc", "def", "vvwxyhij", "klmnccccco", "ghij", "klmno"}, []string{"bc", "ghij", "vvwxyhij", "klmnccccco"})
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, []string{"cccc", "ddd", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"yy", "yy", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, []string{"Hello", "is", "awesome"}, []string{"is"})
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "kiwi", "mno"}, []string{"hi", "abcd", "kiwi"})
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, []string{"Hello", "p", "world", "Programming", "is", "awesome", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, []string{"aa", "aaa", "awesome", "ccccc", "ddd"}, []string{"aa"})
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, []string{"Hello", "woorld", "Programming", "is", "klmno", "nklmno", "Python", "Programming", "Hello", "is", "nklmno"}, []string{"is", "is", "Python", "nklmno", "nklmno", "woorld"})
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, []string{"abcd", "jjis", "efg", "hi", "jkworlldl", "jkl", "mno"}, []string{"hi", "abcd", "jjis"})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, []string{"ddbananaefdd", "cbc", "aaa", "bc", "def", "klmno", "bc"}, []string{"bc", "bc", "ddbananaefdd"})
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, []string{"aa", "o", "grapebbbb", "bb", "b"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, []string{"aa", "aa", "ddbananaefdd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "aa", "eeeeee", "ddbananaefdd"})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"ddbananaefdd", "cbc", "aaa", "bc", "klmno", "bc"}, []string{"bc", "bc", "ddbananaefdd"})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"Hello", "is", "awesome", "is"}, []string{"is", "is"})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"cccc", "ddd", "ee", "zzznklmnolz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "cccc"}, []string{"ee", "yy", "cccc", "cccc", "dddd", "rrrrrr"})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"Hello", "world", "Programming", "is", "klmno", "aaa", "Hello"}, []string{"is"})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, []string{"a", "bc", "def", "worlld", "klmnccccco", "ghij", "klmno", "klmnccccco", "a"}, []string{"bc", "ghij", "worlld", "klmnccccco", "klmnccccco"})
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, []string{"aa", "o", "bbbb", "bb", "b", "b"}, []string{"aa", "bb", "bbbb"})
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, []string{"world", "is", "awesome", "Programmaaraaing", "Python"}, []string{"is", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, []string{"a", "bc", "def", "ghij", "klmnccccco", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy", "def"}, []string{"bc", "qr", "ghij", "vwxy", "klmnccccco", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, []string{"aaaa", "bb", "ghij", "cPytthonc", "dddd", "ee", "ffffff", "ccc", "aaaa"}, []string{"bb", "ee", "aaaa", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, []string{"aaaa", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, []string{"datdddd", "aaa", "aa", "", "bb"}, []string{"", "aa", "bb"})
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, []string{"Programmaaaaing", "aaa", "aa", "", "bb", "bb", ""}, []string{"", "", "aa", "bb", "bb"})
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, []string{"aa", "o", "bbbb", "Programmaaaaing", "bb", "b"}, []string{"aa", "bb", "bbbb"})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "jkl", "Programmaaaaing", "jkl"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, []string{"bbc", "awesome", "yy", "ddef", "klmnccccco", "gcccchij", "klmno"}, []string{"yy", "ddef", "gcccchij", "klmnccccco"})
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, []string{"cccc", "dddgrape", "yy", "xxxxx", "rrrrrrr", "sssssss", "yy"}, []string{"yy", "yy", "cccc", "dddgrape"})
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, []string{"stu", "lemonn", "is", "awesome", "Programmaaaaing", "Python"}, []string{"is", "Python", "lemonn"})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, []string{"apple", "banana", "cherry", "date", "grapre", "grape", "kiwi", "lemon", "grape"}, []string{"date", "kiwi", "banana", "cherry", "grapre"})
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, []string{"cccc", "ddd", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "sssssss", "cbccc"}, []string{"ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"cccc", "abc", "ee", "rrraarrr", "zzzz", "xxxxx", "rrrrrr", "cbccc", "xxxxx"}, []string{"ee", "cccc", "zzzz", "rrrrrr", "rrraarrr"})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{"a", "Python", "def", "ghij", "kiwi", "def"}, []string{"ghij", "kiwi", "Python"})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, []string{"Hello", "pp", "world", "iss", "Programming", "is", "awesome", "Pybccthon"}, []string{"is", "pp"})
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, []string{"cccc", "ddd", "ee", "zzzz", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, []string{"aa", "bc", "klmnccccco", "sttu", "wobcrld"}, []string{"aa", "bc", "sttu", "klmnccccco"})
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, []string{"aa", "bbbb", "bb", "b", "hqri", "b"}, []string{"aa", "bb", "bbbb", "hqri"})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "mno"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, []string{"cccc", "abc", "ee", "rrraarrr", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr"}, []string{"ee", "yy", "cccc", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, []string{"Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "aaa", "world"}, []string{"is", "date", "Python"})
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, []string{"Hello", "world", "Programmigrapeng", "is", "klmno", "aaa"}, []string{"is", "Programmigrapeng"})
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, []string{"cccc", "ddd", "ee", "zzzz", "yy", "zzzzz", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, []string{"abcd", "efg", "ddddat", "hi", "jkl", "mno"}, []string{"hi", "abcd", "ddddat"})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, []string{"abcd", "efg", "mnprld", "hi", "jkl", "mno"}, []string{"hi", "abcd", "mnprld"})
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, []string{"aa", "bc", "ab", "sttu", "wobcrld"}, []string{"aa", "ab", "bc", "sttu"})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, []string{"dbananaef", "a", "df", "Python", "ghij", "kiwi", "kiwi"}, []string{"df", "ghij", "kiwi", "kiwi", "Python"})
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, []string{"stu", "world", "Progra", "ee", "jjis", "awesome", "Programmaaaaing", "Python"}, []string{"ee", "jjis", "Progra", "Python"})
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, []string{"worghhjld", "Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "is"}, []string{"is", "is", "Programmaaraaing"})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"a", "bc", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, []string{"world", "Programming", "is", "klmno", "yPython", "Programming"}, []string{"is"})
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, []string{"abcd", "efg", "ccccc", "abcdbananaefd", "aklmncccccobcd", "jkl", "mno"}, []string{"abcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, []string{"aa", "efg", "a", "cccc", "bb", "b", "bbbb"}, []string{"aa", "bb", "bbbb", "cccc"})
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, []string{"cccc", "ee", "yy", "yaklmncccccobcdy", "xxxxx", "rrrrrr", "sssssss", "sssssss"}, []string{"ee", "yy", "cccc", "rrrrrr", "yaklmncccccobcdy"})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, []string{"ddbananaefdd", "cbc", "rrrrrr", "aaa", "bc", "def", "klmno", "c"}, []string{"bc", "rrrrrr", "ddbananaefdd"})
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, []string{"lemon", "aaaa", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc", "aaaa"}, []string{"ee", "aaaa", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, []string{"Hello", "world", "Programming", "is", "dddefef", "", "", "Python"}, []string{"", "", "is", "Python"})
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, []string{"oo", "aa", "apple", "klmnccccco", "o"}, []string{"aa", "oo", "klmnccccco"})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, []string{"aaaa", "bbb", "aaaaa", "cc", "dddd", "ee", "ffffff", "ccc", "ccc", "ee", "ccc"}, []string{"cc", "ee", "ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, []string{"a", "bc", "def", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "xvwxy"}, []string{"bc", "qr", "ghij", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, []string{"cccc", "abc", "ee", "rrraarrr", "zzzz", "rrrrrr", "cbccc", "xxxxx", "ee"}, []string{"ee", "ee", "cccc", "zzzz", "rrrrrr", "rrraarrr"})
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, []string{"Hello", "world", "Programming", "isgrape", "klmno", "Python", "world"}, []string{"Python"})
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxxx", "rrrrrr", "sssssss", "yy", "eee", "yy"}, []string{"ee", "yy", "yy", "yy", "cccc", "zzzz", "rrrrrr", "xxxxxx"})
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, []string{"Hello", "Programming", "zzznklmnolz", "", "kklmno", "aaa", "aaa"}, []string{"", "kklmno"})
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, []string{"cccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, []string{"aaa", "ab", "a", "bbb", "bb", "b", "aaa"}, []string{"ab", "bb"})
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, []string{"aaakolmddddno", "aa", "ikiwi", "bb", "b", "a", "ikiwi"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "mno", "jkl"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, []string{"cccc", "abc", "ee", "rrraarrr", "yy", "xxxxx", "rrrrrr", "sssssss", "rrraarrr"}, []string{"ee", "yy", "cccc", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, []string{"Hello", "world", "Programming", "is", "klmno", "b"}, []string{"is"})
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "vwxy", "p"}, []string{"bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, []string{"abcd", "jis", "jkwrorlldl", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"}, []string{"hi", "abcd", "jkwrorlldl"})
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, []string{"aaaa", "bbbb", "bbb", "ghij", "ccc", "dddd", "ddyaklmncccccobcdydd", "ee", "ffffff"}, []string{"ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"})
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, []string{"sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Python", "is"}, []string{"is", "is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, []string{"cccc", "abc", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, []string{"world", "klikiwimno", "Programming", "is", "klmno", "yPython", "Programming"}, []string{"is", "klikiwimno"})
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, []string{"a", "ghj", "bc", "def", "ghij", "klmno", "bc"}, []string{"bc", "bc", "ghij"})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, []string{"ccccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "c", "xxxxx", "rrraarrr"}, []string{"ee", "yy", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, []string{"aaa", "aa", "a", "worldbb", "b", "a"}, []string{"aa"})
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, []string{"i", "Hello", "is", "sawesome", "i"}, []string{"is", "sawesome"})
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, []string{"abcd", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno", "mno"}, []string{"abcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"hqri", "efg", "bbb", "jkl", "mno"}, []string{"hqri"})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, []string{"dbananaef", "a", "df", "Python", "ghij", "kiwi"}, []string{"df", "ghij", "kiwi", "Python"})
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, []string{"Hello", "world", "is", "klmno", "Pythoonklmno", "cccc", "klmno"}, []string{"is", "cccc", "Pythoonklmno"})
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, []string{"aaaa", "bb", "ghij", "gghij", "dddd", "ee", "ffffff", "ccc"}, []string{"bb", "ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, []string{"aaaa", "bbbb", "bbb", "ghij", "ccc", "dddd", "ddyaklmncccccobcdydd", "ee", "ffffff", "dddd"}, []string{"ee", "aaaa", "bbbb", "dddd", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, []string{"vwxy", "world", "is", "klmno", "Pythonklmno", "cccc", "wdorld", "Pybccthon"}, []string{"is", "cccc", "vwxy", "wdorld"})
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, []string{"cccc", "ddd", "yy", "xxxxx", "rrrrrr", "ssssssss", "awesddefomessssssss", "yy"}, []string{"yy", "yy", "cccc", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, []string{"abcd", "efg", "jkklmnokl", "ddddat", "hi", "jkl", "mno", "abcd"}, []string{"hi", "abcd", "abcd", "ddddat"})
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, []string{"Helcccco", "Programming", "is", "awesome", "awesome"}, []string{"is", "Helcccco"})
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, []string{"aa", "aaa", "bbbb", "ddd", "ddddd", "eeeeee"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, []string{"a", "b", "def", "ighij", "ghij"}, []string{"ghij"})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, []string{"abcd", "efg", "ccc", "hi", "jkl", "mno", "mno"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, []string{"Helighijlo", "world", "Programming", "is", "awesome", "Python"}, []string{"is", "Python", "Helighijlo"})
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, []string{"klmnccccco", "o", "cwobcrld", "klmnccccco"}, []string{"cwobcrld", "klmnccccco", "klmnccccco"})
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, []string{"cherry", "Porogramming", "aaaa", "bbb", "aaaaa", "ccc", "dddd", "ee", "ffffff", "ccc", "yaklmncccccobcdy", "aaaaa"}, []string{"ee", "aaaa", "dddd", "cherry", "ffffff", "Porogramming", "yaklmncccccobcdy"})
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, []string{"aaaa", "bbb", "aaaaa", "ccc", "dddd", "cccc", "ffffff", "ccc"}, []string{"aaaa", "cccc", "dddd", "ffffff"})
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, []string{"cccc", "ee", "zzzz", "yy", "ddddate", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, []string{"aaa", "aa", "ikiwi", "", "b", "a"}, []string{"", "aa"})
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, []string{"world", "is", "", "ddddd", "Pytthon", "world", "ddddd"}, []string{"", "is"})
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, []string{"ccccc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "sssssss", "c", "xxxxx", "rrraarrr"}, []string{"ee", "yy", "zzzz", "ddddat", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, []string{"apple", "sssssss", "bb", "banana", "cherry", "date", "grape", "lemonn", "banana", "lemonn"}, []string{"bb", "date", "banana", "banana", "cherry", "lemonn", "lemonn"})
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, []string{"rrrrrr", "bc", "def", "ghij", "klmno", "mklmno", "def"}, []string{"bc", "ghij", "mklmno", "rrrrrr"})
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, []string{"aaaa", "bbb", "aaaaa", "ccc", "aaaaba", "dddd", "bcc", "ffffff", "ccc", "ccc", "abc", "aaaaba"}, []string{"aaaa", "dddd", "aaaaba", "aaaaba", "ffffff"})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, []string{"ddddd", "sttu", "world", "apple", "is", "awesome", "Programmaaraaing", "Python", "apple"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, []string{"abcd", "oo", "efg", "ccccc", "abcdbananaefd", "aklmncccccobcd", "jkl", "mno", "aklmncccccobcd"}, []string{"oo", "abcd", "aklmncccccobcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, []string{"grapebbbb", "klmnccccco", "o", "cwobcrld", "klmnccccco"}, []string{"cwobcrld", "klmnccccco", "klmnccccco"})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, []string{"cccc", "abc", "ee", "ghj", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "jklxxxxx", "rrraarrr", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "jklxxxxx", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, []string{"a", "bc", "def", "ssssssskslmno", "ghij", "klmno", "sssssssklmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, []string{"Hello", "wolrld", "world", "Programming", "aaaa", "awesome", "Python"}, []string{"aaaa", "Python", "wolrld"})
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, []string{"awoorlda", "aaa", "aaaa", "awesome", "ccccc", "ddd"}, []string{"aaaa", "awoorlda"})
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, []string{"a", "bc", "def", "ghij", "klmno", "", "sssssssklmno", "p", "qr", "stu", "vwxy"}, []string{"", "bc", "qr", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, []string{"a", "aa", "def", "kiwi"}, []string{"aa", "kiwi"})
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, []string{"klmmno", "vwxy", "nklmno", "is", "klmno", "Pythonklmno", "cccc", "wdorld", "klmno", "klmno"}, []string{"is", "cccc", "vwxy", "klmmno", "nklmno", "wdorld"})
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, []string{"datdddd", "aa", "", "bb"}, []string{"", "aa", "bb"})
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, []string{"abcd", "efg", "mnprld", "hi", "jkl", "aa", "mno"}, []string{"aa", "hi", "abcd", "mnprld"})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "ddddat", "rrrrrr"})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, []string{"oo", "aa", "apple", "a", "klmnccccco", "aaa", "o"}, []string{"aa", "oo", "klmnccccco"})
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, []string{"aaa", "aa", "a", "bb", "b", "aa"}, []string{"aa", "aa", "bb"})
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, []string{"Hello", "world", "Programming", "is", "klmno", "", "date", "Python", "Programming", "world", "Python", "klmno"}, []string{"", "is", "date", "Python", "Python"})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "cccc"}, []string{"ee", "yy", "cccc", "cccc", "zzzz", "ddddat", "rrrrrr"})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "mno", "jkl", "jkl"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, []string{"a", "bc", "def", "ghij", "klmno", "cPytthonc", "p", "qr", "stu", "vwxy", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, []string{"world", "Programming", "is", "klmno", "yPython", "Programming", "is"}, []string{"is", "is"})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"aaa", "aa", "a", "worldbb", "b", "a", "a"}, []string{"aa"})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, []string{"a", "bc", "def", "aa", "ghij", "klmno", "klmno"}, []string{"aa", "bc", "ghij"})
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, []string{"a", "bc", "def", "worlld", "klmnccccco", "ddd", "ghij", "klmno", "world", "a"}, []string{"bc", "ghij", "worlld", "klmnccccco"})
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, []string{"a", "bc", "def", "ghgij", "Programing", "ghij", "klmno", "p", "qr", "stu", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "Programing"})
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, []string{"aaaa", "bb", "ghij", "ccc", "dddd", "ee", "ffffff", "date"}, []string{"bb", "ee", "aaaa", "date", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, []string{"hqri", "effg", "efg", "jkl", "mno", "mno"}, []string{"effg", "hqri"})
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, []string{"cccc", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "sProgrprldammingss", "zzzz"}, []string{"ee", "yy", "cccc", "zzzz", "zzzz", "rrrrrr", "sProgrprldammingss"})
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, []string{"a", "bcc", "def", "ghijHello", "bb", "pp", "vwxyy", "stu", "vwxy"}, []string{"bb", "pp", "vwxy"})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, []string{"a", "bc", "def", "klmno", "cPytthonc", "p", "qr", "stu", "vwxy", "vwxy"}, []string{"bc", "qr", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, []string{"cccc", "ddd", "ee", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "cccc", "sssssss"}, []string{"ee", "yy", "cccc", "cccc", "zzzz", "ddddat", "rrrrrr"})
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, []string{"aa", "o", "grapebbbb", "bb", "b", "o"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, []string{"world", "Programming", "is", "klmno", "abcd", "Programming", "is"}, []string{"is", "is", "abcd"})
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, []string{"world", "is", "", "ddddd", "Pytthon", "world"}, []string{"", "is"})
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, []string{"stu", "Hello", "world", "worghhjldawesome", "is", "awesome", "Programmaaaaing", "Python"}, []string{"is", "Python", "worghhjldawesome"})
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "yy", "eeeeee", "aaa"}, []string{"aa", "yy", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, []string{"aaa", "aa", "ikiwi", "", "b", "a", "b"}, []string{"", "aa"})
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, []string{"cccc", "dddgrape", "yy", "xxxxx", "rrrrrrr", "sssssss", "lemonn", "yy"}, []string{"yy", "yy", "cccc", "lemonn", "dddgrape"})
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, []string{"ddddd", "sttu", "world", "apple", "is", "awesome", "Programmaaraaing", "Python", "apple", "apple"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, []string{"a", "b", "bc", "def", "jjisklmno", "bbc", "aa", "klmno", "klmno"}, []string{"aa", "bc"})
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, []string{"aaa", "aa", "b", "a", "a"}, []string{"aa"})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, []string{"Hello", "world", "Programming", "ghhj", "klmno", "date", "Python", "Programming", "world", "aaa", "world"}, []string{"date", "ghhj", "Python"})
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, []string{"aaaa", "bbb", "ghij", "ccc", "world", "ee", "ffffff", "ccc", "aaaa"}, []string{"ee", "aaaa", "aaaa", "ghij", "ffffff"})
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, []string{"aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc", "ccc", "ffffff"}, []string{"ee", "aaaa", "dddd", "ghij", "ffffff", "ffffff"})
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, []string{"world", "is", "awesome", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, []string{"Helcccco", "Programming", "is", "awesome", "awesome", "Programming"}, []string{"is", "Helcccco"})
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, []string{"aaaa", "bb", "ghij", "ccc", "dddd", "ee", "ffffff", "ccc", "ee", "dddd"}, []string{"bb", "ee", "ee", "aaaa", "dddd", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, []string{"rrrrrr", "Programmaaaaing", "def", "ghij", "klmno", "zzzzz", "mklmno", "def"}, []string{"ghij", "mklmno", "rrrrrr"})
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, []string{"a", "def", "kiwi", "def"}, []string{"kiwi"})
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, []string{"oo", "aa", "a", "klmnccccco", "aaa", "avxya", "o"}, []string{"aa", "oo", "klmnccccco"})
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, []string{"worHeHellollold", "is", "awesome", "Programmaaraaing", "Programmaaraaing"}, []string{"is", "Programmaaraaing", "Programmaaraaing"})
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, []string{"world", "klikiwimno", "Programming", "is", "klmno", "yPythnon", "Programming"}, []string{"is", "yPythnon", "klikiwimno"})
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, []string{"aa", "aaa", "bbbb", "ccccc", "jiyys", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, []string{"world", "klikiwimno", "Programming", "is", "klmno", "yPythnon", "klmnoo", "Programming"}, []string{"is", "klmnoo", "yPythnon", "klikiwimno"})
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, []string{"aa", "aaa", "ccccc", "ddd", "date", "ddddd", "eeeeee", "aaa"}, []string{"aa", "date", "eeeeee"})
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, []string{"Hello", "world", "Programming", "is", "klmno", "date", "Python", "Programming", "world", "aaa", "world", "is"}, []string{"is", "is", "date", "Python"})
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, []string{"world", "Programming", "is", "awesome", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, []string{"a", "bc", "def", "ghijHello", "klmno", "qr", "stu", "vwxy"}, []string{"bc", "qr", "vwxy"})
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, []string{"abcd", "oo", "efeg", "ccccc", "abcdbananaefd", "aklmncccccobcd", "jkl", "mno", "aklmncccccobcd"}, []string{"oo", "abcd", "efeg", "aklmncccccobcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, []string{"qr", "zzzzz", "banana", "cherry", "date", "grape", "kiwi", "lemon", "banana"}, []string{"qr", "date", "kiwi", "banana", "banana", "cherry"})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, []string{"Helcccco", "Programming", "is", "awesome", "awesome", "awesome"}, []string{"is", "Helcccco"})
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, []string{"aa", "aa", "ddbananaefdd", "ddddd", "eeeeee", "aaaa"}, []string{"aa", "aa", "aaaa", "eeeeee", "ddbananaefdd"})
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, []string{"Hello", "world", "Programming", "is", "", "world"}, []string{"", "is"})
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, []string{"cccc", "abc", "ee", "rrraarrr", "zzzz", "cbccc", "xxxxx", "ee", "ee"}, []string{"ee", "ee", "ee", "cccc", "zzzz", "rrraarrr"})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, []string{"aaa", "aaaa", "awesome", "ccccc", "ddd", "aaa"}, []string{"aaaa"})
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, []string{"abcd", "jis", "efg", "jlldl", "jkl", "Programmaaaaing", "jkl"}, []string{"abcd"})
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, []string{"worHeHellollold", "is", "awesome", "Programmaaraaing", "Programmaaraaing", "awesome"}, []string{"is", "Programmaaraaing", "Programmaaraaing"})
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, []string{"klmno", "abcd", "efg", "aklmncccccobcd", "jkl", "mno", "abcd"}, []string{"abcd", "abcd", "aklmncccccobcd"})
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, []string{"a", "bc", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "stu", "xvwxy", "stu"}, []string{"bc", "ghij", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, []string{"world", "yPgrapebbbbython", "Programming", "is", "yPython", "Programming", "is"}, []string{"is", "is", "yPgrapebbbbython"})
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, []string{"abcd", "ccccc", "Programing", "ccccc", "jkl", "mno"}, []string{"abcd", "Programing"})
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, []string{"ccccc", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "sssssss", "c", "xxxxx", "rrraarrr", "zzzz"}, []string{"yy", "zzzz", "zzzz", "ddddat", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, []string{"aaakolmddddnoa", "bcc", "def", "eee", "ghijHello", "bb", "pp", "qr", "stu", "debbcf", "vwxy"}, []string{"bb", "pp", "qr", "vwxy", "debbcf", "aaakolmddddnoa"})
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, []string{"hqri", "efg", "bbb", "mno"}, []string{"hqri"})
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, []string{"aaakolmddddno", "aa", "ikiwi", "effg", "bb", "b", "a", "ikiwi"}, []string{"aa", "bb", "effg"})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, []string{"datdddd", "aaa", "aa", "dddgrape", "bb"}, []string{"aa", "bb", "dddgrape"})
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, []string{"datdddd", "aaaddd", "aaa", "aa", "", "bb", "bb"}, []string{"", "aa", "bb", "bb", "aaaddd"})
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, []string{"aa", "aaa", "bbbb", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, []string{"Hello", "woorld", "Programming", "is", "klmno", "nklmno", "Python", "Programming", "Helllo", "is", "nklmno"}, []string{"is", "is", "Helllo", "Python", "nklmno", "nklmno", "woorld"})
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, []string{"Hello", "world", "Programming", "ghhj", "klmno", "date", "PythworHeHellolloldn", "Programming", "world", "aaa", "world"}, []string{"date", "ghhj", "PythworHeHellolloldn"})
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, []string{"a", "aaa", "def", "kiwi"}, []string{"kiwi"})
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "datdddd", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, []string{"aaaa", "bbb", "ghij", "ccc", "ee", "ffffff", "ccc", "ccc", "ffffff"}, []string{"ee", "aaaa", "ghij", "ffffff", "ffffff"})
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, []string{"klmnoo", "cccc", "ddd", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"yy", "yy", "cccc", "klmnoo", "rrrrrr"})
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, []string{"a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy", "p"}, []string{"bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, []string{"aaadddyPgrapebbbbython", "aaa", "aa", "", "bb", "bb"}, []string{"", "aa", "bb", "bb", "aaadddyPgrapebbbbython"})
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, []string{"stu", "Prograomming", "is", "awesome", "Prolemongrammaaaaing", "Python", "awesome"}, []string{"is", "Python", "Prograomming", "Prolemongrammaaaaing"})
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, []string{"a", "bc", "def", "ghij", "klmno", "klmno", "ghij"}, []string{"bc", "ghij", "ghij"})
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, []string{"lklmno", "a", "bc", "def", "ghij", "klmno", "klmno", "ghij"}, []string{"bc", "ghij", "ghij", "lklmno"})
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, []string{"Hello", "world", "Programming", "isProgra", "klmno", "sttu", "", "date", "Python", "Programming", "world", "Python", "klmno"}, []string{"", "date", "sttu", "Python", "Python", "isProgra"})
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, []string{"aa", "bbbb", "rrrrrrr", "b", "hqri", "b", "hqri"}, []string{"aa", "bbbb", "hqri", "hqri"})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, []string{"a", "b", "bc", "def", "jjisklmno", "bbc", "aa", "klmno", "xxxxx"}, []string{"aa", "bc"})
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, []string{"a", "def", "klmklikiwimnonccccco", "klmno"}, []string{"klmklikiwimnonccccco"})
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, []string{"ccc", "ddd", "ee", "y", "worlld", "lemon", "rrrrrr", "sssssss", "rrrrrr"}, []string{"ee", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, []string{"Hello", "world", "Programming", "is", "dddefef", "", "", "Python", "Hello"}, []string{"", "", "is", "Python"})
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, []string{"ccccc", "abc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "c", "rrraarrr", "rrraarrr"}, []string{"ee", "yy", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, []string{"a", "Python", "vvwxy", "def", "ikiwwi", "ghij", "kiwi"}, []string{"ghij", "kiwi", "Python", "ikiwwi"})
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, []string{"a", "bc", "def", "worlld", "klmnccccco", "ghij", "klmno", "kiwigcccchij", "a"}, []string{"bc", "ghij", "worlld", "klmnccccco", "kiwigcccchij"})
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, []string{"stu", "world", "Programming", "is", "awesome", "Programmaaaaing"}, []string{"is"})
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, []string{"aaaa", "bbb", "PythworHeHellolloldnbbb", "ghij", "ccc", "dddd", "ee", "ffffff"}, []string{"ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, []string{"abcd", "hi", "jkkl", "aa", "mno"}, []string{"aa", "hi", "abcd", "jkkl"})
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, []string{"a", "bc", "avxya", "klmnccccco", "klmno"}, []string{"bc", "klmnccccco"})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, []string{"stu", "lemonn", "is", "awesome", "Python", "Python"}, []string{"is", "Python", "Python", "lemonn"})
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, []string{"Helcccco", "Programming", "is", "awesome", "awesome", "iis", "Programming"}, []string{"is", "Helcccco"})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, []string{"aaakolmddddno", "aa", "ikiwi", "bb", "b", "a", "bcc", "ikiwi", "bb"}, []string{"aa", "bb", "bb"})
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, []string{"apple", "banana", "lemmon", "cherry", "datdddd", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry", "cherry", "lemmon"})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []string{"aa", "efg", "a", "cccc", "grape", "bb", "b", "bbbb"}, []string{"aa", "bb", "bbbb", "cccc"})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, []string{"a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qr", "stu", "vwxy", "stu"}, []string{"bc", "qr", "ghij", "vwxy", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, []string{"a", "bc", "def", "aa", "ghij", "klmno", "klmno", "klmno"}, []string{"aa", "bc", "ghij"})
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, []string{"hqri", "effg", "eefg", "jkl", "mno", "mno"}, []string{"eefg", "effg", "hqri"})
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, []string{"stu", "Prograomming", "is", "awesome", "Prolemongrammaaaaing", "Python", "jkwrorlldl", "awesome"}, []string{"is", "Python", "jkwrorlldl", "Prograomming", "Prolemongrammaaaaing"})
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, []string{"cccc", "abc", "ee", "ghj", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "rrraarrr", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, []string{"Programmaaaaing", "aaa", "aa", "", "bb", "bb", "", "Programmaaaaing", "bb"}, []string{"", "", "aa", "bb", "bb", "bb"})
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, []string{"ddddd", "sttu", "apple", "is", "awesome", "Programmaaraaing", "Python"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, []string{"Heello", "Proxxxxxgramming", "Hello", "world", "Programming", "is", "klmno", "aaa", "Hello"}, []string{"is", "Heello", "Proxxxxxgramming"})
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, []string{"cccc", "ddd", "ee", "zzzz", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, []string{"aaa", "c", "def", "aHelccccoaa", "klmnccccco", "klmno", "bc", "bc"}, []string{"bc", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, []string{"world", "is", "", "ddddd", "Pytthon", "world", "world"}, []string{"", "is"})
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, []string{"Hello", "world", "Programming", "is", "debbcf", "", "", "Python"}, []string{"", "", "is", "Python", "debbcf"})
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, []string{"def", "klmklikiwimnonccccco", "klmno"}, []string{"klmklikiwimnonccccco"})
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, []string{"ddddd", "sttu", "apple", "", "awesome", "Programmaaraaing", "Python", "apple"}, []string{"", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, []string{"Hello", "HelyPgrapebbbbythonlo", "world", "Programming", "is", "", "Pytthon"}, []string{"", "is"})
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, []string{"apple", "banana", "lemmon", "cherry", "datefegdddd", "datdddd", "grape", "kiwi", "lemon", "cherry", "lemon", "datdddd"}, []string{"kiwi", "banana", "cherry", "cherry", "lemmon"})
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, []string{"bcc", "ddd", "sawesomeee", "zzzz", "yy", "yyy", "xxxxxx", "rrrrrr", "sssssss", "yy", "eee", "yy"}, []string{"yy", "yy", "yy", "zzzz", "rrrrrr", "xxxxxx", "sawesomeee"})
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, []string{"a", "bc", "def", "aa", "Helllo", "ghij", "klmno", "klmno", "klmno"}, []string{"aa", "bc", "ghij", "Helllo"})
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, []string{"a", "bc", "def", "ghij", "klmno", "ddd", "ghij"}, []string{"bc", "ghij", "ghij"})
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, []string{"def", "kiwi", "def"}, []string{"kiwi"})
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, []string{"aaaa", "bbb", "ghij", "ccc", "dddd", "ffffff", "ccc", "ccc", "ffffff"}, []string{"aaaa", "dddd", "ghij", "ffffff", "ffffff"})
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, []string{"Hello", "world", "Programming", "isgrape", "klmno", "Python", "world", "wxxxxxorld"}, []string{"Python", "wxxxxxorld"})
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, []string{"Helcccco", "aaa", "a", "bbb", "bb", "b", "bbb"}, []string{"bb", "Helcccco"})
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, []string{"cccc", "ddd", "ee", "zzzz", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr", "mnoddd", "sssssss"}, []string{"ee", "yy", "cccc", "zzzz", "mnoddd", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, []string{"aaa", "ab", "a", "bbb", "bb", "worlld", "b"}, []string{"ab", "bb", "worlld"})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []string{"Hello", "world", "Programming", "isgrape", "Python", "world", "wxxxxxorld", "Programming"}, []string{"Python", "wxxxxxorld"})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, []string{"Hello", "Progrprldamming", "is", "klmno", "Python", "cccc", "Prgogramming", "Programming"}, []string{"is", "cccc", "Python", "Prgogramming"})
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, []string{"abcd", "mworldno", "efg", "ccccc", "aklmncccccobcd", "jkl", "mno", "mno"}, []string{"abcd", "mworldno", "aklmncccccobcd"})
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, []string{"sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Programmig", "Python"}, []string{"is", "sttu", "Python", "Programmig", "Programmaaraaing"})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, []string{"Hello", "world", "Programming", "klmno", "date", "Programming", "world", "aaa", "world"}, []string{"date"})
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, []string{"aa", "a", "cccc", "bb", "ghi", "b", "bbbb"}, []string{"aa", "bb", "bbbb", "cccc"})
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, []string{"aa", "bc", "klmnccccco", "ghij", "klmno", "klmno"}, []string{"aa", "bc", "ghij", "klmnccccco"})
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, []string{"aaaa", "bb", "ghij", "cPytthonc", "Pytthon", "dddd", "ee", "ffffff", "ccc", "aaaaa"}, []string{"bb", "ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, []string{"ddddd", "stsssssssklmnou", "apple", "awesme", "is", "awesomekiwi", "Programmaaraaib", "Python"}, []string{"is", "Python", "awesme"})
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, []string{"Hello", "world", "jkklmnoklProgramming", "is", "klmno", "date", "Python", "Programming", "world", "aaa", "world", "is"}, []string{"is", "is", "date", "Python", "jkklmnoklProgramming"})
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, []string{"Programming", "awesome", "awesome", "Programming"}, []string{})
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "prldyy", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeeeee", "prldyy"})
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, []string{"aaaa", "bbb", "ghij", "ccc", "ee", "ccc", "ccc", "ffffff"}, []string{"ee", "aaaa", "ghij", "ffffff"})
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, []string{"abcd", "jis", "jkwrorlldl", "efg", "hi", "jkworlldl", "efgg", "jkl", "mno", "jkl"}, []string{"hi", "abcd", "efgg", "jkwrorlldl"})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, []string{"aa", "aa", "ddddd", "eeeeee"}, []string{"aa", "aa", "eeeeee"})
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, []string{"bb", "bc", "def", "ghij", "klmno", "klmno", "ghij"}, []string{"bb", "bc", "ghij", "ghij"})
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, []string{"Hello", "world", "Programming", "ghhj", "klmno", "date", "Python", "Programming", "datelklmno", "world", "aaa", "world", "world"}, []string{"date", "ghhj", "Python", "datelklmno"})
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, []string{"Hello", "world", "Programming", "is", "rrraarrr", "date", "Programming", "Programming"}, []string{"is", "date", "rrraarrr"})
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu"}, []string{"bc", "qr", "ghij"})
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, []string{"ddbananaefdd", "cbc", "aaa", "bbc", "bc", "def", "kklmno", "ddbananaedd", "cherry", "bc"}, []string{"bc", "bc", "cherry", "kklmno", "ddbananaefdd"})
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, []string{"bc", "klmnccccco", "klmncccccco", "sttu", "wobcrld"}, []string{"bc", "sttu", "klmnccccco"})
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, []string{"aaaa", "bbb", "ghij", "ccc", "dddd", "ee", "ffffff", "worlld"}, []string{"ee", "aaaa", "dddd", "ghij", "ffffff", "worlld"})
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, []string{"aaa", "aa", "", "b", "a"}, []string{"", "aa"})
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, []string{"cccc", "ddd", "ee", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr"}, []string{"ee", "yy", "cccc", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, []string{"ddbananaefdd", "cbc", "aaa", "bc", "def", "klmno", "c", "klmno", "klmno"}, []string{"bc", "ddbananaefdd"})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []string{"a", "bc", "def", "ssssssskslmno", "ghij", "klmno", "sssssssklmno", "p", "qr", "stu", "vwxy", "klmno"}, []string{"bc", "qr", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, []string{"abcd", "jis", "efg", "hi", "jkworlldl", "kiwi"}, []string{"hi", "abcd", "kiwi"})
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, []string{"aaa", "aa", "grape", "bb", "bb"}, []string{"aa", "bb", "bb"})
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, []string{"aa", "o", "bbbb", "Praogrammaaaaing", "bb", "b", "bbbb"}, []string{"aa", "bb", "bbbb", "bbbb", "Praogrammaaaaing"})
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, []string{"efg", "a", "cccc", "grape", "bb", "b", "bbbb"}, []string{"bb", "bbbb", "cccc"})
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, []string{"aaa", "bbbb", "ccccc", "jiyys", "aaaa", "ddd", "dddddd", "eeeeee", "aaa"}, []string{"aaaa", "bbbb", "dddddd", "eeeeee"})
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, []string{"ddbananaefdd", "cbc", "ccbc", "rrrrrr", "aaa", "bc", "def", "klmno", "c"}, []string{"bc", "ccbc", "rrrrrr", "ddbananaefdd"})
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, []string{"aaa", "aa", "ikiwi", "rrraarrr", "", "b", "a", "b"}, []string{"", "aa", "rrraarrr"})
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, []string{"cccc", "ee", "yy", "xxxxx", "rrrrrr", "ssss", "sssssss"}, []string{"ee", "yy", "cccc", "ssss", "rrrrrr"})
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, []string{"Hello", "world", "Programming", "is", "", "world", "world"}, []string{"", "is"})
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, []string{"jis", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"}, []string{"hi"})
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, []string{"a", "b", "bc", "def", "jjisklmno", "bbc", "Programmigaa", "aa", "klmno", "xxxxx"}, []string{"aa", "bc", "Programmigaa"})
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, []string{"aa", "bc", "def", "klmnccccco", "klmno", "bc", "klmno"}, []string{"aa", "bc", "bc", "klmnccccco"})
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, []string{"a", "bc", "def", "ghijHello", "klmno", "p", "qr", "stu", "vwxy", "p"}, []string{"bc", "qr", "vwxy"})
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, []string{"awoorlda", "aa", "aaa", "aaaa", "awesome", "ccccc", "ddd", "ccccc"}, []string{"aa", "aaaa", "awoorlda"})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, []string{"cccc", "ddd", "ee", "zzzz", "yy", "dddd", "awesddefome", "xxxxx", "rrrrrr", "sssssss", "cccc"}, []string{"ee", "yy", "cccc", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, []string{"hqri", "efg", "jkl", "mno"}, []string{"hqri"})
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, []string{"Helcccco", "Programming", "isikiwi", "awesome", "awesome", "Programming"}, []string{"Helcccco"})
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, []string{"stu", "Hello", "world", "worghhjldawesome", "is", "awesome", "Programmaaaaing", "Python", "awesome"}, []string{"is", "Python", "worghhjldawesome"})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []string{"cccc", "ddd", "ee", "yy", "worlld", "rrrrrr", "sssssss", "rrrrrr", "mnoddd", "sssssss"}, []string{"ee", "yy", "cccc", "mnoddd", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, []string{"Helcccco", "aaa", "a", "bbb", "bb", "b", "bikiwwibb", "bbb"}, []string{"bb", "Helcccco"})
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, []string{"cccc", "ddd", "ee", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, []string{"worlda", "bc", "def", "klmno", "p", "qr", "stu", "vwxy", "vwxy"}, []string{"bc", "qr", "vwxy", "vwxy", "worlda"})
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, []string{"aaaa", "bbb", "aaaaa", "cc", "dddd", "ee", "fffffff", "ccc", "ccc", "ee", "ccc"}, []string{"cc", "ee", "ee", "aaaa", "dddd"})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, []string{"abcd", "Programing", "jkl", "mno"}, []string{"abcd", "Programing"})
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, []string{"Heello", "Programming", "is", "awesome"}, []string{"is", "Heello"})
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, []string{"Hello", "ffffff", "world", "Progrefgamming", "isgrape", "klmno", "Python", "world"}, []string{"Python", "ffffff", "Progrefgamming"})
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, []string{"aaaa", "bbbb", "bbb", "ghij", "dddd", "ddyaklmncccccobcdydd", "ee", "ffffff"}, []string{"ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, []string{"jis", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl", "jis"}, []string{"hi"})
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, []string{"stu", "lemonn", "is", "awesome", "Python", "Python", "lemonn"}, []string{"is", "Python", "Python", "lemonn", "lemonn"})
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, []string{"rrrrrr", "bc", "def", "ghij", "klmno", "mklmno", "mklmno"}, []string{"bc", "ghij", "mklmno", "mklmno", "rrrrrr"})
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, []string{"Programming", "is", "ikiwi", "awesome", "Programmaaraaing", "is", "ikiwi"}, []string{"is", "is", "Programmaaraaing"})
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, []string{"abcd", "efg", "jkklmnokl", "ddddat", "hi", "jkl", "mno", "abcd", "jkl"}, []string{"hi", "abcd", "abcd", "ddddat"})
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, []string{"ccccc", "ee", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "sssssss", "c", "xxxxx", "rrraarrr", "yy"}, []string{"ee", "yy", "yy", "zzzz", "ddddat", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, []string{"a", "bc", "def", "ghij", "kolmddddno", "sssssssklmno", "p", "qqr", "stu", "vwxyy", "bcc", "vwxy", "sssssssklmno"}, []string{"bc", "ghij", "vwxy", "kolmddddno", "sssssssklmno", "sssssssklmno"})
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, []string{"Programming", "is", "ikiwi", "Programmaaraainrg", "awesome", "Programmaaraaing", "is", "ikiwi"}, []string{"is", "is", "Programmaaraaing"})
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, []string{"cccc", "ddd", "ee", "worlld", "rrrrrrr", "rghirrrrr", "rrrrrr", "sssssss", "rrrrrr"}, []string{"ee", "cccc", "rrrrrr", "rrrrrr", "worlld"})
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, []string{"prldyyabcd", "jis", "mneeo", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl"}, []string{"hi", "prldyyabcd"})
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, []string{"cabcd", "abcd", "hi", "jkkl", "aa", "mno"}, []string{"aa", "hi", "abcd", "jkkl"})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, []string{"aaa", "aaaa", "awesome", "ccccc", "ddd", "aaa", "awesome"}, []string{"aaaa"})
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, []string{"aaaa", "bbb", "ccc", "dddd", "ddddd", "ee", "ffffff"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, []string{"cccc", "ddd", "sssssssssssskslmnoss", "ee", "zzzz", "yy", "dddd", "xxxxx", "rrrrrr", "xxxxxx", "sssssss", "dddProgramming"}, []string{"ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr", "xxxxxx", "dddProgramming", "sssssssssssskslmnoss"})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, []string{"a", "bc", "def", "ghij", "klmno", "klmno", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, []string{"a", "bc", "ghij", "vxy", "kolmddddno", "sssssssklmno", "p", "stu", "xvwxy"}, []string{"bc", "ghij", "kolmddddno", "sssssssklmno"})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, []string{"a", "Python", "vvwxy", "def", "kiwwi", "ghij", "kii"}, []string{"ghij", "Python"})
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, []string{"oo", "aa", "apple", "a", "klmnccccco", "aaa", "o", "oo"}, []string{"aa", "oo", "oo", "klmnccccco"})
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, []string{"Hello", "Porogramming", "is"}, []string{"is", "Porogramming"})
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, []string{"ddbananaefdd", "apple", "cbc", "aaa", "bbc", "bc", "def", "kklmno", "ddbananaedd", "bc"}, []string{"bc", "bc", "kklmno", "ddbananaefdd"})
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, []string{"klmjklxxxxxno", "a", "bc", "yy", "def", "ghij", "klmno", "klmno", "ghij", "def"}, []string{"bc", "yy", "ghij", "ghij"})
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, []string{"ccccc", "ee", "rrraardaterr", "rrraarrr", "zzzz", "yy", "xxxxx", "ddddat", "Pythoonklmno", "sssssss", "xxxxx", "rrraarrr"}, []string{"ee", "yy", "zzzz", "ddddat", "rrraarrr", "rrraarrr", "Pythoonklmno", "rrraardaterr"})
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, []string{"aa", "aaa", "aweskolmddddnoome", "ccccc", "ddd", "ddddd"}, []string{"aa"})
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, []string{"aaa", "worHeHellollold", "aa", "bb", "bb"}, []string{"aa", "bb", "bb"})
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, []string{"", "bcc", "def", "ghij", "kolmddddno", "sssssssvvwxyhijklmno", "sssssssklmno", "p", "qqr", "stu", "vwxyy", "bcc", "vwxy", "sssssssklmno"}, []string{"", "ghij", "vwxy", "kolmddddno", "sssssssklmno", "sssssssklmno", "sssssssvvwxyhijklmno"})
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, []string{"aaakolmddddno", "aa", "ikiwi", "effg", "abcd", "bb", "bikiwwibb", "a", "ikiwi"}, []string{"aa", "bb", "abcd", "effg"})
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, []string{"cccc", "abc", "ee", "ghj", "zzzzz", "rrraarrr", "zzzz", "yy", "xxxxx", "rrrrrr", "ssssssss", "rrraarrr", "xxxxx"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "rrraarrr", "rrraarrr", "ssssssss"})
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, []string{"sttu", "world", "Programming", "is", "ikiwi", "awesome", "ython", "stu", "Programmaaraaing", "Python", "ikiwi"}, []string{"is", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, []string{"abcd", "jis", "efg", "jkworlldl", "efgg", "jkl", "jkl", "jkworlldl"}, []string{"abcd", "efgg"})
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, []string{"cccc", "abc", "ee", "yy", "xxxxx", "rrrrrr", "sssssss", "xxxxx", "rrraarrr"}, []string{"ee", "yy", "cccc", "rrrrrr", "rrraarrr"})
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, []string{"oo", "aa", "apple", "a", "klmncccco", "aaa", "o"}, []string{"aa", "oo"})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, []string{"sttu", "world", "Programming", "is", "awesome", "Programmaaraaing", "Programmig", "Pytkiihon"}, []string{"is", "sttu", "Programmig", "Programmaaraaing"})
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, []string{"efg", "hi", "jkworlldl", "mno", "jkl"}, []string{"hi"})
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, []string{"Hello", "world", "Programming", "hieeiis", "klmno", "Python", "cccc", "Programming"}, []string{"cccc", "Python"})
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, []string{"hhi", "abcd", "jis", "efg", "hi", "jkworlldl", "mno", "jkl"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, []string{"aaaa", "bbbb", "bbb", "ghij", "dddd", "ddyaklmncccccobcdydd", "ee", "bbbbb", "ffffff"}, []string{"ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff", "ddyaklmncccccobcdydd"})
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, []string{"aaaa", "bb", "ghij", "cPytthonc", "Pytthon", "dddd", "ee", "ffffff", "ccc", "bbbb", "aaaaa"}, []string{"bb", "ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, []string{"cccc", "ddd", "e", "zzzz", "yy", "ddddat", "xxxxx", "rrrrrr", "sssssss", "xxxxx"}, []string{"yy", "cccc", "zzzz", "ddddat", "rrrrrr"})
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, []string{"world", "Programming", "ghhj", "klmno", "date", "Python", "Programming", "world", "aProgrammigrapengaa", "world"}, []string{"date", "ghhj", "Python"})
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, []string{"a", "bc", "def", "ghij", "klmno", "sssssssklmno", "p", "qr", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "sssssssklmno"})
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, []string{"datdddd", "", "aa", "", "bb"}, []string{"", "", "aa", "bb"})
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, []string{"abcd", "efg", "mnprld", "hi", "jkl", "aa", "", "mno"}, []string{"", "aa", "hi", "abcd", "mnprld"})
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, []string{"a", "bc", "def", "klmnccccco", "ghij", "klmno", "klmnccccco"}, []string{"bc", "ghij", "klmnccccco", "klmnccccco"})
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, []string{"apple", "sssssss", "banana", "cherry", "date", "grape", "ssssssss", "lemonn", "banana", "lemonn"}, []string{"date", "banana", "banana", "cherry", "lemonn", "lemonn", "ssssssss"})
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, []string{"aa", "a", "cccc", "bb", "ghi", "b", "bbbbb"}, []string{"aa", "bb", "cccc"})
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, []string{"yy", "sttu", "is", "awesome", "Programmaaraaing", "Python", "world"}, []string{"is", "yy", "sttu", "Python", "Programmaaraaing"})
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, []string{"aaa", "aa", "a", "bb", "b", "a", "a", "bb", "a"}, []string{"aa", "bb", "bb"})
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, []string{"klmnoo", "cccc", "ddd", "yy", "xxxxx", "rrrrrr", "ssssssss", "yy"}, []string{"yy", "yy", "cccc", "klmnoo", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, []string{"aaa", "aaaa", "awesome", "ccccc", "ddd", "wxxxxxorld", "aaa"}, []string{"aaaa", "wxxxxxorld"})
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, []string{"cccc", "ssss", "abc", "ee", "rrraarrr", "yy", "xxxxx", "rrrrrr", "sssssss", "rrraarrr", "xxxxx"}, []string{"ee", "yy", "cccc", "ssss", "rrrrrr", "rrraarrr", "rrraarrr"})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, []string{"dbananaef", "a", "df", "zzznklmnolz", "ghij", "kiwi", "kiwi"}, []string{"df", "ghij", "kiwi", "kiwi"})
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "vwxy", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, []string{"rghirrrrr", "worHeHellollold", "is", "awesome", "Programmaaraaing", "Programmaaraaing"}, []string{"is", "Programmaaraaing", "Programmaaraaing"})
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, []string{"abcd", "hi", "jkl", "mno"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, []string{"Hello", "world", "Programming", "is", "", "Pytthon", "Pytthon"}, []string{"", "is"})
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, []string{"aa", "bc", "def", "klmnnccccco", "ghij", "klmno"}, []string{"aa", "bc", "ghij"})
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, []string{"a", "bcc", "def", "ghijHello", "bb", "pp", "vwxyy", "stu", "vwxy", "ghijHello"}, []string{"bb", "pp", "vwxy"})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, []string{"aa", "o", "grapebbbb", "bb"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, []string{"a", "bc", "def", "ghij", "klmno", "ddd", "ghij", "klmno"}, []string{"bc", "ghij", "ghij"})
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, []string{"abc", "mmno", "abklmklikiwimnoncccccoc", "def", "ghi", "hiee", "mno"}, []string{"hiee", "mmno"})
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, []string{"lemon", "bbb", "ccc", "dddd", "ee", "ffffff", "ccc", "aaaa"}, []string{"ee", "aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, []string{"wodrld", "Hello", "world", "Programming", "is", "", "world"}, []string{"", "is", "wodrld"})
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, []string{"cccc", "ddd", "ee", "zzzz", "efg", "dddd", "xxxxx", "rrrrrr", "sssssss", "cbccc"}, []string{"ee", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, []string{"ddbananaefdd", "rrrrrr", "aaa", "bc", "def", "klmno", "c"}, []string{"bc", "rrrrrr", "ddbananaefdd"})
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, []string{"aaa", "bbbb", "ccccc", "jiyys", "aaaa", "ddd", "dddddd", "eeeeee", "aaa", "ccccc"}, []string{"aaaa", "bbbb", "dddddd", "eeeeee"})
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, []string{"abcd", "jis", "jkwrorlldl", "efg", "hi", "jkworlldl", "jkl", "mno", "jkl", "hi"}, []string{"hi", "hi", "abcd", "jkwrorlldl"})
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, []string{"a", "edef", "ghijHello", "klmno", "p", "qr", "stu", "vvwxy"}, []string{"qr", "edef"})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []string{"aaa", "aa", "aklmncccccobcd", "b", "a"}, []string{"aa", "aklmncccccobcd"})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []string{"aaa", "aa", "aklmnccccProgrammaaraaibcd", "b", "aa"}, []string{"aa", "aa", "aklmnccccProgrammaaraaibcd"})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []string{"aaa", "worHeHellollold", "aa", "bb", "bbython", "bb", "aaa"}, []string{"aa", "bb", "bb"})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []string{"a", "bc", "def", "aaa", "ghij", "klmno", "klmno", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []string{"apple", "banana", "cherry", "datdddd", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry", "cherry"})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []string{"efg", "a", "grape", "bbb", "b", "bbbb"}, []string{"bbbb"})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []string{"world", "Progra", "ee", "awesome", "Programmaaaaing", "Python"}, []string{"ee", "Progra", "Python"})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []string{"aaaa", "bb", "ghij", "cPytthonc", "dddd", "ee", "ffffff", "ccc", "aaa"}, []string{"bb", "ee", "aaaa", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, []string{"Helcccco", "Programming", "is", "awesome", "awesome", "iis", "Programming", "Helcccco"}, []string{"is", "Helcccco", "Helcccco"})
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, []string{"worlld", "is", "", "ddddd", "Pytthon", "world", "world"}, []string{"", "is", "worlld"})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, []string{"aaaa", "bbbb", "bbb", "ghij", "ccc", "dddd", "ddyaklmncccavxyaccobcdydd", "ee", "ffffff"}, []string{"ee", "aaaa", "bbbb", "dddd", "ghij", "ffffff"})
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, []string{"sttu", "world", "Programming", "is", "ikiwi", "Programmaaraaing", "Python", "Programmaaraaing"}, []string{"is", "sttu", "Python", "Programmaaraaing", "Programmaaraaing"})
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, []string{"apple", "sssssss", "banana", "cherry", "date", "grape", "ssssssss", "lemonn", "ssprldsssss", "banana", "lemonn", "ssprldsssss"}, []string{"date", "banana", "banana", "cherry", "lemonn", "lemonn", "ssssssss"})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []string{"abc", "defg", "hij", "klmno"}, []string{"defg"})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, []string{}, []string{})
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, []string{"abcdefg"}, []string{})
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, []string{"abc"}, []string{})
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, []string{"a"}, []string{})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, []string{"aa"}, []string{"aa"})
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, []string{"abc", "def", "g", "hij"}, []string{})
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, []string{"a", "cc", "dddd", "b", "a", "cc"}, []string{"cc", "cc", "dddd"})
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, []string{"ab", "de", "a", "cc", "d", "b", "a", "cc", "aaa"}, []string{"ab", "cc", "cc", "de"})
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, []string{"1234", "9", "0", "12"}, []string{"12", "1234"})
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, []string{"ap", "banana", "date", "grape", "kiwi", "lemon"}, []string{"ap", "date", "kiwi", "banana"})
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, []string{"a", "ghij", "knlmno"}, []string{"ghij", "knlmno"})
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, []string{"abc", "mnno", "def", "ghi", "jkl", "mno"}, []string{"mnno"})
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, []string{"apple", "banana", "cherry", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, []string{"adatep", "ap", "banana", "date", "grape", "kiwi", "datedddd", "lemon"}, []string{"ap", "date", "kiwi", "adatep", "banana", "datedddd"})
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, []string{"aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee"}, []string{"aa", "bbbb", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, []string{"aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, []string{"eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa"}, []string{"aa", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, []string{"cccc", "ddd", "ee", "zzzz", "b", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, []string{"apple", "banana", "cheyrry", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana"})
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, []string{"b", "aaa", "aa", "a", "bbb", "bb", "b"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, []string{"apple", "cherry", "grape", "kiwi", "lemon"}, []string{"kiwi", "cherry"})
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, []string{"abc", "def", "ghi", "jkl", "mno", "ghi"}, []string{})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, []string{"abc", "def", "isi", "jkl", "mno", "abc"}, []string{})
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, []string{"apple", "banana", "datedddd", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana", "datedddd"})
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, []string{"bc", "def", "ghij", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, []string{"isi", "a", "ghij", "knlmno", "jkl", "a"}, []string{"ghij", "knlmno"})
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "rrrr", "aaa"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, []string{"aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "ccccc"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, []string{"cccc", "ddd", "ee", "b", "xxxxcherryx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "rrrrrr"})
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, []string{"Hello", "world", "is", "awesome", "Python"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, []string{"a", "bc", "kklmno", "def", "ghij", "klmno"}, []string{"bc", "ghij", "kklmno"})
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, []string{"eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd"}, []string{"aa", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, []string{"world", "abc", "def", "ghi", "jkl", "gh", "mno"}, []string{"gh"})
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, []string{"ghijj", "knlmno", "dateddddknlmno"}, []string{"knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, []string{"knlmno", "dateddddknlmno", "ghijj"}, []string{"knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, []string{"cccc", "xxxxx", "ddd", "ee", "zzzz", "b", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, []string{"aaaa", "bbb", "ccc", "dddd", "ffffff"}, []string{"aaaa", "dddd", "ffffff"})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []string{"cherry", "apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry", "cherry"})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "qr"}, []string{"bc", "qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, []string{"a", "ghij", "knlmno", "a"}, []string{"ghij", "knlmno"})
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, []string{"hghijj", "knlmno", "dateddddknlmno", "ghijj"}, []string{"hghijj", "knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"}, []string{"ee", "yy", "yy", "cccc", "date", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, []string{"abcd", "efg", "jkl"}, []string{"abcd"})
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, []string{"abc", "isi", "jkl", "mno", "jkl", "abc"}, []string{})
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, []string{"abcd", "efg", "jkl", "jkl", "abcd"}, []string{"abcd", "abcd"})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, []string{"jklbc", "abcd", "efg", "jkl", "jkl", "abcd"}, []string{"abcd", "abcd"})
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, []string{"a", "kklmno", "def", "ghij", "klmno", "kklmno", "def"}, []string{"ghij", "kklmno", "kklmno"})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, []string{"ccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, []string{"ee", "bbb", "ccc", "dddd", "ddd", "ee", "ffffff"}, []string{"ee", "ee", "dddd", "ffffff"})
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, []string{"bc", "def", "ghij", "klisimno"}, []string{"bc", "ghij", "klisimno"})
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, []string{"deef", "abc", "def", "isi", "jkl", "mno", "cccmno", "abc"}, []string{"deef", "cccmno"})
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, []string{"cccc", "ddd", "ee", "zzzz", "ydef", "b", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "ydef", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, []string{"a", "kklmno", "def", "ghij", "klmno", "kklmno", "def", "kklmno"}, []string{"ghij", "kklmno", "kklmno", "kklmno"})
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr"}, []string{"bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []string{"ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "yy", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, []string{"a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr"}, []string{"bc", "qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, []string{"world", "Programming", "i", "awesome", "Python"}, []string{"Python"})
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "yystu", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, []string{"apple", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date"}, []string{"date", "date", "kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, []string{"cccc", "ddd", "ee", "bb", "zzzz", "b", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"bb", "ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "ddd"}, []string{"aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, []string{"mno", "apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, []string{"cccc", "zz", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy", "zzzz"}, []string{"ee", "yy", "zz", "cccc", "zzzz", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, []string{"aa", "bbbb", "eeee", "hghijj", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee", "hghijj"})
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yjklbcy", "rrrrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa", "aaa"}, []string{"aa", "bbbb", "eeee"})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, []string{"apple", "dateddddknlmno", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date"}, []string{"date", "date", "kiwi", "banana", "cherry", "dateddddknlmno"})
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, []string{"datedddd", "isi", "jkl", "mno", "jkl", "abc", "jkl"}, []string{"datedddd"})
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, []string{"eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddddd", "aaaa", "aaa", "aaa"}, []string{"aa", "aaaa", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, []string{"aa", "bbbb", "eeee", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, []string{"aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "dateddddknlmno"}, []string{"aa", "bbbb", "eeee", "eeeeee", "dateddddknlmno"})
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, []string{"aa", "bbbb", "eeee", "ccccc", "ddd", "gh", "eeeeee", "aaa", "ccccc", "ccccc"}, []string{"aa", "gh", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, []string{"eeddddee", "aaaaaa", "aaa", "bbbb", "ddd", "yjklbcy", "ddd", "aaa"}, []string{"bbbb", "aaaaaa", "eeddddee"})
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, []string{"cherry", "apple", "banana", "cheyrry", "grape", "kiwi", "yystu", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry", "cherry"})
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, []string{"Hello", "world", "is", "awesome", "Python", "awesome"}, []string{"is", "Python"})
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, []string{"datedddd", "isi", "jkl", "mno", "jkl", "abc", "vwxy", "", "jkl"}, []string{"", "vwxy", "datedddd"})
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, []string{"apple", "cherry", "grape", "kiwi", "lemon", "lemon"}, []string{"kiwi", "cherry"})
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, []string{"abcd", "efyystug", "jkl", "jkl", "abcd"}, []string{"abcd", "abcd", "efyystug"})
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, []string{"eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aa"}, []string{"aa", "aa", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, []string{"adatep", "ap", "banana", "date", "grape", "kiwi", "datedddd", "lemon", "banana"}, []string{"ap", "date", "kiwi", "adatep", "banana", "banana", "datedddd"})
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, []string{"abc", "def", "isi", "jkl", "mno", "abcc"}, []string{"abcc"})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, []string{"cccc", "ddd", "ee", "b", "xxxxcherryx", "rrrrrr", "ssssssss", "yy"}, []string{"ee", "yy", "cccc", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, []string{"def", "sssssss"}, []string{})
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, []string{"aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, []string{"aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "Python", "aaa"}, []string{"aa", "bbbb", "eeee", "Python", "eeeeee"})
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, []string{"eeddddee", "aa", "yystu", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "abcd", "aaa"}, []string{"aa", "abcd", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, []string{"xvwxy", "aa", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr"}, []string{"aa", "bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, []string{"aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr", "def", "def"}, []string{"aa", "bc", "qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, []string{"a", "ghij", "datedddd", "a"}, []string{"ghij", "datedddd"})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, []string{"apple", "dateddddknlmno", "banana", "cherry", "date", "grape", "kiwi", "loemon", "lemon", "date"}, []string{"date", "date", "kiwi", "banana", "cherry", "loemon", "dateddddknlmno"})
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, []string{"cccc", "ddd", "ee", "b", "xxxxcherryx", "rrrrrr", "eee", "ssssssss", "yy", "eee"}, []string{"ee", "yy", "cccc", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, []string{"a", "ghij", "knlmno", "jkl", "a"}, []string{"ghij", "knlmno"})
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, []string{"abcd", "jkl", "jkl"}, []string{"abcd"})
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, []string{"apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd"}, []string{"aa", "bbbb", "eeee"})
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, []string{"eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeee"}, []string{"bbbb", "eeee", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd", "yy"}, []string{"ee", "yy", "yy", "yy", "cccc", "date", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee", "bbbb"}, []string{"aa", "bbbb", "bbbb", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, []string{"aa", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeeee", "aaa", "ccccc"}, []string{"aa", "bbbb", "cccccc", "eeeeee", "ccceeecc"})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, []string{"eeddddee", "aa", "zzz", "e", "aaa", "eeabccee", "bbbb", "ccccc", "ddd", "ddddd"}, []string{"aa", "bbbb", "eeabccee", "eeddddee"})
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, []string{"abc", "isi", "jkl", "mno", "jkl", "abc", "mno"}, []string{})
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, []string{"cccc", "ddd", "ee", "bb", "cheryrr", "cheyrrya", "xxxxx", "zz", "sssssss", "yy"}, []string{"bb", "ee", "yy", "zz", "cccc", "cheyrrya"})
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, []string{"world", "is", "awesome", "Python", "awesome", "is"}, []string{"is", "is", "Python"})
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, []string{"datedddd", "isi", "jkl", "jkl", "abc", "jkl"}, []string{"datedddd"})
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, []string{"apple", "dateddddknlm", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date"}, []string{"date", "date", "kiwi", "banana", "cherry", "dateddddknlm"})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, []string{"ghijj", "knlmno", "b", "dateddddknlmno"}, []string{"knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, []string{"datedddd", "isi", "jkl", "jkl", "abc", "jkl", "isi"}, []string{"datedddd"})
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, []string{"cccc", "ddd", "rrrrr", "", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"", "ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, []string{"eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aa", "aaa"}, []string{"aa", "aa", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, []string{"aaa", "aa", "a", "bbb", "bb", "zzz"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yyyy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"}, []string{"ee", "yy", "cccc", "date", "yyyy", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, []string{"adatep", "ap", "banana", "date", "grape", "kiwi", "datedddd", "lemon", "banan"}, []string{"ap", "date", "kiwi", "adatep", "banana", "datedddd"})
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, []string{"apple", "banana", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana"})
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, []string{"aa", "aaa", "bbbbbbb", "eeee", "ccccc", "ddd", "jkl", "eeeeee", "aaa"}, []string{"aa", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, []string{"banana", "cherry", "date", "grape", "kiwi", "lemon", "date"}, []string{"date", "date", "kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, []string{"a", "ghij", "a"}, []string{"ghij"})
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, []string{"bc", "def", "klmno"}, []string{"bc"})
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, []string{"apple", "banana", "date", "grape", "date", "lemon", "kiwi"}, []string{"date", "date", "kiwi", "banana"})
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, []string{"apple", "banana", "date", "grape", "date", "lemon"}, []string{"date", "date", "banana"})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "dddd", "ddd", "ddddd", "eeeeee", "rrrr", "aaa"}, []string{"bbbb", "dddd", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, []string{"adatep", "ap", "banana", "date", "grape", "dateddded", "lemon", "banacheyrryn", "ap"}, []string{"ap", "ap", "date", "adatep", "banana", "banacheyrryn"})
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, []string{"aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr", "def", "def", "qr"}, []string{"aa", "bc", "qr", "qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, []string{"a", "bc", "klemonklmno", "def", "ghij", "klmno"}, []string{"bc", "ghij"})
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, []string{"abcd", "efg", "hi", "jkl", "mno", "efg"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, []string{"aa", "aaa", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"aa", "eeee", "cccccc", "eeeeee"})
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa", "ccccc"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, []string{"b", "aaa", "aa", "a", "bbb", "bb", "b", "aaa"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, []string{"datedddd", "isi", "jkl", "mno", "vwxy", "", "jkl", ""}, []string{"", "", "vwxy", "datedddd"})
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, []string{"apple", "banana", "cheyrry", "grape", "kiwi", "lemon", "cherry", "kiwi"}, []string{"kiwi", "kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, []string{"xvwxy", "jklbPython", "efg", "jkl", "jkl", "abcd"}, []string{"abcd", "jklbPython"})
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, []string{"adatep", "ap", "banana", "date", "grape", "dateddded", "lemon", "banacheyrryn", "ap", "lemon"}, []string{"ap", "ap", "date", "adatep", "banana", "banacheyrryn"})
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, []string{"aa", "aaa", "bbbb", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "cccccc", "eeeeee"})
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, []string{"world", "Programming", "awesome", "Python"}, []string{"Python"})
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, []string{"aa", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeccceeecceee", "aaa", "ccccc"}, []string{"aa", "bbbb", "cccccc", "ccceeecc", "eeeccceeecceee"})
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, []string{"eeddddee", "aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "bbbb"}, []string{"aa", "bbbb", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []string{"aa", "bbbb", "eeee", "", "cccccc", "ddddd", "eeeeee", "Python", "aaa"}, []string{"", "aa", "bbbb", "eeee", "Python", "cccccc", "eeeeee"})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, []string{"banacheyrryqrna", "apple", "banana", "date", "grape", "edate", "lemon", "kiwi"}, []string{"date", "kiwi", "banana"})
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, []string{"abcd", "ghi", "efg", "hi", "jkl"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, []string{"abcd", "jkl", "jkl", "abcd"}, []string{"abcd", "abcd"})
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, []string{"apple", "banana", "date", "gre", "date", "lemon", "kiwi"}, []string{"date", "date", "kiwi", "banana"})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, []string{"abc", "abccccccc", "def", "ghi", "jkl", "mno"}, []string{})
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, []string{"a", "knlmno"}, []string{"knlmno"})
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, []string{"aa", "aaa", "bbbbbbb", "eeee", "ccccc", "jkl", "eeeeee", "ajklbPython"}, []string{"aa", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, []string{"abc", "mnno", "def", "ghi", "monno", "jkl", "mno", "mnno"}, []string{"mnno", "mnno"})
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, []string{"knlmno", "dateddddknlmno", "ghijj", "ghijj"}, []string{"knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, []string{"cccc", "ddd", "ee", "bb", "zzzz", "b", "xxxxx", "rrrrrr", "ssssss", "yy"}, []string{"bb", "ee", "yy", "cccc", "zzzz", "rrrrrr", "ssssss"})
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, []string{"b", "aaa", "aa", "a", "bbb", "bb", "mnnoaa", "b", "aaa"}, []string{"aa", "bb", "mnnoaa"})
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, []string{"aa", "aaa", "bbbb", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "ddd"}, []string{"aa", "bbbb", "eeee", "cccccc", "eeeeee"})
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, []string{"mno", "apple", "cheyrry", "grape", "lemon", "cherry", "cherry"}, []string{"cherry", "cherry"})
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, []string{"cccc", "ddd", "ee", "bb", "cheryrr", "cheyrrya", "xxxxx", "zz", "sssssss", "yy", "ee"}, []string{"bb", "ee", "ee", "yy", "zz", "cccc", "cheyrrya"})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, []string{"adatep", "ap", "banana", "date", "kiwi", "datedddd", "lemon", "banan"}, []string{"ap", "date", "kiwi", "adatep", "banana", "datedddd"})
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, []string{"ghij", "knlmnno", "knlmno"}, []string{"ghij", "knlmno"})
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, []string{"aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "def", "def"}, []string{"aa", "bc", "qr", "ghij"})
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, []string{"abc", "isi", "mno", "jkl", "gh", "abc", "abcc", "mno"}, []string{"gh", "abcc"})
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, []string{"aaa", "eeee", "ccccc", "ddd", "vwxy", "ddddd", "cccmno"}, []string{"eeee", "vwxy", "cccmno"})
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "aaa", "eeeeee", "bbbb"}, []string{"aa", "bbbb", "bbbb", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, []string{"aa", "aaa", "bbmnnoaabb", "ddd", "ddddd", "eeeeee"}, []string{"aa", "eeeeee", "bbmnnoaabb"})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, []string{"ahghijjbcd", "abcd", "efyystug", "jkl", "jkl", "abcd"}, []string{"abcd", "abcd", "efyystug", "ahghijjbcd"})
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "dddddd", "eeeeee"}, []string{"aa", "bbbb", "dddddd", "eeeeee"})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []string{"cheyrrya", "jkl", "ghijj", "abcd"}, []string{"abcd", "cheyrrya"})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, []string{"cccc", "ddd", "ee", "bb", "zzzz", "b", "xxxxx", "ssssss", "yy"}, []string{"bb", "ee", "yy", "cccc", "zzzz", "ssssss"})
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, []string{"datedddd", "jkl", "mno", "vwxy", "", "jkl", ""}, []string{"", "", "vwxy", "datedddd"})
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, []string{"eeee", "abcd", "ghi", "ef", "hi", "jkl"}, []string{"ef", "hi", "abcd", "eeee"})
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, []string{"a", "zz", "a"}, []string{"zz"})
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, []string{"aa", "bbbb", "ydef", "ccccc", "ddd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "ydef", "eeeeee"})
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, []string{"cccc", "ddd", "ee", "xxxxcherryx", "rrrrrr", "rrrrrr", "ssssssss", "banan"}, []string{"ee", "cccc", "rrrrrr", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, []string{"b", "isi", "jkl", "mno", "abcc"}, []string{"abcc"})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, []string{"aa", "bbbb", "ydef", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "bbbb"}, []string{"aa", "bbbb", "bbbb", "ydef", "eeeeee"})
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, []string{"Hello", "world", "Programming", "klisimno", "awesome", "Python"}, []string{"Python", "klisimno"})
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, []string{"mno", "apple", "cheyrry", "grape", "lemon", "cherry"}, []string{"cherry"})
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, []string{"a", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "qr"}, []string{"qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, []string{"sssssssklmno", "cccc", "ddd", "ee", "xxxxcherryx", "rrrrrr", "rrrrrr", "ssssssss", "banan"}, []string{"ee", "cccc", "rrrrrr", "rrrrrr", "ssssssss", "sssssssklmno"})
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, []string{"aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "cccccc", "aaa"}, []string{"aa", "bbbb", "eeee", "cccccc", "eeeeee"})
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, []string{"aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "def", "def"}, []string{"aa", "bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, []string{"applae", "apple", "cheyrry", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "applae", "cherry"})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, []string{"b", "aa", "a", "bbb", "bb", "b"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, []string{"apple", "banana", "cherry", "date", "grape", "kiwi", "lemon", "date", "cherry"}, []string{"date", "date", "kiwi", "banana", "cherry", "cherry"})
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, []string{"aa", "aaa", "bbbb", "ccccc", "dd", "bbbb", "ddddd", "eeeeee", "bbbb", "bbbb", "eeeeee"}, []string{"aa", "dd", "bbbb", "bbbb", "bbbb", "bbbb", "eeeeee", "eeeeee"})
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "aa", "ccccc"}, []string{"aa", "aa", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, []string{"eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "bb", "aaa"}, []string{"bb", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, []string{"aaaa", "ffbbbbffff", "bbb", "ccc", "dddd", "ffffff"}, []string{"aaaa", "dddd", "ffffff", "ffbbbbffff"})
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "ssssssss", "yjklbcy", "rrrrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, []string{"a", "abc", "zz", "a"}, []string{"zz"})
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, []string{"eeddddee", "aaa", "bbbb", "eeee", "ccccc", "aaaa", "aaa", "aaa"}, []string{"aaaa", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, []string{"abcd", "efg", "hi", "jkl", "efg"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, []string{"aa", "bbbb", "ydef", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "bbbb", "ydef"}, []string{"aa", "bbbb", "bbbb", "ydef", "ydef", "eeeeee"})
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, []string{"aa", "aaa", "cheyrrya", "bbbb", "eeee", "cccccc", "dcherryd", "ddddd", "eeeeee", "aaa"}, []string{"aa", "bbbb", "eeee", "cccccc", "eeeeee", "cheyrrya", "dcherryd"})
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, []string{"a", "kklmno", "def", "ghij", "klmno", "kklmno", "kklmno"}, []string{"ghij", "kklmno", "kklmno", "kklmno"})
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, []string{"a", "klemonklmno", "def", "ghij", "klmno"}, []string{"ghij"})
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, []string{"cccc", "ddd", "ee", "zzzz", "ydef", "b", "xxxxx", "sssssss", "yy", "zzzz"}, []string{"ee", "yy", "cccc", "ydef", "zzzz", "zzzz"})
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, []string{"aa", "datedddd", "a"}, []string{"aa", "datedddd"})
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, []string{"datedddd", "jkl", "mno", "vwxy", "", "jkl", "", "datedddd"}, []string{"", "", "vwxy", "datedddd", "datedddd"})
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, []string{"a", "kklmno", "def", "ghij", "klmno", "kklmno", "def", "a"}, []string{"ghij", "kklmno", "kklmno"})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, []string{"cccc", "xxxxx", "d", "ee", "zzzz", "b", "xxxxx", "rrrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "zzzz"})
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, []string{"aa", "a", "bc", "def", "ghij", "klmno", "qr", "stu", "vwxy", "qr", "def", "def", "ddddd", "qr"}, []string{"aa", "bc", "qr", "qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, []string{"aa", "datedddd", "a", "a"}, []string{"aa", "datedddd"})
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa"}, []string{"aa", "bbbb", "eeee"})
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee", "bbbb", "eeeeee", "ddddd"}, []string{"aa", "bbbb", "bbbb", "bbbb", "eeeeee", "eeeeee"})
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, []string{"a", "bc", "def", "klmno", "klmno"}, []string{"bc"})
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, []string{"eeddddee", "zz", "aa", "aaa", "bbbb", "eeee", "yjklbcy", "ddd", "ddddd", "aa", "aaa"}, []string{"aa", "aa", "zz", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, []string{"apple", "dateddddknlmno", "banaaaa", "cherry", "date", "grape", "kiwi", "loemon", "lemon", "lemon"}, []string{"date", "kiwi", "cherry", "loemon", "dateddddknlmno"})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, []string{"ahghijjbcd", "jabcdkl", "abcd", "efyystug", "yystu", "jkl", "abcd"}, []string{"abcd", "abcd", "efyystug", "ahghijjbcd"})
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, []string{"a", "nknlmno", "knlmno"}, []string{"knlmno"})
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, []string{"ddd", "ee", "zzzz", "yy", "qr", "xxxxx", "rrrrrr", "sssssss", "ddd"}, []string{"ee", "qr", "yy", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, []string{"knlmno", "dateddddknlmno", "ghijj", "ghijj", "dateddddknlmno"}, []string{"knlmno", "dateddddknlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, []string{"bbb", "ccc", "dddd", "ddd", "ee", "ffffff"}, []string{"ee", "dddd", "ffffff"})
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, []string{"cccc", "ddd", "ee", "zzzz", "b", "xxxxx", "dddd", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, []string{"adatep", "ap", "banana", "date", "kiwi", "datedddd", "datdedddd", "lemon"}, []string{"ap", "date", "kiwi", "adatep", "banana", "datedddd"})
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, []string{"aa", "cheyrrya", "aaa", "bbbb", "ccccc", "ddd", "dddddd", "eeeeee"}, []string{"aa", "bbbb", "dddddd", "eeeeee", "cheyrrya"})
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, []string{"abcd", "jkl"}, []string{"abcd"})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, []string{"cccc", "ddd", "ee", "zzzz", "b", "xxxxx", "dddd", "rrrrrr", "sssssss", "yy", "cccc", "cccc"}, []string{"ee", "yy", "cccc", "cccc", "cccc", "dddd", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, []string{"ee", "abc", "def", "ghi", "jkl", "dcherrydghi", "d", "mno", "ghi"}, []string{"ee"})
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, []string{"jkl", "ccc"}, []string{})
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, []string{"abc", "def", "ghi", "jkl", "d", "mno", "ghi"}, []string{})
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "dddddd", "eeeeddddddee"}, []string{"aa", "bbbb", "dddddd", "eeeeddddddee"})
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, []string{"ee", "ab", "def", "ghi", "jkl", "dcherrydghi", "d", "mno", "ghi"}, []string{"ab", "ee"})
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, []string{"ddefgdd", "bbb", "ccc", "dddd", "dddd", "ddd", "ee", "ffffff"}, []string{"ee", "dddd", "dddd", "ffffff"})
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, []string{"cccc", "ddd", "zzzjabcdklz", "ee", "zzzz", "yy", "xxxxx", "cheyrry", "yystu", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, []string{"ghij", "knlmno", "a", "knlmno"}, []string{"ghij", "knlmno", "knlmno"})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, []string{"datedddd", "isi", "jkl", "jkl", "abc", "jkl", "isi", "jkl"}, []string{"datedddd"})
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, []string{"b", "aa", "bbb", "bb", "b", "bb"}, []string{"aa", "bb", "bb"})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, []string{"datedddd", "isi", "jkl", "abc", "jkl", "ac", "isi", "jkl"}, []string{"ac", "datedddd"})
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, []string{"ap", "banana", "date", "grape", "dateddded", "lemon", "banacheyrryn", "ap", "lemon"}, []string{"ap", "ap", "date", "banana", "banacheyrryn"})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, []string{"aa", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeccceeecceee", "aaa", "ccccc", "cccccc"}, []string{"aa", "cccccc", "cccccc", "ccceeecc", "eeeccceeecceee"})
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, []string{"ee", "bbb", "ccc", "dddddd", "ddd", "ee", "ffffff", "bbb"}, []string{"ee", "ee", "dddddd", "ffffff"})
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, []string{"ahghijjbcd", "jabcdkl", "abcd", "efyystug", "yystu", "jkl", "abcd", "abcd"}, []string{"abcd", "abcd", "abcd", "efyystug", "ahghijjbcd"})
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, []string{"a", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "v", "qr", "vwxy"}, []string{"qr", "qr", "ghij", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "bffffff", "stu", "vwxy", "qr"}, []string{"bc", "qr", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, []string{"abc", "abccccccc", "awesome", "ghi", "jkl", "mno", "jkl"}, []string{})
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, []string{"knlmno", "dateddddknlmno", "ghijj", "ee"}, []string{"ee", "knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, []string{"abcd", "efg", "jkl", "mno"}, []string{"abcd"})
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, []string{"a", "bc", "klemonklmno", "def", "aa", "ghij", "klmno"}, []string{"aa", "bc", "ghij"})
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, []string{"aa", "aaaa", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"aa", "aaaa", "eeee", "cccccc", "eeeeee"})
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, []string{"aaa", "bbbb", "eeee", "ccccc", "ddd", "eeeeee", "aaa", "ccccc", "ccccc"}, []string{"bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, []string{"bbb", "ccc", "dddd", "ddd", "ee", "ffffff", "ee"}, []string{"ee", "ee", "dddd", "ffffff"})
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, []string{"apple", "banana", "datedddd", "grape", "kiwi", "lemon", "apple"}, []string{"kiwi", "banana", "datedddd"})
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, []string{"klisimno", "rrrrrr", "kklmno", "def", "klmno"}, []string{"kklmno", "rrrrrr", "klisimno"})
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, []string{"bb", "bbbb", "eeee", "ddd", "ddddd", "eeeeee", "aaa", "ddd", "eeee"}, []string{"bb", "bbbb", "eeee", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, []string{"apple", "banana", "cherry", "rgrape", "kiwi"}, []string{"kiwi", "banana", "cherry", "rgrape"})
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, []string{"cccc", "ddd", "ee", "e", "xxxxcherryx", "rrrrrr", "rrrrrr", "ssssssss", "banan"}, []string{"ee", "cccc", "rrrrrr", "rrrrrr", "ssssssss"})
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, []string{"aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "dateddddknlmno"}, []string{"aa", "bbbb", "eeee", "eeeeee", "dateddddknlmno"})
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr", "vwxy"}, []string{"bc", "qr", "ghij", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, []string{"aaa", "rrrrrr", "bbbb", "dateddddrrrr", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr", "dateddddrrrr"})
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, []string{"aaa", "aa", "a", "bbb", "bb", "zzz", "bbb"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, []string{"ap", "banana", "date", "grape", "kiwi", "lemon", "lemon"}, []string{"ap", "date", "kiwi", "banana"})
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "cccc"}, []string{"ee", "yy", "yy", "cccc", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, []string{"v", "aa", "a", "bbb", "bb", "zzz"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, []string{"eeddddee", "aaaaaa", "eeddddeapplaee", "aaa", "bbbb", "ddd", "yjklbcy", "ddd", "aaa"}, []string{"bbbb", "aaaaaa", "eeddddee", "eeddddeapplaee"})
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, []string{"v", "aa", "a", "aadcherrydghi", "bffffff", "bb", "zzz"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, []string{"bc", "def", "klmno", "klmno"}, []string{"bc"})
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, []string{"abcd", "ghi", "efg", "hi", "jkl", "jkl", "ghi"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, []string{"jkl", "c"}, []string{})
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, []string{"abcd", "efgdef", "jkrgrapel"}, []string{"abcd", "efgdef"})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, []string{"dateddddnlmno", "ghijj", "knlmno", "dateddddknlmno"}, []string{"knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, []string{"ghij", "knlmnno", "knlmno", "ghij", "knlmnno"}, []string{"ghij", "ghij", "knlmno"})
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, []string{"b", "", "aaa", "aa", "a", "bbb", "bb", "b"}, []string{"", "aa", "bb"})
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, []string{"aaa", "rrrrrr", "bbbb", "cdateddddcccc", "ddd", "ddddd", "eeeeee", "rrrr", "bffffff", "ddd"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, []string{"knlmno", "dateddddknlmno", "ghijj", "knlmno"}, []string{"knlmno", "knlmno", "dateddddknlmno"})
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, []string{"Hello", "ieeeccceeecceees", "world", "is", "awesome", "PythoPn", "awesome"}, []string{"is", "ieeeccceeecceees"})
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "aaa", "aa"}, []string{"aa", "aa", "bbbb", "eeee"})
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, []string{"acccccc", "a", "knlmno"}, []string{"knlmno"})
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, []string{"ccc", "ddd", "ee", "zzzz", "jabcdkl", "xxxxx", "rrrrrr", "sssssss"}, []string{"ee", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, []string{"eeee", "ghi", "ef", "hi", "jkl"}, []string{"ef", "hi", "eeee"})
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, []string{"aa", "a", "", "bc", "def", "ghij", "klmno", "qr", "stu", "def", "def"}, []string{"", "aa", "bc", "qr", "ghij"})
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, []string{"a", "kklmno", "def", "ghij", "klmno", "kklmno", "def", "kklmno", "def"}, []string{"ghij", "kklmno", "kklmno", "kklmno"})
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, []string{"aa", "bbbb", "eeee", "ccccc", "ddd", "applaegh", "eeeeee", "aaa", "ccccc", "ccccc"}, []string{"aa", "bbbb", "eeee", "eeeeee", "applaegh"})
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, []string{"abccccccc", "def", "ghi", "mno"}, []string{})
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, []string{"abccccccc", "ghi", "mno"}, []string{})
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, []string{"ahghijjbcd", "jabcdkl", "abcd", "efyystug", "rgrape", "yystu", "jkl"}, []string{"abcd", "rgrape", "efyystug", "ahghijjbcd"})
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, []string{"a", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "cheyrryqr", "vwxy", "p", "vwxy"}, []string{"qr", "ghij", "vwxy", "vwxy", "vwxy"})
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, []string{"a", "def", "ghij"}, []string{"ghij"})
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, []string{"rrrrrr", "bbbb", "dateddddrrrr", "ccccc", "ddd", "ddddd", "eeeeee", "sssssss", "rrrr", "aaa"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr", "dateddddrrrr"})
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, []string{"aa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "a"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, []string{"cccc", "ddd", "rrrrr", "zzzz", "date", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"}, []string{"yy", "yy", "cccc", "date", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, []string{"eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "bb", "cccaaa", "aaaa"}, []string{"bb", "aaaa", "bbbb", "eeee", "cccaaa", "eeddddee"})
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, []string{"aa", "aaa", "bbbb", "eeee", "gre", "ccccc", "ddd", "ddddd", "aaa"}, []string{"aa", "bbbb", "eeee"})
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, []string{"aa", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeeee", "aaa", "PythoPn"}, []string{"aa", "bbbb", "cccccc", "eeeeee", "ccceeecc"})
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, []string{"aaa", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "bbb", "aaa"}, []string{"bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, []string{"ee", "abc", "def", "ghi", "jkl", "ghgi", "dcherrydghi", "d", "mno", "ghi"}, []string{"ee", "ghgi"})
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, []string{"abc", "def", "ddef", "ghi", "jkl", "mno", "ghi"}, []string{"ddef"})
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, []string{"world", "abc", "ghi", "hi", "gh", "mno"}, []string{"gh", "hi"})
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, []string{"aaa", "bbbb", "eeee", "gre", "ccccc", "ddd", "ddddd", "aaa"}, []string{"bbbb", "eeee"})
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, []string{"world", "Programming", "ab", "i", "awesome", "Python"}, []string{"ab", "Python"})
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, []string{"apple", "banana", "datedddd", "grapeawesome", "kiwi", "lemon"}, []string{"kiwi", "banana", "datedddd", "grapeawesome"})
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, []string{"aa", "bbb", "bbbb", "cccccc", "ccceeecc", "ddd", "ddddd", "eeeeee", "aaa", "ccccc"}, []string{"aa", "bbbb", "cccccc", "eeeeee", "ccceeecc"})
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, []string{"cccc", "ddd", "abcd", "rrrrr", "", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"", "ee", "yy", "abcd", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeee", "bbbb", "bbbb"}, []string{"aa", "bbbb", "bbbb", "bbbb", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, []string{"a", "bc", "def", "ghij", "klmno", "p", "qr", "stu", "vwxy", "aa", "rqr"}, []string{"aa", "bc", "qr", "ghij", "vwxy"})
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, []string{"ahghijjbcd", "jabcdkl", "abcd", "rgrape", "yystu", "bffffff", "jkl"}, []string{"abcd", "rgrape", "ahghijjbcd"})
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "crrrrrrcc", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, []string{"eeddddee", "aaa", "bbbb", "eeee", "ccccc", "ddd", "abccccccc", "bb", "aaa"}, []string{"bb", "bbbb", "eeee", "eeddddee"})
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, []string{"klemonklmno", "aa", "aaa", "bbbbbbb", "e", "ccccc", "jkl", "eeeeee", "ajklbPython"}, []string{"aa", "eeeeee"})
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, []string{"aa", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "dateddddknlmno", "eeeeee"}, []string{"aa", "bbbb", "eeee", "eeeeee", "eeeeee", "dateddddknlmno"})
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, []string{"aa", "aaa", "dcherrydghi", "bbbb", "ccccc", "ddd", "dddddd", "eeeeee"}, []string{"aa", "bbbb", "dddddd", "eeeeee"})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, []string{"cherry", "apple", "banana", "kiiwi", "cheyrry", "grape", "kiwi", "yystu", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry", "cherry"})
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, []string{"aa", "a", "", "bc", "def", "ghij", "gjhij", "klmno", "qr", "def", "def"}, []string{"", "aa", "bc", "qr", "ghij"})
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, []string{"ccc", "ddd", "ee", "zzzz", "ddebananf", "yy", "xxxxx", "rrrrrr", "sssssss", "ddd"}, []string{"ee", "yy", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []string{"aa", "aaaa", "eeeapplaee", "eeee", "cccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"aa", "aaaa", "eeee", "cccccc", "eeeeee", "eeeapplaee"})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, []string{"aaa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "aaa", "eeeeee", "bbbb"}, []string{"bbbb", "bbbb", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, []string{"abcd", "ghi", "efg", "hi", "jkl", "jkl", "ghi", "ghi"}, []string{"hi", "abcd"})
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, []string{"world", "is", "awesome", "Python", "zzz", "is", "world"}, []string{"is", "is", "Python"})
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, []string{"deefyystugf", "abc", "def", "ghi", "jkl", "mno"}, []string{})
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, []string{"aa", "aaa", "bbbb", "eeee", "ccccc", "ddddd", "eeee"}, []string{"aa", "bbbb", "eeee", "eeee"})
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "ghijj", "ddd", "ddddd", "eeeeee", "rrrr", "aaa"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, []string{"cccc", "ddd", "ee", "zzzz", "ydef", "b", "xxxxx", "sssssss", "yy", "zzzz", "ydef"}, []string{"ee", "yy", "cccc", "ydef", "ydef", "zzzz", "zzzz"})
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, []string{"bc", "def", "klisimno"}, []string{"bc", "klisimno"})
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, []string{"world", "Proggreramming", "Programming", "i", "awesome", "Python"}, []string{"Python", "Proggreramming"})
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, []string{"vwxy", "isi", "abbc", "jkl", "mno", "jkl", "abc", "jkl"}, []string{"abbc", "vwxy"})
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, []string{"aa", "aef", "bbbb", "eeee", "ccccc", "ddddd", "eeeeee", "abffffffa", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, []string{"cccc", "jklbc", "ddd", "rrssssssrrr", "", "ee", "zzzz", "rrrrrr", "sssssss", "yy"}, []string{"", "ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, []string{"bbbb", "apple", "banana", "rgrape", "kiwi"}, []string{"bbbb", "kiwi", "banana", "rgrape"})
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "dddd", "ddd", "ddddd", "eeeeee", "rrrr", "aaa", "r", "ddd"}, []string{"bbbb", "dddd", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, []string{"abc", "sssssssklmno", "deHello", "ghi", "jkl", "mno", "ghi"}, []string{"sssssssklmno"})
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, []string{"b", "isi", "jkl", "mno", "abcc", "b"}, []string{"abcc"})
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy", "sssssss", "yy"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, []string{"mno", "apple", "banana", "bannana", "cheyrry", "datdedddd", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry"})
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, []string{"aaa", "bbbb", "deHelloe", "ccccc", "ddd", "ddddd", "eeeeee", "bbb", "aaa", "eeeeee"}, []string{"bbbb", "eeeeee", "eeeeee", "deHelloe"})
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, []string{"jkl", "ghijj", "abcd"}, []string{"abcd"})
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, []string{"cccc", "ddd", "ee", "bb", "cheryrr", "dcherryd", "xxxxx", "sssssss", "yy", "ee"}, []string{"bb", "ee", "ee", "yy", "cccc", "dcherryd"})
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, []string{"ghi", "cheyrrya", "jjkl", "ghijj", "abcd", "abcd"}, []string{"abcd", "abcd", "jjkl", "cheyrrya"})
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yyyy", "sssssyystu", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd"}, []string{"ee", "yy", "cccc", "date", "yyyy", "zzzz", "rrrrrr", "sssssyystu"})
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, []string{"deef", "abc", "jkklmnol", "def", "isi", "jkl", "mno", "ap", "cccmno", "abc"}, []string{"ap", "deef", "cccmno", "jkklmnol"})
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, []string{"cccc", "xxxxx", "ddd", "ee", "zzzz", "xxxxx", "rrrrrr", "sssssss", "yy"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, []string{"a", "ghij"}, []string{"ghij"})
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, []string{"apple", "banana", "dateghidddd", "grape", "kiwi", "dd", "lemon"}, []string{"dd", "kiwi", "banana"})
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, []string{"datedddd", "isi", "jkl", "abc", "jkl", "ac", "isi"}, []string{"ac", "datedddd"})
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, []string{"a", "bc", "kklmno", "defssssss", "ghij", "klmno"}, []string{"bc", "ghij", "kklmno"})
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "dddd", "ddd", "ddddd", "eeeeee", "rrrr", "aaa", "aaa"}, []string{"bbbb", "dddd", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, []string{"ghij", "acccccc", "a"}, []string{"ghij"})
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "eeeeee", "sssssss", "rrrr", "aaa", "ccccc"}, []string{"bbbb", "rrrr", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, []string{"abccccccc", "ghi"}, []string{})
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, []string{"world", "is", "awesome", "Python", "zzz", "is"}, []string{"is", "is", "Python"})
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, []string{"aaa", "bbbb", "eeee", "gre", "ccccc", "ddd", "ddddd", "dcherryd"}, []string{"bbbb", "eeee", "dcherryd"})
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, []string{"bbb", "ccc", "dddd", "ddd", "qr", "ee", "ffffff"}, []string{"ee", "qr", "dddd", "ffffff"})
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "date", "yyyy", "sssssyystu", "rddddrrrrr", "xxxxx", "rrrrrr", "sssssss", "yy", "ddd", "ddd"}, []string{"ee", "yy", "cccc", "date", "yyyy", "zzzz", "rrrrrr", "rddddrrrrr", "sssssyystu"})
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, []string{"aa", "aaa", "cheyrrya", "bbbb", "eeee", "cccccc", "dcherryd", "ddddd", "eeeeee", "aaa", "cheyrrya"}, []string{"aa", "bbbb", "eeee", "cccccc", "eeeeee", "cheyrrya", "cheyrrya", "dcherryd"})
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, []string{"datedddd", "jkl", "mno", "vwxy", "", "jkl", "dateadddd", ""}, []string{"", "", "vwxy", "datedddd"})
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, []string{"a", "nknlmno"}, []string{})
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, []string{"ahghijjbcd", "abcd", "absssssyystucd", "efyystug", "abcd"}, []string{"abcd", "abcd", "efyystug", "ahghijjbcd", "absssssyystucd"})
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, []string{"mno", "apple", "banana", "cheyrry", "ggrape", "grape", "kiwi", "lemon", "cherry"}, []string{"kiwi", "banana", "cherry", "ggrape"})
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, []string{"Hello", "ieeeccceeecceees", "Programming", "is", "awesome", "Python"}, []string{"is", "Python", "ieeeccceeecceees"})
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, []string{"aaa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "aaa", "eeeeee", "bbbb"}, []string{"bbbb", "bbbb", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, []string{"bbbb", "apple", "banana", "eeee", "rgrape", "kiwi"}, []string{"bbbb", "eeee", "kiwi", "banana", "rgrape"})
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, []string{"aaa", "rrrrrr", "bbbb", "ccccc", "ddd", "eeeeee", "sssssss", "aaa", "ccccc"}, []string{"bbbb", "eeeeee", "rrrrrr"})
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, []string{"ghij", "knlmno", "a", "klmno", "knlmno"}, []string{"ghij", "knlmno", "knlmno"})
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, []string{"bbap", "apple", "banana", "eeee", "rgrape", "kiwi"}, []string{"bbap", "eeee", "kiwi", "banana", "rgrape"})
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, []string{"aa", "aaa", "ccyystu", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"aa", "bbbb", "eeee", "eeeeee"})
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, []string{"abcd", "efg", "jkl", "jkl", "abcd", "efg"}, []string{"abcd", "abcd"})
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, []string{"aa", "ydef", "ccccc", "ddd", "eeeeee", "eeeee", "aaa", "bbbb"}, []string{"aa", "bbbb", "ydef", "eeeeee"})
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, []string{"b", "aa", "a", "bb", "b"}, []string{"aa", "bb"})
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, []string{"cccc", "ddd", "rrrrr", "ee", "zzzz", "yy", "xabcdxxxx", "rrrrrr", "sssssss", "yjklbcy", "rrrrr", "rrrrr"}, []string{"ee", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, []string{"rrrrr", "cccc", "ddd", "ee", "bb", "cheryrr", "cheyrrya", "xxxxx", "zz", "sssssss", "yy", "ee", "cheryrr"}, []string{"bb", "ee", "ee", "yy", "zz", "cccc", "cheyrrya"})
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, []string{"cccc", "ddd", "ee", "zzzz", "yy", "xxxxx", "rrrrrr", "sssssss", "yy", "sssssss"}, []string{"ee", "yy", "yy", "cccc", "zzzz", "rrrrrr"})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, []string{"zz", "aa", "aaa", "bbbbbbb", "e", "ccccc", "jkl", "eeeeee"}, []string{"aa", "zz", "eeeeee"})
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, []string{"b", "isi", "jkl", "abcc", "b"}, []string{"abcc"})
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, []string{"klisimno", "rrrrrr", "kklmno", "def", "klmno", "kklmno"}, []string{"kklmno", "kklmno", "rrrrrr", "klisimno"})
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, []string{"aa", "aaa", "bbbb", "cccccc", "bffffff", "ccccc", "ddd", "ddddd"}, []string{"aa", "bbbb", "cccccc"})
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, []string{"aa", "aaai", "bbbb", "ccccc", "ddd", "ddddd", "eeeeee", "aa", "ccccc", "ddddd"}, []string{"aa", "aa", "aaai", "bbbb", "eeeeee"})
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, []string{"aa", "aaa", "bbbb", "ccccc", "ddd", "bbbb", "ddddd", "eeeeghijee", "eeeeee", "bbbb"}, []string{"aa", "bbbb", "bbbb", "bbbb", "eeeeee", "eeeeghijee"})
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, []string{"apple", "banana", "deefdate", "grape", "kiwi", "lemon"}, []string{"kiwi", "banana", "deefdate"})
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, []string{"jjkl", "bbbb", "eeee", "ccccc", "ddd", "ddddd", "eeeeee", "aaa", "aaa"}, []string{"bbbb", "eeee", "jjkl", "eeeeee"})
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
}
