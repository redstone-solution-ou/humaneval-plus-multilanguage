package solution

import (
	"math"
	"testing"
	"slices"
)

var _ = math.Copysign

func check(t *testing.T, c int, strs []string, prefix string, expected []string) {
	t.Helper()
	result := FilterByPrefix(strs, prefix)
	if !slices.Equal(result, expected) {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, []string{}, "john", []string{})
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, []string{"xxx", "asd", "xxy", "john doe", "xxxAAA", "xxx"}, "xxx", []string{"xxx", "xxxAAA", "xxx"})
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, []string{}, "", []string{})
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, []string{"abc", "abcd", "abcde"}, "abc", []string{"abc", "abcd", "abcde"})
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, []string{"xyz", "efg", "hij"}, "a", []string{})
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, []string{"cat", "dog", "bat"}, "elephant", []string{})
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, []string{"apple", "banana", "orange", "apricot", "kiwi"}, "ap", []string{"apple", "apricot"})
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, []string{"a", "ab", "abc", "ba", "bb", "bc"}, "a", []string{"a", "ab", "abc"})
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, []string{"zzz", "zzz", "zzz"}, "z", []string{"zzz", "zzz", "zzz"})
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, []string{"hello", "world", "house"}, "h", []string{"hello", "house"})
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, []string{"apple", "orange", "banana"}, "b", []string{"banana"})
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, []string{"python", "java", "javascript", "c++"}, "java", []string{"java", "javascript"})
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, []string{"hello", "world", "heworldlo", "house"}, "h", []string{"hello", "heworldlo", "house"})
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, []string{"cat", "dog"}, "apricot", []string{})
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, []string{"hello", "world", "heworldlo", "house"}, "hh", []string{})
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 16, []string{"world", "heworldlo", "house"}, "h", []string{"heworldlo", "house"})
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, []string{"apple", "banana", "orange", "apricot", "kiwi"}, "a", []string{"apple", "apricot"})
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 22, []string{"hello", "world", "house"}, "", []string{"hello", "world", "house"})
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 24, []string{"hello", "world"}, "", []string{"hello", "world"})
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 27, []string{"hello", "world", "house"}, "hh", []string{})
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, []string{"apple", "orange", "hello"}, "bananab", []string{})
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 32, []string{"xyz", "efg", "hij", "hij"}, "aaaajavascript", []string{})
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, []string{"apple", "orange", "banana"}, "heworldlo", []string{})
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 37, []string{"a", "ab", "abc", "ba", "bb", "bc"}, "banana", []string{})
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 43, []string{"apple", "orange", "baanana"}, "z", []string{})
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 47, []string{"world", "hello", "world", "house"}, "", []string{"world", "hello", "world", "house"})
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 49, []string{"world", "hello", "world"}, "", []string{"world", "hello", "world"})
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
	check(t, 50, []string{"a", "ab", "abc", "ba", "bb", "aa", "bc"}, "banana", []string{})
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, []string{"hello", "heworldlo", "house"}, "h", []string{"hello", "heworldlo", "house"})
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 53, []string{"python", "java", "javascript", "c++"}, "javakiwwi", []string{})
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, []string{"world", "house"}, "h", []string{"house"})
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 58, []string{"hello", "worlwd", "worldwd", "world"}, "orange", []string{})
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 63, []string{"boaprictotbb", "a", "ab", "abc", "ba", "bb", "aa", "bc"}, "banana", []string{})
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 65, []string{"hello", "world"}, "apriccot", []string{})
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, []string{"hello", "bc", "world"}, "", []string{"hello", "bc", "world"})
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 68, []string{"hello", "aworlwdbcdworld"}, "apriccot", []string{})
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 70, []string{"apple", "orange", "aboapricot", "banana"}, "", []string{"apple", "orange", "aboapricot", "banana"})
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 76, []string{"hello", "wdorld", "house"}, "", []string{"hello", "wdorld", "house"})
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 92, []string{"hello", "world", "heworldlo"}, "h", []string{"hello", "heworldlo"})
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 100, []string{"amy", "apple", "pams", "alligator", "maple", "mops"}, "a", []string{"amy", "apple", "alligator"})
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, []string{"batman"}, "superman", []string{})
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6"}, "\u7535", []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd"})
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"}, "bu", []string{"butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"})
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage"}, "fi", []string{"filter", "fiduciary", "fidelity", "film"})
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "a", []string{"abc", "ab1c", "abc_", "abc1"})
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, []string{"", " ", "\n", "\t", "a", "ab", "abc", "abcde"}, "", []string{"", " ", "\n", "\t", "a", "ab", "abc", "abcde"})
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"}, "e", []string{"elderberry"})
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "c", []string{"coffee", "cocoa"})
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 112, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog"}, "buu", []string{})
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 113, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "", []string{"water", "wine", "coffee", "tea", "beer", "cocoa"})
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, []string{"123", "abc", "ABC", "ab1c", "_abc", "alphabet", "abc1", "1abc"}, "a", []string{"abc", "ab1c", "alphabet", "abc1"})
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, []string{"", " ", "\n", "\t", "ab", "abc", "abcde"}, "", []string{"", " ", "\n", "\t", "ab", "abc", "abcde"})
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 117, []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "kiwi", "lemon"}, "e", []string{"elderberry"})
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "\u7535"}, "a", []string{"abc", "ab1c", "abc_", "abc1"})
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6", "\u7535\u5f71"}, "\u7535", []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u7535\u5f71"})
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 121, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "cfidelity", []string{})
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"}, "a", []string{"abc", "ab1c", "abc_", "abc1", "abc_"})
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 124, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "burdock", "\u7535\u5f71"}, "", []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "burdock", "\u7535\u5f71"})
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "a", []string{"abc", "ab1c", "abc_", "abc1"})
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, []string{"apple", "banana", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "kiwi", "lemon", "durian"}, "e", []string{"elderberry"})
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 128, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "bu", []string{"butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"})
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 130, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "ASDFGH", []string{"ASDFGH"})
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampABCersand", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "bu", []string{"butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"})
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, []string{"", "\n", "\t", "a", "ab", "abc", "abcde"}, "ampABCersand", []string{})
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "fiburgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock", "butter"}, "bu", []string{"butter", "budget", "buds", "bureaucracy", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "butter"})
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 136, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "apple", []string{})
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, []string{"A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH"}, "faceless", []string{})
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 140, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "aa", []string{})
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, []string{"", " ", "\nelderberry", "\t\t", "a", "ab", "abc", "abcde"}, "", []string{"", " ", "\nelderberry", "\t\t", "a", "ab", "abc", "abcde"})
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 144, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog", "burdock"}, "buu", []string{})
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "ASD FGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "ABC", []string{})
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 150, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "cfacetious", []string{})
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 153, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535", "abc_"}, "aa", []string{})
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, []string{"123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "aa", []string{})
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "fiburgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock", "butter"}, "cfidelity", []string{})
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, []string{"amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops"}, "a", []string{"amy", "apple", "applQWERTYUIOPe", "alligator"})
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, []string{"abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"}, "a", []string{"abc", "ab1c", "abc_", "abc1", "abc_"})
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, []string{"", " ", "\n", "\t", "ab", "abc", "abcde", " "}, "", []string{"", " ", "\n", "\t", "ab", "abc", "abcde", " "})
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 160, []string{"", " ", "\n", "\t", "ab", "abc", "abcde", " ", "\t"}, "", []string{"", " ", "\n", "\t", "ab", "abc", "abcde", " ", "\t"})
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 168, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535", "budget", "abc_"}, "facade", []string{})
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, []string{"qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "AASDFGH", []string{})
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, []string{"", "\n", "\t", "a", "ab", "abc", "abcde"}, "buds", []string{})
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc", "ab1c"}, "QWERTYUIOP", []string{})
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 173, []string{"123", "aabc1", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "a", []string{"aabc1", "abc", "ab1c", "abc_", "abc1"})
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 175, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "teea", "\u7535"}, "a", []string{"abc", "ab1c", "abc_", "abc1"})
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 179, []string{"abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"}, "aa", []string{})
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1cabc", "abc", "ab1c"}, "QWERTYUIOflabbergastedP", []string{})
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 182, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh"}, "ASDFGH", []string{"ASDFGH"})
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, []string{"", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde"}, "a\u7535\u7535\u8bddmpABCersand", []string{})
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 185, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage"}, "f", []string{"fgh", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage"})
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 191, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"}, "f", []string{"fgh", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"})
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, []string{"amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops"}, "", []string{"amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "mops"})
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "amy", []string{})
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 201, []string{"", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde", "abbatman"}, "a\u7535\u7535\u8bddmpABCersand", []string{})
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 203, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "qwefacetious", []string{})
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, []string{"123", "abc", "ABC", "application123", "amaze", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "aa", []string{})
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 208, []string{"water", "wine", "coffee", "tea", "beer", "wwine", "cocoa", "cocoa"}, "film", []string{})
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 211, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1cabc", "abc", "ab1c"}, "QWERTYUIOflabberrgastedP", []string{})
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 214, []string{"", " ", "\nelderberry", "a", "ab", "abc", "abcde"}, "s fgh", []string{})
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 221, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "ABC"}, "amazoamputeen", []string{})
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 225, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "b", []string{"butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"})
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 227, []string{"123", "abc", "ABC", "application123", "amaze", "ab1c", "_amaple_bc", "filmabc_", "abc1", "tea"}, "aabuu", []string{})
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 231, []string{"qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty"}, "AASDFGH", []string{})
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 236, []string{"", " ", "\n", "\t", "ab", "abc", "abcde"}, "ampoule", []string{})
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 239, []string{"abc", "ABC", "ab1c", "_abc", "1cabc", "abc_", "abc1", "1abc", "abc_"}, "aa", []string{})
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 242, []string{"Joyride", "batman"}, "superman", []string{})
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 246, []string{"water", "wine", "coffee", "tea", "beer", "wwine", "cocoa", "cocoa"}, "fillm", []string{})
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, []string{"qwerty", "QwertY", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "qwe", []string{"qwerty"})
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 249, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "ABC", "ABC"}, "aa", []string{})
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
	check(t, 258, []string{"123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "aaa", []string{})
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 261, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, []string{"123", "abc", "ab1c", "_a_bc", "abc_", "abc1", "\u7535"}, "a", []string{"abc", "ab1c", "abc_", "abc1"})
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, []string{"amy", "apple", "pams", "alligator", "foot\t\thiills", "mops"}, "a", []string{"amy", "apple", "alligator"})
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "jinx", []string{})
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"}, "", []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"})
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 274, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "burgcherryher", []string{})
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 278, []string{"water", "tea", "beer", "wwine", "cocoa", "cocoa", "wwine"}, "fillm", []string{})
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 280, []string{"", "\n", "\t", "a", "abbatman", "ab", "foolish", "abc", "abcde"}, "a\u7535\u7535\u8bddmprABCersand", []string{})
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, []string{"water", "wine", "coffee", "tea", "ebeer", "wwine", "cocoa", "cocoa"}, "fillm", []string{})
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "build"}, "bfootf\t\thiills", []string{})
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 286, []string{"abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"}, "foothills", []string{})
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 292, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "\n", "ASD FGH", "ASD FGH"}, "qwefacetious", []string{})
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 294, []string{"batman", "batman"}, "superman", []string{})
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 297, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "tea", "\u7535", "abc_"}, "aa", []string{})
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampABCersand", "ampersand", "amputee", "ambulance", "amiable", "buttter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "buforgive", []string{})
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 300, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "tea", "\u7535", "1cabc"}, "aa", []string{})
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 302, []string{"qwerty", "QwertY", "QWERTYUIOP", "ASDFGH", "as fgh", "ASD FGH"}, "qwwe", []string{})
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 304, []string{"amy", "apple", "pams", "alligator", "1bcabc", "mops"}, "", []string{"amy", "apple", "pams", "alligator", "1bcabc", "mops"})
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 306, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "bu", []string{"butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"})
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 325, []string{"water", "wine", "coffee", "tea", "beer", "cocoa", "coffee"}, "cfidelity", []string{})
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 329, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "1cabc", "abc", "ab1c"}, "QWERTYUIOflabbergastedP", []string{})
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, []string{"qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty", "ASD FGH"}, "b", []string{})
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 334, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"}, "qwqe", []string{})
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 340, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "ffaceless", "bulge", "bulb", "bulldog", "burdock"}, "bu", []string{"butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"})
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 346, []string{"amy", "apple", "pams", "1bcabc", "mops"}, "ccocoa", []string{})
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 349, []string{"A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH"}, "faceleamazess", []string{})
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
	check(t, 352, []string{"", "\n", "\t", "a", "abbatman", "ab", "abc", "bur", "_a_bca", "abcde", "a"}, "a\u7535\u7535\u8bddmpABCersand", []string{})
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 355, []string{"", " ", "\nelderberry", "a", "ab", "abc", "abcde", "a"}, "s fgh", []string{})
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 357, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "bulldog"}, "amazoamputeen", []string{})
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 364, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "burdock", "\u7535\u5f71"}, "fabric", []string{})
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "ASDFGebeerH", []string{})
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 368, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "ASDFGH", "as fgh", "ASD FGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, []string{"water", "wine", "coffee", "tea", "beer", "cocoa"}, "facadee", []string{})
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 372, []string{"", "\n", "\t", "a", "ab", "abc", "abcde", "\t"}, "ampABCersand", []string{})
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, []string{"", "\n", "\t", "a", "abbatman", "ab", "abc", "abcde", ""}, "a\u7535\u7535\u8bddmpABCersand", []string{})
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 380, []string{"", "\n", "\t", "a", "ab", "abc", "abcde", "\n"}, "ampABCersafaand", []string{})
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 392, []string{"qwerty", "QwertY", "qwertyuiop", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "qwerty", "ASD FGH"}, "bubu", []string{})
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 398, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock", "build"}, "bfootf\t\thiills", []string{})
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 408, []string{"amy", "apple", "pams", "applQWERTYUIOPe", "alligator", "maple", "applQWERTUYUIOPe", "mops", "maple"}, "a", []string{"amy", "apple", "applQWERTYUIOPe", "alligator", "applQWERTUYUIOPe"})
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 411, []string{"", " ", "\n", "\t", "a", "ab", "abc", "abcde"}, "fgrKilofmkwieterh", []string{})
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 415, []string{"abc", "ABC", "ab1c", "_abc", "1cabc", "abc_", "A", "abc1", "1abc", "abc_"}, "aa", []string{})
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 420, []string{"water", "wine", "coffee", "tea", "ebeer", "wwine", "cocoa", "cocoa"}, "qwwqe", []string{})
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 426, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "cfacetiousfavicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"}, "", []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "cfacetiousfavicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forward", "forgive", "foliage", "faceless"})
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 442, []string{"water", "wine", "coffee", "tea", "beer", "cocoa", "cocoa"}, "coffee", []string{"coffee"})
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 453, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "", []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"})
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 455, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"}, "fiduciary", []string{})
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 457, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "abc"}, "aa", []string{})
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, []string{"123", "abc", "ABC", "application123", "ab1c", "_a_bc", "abcab", "abc1", "tea", "\u7535"}, "aa", []string{})
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 463, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "fgh", "m", "\u7535", "abc_"}, "akiwi", []string{})
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 468, []string{"water", "wine", "coffee", "tea", "beer", "cocoa", "coffee"}, "abcfidelityc1", []string{})
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 483, []string{"apple", "banana", "durian", "elderberry", "fig", "applpe", "honeydew", "jujube", "ABC", "kiwi", "lemon", "durian"}, "fantajinxsy", []string{})
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"}, "ff", []string{})
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 487, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc__", "1cabc", "abc", "ab1c", "abc", "ABC"}, "QWERTYUIOflabbergastedP", []string{})
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 491, []string{"qforwardwwe", "abc", "ABC", "ab1c", "_abc", "abc_", "bbullby", "1abc", "abc_", "abc_"}, "aa", []string{})
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 497, []string{"123", "abc", "ABC", "ab1c", "_a_bc", "abc_", "abc1", "tea", "\u7535"}, "ampAaBCersand", []string{})
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 508, []string{"qwerty", "QwertY", "qwertyuiop", "asdfgh", "as fgh", "asdforwardfgh", "ASD FGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, []string{"amy", "pams", "applQWERTYUIOPe", "alligator", "maple", "applQWERTUYUIOPe", "mops", "maple"}, "a", []string{"amy", "applQWERTYUIOPe", "alligator", "applQWERTUYUIOPe"})
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 523, []string{"123", "aabc1", "abc", "ab1c", "_abc", "abc_", "abc1", "1abc", "aabc1"}, "qeaabcab", []string{})
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 527, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "ffacelessb", []string{})
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, []string{"apple", "buforgivecherry", "banana", "cherry", "durian", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"}, "e", []string{"elderberry"})
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 532, []string{"fgh", "Kilometer", "Gigabyte", "Kiwi", "jinx", "jujitsu", "Joyride", "foothills", "filter", "fiduciary", "fidelity", "film", "fault", "fantasy", "fanfare", "favicon", "fabric", "facetious", "facade", "faceless", "flabbergasted", "foolish", "forgive", "foliage", "foothills"}, "ABC", []string{})
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 536, []string{"", "\n", "\t", "a", "abbatman", "ab", "abc", "bur", "_a_bca", "abcde", "a"}, "ebeer", []string{})
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 547, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "businsess", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "faceless", "bulge", "bulb", "bulldog", "burdock"}, "b\nelderberry", []string{})
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 550, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc", "abc_"}, "abuuu", []string{})
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 552, []string{"water", "wine", "coffee", "tea", "beer"}, "facadee", []string{})
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 567, []string{"water", "wine", "ccoffee", "tea", "beer", "cocoa"}, "cfidelity", []string{})
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 586, []string{"water", "wine", "coffee", "tea", "beer", "tea"}, "facadee", []string{})
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 593, []string{"A SD FGH", "qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH", "ASDFGH"}, "fmazes", []string{})
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 599, []string{"", " ", "\nelderberry", "a", "ab", "abc", "abcde", ""}, "s fgh", []string{})
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
	check(t, 603, []string{""}, "a", []string{})
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, []string{}, "xyz", []string{})
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, []string{"a", "ab", "abc"}, "", []string{"a", "ab", "abc"})
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, []string{"", "", ""}, "", []string{"", "", ""})
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, []string{"asdf", "b", "04", "as df", "as-df"}, "-", []string{})
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, []string{"", "21", "abc", "", "", "asdf"}, " ", []string{})
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, []string{}, "a", []string{})
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, []string{"a", "aa", "ab", "abc", "aba"}, "a", []string{"a", "aa", "ab", "abc", "aba"})
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, []string{"bcdef", "efgh", "hijk"}, "a", []string{})
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 613, []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"}, "e", []string{"elderberry"})
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 616, []string{"\u7535\u5f71", "\u7535\u8bdd", "\u90ae\u4ef6"}, "\u7535superman", []string{})
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "", []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"})
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 621, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc"}, "a", []string{"abc", "ab1c", "abc_", "ab1"})
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 634, []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"}, "", []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"})
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 636, []string{"abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc"}, "a", []string{"abc", "ab1c", "abc_", "ab1"})
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 641, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6"}, "forward", []string{})
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 649, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "fanfare", []string{})
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
	check(t, 651, []string{"\u7535\u5f71", "\u7535\u5b50", "\u90aekiwi\u4ef6", "\u7535\u8bdd", "\u90ae\u4ef6"}, "forward", []string{})
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 654, []string{"fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "", []string{"fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"})
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 655, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "ab1", "1abc"}, "aa", []string{})
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 657, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u7535\u7535\u5b50", "\u90ae\u4ef6"}, "\u7535", []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u7535\u7535\u5b50"})
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, []string{"123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "\u7535\u8bdda", []string{})
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 666, []string{"\u7535\u5f71", "\u7535\u8bdd"}, "\u7535superman", []string{})
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 668, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "QwertY"}, "qwwe", []string{})
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 677, []string{"fii", "123", "abc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "qwwe\u7535", []string{})
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, []string{"123", "abc", "ab1c", "_abc", "abc_", "ab1", "1abc"}, "aqwecherry", []string{})
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 683, []string{"apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"}, "e", []string{"elderberry"})
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 689, []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "honeydew", "jujube", "kiwi", "lemon"}, "honeydewburgher", []string{})
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 704, []string{"123", "abc", "ABC", "ab1c", "_abc", "durian", "abc_", "1abc"}, "amorous", []string{})
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 712, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6", "\u7535\u5b50"}, "hqwertyuioponeydew", []string{})
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 722, []string{"\n"}, "superman", []string{})
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 728, []string{"amy", "apple", "pams", "amputee", "maple", "mops", "apple"}, "a", []string{"amy", "apple", "amputee", "apple"})
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 742, []string{"123", "abc", "ABC", "ab1c", "abc_", "abc1", "1abc"}, "fanfare", []string{})
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 758, []string{"\u7535\u5f71", "\u7535\u8bdd"}, "\u7535supesrman", []string{})
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, []string{"\u7535\u5f71", "\u7535\u5b50", "\u90aekiwi\u4ef6", "\u7535\u8bdd"}, "forward", []string{})
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 763, []string{"\u7535\u5f71", "\u7535\u8bdd", "\u90ae\u4ef6"}, "\u7535", []string{"\u7535\u5f71", "\u7535\u8bdd"})
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 773, []string{"qwerty", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH", "ASDFGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 780, []string{"bman"}, "superman", []string{})
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 782, []string{"apple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"}, "bbu", []string{})
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, []string{"bman"}, "suhowneydewpefhghrman", []string{})
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 790, []string{"apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "lemon"}, "ambulance", []string{})
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 798, []string{"apple", "banana", "cherry", "durian", "elderberry", "fig", "kiapplicationwi", "honeydew", "jujube", "kiwi", "lemon"}, "honeydewburgher", []string{})
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 816, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6", "\u7535\u5b50"}, "amperabeldberrberryand", []string{})
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 824, []string{"qwerty", "asdfgh", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "as fgh", "ASD FGH"}, "qwe", []string{"qwerty", "qwertyuiop"})
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 828, []string{"123", "ab", "abc", "ABC", "ab1c", "abc_", "abc1", "1abc", "abc_"}, "lemon", []string{})
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 833, []string{"qwerty", "asdfgh", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "favicon", "ASD FGH"}, "qbatmanwne", []string{})
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 842, []string{"\u7535\u5f71", "\u7535\u5b50", "\u7535\u8bdd", "\u90ae\u4ef6"}, "\u7535\u7535", []string{})
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 844, []string{"appple", "application", "airport", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"}, "bbu", []string{})
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 846, []string{"fii", "123", "abc", "ABC", "ab1c", "bbulb", "abc_", "abc1", "1abc"}, "qwwe\u7535", []string{})
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 876, []string{"\u7535coffee\u5f71", "\u7535\u8bdd"}, "\u7535supesrman", []string{})
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 913, []string{"fii", "123", "aabc", "ABC", "ab1c", "_abc", "abc_", "abc1", "1abc"}, "qwwe\u7535", []string{})
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 917, []string{"\u7535\u5f71", "\u7535\u5b50", "\u90aekiwi\u4ef6", "\u7535\u8bdd"}, "forwardburGigabytedocodkfgh", []string{})
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 921, []string{"appple", "application", "alligator", "alphabet", "ampoule", "amazon", "amorous", "amaze", "ampersand", "amputee", "ambulance", "amiable", "butter", "budget", "buds", "bureaucracy", "burgher", "business", "burrow", "build", "bully", "bulge", "bulb", "bulldog", "burdock"}, "bbu", []string{})
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, []string{"maplp"}, "suhowneydewpefhghrman", []string{})
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 977, []string{"apple", "banana", "cherry", "durian", "honeydewburgher", "elderberry", "fig", "grape", "honeydew", "jujube", "kiwi", "cocofghh", "lemon"}, "ambulance", []string{})
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 987, []string{"qwerty", "asdfgh", "\u7535a\u8bdda", "QwertY", "qwertyuiop", "QWERTYUIOP", "asdfgh", "ASDFGH", "favicon", "ASD FGH"}, "qbatmanwne", []string{})
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 997, []string{"123", "fabric", "ab1c", "_abc", "abc_", "ab1", "1abc"}, "aqwecherry", []string{})
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
}
