package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s0, s1 string, expected bool) {
	t.Helper()
	if result := SameChars(s0, s1); result != expected {
		t.Fatalf("case %d: SameChars(%q, %q) = %t, expected %t", c, s0, s1, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "eabcdzzzz", "dddzzzzzzzddeddabc", true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "abcd", "dddddddabc", true)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "dddddddabc", "abcd", true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "eabcd", "dddddddabc", false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "abcd", "dddddddabcf", false)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "eabcdzzzz", "dddzzzzzzzddddabc", false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "aabb", "aaccc", false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "ab", "cd", false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "abcd", "cbad", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "aaa", "aaa", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "abc", "def", false)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "aaabbbccc", "abbabcbc", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "abcdefg", "gfedcba", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "abbcccddddeeeee", "abcde", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "12345", "54321", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "hello", "world", false)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "", "", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "524321", "5432", false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "cdcd", "", false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "aaabbbccc", "abbbabcbc", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "abbabcbc", "abc", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "123445", "54321", true)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "hoelldefo", "helldefo", true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "aaabbbccc", "world", false)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "adbbcccddddeeeeehelldefo", "abcde", false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "abcde", "abcde", true)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "abecde", "abecde", true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "5432cababecdead", "cababecdead", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "5432cababecdead", "5432cababecdead", true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "5432caaaababecdead", "5432cababecdead", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "ab54321fg", "gfedcba", false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "aaa1234a5bbbccc", "aaa1234a5bbbccc", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "123445", "514321", true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "5432caaaabacababecdeadbecdead", "5432cababecdead", true)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "ab", "cbad", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "abcdegfedcba", "abcdegfedcba", true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "5432", "cdcd5432", false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "543543221", "abcdeadbbcccddddeeeeehelldefogfedcba", false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "5432caaaabacaabcd", "abcd", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "abbcccddddeeeee", "", false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "123445", "5143241", true)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "5432caaaabacaababbcccddddeeeeecd", "abcd", false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "llo", "helleo", false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "123445", "", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "abcdcb5143241a514321de", "abcdcbadcbade", false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "abcd", "aabcdbcd", true)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "abcdegfedcba", "aabcdegfedcba", true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "abcdeadbbcccddddeeeeehelldefogfedcba", "54321", false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "abcdeadbbcccddddeeeeehelabdcba", "54321", false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "cdcd", "ccd5143241cd", false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "aab", "cd", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "aabcdefgb", "12345", false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "abbbabcbc", "1234545", false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "5432", "abcdegfedcba", false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "aabcdefgb", "aaa", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "abcc", "def", false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "54342", "5432", true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "5432caaaabacababecdeadbecdead", "5432cababecdaabcdefgbead", false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "llohelldefo", "llo", false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "abcdcb5143241a514321db", "cd", false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "5432caaaabacaababbcccddddeeeeecd", "abcabcdcb5143241a514321db", false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "5432", "cababecdead", false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "abbhelleoc", "abbhelleoc", true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "cdcd", "cdcd", true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "aab", "123", false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "5432caaaabacaababbcccddddeeeeecd", "cabcd", false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "abcdcbadcbade", "aabcdefgb", false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "5432caaaababecdead", "aabcdbcd", false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "aaa", "aaaa", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "abcdegfedcba", "5432", false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "5432caaaabacaababbcccddddeeeeecd", "abbabcbc", false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "abcdeadbbcccabcdeadbbcccddddeeeeehelabdcbaa", "abcdeadbbcccddddeeeeehelldefogfedcba", false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "aabcdcbadcbade", "aabcdefgb", false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "llaaa1234a5bbbccco", "llo", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "aaabbbccc", "a5432caaaabacababecdeadbecdeadbabcbc", false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "abcdcb5143241a514321de", "abcdeadbbcccddddeeeeehelabdcbabecde", false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "abde", "abcde", false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "54321", "helldefo", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "5432caaaababecdead", "5432c3ababecdead", true)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "abcdcb5143241a514321de", "54321", false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "123454", "1234545", true)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "cabbhelleoc", "ableoc", false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "aabcdefgbcdeadbbcccabcdeadbbcccddddee5432caaaabacaabcdehelabdcbaa", "abcdeadbbcccabcdeadbbcccddddeeeeehelabdcbaa", false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "abbbcabcbc", "1234545", false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "abc", "abc", true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "54321", "abcdeadbbcccddddeeeeehefogfedcba", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "5432caaaabacaabcd", "cabcd", false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "cabeoc", "cabbhelldefeoc", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "5432caaaabacaababbcccddddeeeeecd", "cabc", false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "abaabde", "a5432caaaabacababecdeadbecdeadbabcbc", false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "hlello", "hlello", true)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "5432caaaabacababecdeaadbecdead", "5432cababecdead", true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "abbbabcbc54321", "abbbabcbc", false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "5432cabecdead", "5432cababecdead", true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "123abde45", "54321", false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "5c432cababecdea", "5c4aabcdcbadcbade32cababecdead", true)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "abcabcdcb514324aaa1a514321db", "abcabcdcb5143241a514321db", true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "5432caaaabacaababhoelldefobcccddddeeeeecd", "abbaabbbabcbcbcbc", false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "544cbaaaa1234a5bbbcccd32", "544cbad32", false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "abcdcbadcbade", "abbc", false)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "aaabbbccdcd5432cc", "abbabcbc", false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "aabcdbcd", "hlello", false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "cd", "abcd", false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "abbbabcbc", "1234123445545", false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "abcdeadbbcccddddeeeeehelldefogfedcba", "abbhelleoc", false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "babbabcbc", "5432", false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "abcdeadbbcccaebcdeadbbcccddddeeeeehelabdcbaaa", "aabcdefgbcdeadbbcccabcdeadbbcccddddee5432caaaabacaabcdehelabdcbaa", false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "aaaaaeeeiou", "iaueoaiueiiaaa", true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "abcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "Hello, World!", "lohedrWl!o ,", false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "The quick brown fox jumps over the lazy dog", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "1234567890", "0987654321", true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "tacocat", "cattaco", true)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "may the force be with you", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "abcdefghijklmnopqrstuvwxyz", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "gazelle!", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "beabcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", "tacocspecterat", false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "gazelle!", "The Force Is Sthrong With You", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "Amaze", "The hquick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "0987654321", "0987654321", true)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "you", "cattaco", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "1234567890", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "foStrongrce", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "may", "0987654321", false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "The quick brown fox jumps over the lazy dog", "Tbrown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "gaz!elle!", "gazelle!", true)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "may", "of", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "Sthrong", "0987654321", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "12345lohedrWl!o ,67890", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "0987654321", "foStrongrce", false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "abcdefghijknopqrstuvwxyz", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "tacocat", "cattlohedrWl!oco", false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "12345lohedrWl!o ,67890", "12345lohedrWl!o ,67890", true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "12345lohedrWl!o", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "tacocspeGod!e", "tacocspeGod!e", true)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "specter", "habcddogefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "specterSthrong", "0987654The quick brown fox jumps over the lazy dog21", false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "The quick brown fox jumps over the lazy dog", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "cattaco", false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "you", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "wSthrongith", "cat", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "may the force be wiaueoaiueiiaaaith you", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "gaze!", "gaze!", true)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "The quick brown fox jumps over the lazy dog", "Tbrown fox jumps ovenr the lazy dog", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "gaze!", "tacocspecteThe Force Is Sthrong With Yourat", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "may the force be with", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "caattacco", "caattaco", true)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "mayy", "jumps", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "1234567890", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "mayy", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "dazzling", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "0987654321", "ovenr098765432gazelle!", false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "Amaze", "Amaze", true)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "with", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "cattlohedrWl!gaze!oco", "cattlohedrWl!oco", false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "abcdefghijknopqrstuv0987654321wxyz", "abcgorgeous,defghijknopqrstuv0987654321wxyz", false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "abcdefghijklmnoprqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "12345678gorgeous,90", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "The Force Is Sttrong With You", "The Force Is Strong With You", true)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "1234567890", "abcdefghijklmnopqrstuvyz", false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "1234567890", "1234567890", true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "ovenr098765432gazelle!", "ovenr098765432gazelle!", true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "09876543221", "0987654321", true)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "tacocspecterat", "tacocspecterat", true)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeeZeZeZeZeZeZeZeZeZeZe", "cattaco", false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "force", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "Amaze", "0987654The quick brown fox jumps over the lazy dog21", false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "m", "of", false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "foStrongrce", "you", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "Tbrown fox jumps ovenr the lazy dog", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "cattlohedrWl!gaze!oco", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "12345lohedrWl!o ,678090", "12345lohedrWl!o ,67890", true)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "abcdefghijklmnopqrrstuvwxyz", false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "Hello,", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "gaze!", false)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "The Force Is Sttrong With You", "The Force Is Sttrong With You", true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "mayy", "jpumps", false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "12345lohedr!Wl!o ,678090", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "12345lohedrWl!o", "The Force Is Strongabcdefghijknopqrstuvwxyz With You", false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "sltunning,", "sltunning,", true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "ZYXWVUTSMRQPONMLKJIHGFEDCBA", "abcdefghijknopqrstuvwxyz", false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "with", "The Force Is Strongabcdefghijknopqrstuvwxyz With You", false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "sltunning,", "sltnning,", false)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "abcdefghuijknopqrstuvwxyz", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "aaaaaeeeiou", "aaaaaeeeiou", true)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "taocat", "tacocat", true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "iaueoaiueiiaaa", "The quick brown fox jumps ove the lazy dog", false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "122345678990", "12345678990", true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "bewitching,", "0987654321", false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "Tbrown fox jumps ovenr the lazy dog", "dog21", false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "throng", "0987654321", false)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "catttaco", "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You", false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "tacocat", "tacocat", true)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "12345cat678990", "12345678990", false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "dog21", "dog21", true)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "catttaco", "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", true)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "caattaco", "12345lostunning,hedrWl!o ,67890", false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "Tbrown fox jumps over the lazy dog", "Tbrown fox jumps over the lazy dog", true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "dog", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "", "the", false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "ZYXWVUTSMRQPONMLKJIHGFEDCBA", "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA", false)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "12o345lohedrWl!o", "The Force Is Strongabcdefghijknopqrstuvwxyz With You", false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "mayyy", "jumps", false)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "ttolohedrWl!oco", "ttlohedrWl!oco", true)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "taoocat", "tacocat", true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "m", "0987654The quick brown fox jumps over the lazy dog21", false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "abcdefghijklmnoprqrstuvwxyz", "tacocspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "Sttrong", "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "The quick brown fox jumps over the lazy dog", "Tbrown fox jumps over the lazyx dog", false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "sltnning,", "sltunni", false)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "foxdazzling", "abcdefghijklmnouvwxyz", false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "tacocspecterat", "tacocspeabcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "gazelle!", "gazellze!", true)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "12345You678990", "122345678990", false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "ZYXWVUTSRQPONMLKJIHGFEDCBA", true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "cat", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "mayy", "God! Amaze a stunning, g orgeous, bewitching, and dazzling specter of my gtdear gazelle!", false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "Tbrown fox jumgps over the lazy dogcattlohedrWl!oco", "tacocat", false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "The hquick brown fox jumps over the lazy dog", "The hquick brown fox jumps over the lazy dog", true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "12345lohedrWl!o ,67890", "abcdefghijklmnuvwxyz", false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "forrce", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "God!", "God!", true)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxytacocatA", "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA", false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "cattlohedrWl!gaze!oco", "Sttrong", false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "e quick brown fox jum0987654321azy dog", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "mayy", "mayy", true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "tacocspecterat", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "The quick brown fox jumps ovve the lazy dog", "The quick brown fox jumps ove the lazy dog", true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "may the force hbe with you", "The Force Is Strong Wth You", false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "The Force Is Stronfoxg With You", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "foStrongrce", "theyou", false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "of", "The", false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "thrtong", "abcdefghijklmnopqrrstuvwxyz", false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "dog121", "dog21", true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "cattlohedrWl!gaze!oco", "cattlohedrWl!oo", false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "abcdefghijknopqrstuv0987654321wxyz", "dog121", false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce", "theyou", false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "caattaco", "123o45lostunning9,hedrWl!o ,67890", false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "1234r5Hello,lohedrWl!o ,678090", "1234r5lohedrWl!o ,678090", false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "aaaaaeeeiou", "Sthrong", false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "may", "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "The quick brown fox jumps ovve the lazy dog", "The quick brown fox jumps ovve the lazy dog", true)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "tacocspecteratabcdefghijklmnoprqrstuvwxyz4321", "0987654321", false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "Ztacocspecteratabcdefghijklmnoprqrstuvwxyz4321YXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA", "God!", false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce", "foStrongrce", false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "gorgeous,!", "oStrongre", false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "orgeous,", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", true)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "09876543221", "tacocspecterat", false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "0987654The quick brown fox jumps over the lazy dog21", "of", false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "cat", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "gazelle!", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!", "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "mayyy", "12o345lohedrWl!o", false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "abcdfefghiGod!", "abcdfefghiGod!", true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "specter", "force", false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "The hqudazThebStrongabcdefghijknoxyzrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "12345567890", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "cattlohedrWl!oco", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "The quick brown fox jumps ovve the lazy dog", "cat", false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "habcddogefghijklmnopqrstuvwxyz", "Hello, World!", false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "ZYXWVUTSMRQPONMLKjumpsCBA", "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "specterSthrong", "Strongabcdefghijknopqrstuvwxyz", false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "ovenr", "12345lohedrWl!o ,67890", false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "tacocspecteThe Force Is Sthrong With Yourat", "tacocspecteThe Force Is Sthrong With Yourat", true)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "123645567890", "12345567890", true)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "foxdazzling", "The Force Is Strong With Yuou", false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "taoocafoStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrcet", "tacocat", false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "abofcdefghijklmnopqrstuvwxyz", "World!", false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "12345lohedr!Wl!forceo", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "123456789", "1234567890", false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "Sthrobewitching,ng", "Sthrong", false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "God! Amaze a stunning, gorgeous, dbewitching, and dazzling ar gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!", true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "Sttrong", "Sttrong", true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "12345lohedrWl!o ,678090", "12345lohedrWl!o ,678090", true)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "mm", "of", false)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "habcddogecfghijklmnopqrstuvwxyz", "habcddogefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "The hquick brown fox juer thelazy dog", "The hquick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "12o345lohedrWl!o", "The Force Is Strongabcdefvwxyz Wityh You", false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "ZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA", "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "abcdefghijklmnopqrstuvwxyz", "Sttrong", false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "12345lohedr3Wl!o", "12345lohedrWl!o", true)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "12345You678990", "12345You678990", true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "of", false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "The hquick bro", "The hquick brown foxdog", false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "may the force be wiaueoaiueiiaaaith you", "e", false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "caattaco", "caattaco", true)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "Strongabcdefghijknoxyz", "tacocspeabcdefghiGod!", false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "The Force Iofs Sttrong forrceWith You", "The Force Is Sttrong With You", false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "you", "you", true)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "The", "The Force Is Strong Wth You", false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "juer", "Sttro", false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "afbcdefghijfklmnopqrstuvwxyz", "dog", false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "the", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "God! Amaze a stunning, gorgeous, dbewitching, and dazzling ar Strongabcdefghijknoxyzgazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!", false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "09876543221", "09876543221", true)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "gazel!le!", "gazellze!", true)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "may the force be with you", "The Force Is Strong W ith You", false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "Yuou", "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "mayy", "God! Amaze a stunning, g orgeous, bewitchabcdefghijklmnopqrstuvyzing, and dazzling specter of myThe hquick brown fox jumps over the lazy dog gtdear gazelle!", false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "Tbrown fox jumgps over the lazy dogcattlohedrWl!oco", "The quick brown fox jumps overStrongabcdefghijknoxyzgazelle!he lazy dog", false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "12o345loheWthdrWl!o", "The Force Is Strongabcdefghijknopqrstsuvwxyz With You", false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "tacoforrceWithcspectet", "tacocspectet", false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "The Force Is Strongabcdefvwxyz Wityh You", "Tbrown fox jumps over the lazyx dog", false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "klmnopThe Force Is Sthrong With You", "abcdefghijklmnopThe Force Is Sthrong With You", false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "dog21", "mayy", false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "gazgcattaco", "gazcattaco", true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "gggaze!", "ggaze!", true)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "gazelle!", "juer", false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "Hello,", "tacocspecteThe Force Is Sthrong With Yourat", false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You", "The Forceabcgorgeous,defghijknopqrstuv0987654321wxyz Is Strongabcdefghijknoxyz With You", true)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "The Force Is oStrong W ith You", "The Force Is oStrong W ith You", true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do1", "098765423221", false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "Strongabcdefghijknoxyz", "tacocspecteThe Force Is Sthrong With Yourat", false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "madbewitching,y", "may", false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "Tbrown fox jumps over the lazy dog", "mm", false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "ZYXWVMLKJIHGFEDCBA", "abcdefghijknopqrstuvwxyz", false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "ZYXWVUTSMRQPONMLZYXWVMLKJIHGFEDCBA", "tacocspecteThe Force Is Sthrong With Yourat", false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "caatbewitchabcdefghijklmnopqrstuvyzing,taco", "123o45lostunning9,hedrWl!o ,67890", false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "speceter", "specter", true)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "122345678990", "122345678990", true)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazStrongabcdefvwxyzer of my gdear gazelle!", false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "gazelle!", "gazellae!", true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "abcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "tacoforrceWithcspectet", false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter ofr my gdear gazelle!own fox jumps over the lazy do1", "098765423221", false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "abcdefghijknopqrstuvwxyz", "tacocspectet", false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "Sttro", "Sttro", true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "aaaaiou", "Sthrong", false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "may theThe Force Is Strong Wth You force be with you", "Yourat", false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce", "0987654The quick brown fox jumps 12345lohedrWl!oover the lazy dog21", false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "foStrGod! Amaze agazellae! stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce", "theyou", false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "m", "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "gazbbbbbbbbaaaaaaaaaaaaaaaaaaaaaaelle!nopqrstuvwxyz", "abcdefghuijknopqrstuvwxyz", false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe", "klmnopThe Force Is Sthrong With You", false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "gazgcattaco", "The qugazelle!ownickZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "e quick brown fox jum0987654321azy dog", "abcdefghijklmnopqrstuvyz", false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "dog121", "dog121", true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "throng", "rthrong", true)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1", true)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "0987654The quick brown fox jumps over the lazy dog21", "0987654The quick brown fox jumps over the lazy dog21", true)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling speZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do", "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "0987654The quick brown fox jumps 182345lohedrWl!oover the lazy dog21", "0987654The quick brown fox jumps 182345lohedrWl!oover the lazy dog21", true)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "gazelle!", "hqudazThebrGod!", false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "Sttorong", "Sttrong", true)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "The hquick browwn fox jumps over the lazy dog", "The hquick brown fox jumps over the lazy dog", true)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "abcdefghuijknopqrstuvwxyz", "The quick brown fox jumps ovve the lazy dog", false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "God! Amaze a stunning, gorgeous, bewitching, and dazzling spttolohedrWl!ocoecter of my gdear gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "lazyx", "juer", false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "tacoovenrcspecterat", "tacocspecterat", false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "of", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "123456789", "123456790", false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "mayy", "hbe", false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "tacocspectera1234r5Hello,lohedrWl!ot", "gtdeThe Force Is Sthrong With Your", false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "of", "of", true)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "God! Amaze a stunn,678090l!ogrce", "God! Amazar gazelle!", false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "tacocspecteroat", "tacocspecterat", true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "mmay", "madbewitching,y", false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitchille!own fox jumps over the lazy do1", true)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "mm", "God!", false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "gzgaze!", "Strongabcdefghijknoxyz", false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "StrongabcddeitThe  Force Is Strong Wth Youz", "StrongabcdeitThe  Force Is Strong Wth Youz", true)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "taoocafoStron1234r5Hello,lohrW12345lohedr!Wl!o", "The quick brown fox jumps overStrongabcdefghijknoxyzgazelle!he lazy dog", false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "gmay", "0987654The quick brown fox jumps over the lazy dog21", false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "gazcattaco", "abcdefghuijknopqrstuvwxyz", false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "cattlohedrWl!gaze!oco", "cattlohedrWl!gaze!oco", true)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "1The Force Is Sttrong With You2345You6789960", "122345678990", false)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "Strongabcdefghijknopqrstuvwxyz", "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "m", "m", true)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "foStrongrce", "gazelle!own", false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "0987Yourat654321", "0987Yourat654321", true)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "cattlohedrWl!oco", "gazelle!own", false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "The Force Is Strong With You", "The Force Is Sttrong With You", true)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "Sttoong", "cat", false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "tacocspecteThe Fo With Yourat", "tacocspecteratabcdefghijklmnoprqrstuvwxyz4321", false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "Tbrown fox jumps over the lazy dog", "Tbrown fox abcdefghijklmnopThejumps over the lazy dog", false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "12o345lohmedrWl!o", "Thcaattaccoe Force Is Strongabcdefghijknopqrstuvwxyz With You", false)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "The hquick brown fox jumps over the lazy dog", "The quick brown fox jumps ove the lazy dog", true)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "The quick brown fox jumps over thle lazy dog", "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "0987Yourat654321", "0912o345loheWthdrWl!o87Yourat654321", false)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "gagazelle!cteratze!", "gaze!", false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "Strongabcdefg12345lohedrWl!o ,67890hijknopqrstuvwxyz", "forrceWith", false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "The quick brown fox jumps over the lazy dog", "ovenr", false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "dazzling", "tacocspectergtdeart", false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "The quick brown fox jumps over the lThe hquick brown fox jumps over the lazy dog dog", "Tbrown fox jumps ovenr the lazy dog", false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "orgoverStrongabcdefghijknoxyzgazelle!heeous,", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "catmayy", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "gazel!le!", "cattaco", false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZe", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "Sthrobewitching,ng", "Sthrobewitching,ng", true)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "lazyx", "gazgcattaco", false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "The Force Is Strongabcdefvwxyz Wityh You", "The Force Is Strongabcdefvwxyz Wityh You", true)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!", "gaze!", false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "may the force be with you", "may the force be with you", true)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "Sthrobewitching,ng", "The Force Is Strong W ith You", false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce", "foStrongrcThe hquick brown fox jumps over the lazy doge", false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "Tbrown fox jumps over the lazyx dog", "Tbrown fox jumps over the lazyx dog", true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "beabcdefghijklmnopqrstuvwxyz", "1234567890", false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "tacoabcdefghijklmnoprqrstuvwxyzcat", "tacoabcdefghijklmnoprqrstuvwxyzcat", true)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazzlilng specter of my dear gazelle!", true)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "Tbrown fox abcdefghijklmnopThejumps over the lazy dog", "Tbrown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "f", "f", true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "foxdog", "mayyy", false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "tacocspectera1234r5Hello,lohedrWl!ot", "tacocspecteThe Force Is Sthrong With Yourat", false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "habcddogefghijklmnopqrstuvwxyz", "morgeous,ayy", false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "gzgaze!", "12345You678990", false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", "The Force Is Strong Wth You", false)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "Sttoong", "Sttoong", true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "StStro", "Sttro", true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "abcgorgeous,defghijknopqrstuv0987654321wxyz", "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz", false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "ezzzezezezezezezeeeezezezezezezezeeee", "0987654321", false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "The quick brown fox jumps ovve the lazy dog", "The quick brown  fox jumps ovve the lazy dog", true)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "mamyy", "mayy", true)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "12345lohedr!Wl!o ,678090", "12345lohedr!Wl!o ,678090", true)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "12345lohedrWl!o", "Hello, World!", false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "Hello, World!", "gggaze!", false)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "09876543221", "Sthrong", false)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "Iofs", "cattlohedrWl!oco", false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "iaueoaiueiiaaa", "iaueoaiueiiaaa", true)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "y", "you", false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "Yuou", "Yuou", true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "tacocspectet", false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "habcddogefghijklmnopqrstuvwxyz", "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "juer", "juer", true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "12345lohedrWl!o", "The Force IsYourat Strong With You", false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "theyou", "theyou", true)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "ZYXWVUTSMRQPONMLKJIGHGFEDTbrown fox jumps over the lazy dogCBA", "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "ZYXWVUTSMRQPONMLKjumpsCBA", "ZYXWVUTSMRQPONMLKJI12345lohedr!Wl!forceoGHGFEDCBA", false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "Stabcdefghijklmnopqrrstuvwxyz", "Sttro", false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "mmay", "of", false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "wtith", "habcddogecfghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "e quick brown fox jum0987654321azy dog", "The hquick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "Tbrown fox jumps over the lazyx ddazTheog", "Tbrown fox jumps over the laszyx dog", true)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "ZYXWVVUTSRQPONMLKJIHGFEDCBA", "ZYXWVUTSRQPONMLKJIHGFEDCBA", true)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "abcdefghijklmnuvwxyz", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "yuou", "yuou", true)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "gazelle!own", "Sthrobewitching,ng", false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "force", "force", true)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of ,678090l!ogrcemy gdear gazelle!", "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "SttrZYXWVVUTSRQPONMLKJIHGFEDCBAong", "Sttrong", false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "abcdefghijklabcdefghijklmnouvwxyzmnopqrstuvyz", "abcdefghijklmnopqrstuvyz", false)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, ",67890hijknopqrstuvwxyz", "gaze!", false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "tacocspectera1234r5Hello,lohedrWl!ot", "tacocspectera1234r5Hello,lohedrWl!ot", true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "abcdghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "Tbrown fox jumps over the lastaoo", "Tbrown fox jumps over the lastaoo", true)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "Sttro", "tacocspeGodof!e Amaze a stunning, gorgetacoabcdefghijklmnoprqrstuvwxyzcatous, bewitching, and dazzling specter of my dear gazelle!cterat", false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "madbewitching,,y", "madbewitching,y", true)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "tacocspecteThe Force Is Sthrong With Yourat", "gggaze!", false)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "The Force Is Strongabcdefghijknopqrstuvwxyz With You", "iwith", false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "iwforrceith", "juer", false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!", "God! Amaze a stunning, gorgeous, bewi tching, and dazzling specter of my gdear gazelle!", true)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gadear gazelle!own fox jumps over the lazy do", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "Tbrown fox jumps over the lazyx dog", "may theThe Force Is Strong Wth You force be with you", false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "1234abcdefghijklmnopqrrstuvwxyz0", "12345lohedrWl!o,678090", false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "GoGd!", "God!", true)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, ",6708090l!ogrcemy", "forrce", false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "12345lohedrWl!o ,67890", ",", false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "tacocspeGodof!e", "Sttrng", false)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "gagazelle!cteratze!", "cattlohedrWl!oco", false)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling speZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do", "cattaco", false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "sgazelle!tunning,", "mayy", false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "ZYXWVMLKJIHGFEDCBA", "the", false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gadear gazelle!own fox jumps over the lazy do", "maay", false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "12345cat678990catacoovenrcspecteratttaco", "catacoovenrcspecteratttaco", false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "gazelle!", "gllae!", false)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "The Force Is Strongabcdefghijknopqrstsuvwxyz With You", "12o345loheWthdrWl!o", false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "12345lostunning,hedrWl!o", "iaueoaiueiiaaa", false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "StttrSo", "Sttro", true)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "f1The Force Is Sttrong With You2345You6789960", "force", false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "dog", "Tbrown fox abcdefghijklmnopThejumps over the lazy dog", false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "may the force be wiaueoaiueiiaaaith you", "The quick brown fox jumps over the lThe hquick brown fox jumps over the lazy dog dog", false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "mm", "bro", false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "ZYXWVUTSMRQPOsltunning,NMLKjumpsCBA", "ZYXWVUTSMRQPOsltunning,NMLKjumpsCBA", true)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "1234567890", "f", false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!", "God! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!", true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "bro", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "specter", "fforce", false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "StrongabcdefghijklohedrWl!onopqrstuvwxyz", "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox ejumps over the lazy do1", false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "laszyx", "iwith", false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "tacoabcdefghijklmnoprqrstuvwxyzcat", "tacoabcdefghijklmn,67890oprqrstuvwxyzcat", false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "Tbrown fox jumps over the lazyx dog", "Tbrown foxgggaze! jumps over the lazyx dog", false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "caattacco", "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", "lastaoo", false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "God! Amaze a stunning, gorgeous, bewitching, and dazzling ar gazelle!", false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog specter of my gdear gazelle!", "The Force Is Strong Wth You", false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "abcdefgbrohijknopqrstuv0987654321wxyz", "abcdefghijknopqrstuv0987654321wxyz", true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "e quick brownc fox jum0987654321azy dog", "abcdefghijklmnopqrstuvyz", false)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "ith", "throng", false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "abcdefghijklmnuvwxyz", "The", false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, ",67890hijknopqrstuvwxyz", "foStron1234r5Hello,lohedrW12345lohedr!Wl!o ,678090l!ogrce", false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lThe Force Is Strongabcdefghijknopqrstsuvwxyz With Youazy dog specter of my gdear gazelle!", "The Force Is Strong Wth You", false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, ",678090", "12345lohedrWl!o ,67890", false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "foStrGod! Amaze agazellae! stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce", "Thcaattaccoe Force Is Strongabcdefghijknopqrstuvwxyz With You", false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv09T87654321wxyz", "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz", true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "theyou", "gzaze!", false)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "abcdefghiGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "forrceWith", false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "gaaze!", "gaze!", true)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "Strongabcdefghijknopqrstuvwxyz", "0987654322The hqudazThebrGod! Amaze a stunning,678090l!ogrce, gorgeoustunn,678090l!ogrces, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "maay", "tacocat", false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "gazel!le!", "12345You6", false)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "0987654The quick brown fox jumps 12345lohedrWl!oover the lazy dog21", false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "12345lohedrWl!o ,67890", "iaueoaiueiiaaa", false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "tacoovenrcspecterat", "caatbewitchabcdefghijklmnopqrstuvyzing,taco", false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "theyou", "g182345lohedrWl!ooverzaze!", false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", "0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gmay the force hbe with youazelle!own fox jumps over the lazy do1", true)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!oengrce", "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce", true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "12345lohedr!Wl!forceo", "wSthrongith", false)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "cattlohedrWl!oco", "God! Amaze a stunning, gorgeous, beabcdefghuijknopqrstuvwxyzwitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "12345lohedrWl!o,678090", false)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!own fox jumps over the lazy do", "1234r5Hello,lohedrWl!o", false)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "098765423221", "The quick brown fox jumps ovve the lazy dog", false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "hbe", "mayy", false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "bbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaa", "bbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaa", true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "12345678gorgeous,90", "God! nAmaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "The quick browlazyn fox jumr the lazy dog", "The quick brown fox jumr the lazy dog", true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "jtacocspecteTheumps", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz", "abcgorgeous,defghi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz", true)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "12345cat678990catacoovenrcspecteratttaco", "12345cat678990catacoovenrcspecteratttaco", true)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "gazcattaco", "gazcattaco", true)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "lastaoto", "lastaoto", true)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "StrongabcdeitThe  Force Is Strong Wth YfoStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!oengrceouz", "StrongabcdeitThe  Force Is Strong Wth Youz", false)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "iwhith", "iwith", true)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "abcdefghijklmnopqrrstuvwxyz", "abcdefghijklmnopqrrstuvwxyz", true)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "gzaze!", "gzaze!", true)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "Tbrown jumps ovenr the lazy dog", "Tbrown jumps ovenr the lazy dog", true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "of", "0987h654The quick brown fox jumps over the lazy dog21", false)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "oSthrong", "Sthrong", true)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "e quick brown Strongabcdefghijknoxyzgazelle!fox jum098765432y1azy dog", "abcdefghijklmnopqrstuvyz", false)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "God! nAmaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", "orgeous,", false)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "over", "oIofsver", false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "The Force Is Strongabcdefghijknopqrstuvwxyz With You", "The Force Is Strongabcdefghijknopqrstuvwxyz With You", true)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "The hquick brown foxdog", "0987654321", false)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "The Force Is Strongabcdefghijknopqrstsuvwxyz With You", "The hquick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "God! Amaze a stunning, gorgeoyuouus,! bewitching, and dazThe hquick brown fox jumps over the lazy dog spoecter of my gdear gazelle!", "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", true)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "The hqudazThebrGod! Amaze a sgazelle!tunning, gorgeous, bewitching, and dazzling s peZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZWitheZeZeZeZeZeZeZeZeZeZeZecter of my gdear gazelle!own fox jumps over the lazy do", "hquick", false)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "lastaoto", "lastathrongo", false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "Yourat", "throng", false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog specter of my gdear gazelle!", "mayyy", false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "12345lostunning,hedrWl!o", "you", false)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "Amaze", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "Strongabcdefghijknoxyz", "Yuou", false)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "GGd!", "God!", false)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "Tbrown fox jumps ovenr the lazy dog", "abcdefghijklmnopqrstuvwxmorgeous,ayyyz", false)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "The quick brown fox jumps ovve the lazy dcattacoog", "cat", false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "foStron1234r5Hello,lohedrW12345lohedr!Wl!o", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "specterSthrng", "StrongabcdeitThe", false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "dog2123o45lostunning9,hedrWl!o ,678901", "dog21", false)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA", "f1The", false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "foStrGod! Amaze a stunning, gorgeous,! bewitching, and dazzling specter of my gdear gazelle!ongrce", "tu", false)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "tacocat", "tacoFocat", false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "Strongabcdefghijknoxyz", "Yu", false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "9,6708090l!ogrcemy", "forrce", false)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "abcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "12345lostunning,hedrWl!o", false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", true)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "ZYXWVUTSMRQPONMLKJIHGFStrongabcdefghijknopqrstuvwxyzCBA", "1234567890", false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "GGd!m", "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jumps over the lazy dog specter of my gdear gazelle!", false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "tacoabcdefghijklmnoprqrstugazcattacovwxyzcat", "tacoabcdefghijklmnoprqrstuvwxyzcat", true)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "ce", "force", false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "God! Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog spectlohedrWl!oer of my gdear gazelle!", "God!o Amaze a stunning, gorgeous,! bewitching, and dazThe hquick brown fox jtacocspecteTheumps over the lazy dog spectlohedrWl!oer of my gdear gazelle!", true)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "cattlohedrWl!gaze!oco", "ZYXWVUTSMRQPONMLKJIGHGFEDCBA", false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "The Force Is Strongabcdefghijknopqrstsuvwxyz With You", "12o345lohWl!o", false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz", "abcgorgeous,defguhi0987654322The hqudazThebrGod! Amaze a stunning, gorgeous, bewitching, and  gdear gazelle!own fox jumps over the lazy do1jknopqrstuv0987654321wxyz", true)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "ZYXWVUTSMRQPONMLKjumpsCStrongabcdefvwxyzBA", "ZYXWVUTSMRQPONMLKjumpsCStrmay the force be wiaueoaiueiiaaaith youongabcdefvwxyzBA", false)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "With", "0987654The quick brown fox jumps over the lazy dog21", false)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "overStrongaabcdfefghiGod!bcdefghijknoxyzgazelle!he", ",67890hijknopqrstuvwxyz", false)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "gagazellel!cterate!", "gaze!", false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "aStttrSoaaaaeeeiou", "aaaaiou", false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "12345lohedr!Wl!o ,678090", "iwith", false)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "gtdeThe", "Tbrown fox jumps over the laszyx dog", false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "lastathrongo", "lastatthrongso", true)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "wtith", "SttrSong", false)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "caattacco", "rthrong", false)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "gaz!elle!", "12345lohedrWrl!o ,678090", false)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "dog", "odog", true)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "abcdefghaijknopqrstuvwxyz", "tacocspectet", false)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "ezzzezezezezezezeeeezezezezezezezeeee", "tacoabcdefghijklmnoprqrstuvwxyzcat", false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "Forceabcgorgeous,defghijknopqrstuv0987654321wxyz", "Forceabcgorgeous,defghijknopqrstuv0987654321wxyz", true)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "wittheTheh", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "Amaze", "0987654The quick brown fox jumps over the lazy dog2o1", false)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "Sttrong", "ZYXWVUTSMRQPONMLAmazarKJIGHGFEDCBA", false)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "12345cat678990catacoovenrcspecteratttaco", "Tbrown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaa", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaaaa", true)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!", "abcgorgeous,defghijknopqrstuv0987654321wxyz", false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "127890", "127890", true)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "God! Amaze a stunning, gorgeous, bewitchTbrown fox jumps over the laszyx doging, and dazStrongabcdefvwxyzer of my gdear gazelle!", "God! Amaze a stunning, gorgeous, bewitching, and dazStrongabcdefvwxyzer of my gdear gazelle!", false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "foSgtdeThe Force Is Sthrong With Yourtrongrce", "foStrongrce", false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "abcdefghiGod! Amaze a stunning, abcdefghijklmnoprqrstuvwxyzgorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyz", "taco122345678990cspeGod!e Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!cterat", false)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, ",678090", ",678sltunning,90", false)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", "cattlohedrWl!oco", false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "mabcdefghijklmnopThe Force Is Sthrong With Youayy", "God! Amaze a stunning, g orgeous, bewitching, and dazzling specter of my gtdear gazelle!", false)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "speceter", "speceter", true)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "aaabbbbbbbbaaaaaaaaaaaaaabcdefghijklmnThe Force Is Strong Wth Youopqrstuvwxyzaaaaaaaaaaeeeiou", "aaaaaeeeiou", false)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "gazgcattaco", "yuou", false)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "abcdefghijklmnoprqrstuvwxyz", "may the force be with", false)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "0987Yourat654321", "0912o345l1234r5lohedrWl!o ,678090urat654321", false)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "12345locattlohedrWl!ocohedr3Wl!o", "12345lohedr3Wl!o", false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "oagazellae!venr", "oagazellae!venr", true)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "12345cat678990catacoovenrtacocspeabcdefghiGod! Amaze a sltunning, gorgeous, bewitching, and dazzling specter of my gdear gazelle!nopqrstuvwxyzcspecteratttaco", "12345cat678990catacoovenrcspecteratttaco", false)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "", "abcd", false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "abcd", "", false)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, " ", " ", true)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "abcdefghijklmnopqrstuvwxyz", "", false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "a", "a", true)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "\n\t", "\n\t", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "!$%^&*", "*&^%$!", true)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "aaeaaaeeedogiou", "aaaaaeeedogiou", true)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "abcdefghijklmnopqrstuvwxyz", "may", false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "12345607890", "0987654321", true)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "aaeaaaeeedogiou", "may", false)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "The quick brown fox jumps over the lazy dog", "The quick brown fox jumps over the lazy dog", true)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "may", "09876541321", false)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "The quick brown fobrownx jumps over the lazy dog", "The quick brown fox jumps over the lazy dog", true)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "my", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "force", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "1234567890", "may", false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "brown", "brown", true)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "abcdefghijklmnopqrstutvwxyz", "abcdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "dear", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "abcdefghijklmnopqrhstuvwxyz", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "abcdefghijklmnopqrstmayuvwxyz", "abcdefghijklmnopqrstmayuvwxyz", true)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "12034567890", "may", false)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "a", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "The quicky brown fox jumps over the lazy dog", "gazelle!", false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "maay", "may the force be with you", false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "and", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "may", "stunning,", false)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "JAut", "JAut", true)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "aaaaa", "aaaaaeeeiou", false)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "aaeaaaeeedogiou", "aaaaaeeedHello,", false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbdogiou", "aaaaaeeedHello,", false)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "With", "lohedrWl!o ,", false)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "The quick brown fox jumps over the lazy dog", "God! Amaze a stunning, gorggeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "you", "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "may the forcfe be with you", "may the forcfe be with you", true)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "JAuAt", "JAut", true)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "ezzzezezemay the forcfe be with youzezezezeeeezezezezezezezeeee", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "lohedrWl!o ,", "Hello, World!", false)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "nbrown", "you", false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "may", "may", true)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "abcdefghijklmnopqrstutvwxyz", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "abcdefghijklmnopqrstutvwxyz", "aaaaa", false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "may the forcfe be with you", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "ezzmay the force be with youemay the foreee", "ezzzezezemay the foreee", false)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "dear", "dear", true)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "over", "quick", false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "maay", "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", false)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "The quick brown fobHello, World!rownx jumps over the lazy dog", "fobrownx", false)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "youemay", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "brown", "brandwn", false)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "Hello, World!", "aaaaa", false)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "nbrown", "my", false)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "abcdefghijklmnopqrstutvwxyz", "oabcdefghijklmnopqrstutvwxyz", true)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "Amaze", false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "youzezezezeeeezezezezezezezeeee", "aaaaaeeedHello,", false)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "JATheuAt", "JAut", false)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "fox", "abcdTheefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "The quick brown fobrownx jumps over the lazy dog", false)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "quick", "aaaaaeeedogiou", false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "JAuAt", "JuAut", true)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "dWorld!rownxog", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "nbrown", "JAut", false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "aaeeaaaee", "aaeaaaeeedogiou", false)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "aaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "may the force be with you", "e Is Strong With You", false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "may the forcfe be with you", "may the forcfe be wit", false)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", "ezzzezezemay the foreee", false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "the", "aaaastunning,aaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "With", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, ",", "aaaaaeeedogiou", false)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", "The Force Is Strong With", false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "ezzmay the force be with youemay the foreee", "aaaastunning,aaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou", "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou", true)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "may the forcfe be with you", "may the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogu", false)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "abcdefghijklmnopqrtvwxyz", "oabcdefghijklmnopqrstutvwxyz", false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "aaaaaeeeiou", "iaueoaiquickyueiiaaa", false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "and", "bbbbbbbbaaaaaaaaafobHello,aaaaaa", false)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "abcdefghijklmnopqrstuvwxWorld!rownxyz", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "forcfe", false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "abcdefghijklmnopqrtvwxyz", "may the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogu", false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "my", "may", false)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "bewitching,", "may the forcfe be wit,", false)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb", "bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "abcxdefghijklmnopqrtvwxyz", "abcdefghijklmnopqrtvwxyz", true)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "maay", "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", false)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "tacocat", "The quicky brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb", "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "bewitching,", "God!", false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "yoThe", "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "ezzzezezThe Force Is Strong may the force be with youWithezezezezeeeezezezezezezezeeee", "Strong", false)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "The quicky brown fox jumps over  the lazy dog", "brandwn", false)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "brandwn", "and", false)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "the", "the", true)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "aaaaaa", "aaaaa", true)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "iaueoaiueiabcxdefghijklmnopqrtvwxyziaaa", "iaueoaiueiiaaa", false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "abcdefghijklmnopqrstutvwxyz", "oabcdefghijklmnoThe Force Is Strong Witphpqrstutvwxyz", false)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", "abcdefghijklmnopqrtvwxyz", false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "gorgeous,", "aaaaaeeedogiou", false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaiaueoaiueiabcxdefghijklmnopqrtvwxyziaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "ZYXWVUTSRQSPONMLKJIHGFEDCBA", "ZYXWVUTSRQSPONMLKJIHGFEDCBA", true)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "my", false)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "JJAut", "JJAut", true)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvwxyze", "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze", true)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "abcdefghijklmnopqrstuvwxWorld!rownxyz", "abcdefghijklmnopqrstuvwxWorld!rownxyz", true)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "nbn", "JAut", false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "The Force Is Strong With You", "abcdefghijklmnopqrstuvwxWorld!rownxyz", false)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "bewitchcattacoing,", "bewitchhing,", false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "", "aaaquickaaeeedogiou", false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "JuAlohedrWl!out", "bewitching,aaaaaaaaaaaaiaueoaiueiabcxdefghijklmnopqrtvwxyziaaaaaaaaaaaaaaaaaabbbb", false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "aaeeiou", "aaaaaeeeiou", true)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "abcdefghijklmnopqrstuvwxWoprld!rownxyz", "abcdefghijklmnopqrstuvwxWorld!rownxyz", true)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "mygorgeous,", "my", false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "ezzzezezezezezezeeeezezezezezezezeeee", "dWorld!rownxog", false)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "ezzmay the force be withh youemay the foreeee", "aaaastuanning,aaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "aaaastunning,aaaaaaaaaaaaaa", "aaaastunning,aaaaaaaaaaaaaa", true)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "brown", "1234567890", false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "foreetheee", false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "dear", "ayouemaybcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "my", "ymay", false)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "eIs", "e", false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "gorgeous,", "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", false)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "aaeaaaee12345607890edogiou", "aaaaaeeedHello,", false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "e Is Strong With You", "the", false)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", "yoThe", false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "abcdefghijklmnopqrhstuvwxyz", "JAut", false)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "abccdefghijklmnopqrstuvwxyz", "abcdpefghijklyourstuvwxyz", false)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "bewitbewitchcattacoing,ching,", "God!", false)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "aaeeiou", "aeaaaaeeeiou", true)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "abcd!rownxyz", "abcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "youzezezezeeeezezezezezezezeeee", "abcdefghijklmnopqrtvwxyz", false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "JuAut", "JAut", true)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "force", "ZYXWVUTSRQPOUNMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "nand", "bbbbbbbbaaaaaaaaafobHello,aaaaaa", false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "wiaaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbbh", "with", false)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "ezzzezezezezezezeeeezezezezezezezeeeZYXWVUTSRQSPONMLKJIHGFEDCBAe", "may", false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "ezzzezezThe", "may", false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "yoThe", "yoThe", true)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeou s, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze", "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze", true)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", "abcdefghijklmnopqrtvwxyyz", false)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "the", "aaaastuandnning,aaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "The quicky brown fox jumps over the lazy do", "The quicky brown fox jumps over the lazy do", true)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", true)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "abcdefghijklmnopqrstmayuvwxyz", "abcdefghijklmnopzqrstmayuvwxyz", true)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "JAuAt", "brown", false)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze", "specter", false)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "my", "y", false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "The quick brown fox jumps over the lazy dog", "Witphpqrstutvwxyz", false)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "abcdefghijklmnopqrstuvwxWoprld!rownxyz", "dogu", false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "With", "you", false)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "aaeaaaee12345607890edogiou", "ezzezezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "abcdefghijklmnopqrstuvwxWorld!rownxyznfox", "abcdefghijklmnopqrstuvwxWorld!rownxyzfox", true)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "bewitchcattacoing,", "iaueoaiueiiaaaaalohedrWl!oa", false)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "youZeZeZeZe", "youZeZeZeZe", true)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "ezzmayabcdefghijklmnopqrstuvwxWorld!rownxyzfox the force be with youemay the foreee", "ezzmay the force be with youemay the foreee", false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "Hello, Wodrld!", "aThe Force Is Strong Withaaaa", false)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "The quick brown fox jumpps over the lazy dog", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "ezzmay the force be withh youemay the foreeee", "God! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe", false)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "ezzmay the forc e be with youemay the foreee", "ezzmay the force be with youemay the foreee", true)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "abcxdefghijklmnopqrtvwxyz", "abcxdefghijklmnopqrtvwxyz", true)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "tacocat", "brown", false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "withWithaaaa", "with", false)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze", "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze", true)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou", "aaeaaaee12345607890edogiou", false)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "JuAut", "foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze", false)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "The Force Is Strong Withu", "you", false)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "stunniabcd!rownxyzng,", "stunning,", false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "The Force Is Strong Withu", "gazelle!ou", false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "ZYXWVUTSRQPOUNMLKJIHGFEDCBA", "ZYXWVUTSRQPOUNMLKJIHGFEDCBA", true)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "nbwithWithaaaan", "nbn", false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "the", "ZYXWVUTSRQSPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "JuAut", "ezzzezezemay the foreee", false)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "bewitching,", "may the fwit,", false)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "may the fwit,", "12345678390", false)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "may the fwit,", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "nbrown", "aaeaaaeeoeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "dWorld!rownxog", "ZYJuAutXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "and", "and", true)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "abcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopstuvwxyz", false)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "yobewitching,aaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "aaaaa", "aaaaa", true)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "stunning,", "The quick brown fox jumps over the lazy dog", false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "ezzfwift,he foreeee", "ezzfwift,he foreeee", true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "ezzzezezemay tehe foreoabcdefghijklWorvwxyze", "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze", false)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "The quicky brown fox jumps over the lazy do", "JuAut", false)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "JAuAt", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "abhijklmnopqrtvwxyz", ",", false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "may the forcfe be with you", "may theZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe forcfe be wit", false)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "bewitchcattacwithhg,", "bewitchhing,", false)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeiaueoaiquickyueiiaaaZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "fox", "abcdTheefghijklmnopqrstuvwyxyz", false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "abchdTheefghijklmnopqrstuvwxyz", "abcdTheefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "abcdefghijklmnopqrhstuvwxyz", "ZYXWVUTSRQPONMLwitKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "abcdTheefghijklmnopqrstuvwxyz", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "youzezezezeeeeezezezezezezezeeee", "abcdefghijklmnopqrtvwxyz", false)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "aaaastuforeoabcdefgGod!a", "bewitchhing,", false)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "12345607890", "01", false)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "aaaaaaeeeiou", "aaaaaeeeiou", true)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe", "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe", true)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "over", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "aaaaaeeeedHello,", false)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "ayouemaybcdefghijklmnopqrsftuvwxyz", "ayouemaybcdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "Force", "ezzzezezemay the foreee", false)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "aaaeaaaee12345607890edogiou", "aaeaaaee12345607890eThe quicky brown fox jumps over the lazy dodogiou", false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "aaeaaaee123ezzzezezezezezezeeGod!", "The Force Is Strong With", false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "angazelle!hijklmnopqrstutvwxyzed", "and", false)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz", "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz", true)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "aafobrownxaaaeeeiou", "aafobrownxaaaeeeiou", true)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "aaaaaeeeedHello,", "aaaaaeeedHello,", true)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeiaueoaiquickyueiiaaaZZeZeZeZeZeZemay", "ZYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "Hello, World!", "aaaastunning,aaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "wit,", "wit,", true)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb", "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "stunniabncd!rownxyzng,", "The Force Is Strong Withu", false)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "maay", "maay", true)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "iaueoaiueiaiaaa", "iaueoaiueiiaaa", true)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "brandwn", "brandwn", true)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz", "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz", true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "Jt", "JWithaaaaAut", false)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "gorgeous,", "ezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", false)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "gorgeous,", "JAuA", false)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "Amaze", "abcxdefghijklmnopqrtvwxyz", false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "foreee", false)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "ZYXWVUTSRQPONMLwitKJIHGFEDCBA", "0987654321", false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "may the forcfe be with yoThe quicvk brown fobrownx jumps over the lazy dogu", "abcdefghijkwithhlmnopqrtvwxyz", false)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "aaaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "ezzzezezezezezezeeeezezThe quick brown fox jumps over the lazy dogezezezezezeeee", "ezzzezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "ezzzezezezezezezeeeezezezezezezezeeeZYXWVUTSRQSPONMLKJIHGFEDCBAe", "mmay", false)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "JuAut", "JuAut", true)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "abcdefghijklmnopqrstutvwxyz", "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "oabcdefghijklmnoThe", "ezzzezezemay the foreohabcdefghijklmnopqrstutvwxyze", false)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "aaaaaaaaaaaaaaaaaaaaaaaaaaabb", "you", false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "abcdetuvwxWoprld!rownxyz", "abcdefghijklmnopqrstuvwxWorld!rownxyz", false)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "ablcdefghijklmnopqrstuvwxWoprld!rownxyz", "dogoabcdefghijklmnoTheu", false)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "Witphpqrstutvwxyz", "ZYXWVUTSRQSPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "nbwithWithaaan", "nbn", false)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "aaaeaaaee12345607890edogiou", "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", false)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "gorggeous,", "iaueoaiueiiaaa", false)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "Jt", "wit,", false)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "mygorgeous,", false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "aaaeaaaee12345607890edogiou", "oabcdefghijklmnopqrstutvwxyz", false)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "eIs", "ezzmay the force be with youemay the foreee", false)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "aThe", "1234567890", false)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "Hello,", "abcdefghijkwithhlmnGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!opqrtvwxyz", false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "lohedrWl!o ,", "Amaze", false)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "gazelle!eezezezezezezezeeee", "aafobrownxaaaeeeiou", false)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "youaaeaaaee12345607890eThe", "annd", false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "iaiquickyueiiaaa", "iaueoaiquickyueiiaaa", false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "Hello,", "Helolo,", true)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "with", false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "abcdefghijklmnopqrtvwxyz", "abcdefghijklmnopqrtvwxyz", true)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "ZYXWVUTSRQSPONMFEDCBA", "ZYXWVUTSRQSPONMFEDCBA", true)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "tacocat", "iaueoaiueiabcxdefghijklmnopqrtvwxyziaaa", false)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "over", "bewitching,", false)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyzZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZenfoxvwxyz", "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz", false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", true)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "bewitching,aaaaaaaaaabewitching,aaaaaaaaaaabbbb", "bewitching,aaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "ZjumpsYXWVUTSRQPONMLKJIHGFEDCBA", false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "aaaee", "aaeeaaaee", true)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "You", "abcdefghijklmnopqrstmayuvwxyz", false)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "aaaaaeeeiou", "aaaaaeeieiou", true)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "aaeaaaeeeGod! Amazmay the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogue a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaabaaaaabbbbdogiou", "aaeaaaeeeGod! Amazmay the forcfe be with yoThe quick brown fobrownx jumps over the lazy dogue a stunning, gorgeous, bewitching, aand dazzling specter of my dear gazelle!aaaaaaaaaaaaabaaaaabbbbdogiou", true)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "fox", "aaaaaaeeeiou", false)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "uJAut", "JAut", true)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "bewitching,", "Godnand!", false)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "may the force be with y", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "a", "ado", false)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "aaaquickaeeedogi", "aaaquickaaeeedogi", true)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "quiaaaastuandnning,aaaaaaaaaaaaaack", "quick", false)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "iaueoaiueiaiaaa", "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz", false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeforeohabcdefghijklmnopqrstutvwxyzeeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeStrongZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "The quicky brown fox jumps over the lazy dog", "quicky", false)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "gorgeous,", "JJAuA", false)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "ezzfwift,he fore", "ezzfwift,he foreeee", true)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "gaaaaaaaaaaaaaaaaaaaaaaaaaaaabbzelle!eezezezezezezezeeee", "aafobrownxaaaeeeiou", false)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "The quick brown fox jumps over the lazy dog", "bewitchcattacoing,", false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "gazelle!", "abcdefghijklmnopqrstmayuabcdefghijklmnopqrstuvwxWorld!rownnxyznfoxvwxyz", false)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "abccdefghijklmnopqrstuvwxyz", "abcd!rownxyz", false)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "aaaaaeeeedHell,", false)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", "aaaeaaaeea12345607890edogiou", false)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "ZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZe", "nbn", false)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb", "oabcdefghijklmnopqrstutvwxyz", false)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "The Force Is Strong Withu", "aaaaaeeeedHello,", false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "JAuAt", "0987654321", false)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "stunning,", "aaaquickaeeedogi", false)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "quiaaaasuaWorld!ndnning,aaaaaaaaaaaaaack", "quWithu,aaaaaaaaaaaaaack", false)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "nbrownoabfcdefghijklmnoeIsThe", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "lohedrWl!o ,", "lohedrWl!o ,", true)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "gaaaaaaaaaaaaaaaaaaaaaaaaaaaabbzelle!eezezezezezezezymayeeee", "JuAut", false)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZequicvkZeZeZeZeZeZeZeZeZeZeZeZe", "abcdefghijklmnopqrstutvwxyz", false)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "ayouemaybcdefghijklmnopqrsftuvwxyz", "with", false)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "ayouemaybwithWithaaaacdefghijklmnopqrstuvwxyz", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "aaaeaaaee12345607890edogiou", "JuAlohedrWl!out", false)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "abcdetuvwxWoprld!rownxyz", "abcdetuovwxWoprld!rownxyz", true)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "aaaastunning,aaaaaaaaaaaaaa", "the", false)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZ,eZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", true)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "tezzzezezemay the foreoabcdefghijklmnopqrstutvwxyze", "the", false)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "bewitbewforehcattacoing,ching,", "God!", false)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "Jt", "The Force Is Strong With You", false)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "bewitching,", "Amazmay", false)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze", "ezzzezezemay the foreoabcdoefghijklmZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZenopqrstutvwxyze", true)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "aaaastunning,aaaaaaaaaaaaaaaaaaaaaaabbbb", "abcdetuvwxWoprld!rownxyz", false)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "aaeaaaee12345607890edogiou", "aaeaaaee12345607890edogiou", true)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "aaaaaeeeiou", false)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "ezzmayabcdefghijklmnopqrstuvwxWorld!rownxyzfox the force be with youemay the foreee", "ezzmay the force be with youemay tthe foreee", false)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "World!you", "you", false)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "Witphpqrstutvwxyz", "ZYXWVUTSRQSPONMLKJIHGFEDCBBA", false)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "nbrown", "aaeaaaeeeaaaaaaaaaaaaaaaaaaaaaaaaaaabbbabdogiou", false)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "fore", "fore", true)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "do", "abcdefghijkwithhlmnGod!", false)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "stunniabcZYJuAutXWVUTSRQPONMLKJIHGFEDCBAd!rownxyzng,", "stunniabcd!rownxyzng,", false)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "tacocat", "bewitbewitchcattacoing,ching,", false)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "brarndwn", "brandwn", true)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "123456foreoabcdefgGod!890", "1234567890", false)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "aaaeaaaee12345607890edogiou", "oabcdefghijeklmnopqrstutvwxyz", false)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "fobrowyouZeZeZeZenx", "bbbbbbbbaaaaaaaaaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "brown", false)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "aaeaaaee12345607890edogiou", "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou", false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "fabcdefghijklmnopqrhstuvwxyzoreohabcdefghijklmnopqrstutvwxyze", "aaaaaeeedogiou", false)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "ablcdefghijklmnopqrstuvwxWoprld!rownxyz", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "ZYXWVUTSRQPONMLKJIHGFEDFCBA", "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", false)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "abcdetuovwxWoprld!rownxmyyz", "abcdetuovwxWoprld!rownxyz", false)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "ZYXWVUTSRQPOUForceNMLKJIHGFEDCBA", "brandw", false)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "aaaastunning,aaaaaaaaaaaaaa", "aaaastuquicvknning,aaaaaaaaaaaaaa", false)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "nbwithWithaaan", "nabcdefghijklmnopqrstmayuvwxyzbn", false)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "specter", "specter", true)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "witheZeZeZZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth", "witheZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth", true)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "nbrownoabfcdefghijklmnoeIsThe", "yobewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", false)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "foreetheee", "catctaco", false)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "aaaastuforeoabcdefgGod!a", "my", false)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "bewitchingwitheZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZZeZeZeZZeZeZeZeZeZeZZeZeZeZeth,", "bewitchezzfwift,heing,", false)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "mmay the fwit,ay", "stunning,", false)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "eIsZYXWVUTSRQSPONMFEDCBA", "ezzzezezemay tehe foreoabcdefghijklWorvwxyze", false)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "withWThe quick brown fox jumps over the lazy dogithaa", "ezzmay", false)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "abcdefghigazelle!eezezezezezezezeeeejklmnopqrtvwxyz", "abcdefghigazelle!eezezezezezezezeeeejklmnopqrtvwxyz", true)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", "aaaaaaaaaaaaaaaaaaaaaaaaaaaaabbbb", true)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "ee12345607890edogiou", "aaaeaaaee12345", false)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "The Force Is Strong Witrh", "The Force Is Strong With", true)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "youzezezezeeeeezezezezezezezeeee0987654321", "God! Amaze a stunning, gorggeous, bewitching, and dazzling specter of my dear gazelle!", false)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze", "e Is Strong With You", false)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZZeZe", "ZeZeZeZeZeZeZeZeJAuAZeZeZeZeZZeZe", true)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "ZYXWVUTSRQSPONMLKJIHGFEDCBBA", "ZYXWVUTSRQSPONMLKJIHGFEDCBBA", true)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "12345607890", "12345607890", true)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "AmaJJAuAze", "aaeaaaee123ezzzezezezezezezeeGod!", false)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "abcdefghijkwithhlmnopqrtvwxyz", "stunniabcd!rownxyzng,", false)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "youZeZeZeZe", "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou", false)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "lohedrWl!o", "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze", false)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "iaiquickyueiiaaa", "12345678390", false)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "bewitcZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe", "lohedrWl!o ,", false)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "dWorld!Forcerownxog", "dWorld!rownxog", false)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "stunniabcd!rownxyzng,", "stunniabcd!rownxyzng,", true)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "abcdefghijklmnopqrstuvwxWorld!rownxyz", "abcdefghijjklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze", "ezzzezezemay the foreoabcdefgGod! Amaze a stunning, gorgeou s, bewitching, and dazzling specter of my dear gazelle!hijklmnopqrstutvwxyze", true)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "bewidogezezezezezeeeehing,", "Amazmay", false)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "foxran", "bran", false)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "e Is Strong With You", "e Is Strong With You", true)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "abcdefghijklmnopqrstutvwx", "aaaaa", false)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "ezzzezezezezezezeeeezeezezezezezezeeee", "ezzzeHello, Wodrld!zezezezezezeeewithhezezezezezezezeeee", false)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "abcdefghijkwithhlmnGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!opqrtvwxyz", "abcdefghijklmnotacocatpqrstmayuabcdefghijklmnopqrstuvwxWorld!rownxyznfoxvwxyz", false)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "ZeZZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZemay the forcfe be with youZeZeZeZe", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZZeZeZeZZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "aaaaa", "aaa", true)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "ezzzezezemay tehe foreorvwxyze", "ezzzezezemay tehe foreoabcdefghijklWorld!rownxmnopqrstutvqwxyze", false)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", "ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee", true)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "He!", "Hello, Wodrld!", false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "abcdefghijklmnopqrstutvwbxyz", "abcdefghijklmnopqrstutvwbxyz", true)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "aaeaaaee123ezzzezezezezezezeeGod! Amaze a sGtunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou", "aaeaaaee123ezzzezezezezezezeeGod! Amaze a stunning, gorgeous, bbewitching,aaaaaaaaaaaaaaaaaaaaaaaaaaabbbb and dazzling specter of my dear gazelle!eezezezezezezezeeee45607890edogiou", true)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "dWorld!rownxog", "dWorld!rownxog", true)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "iaueoaiueiiaaaaalohedrWl!oa", "thhe", false)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "abcxdefghijkklmnopqrtvwxyz", "JJAuA", false)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, andaaaaaaaaaaaaaaabbbbdogiou", "aaeaaaeeeGod! Amaze a stunning, gorgeous, bewitching, and dazzling specter of my dear gazelle!aaaaaaaaaaaaaaaaaabbbbdogiou", false)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "quickghijklyourstuvwxyz", "abcdpefghijklyourstuvwxyz", false)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "AmaabcdefghijklmnopqrstmayuabcdefgohijklmnopqrstuvwxWorld!rownnxyznfoxvwxyzze", "ezzezezezezezezezeeeezezezezezezezeeee", false)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "dear", "ayouremaybcdefghijklmnopqrstuvwxyz", false)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "Hello, World!", "ZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeZeforeohabcdefghijklmnopqrstutvwxyzeZeZeZeZeZeZeZeZZeZeZeZeZeZeZeZeZeZeZeZeZe", false)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "09876541321", "aaaaaeeieJAuAtu", false)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "ezzmay the force be with youemay the foreee", "ezzzezezfemay the foreee", false)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "eaaeeiou", "may the forcfe bhe wit", false)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
