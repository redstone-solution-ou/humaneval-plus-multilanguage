package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected bool) {
	t.Helper()
	got := IsNested(s)
	if got != expected {
		t.Fatalf("case %d: IsNested(%q) = %t, expected %t", c, s, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "[[]]", true)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "[]]]]]]][[[[[]", false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "[][]", false)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "[]", false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "[[[[]]]]", true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "[]]]]]]]]]]", false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "[][][[]]", true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "[[]", false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "[]]", false)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "[[]][[", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "[[][]]", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "", false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "[[[[[[[[", false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "]]]]]]]]", false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "[[]][]", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "[[]]]", true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "[]][[]", false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "[][][]", true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "[[][][", true)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "[[[]]]]", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "[[[][]]]", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "[][][][[][]][]", true)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "][[][][", true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "[[[[[[]]]]]]", true)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "[[][[][", true)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "][]][[]", false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "[[[[][]]]][]", true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "[[[[][]]]]][]", true)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "][]][][]][[][]", true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "]][[][[[]]]][", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "]][[][[]]]][", true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "[[[][]][[][][]]]]][]", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "]][[][[]]]][[[[[[][]]]]][][]]]][][", true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "[[[]]]", true)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "[[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][]", true)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "][]][[[]]", true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "][]][]", false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "][][][", false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "][]][[[]", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "][]][[[][]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][", true)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "[[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "[[]]]]]]][]", true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "[[[]]]][]][][]][[][]]", true)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "][][]][[[]]][[[]", true)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "][]]][[][]", true)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "[[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][", true)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "][][[[]", false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "][][][][]][[][]", true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "][][][[[]", true)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "[[]]]]][[][[]]]][", true)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "]]", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "[[]]]]]]][[[]]]][]][][]][[][]][]]", true)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "[[[[[[]]]]", true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "[[[[[[]]]]][]]]", true)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "[[]]]]]][]", true)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "[][][][][][]", true)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "][][][][][][][]][[[]", true)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "[[]]]]][[][[]]]][[", true)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "[[[[[][]]]]]]", true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "[][][][][]][[[]]][][]", true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "[][][][][]][]][]][][]][[][]", true)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "]][[][[[]][", true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[][", true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "[[[[[[]]]]]]][[][[]]]]][", true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "][][[][[[[[[[[[][]][[[]]]]]]]]][[][[]]]][[[[]]][][]", true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "][[[[[[]]]]][]]][][[[]", true)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "]][[][[]", true)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]][][[[]][]][][]][[][][", true)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[][[[]]]]][[][[]]]][", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "][]]][][][]", true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "[[[][[][", true)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "][][][][[[[]]]]][[][]", true)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "[[]]]]][[", true)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "[[]]]]]][][][][[[[]]]]][[][][[][[]]]][", true)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "][]][[[][]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[[[][]]]]][]", true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "[][][][][][[]", true)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "[[[[[[]]][[[[[[]]]]]]]]", true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "[[]]]]]]]][]", true)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "[][[]]]]]][]][[][[[[[[]]][[[[[[]]]]]]]]", true)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "[[[[[][]]]]][]", true)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "]]]", false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "[[[[[[]]]]]][]][[[]][]]]][][]", true)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "[[[[[[]]]][[[][]][[][][]]]]][]]][[][[]", true)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "][]]][[]][]", true)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "][][[][[[[[[[[[][]][][[]]]]]]]]][[][[]]]][[[[]]][[][]", true)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "]][[][[]]]][[[[[[][]]]]]]]][]][]]]][][", true)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "][[[[[[]]]]]][]][[[]][]]]][][]]", true)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "[[]]]]][[][[[[[[][]]]][]]]]][", true)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "[[]]]]][[][[]]]][[[", true)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "][]][[][[[[[[[[[][]][[[]]]]]]]]][[][[]]]][[[[]]][][]", true)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "][[][", false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "]][[][[]]]]][[[[[[][]]]]][][]]]][][", true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "[[]]]]][][[[", true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "][]][[[][]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[[[][]]]]]][]", true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "]]][[][[]", true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "[]]]]][]", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "[[[[[[]]]]][]]", true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "[[[[][]]]][][[[[[[]]]]]]][[][[]]]][[[[[[][]]]]][][]]]][][[[[][[[]][]]][[][[]]]][", true)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "[[[[]]]]]][][][][[[[]]]]][[][][[][[]]]][]]]]]]][]", true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "[[[[][]]]][][[[[[[]]]]]]][[][[[[[[[][][][[[]]]]][[[][]][[][][]]]]][]]][[][[][]]]][[[[[[][]]]]][][]]]][][[[][[[]]]]][[][[]]]][", true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "[[]]]]][[][[][[[[][]]]][][[[[[[]]]]]]][[][[[[[[[][][][[[]]]]][[[][]][[][][]]]]][]]][[][[][]]]][[[[[[][]]]]][][]]]][][[[][[[]]]]][[][[]]]][]]][", true)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "[[[[]]]]]][][][][[[[]]]]][[][][[][[]]]][[][[][", true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "[[]]]][[]][[[]]", true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "][][][][][][][]][[][]", true)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "[[[]]]]]]]][][[[]]]]]][][][][[[[]]]]][[][][[][[]]]]][]][[[]][][[[]][", true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "][]][[[][]]]]]][[][[]]]][[[[[[]][]]]]][][]]]][][[[[[][]]]]]][]", true)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "[[[]]]]]]]][][[[]]]]]][][][][[[[]]]]]][[][][[][[]]]]][]][[[]][][[[]][", true)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "][][[][[[]]]]]]]][][[[[[[[[][]][][[]]]]]]]]][[][[]]]][[[[]]][[][]", true)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "[][][][][]", true)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "][][[][[[]]]]]]]]][][[[[[[[[][]][][[]]]]]]]]][[][[]]]][[[[]]][[][]", true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "[[[[]]]]]][][][[][[[[]]]]][[][][[[][[]]]][]]]]]]][]", true)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "]][[][][][][][[][][[]]]][", true)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "[[[[]]]]]]][[[]]]][]][][]][[][]][]][[[[]]]]][]]]", true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "[[[[[[]]]]]][[][][]][[[]][]]]][][[]", true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "[[]]]][[[[[]", true)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "[[[[]]][]", true)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "[[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "[[]][[[]][][]]", true)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "][[[", false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "[[[[]]]][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "[][[[[[[]]]][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "[[][]][[[[[]]]", true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "[[[[[[[[[[[[[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "]][[[", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "[[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "[[]]]][[[[[[][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "[[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "]", false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "[[][[]]]][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "[][]]]", true)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "[[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]", true)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "[[]]]][[[[[[]", true)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "[[]]]][[[[[[", true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "[[[[", false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "[[[[[][[][[[]]]]", true)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "[[][[]][[[[[]]]", true)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "[[[[][[[[[[]]]]", true)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "[[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]", true)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "][[", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "[[[][]][[[[[]]]", true)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "[[]][[[]][][[[][[]][[[[[]]][", true)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "[[[[]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "[[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "[[]][[[[]][][]]", true)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "[[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[]", true)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "][[[[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "][][[][]][[[[[]]][[", true)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "[[[[[][[][[[]]][]", true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "[[[[[][[[[[[][[][[[][]]][][[[]]][", true)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "[[]]]][[[][[[[[[]", true)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "][[[[[[]]][[[][[[]]][]", true)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "[[][]][[[[[][]]", true)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "]][[[[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "][[[[]]]][][][][[][]]][[[][]][[]]]]", true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "[[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[]", true)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[[[[]]][[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "[[[[]]][][[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "[][[[[[[]]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "]][[[[", false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "[[]][][[]][][]]", true)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "]][[[[[", false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "][]][[[", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "[[[[]]]][[[[[[][[][[[[[[]]]]", true)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "][][", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "[[][]][[[[[]]][[[[[]]]", true)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "[[]][[[[][]]", true)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "[[[[]]]][][]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "[[][]][[[[[]]][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "[[]][[[[][]]]", true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "[[][]][[[[[[[]]]][[[[[[][[[[[][[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "[[[[]]]][][][][[][]]][[[][]][[[[[][[[[[]]]]]][[[[[[", true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "[]][]]]", true)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "[][][[[[][[[[[[]]]][[[", true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]]][[[]]]]][[]]", true)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "[[][]][[[[[[[]]]][[[[[[][[[[[][[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "[][[[[[[]][][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][]][[[[[]]]][][][[[]]", true)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]][]]]]", true)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "[[][]][[[[[[]]]", true)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "[[[[]][[[[]]][]", true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "[[[[[][[[[[[]", true)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "[[[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]][]]][[[]]]]][[]]", true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "[[[[[][[][[[]]]]]", true)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "[[]]]][[[[[[[][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "][", false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "[[]][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]]", true)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "[[[[][[[[]]]][][]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "[[][[][][[[[[]]]", true)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "][[][]][[[[[]]][[[[[]]]][[[[", true)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "[][[[[[[]]]][[]]]][[][][[]]", true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "[[[[]]]][[[][[[][[][[[[[[]]]]", true)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]", true)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "[[[[[[[]][[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "[[]]][[[[[[[[[[[[]]]", true)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "[[[[[[[]][[[[[[[][[]]]]]]]][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][][[[[]]][[]]", true)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "][[[][]][[[[[][]]", true)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "[[[[][[][]][[[[[]]][[[[[]]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "[[[][]][[[[[][]]", true)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "[[[[[][[][[[[][[[[[[]]]][[]]][[[[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "[[[[[][[][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]][[[]]]]]", true)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]]", true)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "[[[[[][[[[[]]", true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "[[]][][[]][][]]][[[[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "[[[]][[[[]][][]][[[]][[]]][]", true)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "[[[[[][][[[[]]", true)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[][]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[", true)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]]", true)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "][[[[]][][[]][][]][[[[]]][[[][[[]]][]", true)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[[[[]]][[[[[]]]]]]][[[]][[]]]]]][][][][[][]]][[[][]][[][[[[][[[[[]]]]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "[[]]]][[[[[[][][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "[[[[]", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "]][[[][]][[[[[][[[[[[][[[[[[]]][", true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "[][][[[[[][[]]]][][][][[][]]][[[][]][[]]][][[[[[[]]]][[[", true)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][][[[]]][[]]]", true)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "[[[[]][[[[]]", true)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "[[]][[[]][][[[][[]][[[[[]]]][", true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[][]][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "[[[[]][[[]][[[[]]][]][]", true)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "[[[[[][[][[]]", true)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "[][[[][]][[[[[][][][[[[][[[[[[]", true)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "[[][[][][[[[]", true)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]][]]]", true)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]]]", true)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "[[[[]]][][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "[[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]]", true)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[]]]]", true)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[", true)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "[[][[]]]][[[[[][][[]]]", true)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "][[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "]][[[[[[", false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][", true)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "[[][[]]]][[[[[][][[]][[][[][][[[[[]]]]", true)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[]][[[[[]]][[[[[]]]", true)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "]][[[][]][[[][[[]][][[]][][]][][[[[[[][[[[[[]]][", true)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "[][]]]]", true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "[[[][][[[[]", true)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]", true)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "][[[[[][]]", true)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "[[[][]][[[[][[[[[]]]][[[[[]][[[]]]][[[[]]]", true)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "[[][[]]]][[[[[][][[]][[][][][[][[[[][]]]]", true)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]", true)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "[[]][[[]]][[[[[]]][", true)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]", true)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "[[[[][[[", false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]][][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "[][[[[[[]][][][[]]][[][]][[[[[]][[[[]][[[]][[[[]]][]][]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]", true)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "[][[[[[[]]]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "[][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]]", true)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "[[]][[[][][]]", true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "[[[[[][[[[[[]]", true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]", true)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]][]]", true)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "[[[[]][[[[]]]]", true)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "[[[[]]]][][][][[][]]][[[][]]]][[[[[[[[][[[[[]]]]]][[[[[[", true)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "]]][[[", false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "[[[[][][[[[]", true)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]][[[[[]]]][[[[", true)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "][[[[[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[[[]]][]", true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]]][[]]]][[[[[[]][[[[[]]][[[[[]]]", true)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "[[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]]][[[[[[[[]]]]", true)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "[[]][[[][[]]]][][][][[][]][[[[]]]][][][][[][]]][[[][]][[]]]]]][[[][]]][[]]][[[]][[[]]]]]", true)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "]][[[[]]]][][][][[][]]][[]]", true)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "[[[][]][[[[][[[[[]]]][[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]][[[[]]]", true)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "[[[][]][[[][][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][]][[[[[]]]]]]", true)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "[[[[[][[[[[[][[][[[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "[[]]]][[[[[[][][[[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "[[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]", true)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]", true)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "[[]]][][[[[[[]][][][[]]][[[[]]][[[[[[[[[[[[]]]][]][[[[[[][[[[]]]][][][][[][]]][[[][]][][]]]][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[]", true)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "[[][[][][[[[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]]", true)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[[]]]]][]]", true)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "]]][", false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "][[[[[[][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "[[]][][[]][]][]]][[[[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][[][[][]][[[[[[]]][[]][][[[][]][[[[[[[[][[[[[[]]]][][][][[[[][[[[[[]", true)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "]][[[[[[[", false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "[[[[][]][[[[[][]]", true)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]][[[[[[]", true)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "[[]][[][]][][[[][[]][[[[[]]]][", true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "[[[[]][[[]", true)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "[[[][]][[[][][[[[[[[][]][[[[[]]]]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "][[]][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][][]]][[[]][[[]]]]][[[][]][[]]][]]]]", true)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "[[[[]][[[[]", true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "[[]][[[[][]][[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[]][[[[[]]][[[[[]]]", true)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "[[[[[[[[[[[[[]]]]][[[]]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "[[[[[[[]][[[[[[[][[]]]]]]]][[[[]][[[]][[[[]]][]][][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "[[[[[[]]]][][][][[]][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]][[[[[]]]][[[[[]]][[[][[[[[[][[][[[]]]]]]][[]]]][[[[[]]]]", true)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "[[]]][][[[[[[]][][][[]]][[][]][[[[][]]]][][][[]]][[[[[]", true)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "[]][[[[[[[]]]", true)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "[[[[]]]]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "[[]][[[]][[]]][", true)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "[[[[]]]][][][][[][][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][][[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "[[][[][][[[[[]", true)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "[][[[[[[]][]][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][]][[[[[]]]][][][[[]]", true)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "[[[[[[[]][[[[[[[][[]]]]]]]][]][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]]][[[[[[]", true)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "[[[[][]][[[[[[][]]", true)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]", true)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]", true)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "[[[[[[[[[[[[[]]]]][[[]]]]][[[[[[[[[[][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[[[[]]][[[[[]]]]]]][[[]][[]]]]]][][][][[][]]][[[][]][[]][[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "[[][]][[[[]]]", true)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "[[]][[[[][]][[][][[[[[[][[[[]]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[]][[[[[]]][[[[[]]]", true)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "[[[[]]]][][][][[][]]][[[][]][[]]][[][][[[[][[[[[[]]]][[[[]]]][[[[[[", true)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "[[[[[]][[[[]]]]", true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "[[][]][[[[[[[]]]][[[[[[][[[[[][[[[[[[[][[][[[]]]]][[[]]]]]]]", true)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "[[[[[][[[[[[][[[][[[][]]][][[[]]][", true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "[[[[[]][[[[]]][[]][[][][[[[[[[[]]][][[[[[[]][][][[]]][[][]][[[[][]]]][][][[]]][[[[[][[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]]]", true)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "[[]][[[[]][]]", true)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "[[[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]", true)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[[]]]]", true)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[[]]]][][][][[][]]][[[][]][[]]]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "[[][][][[[[]", true)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]]][[[[[]]]][[[[", true)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "[[[[[[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]][[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]]][[[[[[]", true)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "[[][]][[[[[][[[[[[]]]][[[[][[]]", true)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[", true)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "]][[[[]]][]][", true)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "]][[[[[[]]]][[[[[]", true)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "[[][[][][[[[[]][[[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]", true)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "[[[[]]]][][][][[][]]][[[][]]]][[[[[[[[[][[[[[]]]]]][[[[[[", true)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]]]]]]]]]][][]]]", true)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "[[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][]][][[]]][[[[[]", true)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "]][][[][]][[[[[]]][[", true)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "[][[[[[[]]]][[]]]][][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]][][[[][[[]][[[]]][]", true)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[", true)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]][]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "[[[][]][[[[[[[[[[]]]][][][[][[][]]][[[][]][[]]]]][[[[[]]]][[[][]]", true)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "[[[[[[[]][[[[[[[][[]]]]]]]][]][[]][[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "[]][]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "[[]][[[][[][][[[[][[[[[[]]]][[[][]]", true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]][]][[[]]]]][[]]", true)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[][[][[]]]][[[[[][][[]]][[[[[[[]]]]", true)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "[[[[[[[[[]]]][][][][[][]]][[[][[[][]][[[[][[[[[]]]][[[[[]][[[]]]][[[[]][][]][[][]]][[[[[]]]", true)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "[[[[]]]][][][][[][][", true)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "[[[]", false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "][[[[[[][[[][[][][[[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "[[[[]]][][[[][]][[[[][[[[[]]]][[[[[]]]]", true)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[]]]][][][[]][][[[[[]]]]", true)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]]][[]]]][[[[[[]][[[[[]]][[[[[]]][][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "[[[[]]]][[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][[[[][[][[[[[[]]]]", true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "[[[[]][[[[]][]]", true)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][", true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "[[[[[[[[[[[[[]]]]][[]][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]]]]]]]][[[[][[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "[[[[][[[[]]]][][[][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "[[[[]]][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[]][[[][][]]]]][[[]][[[]]]][][[[][]][[[[[][][][[[[][[[[[[]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]][[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]]]]][][[]]]]]]]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "[[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]][]]][[[[[]", true)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "[[]]][[[[[[[[[[[[[[[[]]]][][]]][][[][]]][[[][]][[]]]]]][]", true)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "[][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "[[[[[][[[[[[][[][[[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "[[[]][[[[[[]]]][[[[[][]][[[]][[[[]]][]][]", true)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "[[[[]][[[[]][][[[][]][[[[[[[[[[]]]][][][[][[][]]][[[][]][[]]]]][[[[[]]]][[[][]]]", true)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "[[[][]][[[][][[[[[[[][]][[[][[]]]][][][][[][]]][[[][]][[]]]]]]", true)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "[][[[[[[]]]]][[]]][[][]][[[][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "[[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]", true)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "[[[[][[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[[[", true)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[][]][[[[]][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "[[[[[]][[[[]]][[]][[][][[[[[[[[]]][][[[[[[]][][][][[[[[[]][]][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][]][[[[[]]]][][][[[]][[]]][[][]][[[[][]]]][][][[]]][[[[[][[[[[][[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]]]", true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "[[[[[]][[[]]]][][[]]]][[[[[][][[]]]", true)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "[][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][[]][[[]]][[[[[]]][", true)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "[[[[[]]][]", true)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "[[][[][][[[[[]][[[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]]]][[]]][[][][[][]][[[[[[]]]][[[[[]]]][][][[]][][[[[[]]]]]", true)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[[]]]][][][][[][]]][[[][]][[[]]]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "[[][]][[[[[[[]]]][[[[[[][[[[[[][[[[[[[[][[][[[]]]]][[[]]]]]]]", true)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "[[[[[][[[[[[][[][[[][]]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "[[[]][]", true)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "[][[]]][]", true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[]]]][[]]]", true)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "[[[][]][]", true)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "[[][[]][[[[[[[]]]][[[[[[[][[[[[][[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "[[[[[[[[[[[[[]]]]][[[[]]]]][]][[[[][[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]", true)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]]][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "[[[[[[[[[[[[[]][]]]]]]]]][[[[][[[[[[]]]]]", true)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "[[[[]][[[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]][[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]]]]]][][[]]]]]]]]]]]]][[[]]][]]", true)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "[[[][]][[[][[]]]][[[][[[[[[][]]]]]]][[[[[]]", true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "[[[][]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[[]]]][[[]]", true)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[]", true)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "]][[[]][]][[[[[[]][][[]][][]][][[[[[[][[[[[[[]]][", true)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "[[]][][[]][]][]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "[[[[][[[[[[]]", true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "[[[[]]]]][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "[[[[[][[][[[[][[[[[[]]]][[]]][[[[[[][[[[[[]]][][[[[]][[[]]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[", true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "[[[][]]][[[[[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[[[]]][][[[[][[[[[]]]][[[[[]][[[]]]][[[[]]]", true)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "[][[[[[[]]][][][[[]]", true)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "[[[[[][[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]]]", true)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "[[][[][][[[[[]][][[[[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[[[][]]]][[]]][[][][[][]][[[[[[]]]][[[[[]]]][][][[]][][[[[[]]]]]", true)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "[[[[]][]", true)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "][[][[[[[[]][][][[[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[][[", true)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "][[]]]", true)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "[[[][]][[[][[]]]][[[][[[[[[][]]]]]]][[[[[[[]]]][][][][[][][[[]]", true)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "[[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[[[[[]][[[]]][]][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "[[[[[][[][[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[][][[]]][[[[[][][]][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "[][[[[[][]][[[[[][]]]]]", true)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]][]]]]][", true)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "[[]][[[[]][[]]][][[[[[[]][][][[]]][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]]][[][]][[[[[]]]][][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "[[[[[][[[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]][[[[]", true)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[[[[]]][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[]]]]", true)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "[[[[][[]][][[]][]][]]][[[[[[]][[[]]][][]][[[[[[][]]", true)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "[[][]][[[[[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "[[][][[[[]]][[[[[[[[[[[[[]][[]][[[]][][[[][[]][[]][[[[[]]]", true)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "[][[[[[[]]]][[]]]][][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]]][][[[][[[]][[[[]][[[[[[[]]]]]][]", true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "[[[[][[[[[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[[[", true)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "[[]][][[]][]][]]][[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[[]]][[[[[]][[[]]][]", true)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "[[[][]][[[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[[]]]][[[]]", true)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "[[]][]][[]][]][]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "[][[[[[[]]][][][[]]][[][]][[[[[]]]][][][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]]][]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][]][[][]]][[[][]][][]]][[[]][[[]]]]][[[][]][[]]][]]]]", true)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "[][[[[[[]]]][[]][[][][[]]", true)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]][]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "[[][]][[[[[[[]]]][[[[[[][[[[[[][[[[[[[[][[][[]]][[[]]]]]]]", true)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "[[]][[[[]][[]]]][]][[[[[[]][][][[]]][[][][[[[[]]]][][][[]]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]]", true)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[[]]]][[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "[[[[]]]][][][][[][]]][[[][]]]][[[[[[[]][[[]]]][][[]]]][[[[[][][[]]][[[[[[][[[[[]]]]]][[[[[[", true)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "[[[[]]]][][][][[][]]][[[][]]]][[[[[[[]][[[]]]][][[]]]][[[[[][][[]]][[[[[[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]][]][[][[[[[]]]]]][[[[[[", true)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "[[[][]][[[[][[[[[]]]][[[[[[]][[[]]]][[[[]]]", true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "][[[[[[]]][[[][[[]][[[[]]]][][][][[][]]][[[][]]]][[[[[[[[[][[[[[]]]]]][[[[[[][]", true)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "[[[[]]]][[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]][][[[[[]]]][][][[]][[[[][[][[[[[[]]]]", true)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "[[][]][[[[[[[]]]][[[[[[[]]]][[[[[[][][[[[[][[[[[]]]][][[[[[[][[[[[[[[][[][[]]][[[][]]]]]]", true)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "]][[[[]][][[]][][]][[[[]]][[[][[[]]][][", true)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[][]][[][[]]", true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[[[[][]][[[[[][]]]]][][[]]]][][][[]][][[][]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "[[[]]", true)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "[[]][[]][[[[[[[][[[][[]][[[[[]]]][[[][]]", true)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]]", true)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "[[[[][[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]]]]]]]]]]]][[[[[[]", true)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "[[[]][[[[[[]]]][[[[[][]][[[]]][[[[]]][]][]", true)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "[[[[]]]][[[[[[][[][[[[[[][]]]", true)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]][][][][[]][]][[]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "[[][[][][[[[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[]][]][[[]][[[]][][]][]]][[][]][[[]]]][[[[[]]][[]]]", true)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "[]]][][[][]][[[[[]]][[][[[[[[[]]]", true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "[[]][]][[]][]]]", true)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "[[[[]]]]]][[[][]][[]]][[]]][[[[[[", true)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "[[[[[", false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "[[]][[][][[[[[]]]", true)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "[[[[]]][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][[][[[[[[]]][][][[]]][[][]][[[[[]]]][][][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]][[]]]][]][[[[[]]][[]]][][][[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][]][[[[[]]]]]]", true)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][[[[[]]]]]]", true)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "][[[][[]]]][][][][[][]]][[[][]]][[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "[[[[[[[]][[[[[[[][[]]]]]][]][]][[]][[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]]]]]]]]]]]]]", true)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]", true)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "[][[[[[[[]]][][[[][[[[[[][]]]][[]]][[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]][]][[[[[]][]]][[[]]]]][[]]", true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "[[[[[[[[]]]][][[[[[][[[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]][[[[][][][[][]]][[[][]][[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "[][]]][]", true)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "[[[[[][[[[[[][[][[[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[[[[[]]]]][[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][[]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]][[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[[]]]][][][[]][]][[]]][[[]][[[]]]][[]]][[[]]][[][]][[]]]][][[[]]][", true)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "][[][[][]]][[[][]]][[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "[[[]]]][[[[[[", true)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]]][[[[[[][[[[[[]]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[][[][]][[[[[]]]]]]", true)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "[][[[[]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "][[][[[][]]", true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "[[[[[]][[][[[]]]]", true)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "[[[[[]][[[]]]][][[]]]]]]", true)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "[][[[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "[[[[]]]][][][][[][]]][[[][]][[]]][[]]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][", true)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][[]]][[[[]]]][][]][][[][]]][[[][]][[]]]]][[[]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "[[[[]][][[[[][[[[]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[[[[[]][[[]]][]][]][[]]]]][[[][]]][[[[[[]][[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[][[[[[[]][[[]]][][[[[]]][][[[[][[[[[]]]][[[[[]][[[]]]][[[[]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]][[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "[[[[[][[[[[[[]", true)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "[[[[[][[][[[[][[[[[[]]]][[]]][[][[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "][[[[[[][[[][[][][[[[]][[[[]][[]]]][[[[[[[[[]]]][][][][[][]]][[[][[]][[]]]]][[[[[]]]][[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]]][[[[[[]][][][[]]][[][]][[[[[]]]][][][[[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]][[[[][[[][][][][[[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "]][[[][]][[[][[[]][[[[[]]]][][][][[][]]][[[][]][[]]][[][][[[[][[[[[[]]]][[[[]]]][[[[[[]][", true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "[[[]][[[[[[][[[][[][][[[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[[][]]][[[][]][[]]][[]]]][[[[[[[]][[[[][[[[[]]]][[[[[[]][[[]]]][[[[]]]", true)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "]][", false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "[[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]]][[[][[[[[[]", true)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "[[[][][][[[][][[[[[[[][]][[[[[]]]]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "[[[[[[][[][[[]]]]", true)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "[][[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[[[[[]]]]][[[[]]]][][]][][[][]][[[][[]]]][][][][[][]]][[[[[][]][[]]][[[]][[[]]]][[]]][[][]][[[[[]]][[[[[]]]][[[[]]][][][[]]", true)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "[[[[]][[[[[[]]]][][][][[][]]]]", true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "[][[[[[[]]][][[][[[]]", true)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "]][[[[[[][][[[]]][]", true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "][[[[[[][[[[]]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][]][][[[][]]][[[][]][[]]][[]]][][[[[[[]][][][[]]][[][]][[[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[]]]][][][[]]][[[[[][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "[[][]][[[[[[[]]]][[[[[[[]]]][[[[[[][][[[[[][[[[[]]]][][[[[[[][[[[[[[[]][[][[]]][[[][]]]]]]", true)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "][[][[[[]][[[[]]][][[[[][]][[[[][[[[[]]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]]]]][][]][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][", true)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "]][[[][]][[[][[[]][[[[[]]]][][][][[][]]][[[][]][[]]][[][][[[[][[[[[[]]]][[[[]]]][[[[][[]][", true)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "[[][[]]]][[[[[][[]]]", true)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "[[[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "[[]]][][][[[[[]][][][[]]][[][]][[[[[]]]][][][[]]][[[[[]", true)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "[[[[[[[[[[[[[]]]]][[[[[][[[[[[][[[]]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "[[[[[[]]][[[[]]][]][]", true)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "[[]][[[][[]]]][][][][[][]]][[[][]]][[][[[[[[]]][[[][[[]]][]]]][[[]][[[]]]]]", true)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "[[[[[[][]][[[][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]][[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[]]]][[[[[]]][[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[]]]]", true)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]][[[[[][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]][[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "][][[][]][[[[[]][[][[]][[[[[[]]][[", true)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "[][[[[[][]][[[[[][]]]", true)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "[[[][[]]]][][][][[][]]][[[][[[][]][[[[[[[]]]][[[[[[[]]]][[[[[[][][[[[[][[[[[]]]][][[[[[[][[[[[[[[][[][[]]][[[][]]]]]]]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]]", true)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[]]][[[[[[[[[[[[]]]", true)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "[[][[][][[[[[][[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[[][][[[[[[][[[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]]][][][][[][]]][[[][]][[]]]][[]]]][[[[[[]][[[[[]]][[[[[]]][][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[]][[[]]]][[]]]]]", true)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "[[[[]]]]]][[[][]][[]]]][[]]][[[[[[", true)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "[[[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[]]]][[]]]]][]", true)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "[[[[]]]][][][][[][]]][[[][[[[", true)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[]][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]]][[[[]]]", true)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "[[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][]][[][]]][][[][]][][]]][[[]][[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[[[]]]]][[[][]][[]]][]]]]", true)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "[[]][[[[][[]]]][][][][[][]]][[[][]]][[][[[[[[]]][[[][[[]]][]]]][[[]][[[]]]]]", true)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "][[[][[]]]][][][][[][]]][[[][]]][[]]]][[[]][[[]]]]", true)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "[[]][[[[][[[[]]]][][][][[][]]][[[]][[[[[[]]][[[][[[]][[[[]]]][][][][[][]]][[[][]]]][[[[[[[[[][[[[[]]]]]][[[[[[][][]][[]]]]]][][][][[][]]][[[][]][[]]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][][[[]]][[]]]", true)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "[[[[]]]][[[[[[][[][[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]]]]]]]]]][]]]]", true)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "[[[[][[[[]][][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]]][[[]]]]][[]]]][][[][][[][]]][[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[][", true)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "[[[[[[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][][[[[]]][[]]", true)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "[[][[]]]][][][][[][]]][[[][]]", true)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "[[[][]][[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]][[[[][]]", true)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]][][][][[]][]][]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[[[]]]]]]]]", true)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "[[[[[[][]]", true)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "[[[[][[[[]]]]][][][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]][[[[[][[[[[[]][[[[]]][][[[[][]][[[[][[[[[]]]][[[[[]]][[[[]]]][][][][[][]]][[[][]][[][]]][[[[[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][[[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "]]][[[[[", false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "][]][[[[", false)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][]]]][][][][[][][[[[[[]][][[][[[[[[]][][][[]]][[][]]]]]][][][[[]][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][][[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[]]]][][][][[][]]][[[][]][[]]]]]]]]]]][", true)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "[[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[][]][[[[[][][][[[[][[[[[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][][[]]]]]][]]]]][", true)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[]]]][[]][][[]][]][]]][[[[[[]]][][][[]][][[[[[]]]]", true)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "[[[[]]]][[[[[[[[[[[[[]]][][[[[[[]]]][[]]][[][]][[[[[]]][][][][[]][[]][]][[[]]]][[]]]", true)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "[[[][]][[[[][[[[[]]]][[[[[[]][[[]]]][[[[]]][][[[[[[[]]]][[[][[[[[[][]]]][[]]][[][]][[[[[]]]]][[[]]]]][[]]", true)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "[[]][][[]][]][]]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "[[[[[][[[[[[][[][[[][]]][][[[][]][[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]][[[[][]][[[]]][", true)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "[[[[[]][[[]]]]][][[]]]]]]", true)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "[][[[[[[[[[[][[[[[[[][]][[[[[][]][[[[[[[[[[[[]]]]]]]]]]]]][[[]]][][[[[[][[][[[]]]]][[[][]][[[[][[[[[]]]][[[[[]]][[[[][]]]][[]]]][[][][[]]", true)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "[[][[[][][[[[[]]]", true)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][][[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][[[[]][[[[[[]]]][][][][[][]][[[][[]]]][][][][[][]]][[[][]][][]]][[[]][[[]]]]][[[][]][[]]][]]]][]][]]][[][]][[[]]]][[[[[]]][[]]", true)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "[[[][[[", false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "[][[[[[[]][][[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]]][[]]][[][[]][[[[[]]]][][][[[]]", true)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "][[][[][][[[[[[[[[[[[[[[]]]]]]]][]][[[[][[[[[[]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "][[[[]]]][][][][[][]]][[[][][[]]]]", true)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "[[[[[[[[[[]][[[][]][[[[][[]]]][][][][[][]]][[[][]][[[]][[[]][][]][]]][[[[]]]]][][][][[][]]][[[][]][[]]]][[][]][[[]]]][[[[][]]]]][[[]]]]]]][[[[][[]]]]]]]][][[]]]]]]]]]]]]][[]]][[[[[[[[[[[[]]]", true)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "[[]]][[[[[[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[[[]]]]]]][[[[[]]]][][][[]]][[]]]]]][]", true)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "[[[[[][[[]]]]", true)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "[[[[[][[][[[[][[[[[[]]]][[]]][[][[[[][[[[[[]]][][[[[]][[[]]][]][[[[][[[[[[]]]][[]]][[][]][[[[[[[][[[[[[]]]]]]]]]][[[[]][[[][[]]]][][][][[][]]][[[][]]][[]]]][[[]][[[]]]][[[[[[]]]]]]][[[[[]]]][][][[]][][]][[[[[[[][[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[[[]]]][][][[]]", true)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]][[[[[][[][[[[][[]][[[[]][][]][[[[[[]]]][[]]][[][]][[[[[]]]][][[[][]][[[[][[[[[]]]][[[[[]]][][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "[[[[][[[[]]]][][][][[][]]][[[][]][[]]]]]][][][]][][[", true)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "[][[[[[[[[[][[[[[[][[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]", true)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "[[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]][[[][][][[[][][[[[[[[][]][[[[[]]]]]]][[[[[]]]]]]]]]]]]]]][[[[[[]", true)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "[[[[[]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "[[[[][[[[]]]][][][][[][]][][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[[[[[]][[[]]][]][]][[]]]]]][][][][[][[[[[]][[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "]][][[][]][[[[[]]][[[]][[[[[[][]]]", true)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "[[[[][[[[]]]][][[][][[][]]][[[[][]][[]]]]]][][][][[][]]][[[][]][[]][][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "[[[[[[[[[[[]]]]]]", true)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "[[[[[[[[[[[[[]]]][[]]][[[[[[[[[[[[]]]]]]]]][[[[][[[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "]][[[[]][][[]][][]][[][", true)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[[][[[[[[]]]]]][[]]][[][[]][[[[[]]]][][][[]]][[[[[][[][[[[[]]]]]]", true)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[[]]]", true)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "[[[[]]]][][][][[]][", true)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "[[]]]][[[[[[[][[[[[][[[[[[]]]]", true)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "[[]][][[[]][]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[[[[]]]]]]]]][]][]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "[[][]][[[[[[[[[[][[[[[[][[][[[][]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[[[[[][[[[]]]][][]][][[][]]][[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[]]][[][]][[]]]]]][][[[]]]][[[[[]][][[][[[[[]][[[[]]][[]][][[]][][]]][[[[[[]][[[]]][][]]]][[[[][]][[]]][[]]]][[[[[[[]]][[[]][[[]]]]][[[][]][[]]]][][[[]]][]]][[[][]][[[[][[[[[]]]][[[[[]]]", true)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]][[[[]][[[]]][]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]", true)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "[][[[][[]]]][][][][[][]]][[[][]]][[]]][[[]][[[]]]]", true)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "[[][]][[[[[[[[[]][[[[[[[[[[[[[]]]]][[[]]]]]]][[[[][[[[][[]]]]]]]][][[]]]]]]]][[[][]][[[[[][]]]]]]][[[]]]", true)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "[[[[[[[[]][[[[[[[][[]]]]]]]][]][[]][[[][[[[]]]][][][][[][]]][[[][]][[]]]][]][[[[]", true)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "[[[[[][[][[[[][[[[[[]]]][[]]][[][]][[[[[]]][[]][[][][[[[[[[[[[[[[[[]]]]]]]]]][[[[][[[[[[]]]]]]][[[]]]]", true)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "[][", false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "[[][[][[[[]]]][][][][[][]]][[[][]][[]]][[]][][[[[[[[[[[][[][[[[][[]][[[][]][[[[[[]][][[]][][]][][[[[[[][[[[[[]]][[[[[]]]][[]]][[][]][[[[[]]]][][][[]][][[[[[]]]]]]][[[[][[[[[[]]]]]]]][][[]]]]][[][[[][[[[[[]][][][[]]][[][]][[[[[]]]][][][[][]][[[[[]]][[]][][[[][]][[[[[][][][[[[][[[[[[]]]]][][]][][[][]]][[[][]][[]]]]]]][[[[]][[[]]][]]]]][][[[[[[[]]]][[[[[[[][[[[[][[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "[[[[[[[[]]]][][][][[][]]][[[][]][[]]]][[[[[[[[[[][[[[[[][[][[[][]]][[[[]]]][][][][[][]][[]]][[[][[]]]][][][][[][]]][[[][]][[]]][[[]][[[]]]]][[[][]][[]]]]][][[[]]][]]]", true)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "[[]]]][[[[[[[][[[[[][[[[[[]][][[]]]]", true)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "][[[[[[][[[][[][][[[[]][[[[]][[]]]][[[[[[[[[]]]][][][][[][]]][[[][[]][[]]]]][[[[[]]]][[[[[[[[]]]][][][][[][]]][[[][]][[]]][[[[[][[][[]][[[[]][[]]][][[[[[[]][][][[]]][[][]][[[[[]]]][[][][[]]][[[[[][][]][[[[][[[[[[]]]][[]]][[][]][[[[[]]]][][][[]]][[[[[]]]][[[[[[]][][][[]]][[][]][[[[[]]]][][][[[]]][[[[[][][]]]][[[]]][[[]]]][][][][[][]]][[[][][[]]]][[[][[[[[[]][[]]]]][[[[][[[][][][][[[][]]][[[][]][[]]][[]]]][[[[[[", true)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "[[]][[[[]][[]]]][][[[[[[]][][][[]]][[][[[[[]]]][[[[[[[[[[[[[]]]]]]]]]]][[[[][[[[[[]]]]]]][]]][[[[][]][[]]][[[]][[[[[[[]]]]]]][[[[[]]]][][[[[[[[[[[[[[[]]]]][[[[]]]]]]][[[[][[[[[[]]]][[[[[][[[[[][[][]][[[[[]]]]]]]][[]]][[[[[][][]]", true)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "]][[", false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "[", false)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "[[", false)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "[][][][][][][][][][][][][][][][][][][[[[[[[[[[[[[[[[[[[[", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "]][]", false)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "[]][", false)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "[][[[][[", false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "[[[][]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "[[[]]]][[[[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][", true)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "]][[]][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "[[[[]][[[[[[]]]][][][][[][]]][[[][]][[]]][]]]]", true)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "[[]]]][[[[", true)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][", true)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "[[][]][[[]]]", true)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "[[[]]]][[[[[]", true)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "]][[][]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][[", true)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "[[]]][[[]][][]]", true)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "[[]][[[[[]", true)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "[[[[]]]][][][][[][][]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]]][", true)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][]][]", true)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "[[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "[[]]]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "[[[[]]][[]", true)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "[[[[]]]][[[[[]", true)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "[[]]]][[[[[", true)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "[][[[[[[]]]][[]]][][][][[]]", true)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "[[[[[][]][[[[]]]]", true)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "][[[]]]][[[[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "[[[]][]][[[[[]", true)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "]][[]][]][[[[[[]]][[[", true)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "[[[][]][][[][]]][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "[[][]][[[[]]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][", true)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "[[][[[[]]]][[[[[[][[[[]][[[]]]]]]", true)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "[[]][[[[[[]", true)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "[[[[]]][[[]", true)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[]]]][]", true)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "[[[[][[[][]][][[][]]][[[][]][[]]]]][[[]", true)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "[[[][]][][[][]][][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]", true)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "][[[]]]][[[[[[][[[[]][[[[][]][][[][]]][[[][]][[]]][[[]]]]", true)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "]][[][]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[[][]][][[][]]][[[][]][[]]]]][[", true)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "[[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][]][[[[[]]]", true)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "[[[[]]]][[[]", true)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "[[][[[[[[]]]][[]]]][][][[]][]][[[]][][]]", true)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][]", true)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "[[[]][]][][[][]][][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "[[[[]][[]]][[[]][][]]][]", true)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]]", true)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][][[][]]][[[[][]][][[][]]][[[][]][[]]]]][[][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[[][]][[]]][[][]][[]]][]", true)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "[[][]][[[]", true)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "[[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "[[][]]]]", true)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "]][[]][]][[[[[[[]]][[[", true)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[]]]][]", true)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "[[[]][]][][[][]][][[[]][]][[]]][]", true)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "[[]][[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][][[[[]", true)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "[[[]][[[]]]][[[[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "[[[[]][[[]]]]]]", true)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "[[[][]][][[]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "[[[[]]][[[[]", true)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "[[[]][[[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "]][[][]][[[[[]]][[[]][[[", true)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "[[[[]]][[][]][[[[[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "[[[][]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][]][]", true)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "[[[[[[][]][][[][]]][[[][]][[]]]]]]][[[[[]", true)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "[[[]][[[]][][]][[[]]]][][][][][[][]]][[[]][]][[]]]", true)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "[[[[]]][[[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]", true)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "[[[]][[[]][][]][[[][[]]]][[[[[]][][[[[[[]]]][[]]]][][][[]]]]]", true)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "[[]]]][[[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[[[]", true)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[", true)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "[[[]]][[][]][][[[][]][[]]][[]", true)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "[[]][[[]]]]]]", true)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "[[[]][][][[[[[[]]]][[]]]][][][[]][]][[[]][][]]", true)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "[[[]][[[]]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][]", true)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "[[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]", true)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[]]]", true)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "[[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "[[[[]]]][][][][[][][]][[[][]][[]]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "[[[]]]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[[][]][[]]]]]", true)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][", true)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "]][[]][]][[[[[[[]][[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][][[[[][[[[]]]][][][][[][][]][[[][]][[]]][[]]][[[", true)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[]]][", true)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]", true)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "]][[][]][[[[[]][[[]][[[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][[", true)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]]", true)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "[[[]][[[]][][]][[[][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]]", true)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "[[[[]][[[[[[[[[[[[[]]]]]]]]]]]]]]][][][][[][][]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]]", true)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "[[][[[]][][]]", true)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "[[[]][[[]]]]][[[[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "[[]]][[[]]]]]]", true)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][", true)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "[[[[]]]][][][][[][][]][[[[[]]][[][[]][]][[]]]", true)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][[[[][[]]][[[]]]]]]]][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "[[[][]]][[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "[[[]]][[[][]]][[]]][[[[]", true)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]]", true)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "[[[[]]][[][[[[]]]]][]", true)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "[[[[][]]][[[]", true)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "[]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]", true)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "[[][]][[[[[[]]][[[]][][]][]]]", true)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "[[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[]][[]]]", true)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "[[[[[]]][[][]][[[[[]]][[[][[[]]]][[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "[[[][[[[]]][[]]][[][]][[[[[]]][[[]][[][[]][[[[[[[[[[[[]]][[[[]]]]][]][[[[[[[]", true)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "[[[[[]][[[[]", true)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "]][[][]][[[[[]][[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[]][[[", true)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "]][[][]][[[[[]][[[]][[[]][][]][[[]]]][][][][[][]]][[[[][]][]]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[[[][]][[]]]]][[", true)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "[[[]][[[]]]][[[[[[[]]]]", true)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "[[[[[]]]]][[[[[]]][]][[[[[]", true)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "]][[][]][[[[]][[[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][]][][[[[][[[]][[[]][[[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][[", true)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "[[[]][]][][[][]][][[[]][]][[]]][][[[]]][[[]]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "[[[[[[[]][]][][[][]][][[[]][]][[]]][]]]][[][]][[[[[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "[[]]]][[[[[[]][[[]]][[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[[][]][[]]][[][]][[]]][]]]][[[]", true)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "[[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]]", true)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "[[[]][[[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[[][]][[]]]", true)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]]", true)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "[[[][]][][[][[][]]][[[][]][[]]]]][[][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "[[[[]]]][][[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[]]]][][][][[][][]][[[[[]]][[][[]][]][[]]]", true)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "[[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[[]]]", true)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "[[[[[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][]]][[[[[]]][]]][]", true)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "[[]][[[[[[[]", true)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "[[][[[]][][][[[[[]][[[[]]", true)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "[[[][]]][][[][]]][[[][]][[[]][[[[[[[][]]]", true)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][", true)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "][[[]][][]]", true)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "]][[]][]][[[[[]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[", true)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[][[[[][]]][[[]][[[]]]][[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]", true)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "[[][[[][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]][][]]", true)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "[[[[[][]]][][[][]]][[[][]][[[]][[[[[[[][]]][][]][][[]][[[[][]][[[]]]", true)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "[[[[][[[][]]][][[][]]][[[][]][[]]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][]][]", true)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "[[][]][[[[]]]]", true)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "[[][[[[]]]][[[[[[][[[[]][[[]]]]]]]", true)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]][[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]]]]", true)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "[[][[[[]]][]", true)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "]][[[]]]][[[[[[][[[[]][[[]]]][][][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "[[[][]][[]]][[[]][][]]][]", true)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "[[[[[]]][]]][[[][]]][[]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "[[[][]][][[]]]][[[]]]][][][[[[][]][][[][]]][[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][[[][]][[]]][[][]][[]]][]", true)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "]][[]][]]][[[[[[[]]][[[", true)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]]", true)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "[[[]][[[]]]]][[[[[[][[[[]][[[]][[[[[][]][[[[]]]]]", true)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "[[]]]][[[[[[[]][[[]][][[]][[[]]]][]][][][][[][]][]][[]]][", true)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "[][[[[[[][[[][]][][[][]]][[[][]][[]]]]][[[][[[[]]]][[]]]][][][[]]", true)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "[[[]]][[][]][][[[][]][[[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][[[[][[]]][[[]]]]]]]][[[][][][][[][]]][[[][]][[]]]]]][[]", true)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "[][[]]]][[[[[]", true)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "[[]][[[[[][[[][]][[]]][[[]][][]]][]", true)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]][][]]]", true)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "[[[[]]]][][][][[][][][][[[][]][[]]]", true)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "[[]]][[[]]]]", true)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "[[][]][[[[[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][]]]", true)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "[[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]", true)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "[[[]][[[]][][]][[[]]]]][[]][]][[[[[]]]][[[]][[]]]", true)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "[[[[[[][]][][[][]]][[[][]][[]]]]]]][[[[[][[]", true)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "[[]][][[[][]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "[[[]][[[]][][]][[[]]]]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]]][[][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "[[][[]]]]", true)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[[[]][[[[[[[]]][[[", true)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "[[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][][]]]]", true)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[][[[]][][]][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "[[][[[]][][][[[[[]][][[[]]", true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "[[][]][[[[[[]]][[[]][][]]][]]]", true)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][][][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "[[[[]]][[][[[[][]]]][]", true)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "[[][[[[]]]]", true)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "[[[][]][][[][[][]]][[[][]][[]]]]][[][[[][]]][[]]][]", true)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "]][[]]]][[[", true)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "[[]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]][[[]][[[[]", true)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "[[[]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "[[[]]][[[][[[]]][[[[]", true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]]]][[[[][[]]][[[[[[[]]][[][]][[[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "[[]]]][[[[]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][[]", true)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][[[[][]][[]]][[][]][[]]][]", true)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "[[[]][[[]]][][]][[[]]]][][][][[][]]][[][]][[[][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "[]][[]][]][[[[[[]]][[[[[[]]][[[]", true)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "[[[]][[[]]]][[[]]]", true)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "]][[[]]][[][]][][[[][]][[]]][[][[[", true)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "[[]]][[[]]", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "[[][[[[[[[][]]", true)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "]][[]][]][[]]][[[", true)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "[[[]][[[]][][]][[[][[[][][][][[][]]][[[][]][[]]", true)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "[[[[[]]][[][]][[[[[]]][[[][[[]]]][[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][][[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "[[[[][][[[]]]]]]]", true)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "[[[][]]][][[][]]][[[][]][[[]][[[[[[[[][]]]", true)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[", true)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "[[[[]][[[[[[[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]]]]]]]]]]]]]][][][][[][][]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "[[][[[[]]]][[[[[[][[[]]][[[]]][[[]]]]]][[]]]]]]]]", true)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "[[[[]]]][][][][[][][]][[[][]][[[][]]][[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]][[]]]", true)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "[[]]][[[]][][[[][[[]][][][[[[[]][[[[]]]]", true)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[][]]]", true)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "[[[]][]][[[[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[]]][[[[]", true)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "[[[[]]][[][][[[]][[[]]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]", true)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "[[[[]]][[][[[[][]][[[[]]][[][[[[]]]]][]]][]", true)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "[[[][[]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "[[[[[]]][]]][[[][]]][[]]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]][[[]]][]]][[[]]][[]", true)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "[[][]][[[[[[]]][[[]][][]]][]]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]", true)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "[[[[]][[][]", true)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "[[[[]]]][][][][[][]]][[[][]][[[]][[[]]]][[[]]][[]]]", true)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "[[]]]][[[[[[[]][[[]][][]][[[]]]][[]][][][][[][]][]][[]]][", true)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "[[]]][[[]]]", true)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "[[]]][]", true)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "[]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "[[[]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][][[][[]]]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "]][[][]][[[[[[[]]][[[][][][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][][]]][[[]][[[", true)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "[[[][]]][[[][[[[[[]]]][[]]]][[][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "[[[]][[[]]]]][[[[[[", true)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[[]][[[[[[]]]][][][][[][]]][[[][]][[]]][]]]][[[]]]][]", true)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "[[[]][[[]]]]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[][[[[[[[][[[]][][]]]]]]", true)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "[[]][][[[][]]][][[][]]", true)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "[[[]][[[]][][]][[[]]]][][][][][[[][]]][[[][]][][]]]", true)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "[[[]][[[]]][][]][[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[][]]][[[]]]", true)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "[[[]][[[]][][]][[[][[[]][[[]][][]][[[][[[][][][][[][]]][[[][]][[]]][[[][][][][[][[[]]]][[[[[[[]][[[]][][[]][[[]]]][]][][][][[][]][]][[]]][[[[]][[[]]]]][[[[[[][[[[]][[[]]]]]]][[[][]][[]]", true)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "[[][[[]][[[]][][]][[[]]]][][][][][[][]]][[[[][]][[]]]][[[]][][]]", true)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "[[]]][[[[[[]][[[]][[[]]]][[[[[[][[[[]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[[][]][[]]]]]]]]]", true)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "[[][]][[[[[[[][[[]]]][[[[[[][[[[]][[[]]]]][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][]]]", true)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "[][[[[[[]]]][[]]]][][][][[]]", true)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "[[[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]][[[]]][]]][[[]]][[]]", true)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "[[[]][[[]][][][][][][[][]]", true)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "[[[]][]][][][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[]][[[]]]][[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "[[[]]]]][[[[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]][[]]][]][[]]][]][[[[[]]]", true)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "[[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]]", true)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "]][[[]]]][[[[[[][[[[][][[[]]]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "[[][]][[[[[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][]][[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[]]]][]]", true)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "[[[[[[[]]][[[]]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "[[[]]][[][]][][]][[]", true)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "[][[[]]", true)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "[[[]][[[[]][[[]][][]][[[]]]][][][][][[[][]]][[[][]][][]]]][][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[]][[][[]][[[[[[[]]][[[", true)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[[][[[]][[[]][][]][[[]]]][][][][][[][]]][[[[][]][[]]]][[[]][][]][][]][[[[]]][[][[[[][]]]][]]", true)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "]][[[]]]][[[[[[][[[[][[[[[]]][[][]][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][]][[[]]]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "[[[]][[[][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "[[[[]]][[][]][[[[[[][]]][[[][[[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "[[[][]][][[][]][]]][[]][]][[[[[]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]", true)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]][[]]][]][[]]][]][[[[[]]][[]][[[]][][]]", true)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "[[[[[]]]]][[[[[]]][]][[[[][]][[[][[[]", true)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "[[[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]]][[[]]][]]][[[]]][[]]", true)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "[[[]]]]][[[[[[][[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "[[]]][[[[[][]][[[[[[]]][[[]][][]]][]]]]]]]]]", true)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "[[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][][][]][]", true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "[[[]][[[]][][]][[[]]]][][][][][[][]]][[[]", true)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "[[[]][[[]][][]][][[[[[[][[[][]][][[][]]][[[][]][[]]]]][[[][[[[]]]][[]]]][][][[]][[[]]]][][][][][[][]]][[[][]][][]]]", true)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "[[[]][[[]][][][][[[][[]]]][[[[[]][][[[[[[]]]][[]]]][][][[]]]]]", true)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "]][[][]][[[[[]][[[]][[[]][][]][[][]]]][][][][[][][]][[[[][]][][[][]]][[[][]][[]]]]][[", true)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "[[[]]][[][]][[[[[[[]]][[[][][][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][][]]][[[]][[[]]][[[[[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "[[[[[]]][[[]", true)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]][[[]][[[]][][]][[[]]]][][][][][[][]]][[[]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]][[]]][]][[]]][]][[[[[]]][[]][[[]][][]]", true)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "[[]]][[[][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][]]]]]", true)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "]][[[]]]][[[[[[][[[[[]][[[]]]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "[[[[[[]]]][][][][[][][][][[[][]][[]]]][[[[]]][]", true)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "[[[]][][][[[[[[]]]][[]]]][][][[]][]][[[]]]", true)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "[[][[[]][][][[[[[]]]]", true)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "[[[]][[[]][][]][][[[[[[][[[][][[[[]][[[[[[[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]]]]]]]]]]]]]][][][][[][][]][[[][]][[]]]][][[][]]][[[][]][[]]][[[[]]]][[]]]][][][[]][[[]]]][][][][][[][]]][[[][]][][]]]", true)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "]][[][][][[[[[[[[][]][][[][]]][[[][[[[[[[[[[]]][[[]]][[[]]][[[]]]]][[[[[[][[[[]][[[]]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]][[]][[]]][", true)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "[[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]", true)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "[[[[]]]]][[[[[[][[[[]][[[]]]][[[[]][[[[]", true)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "[[]][][[[][][[][]]", true)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "[[[]][[[]]]]][[[][[[][[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "[[[[]][]][][[]][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]]", true)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "[[[[]]]][][][][[][[]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "[[[[]][]][][[][]][][[[]][]][]]][][[[]][[[]]][][]][[[]]]][]]][[]]][[]]", true)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[[[[]]]]][[[[[]]][]][[[[[][[]]]", true)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "[[[]]]]][[[[[[][[[]][]][][[][]][][[[]][]][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][]]]", true)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "[[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][[[][]]]][]][[]]][]][[[[[]]]", true)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]]][]]][[[]][][]][][[]]]][][][][[][]]][[[][][[[][]][][[][]][][][[][]][[]]][]][[]]][]][[[[[]]]", true)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "]][[][]][[[[[]][[[][[[[]]]][[[]]]][][][[[]][[[", true)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "[][[[[[[]]]][[]]][][][][][]]", true)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "]][[][]][[[[[]]][[[[][[[[[[]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][]]]", true)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "[[]]][[[][[[]][[[]]]]][[[[[[][[[[]][[[]]]]]]", true)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "[[[][]][][[][]]][]][[[]]][[][]][][[[][]][[]]][[][[[[[]][][[[]][[[]]][][]][[[]]]][][][][[][[[[]]][[][]]][[][]][[[][[[][]]][[]]]]][[[][]][[]]][]", true)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "]][[][]][[[[[[[[][]][][[]]][", true)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "[[[][]]][[[][[[[[[]]]][[]]]][[][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[[]][[[]]]][[[[[[[]]]][[]]]", true)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "[]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]][[][]][[[[[[]]][[[]][][]]][]]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]][[[[[[[][]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "[[][[[[]]]][[[[[[][[[[]][]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[[[]]]]", true)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "[][[[[[[][[[][]][][[][]]][[[][]][[]]]]][[[][[[[]]]][[]]", true)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "[[[[][]]]][[[]", true)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "[[[]][[[][][[][]][][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "[[]]]][[[[[[]][[[]]][[[][[[][[[[]]][[]]][[][]][[[[[]]][[[]][[][[]][[[[[[[[[[[[]]][[[[]]]]][]][[[[[[[][]][][[][]]]][[][]][[[[[]][[[]][[[]][][[[[]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]]][[[]]]][][][[[[][]][][[][]]][[[][]][[]]][[][]][[]]][]]]][[[]", true)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "[[][]][[[[[[]]][[[]][][]]][[[][[[]][][][[[[[]]]]]]]", true)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "[[[[]]]][][][][[][][]][[[][]][[[][]]][[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]][[]]]", true)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "[[[[]]][[][][][[[[[[[[][]][][[][]]][[[][[[[[[[[[[]]][[[]]][[[]]][[[]]]]][[[[[[][[[[]][[[]]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]][[]][[]]][", true)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "[[[]]]][[]][[[[[[][[[[[]", true)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]]", true)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "[[[[[[]]]][][][][[][][][][[[][]][[]][[[[]]]]][[[[[[][[[[]][[[]]]][[[[]][[[[]]][[[[]]][]", true)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]]", true)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "[[][]]][]]", true)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "[[][[[[[[]]]]]", true)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "[[[[[[[]]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]]", true)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "[[[[]]][]][[]][]]][[[[[[[]]][[[[][]][[[[[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "[[][]][[]][]][[[[[[[]]][[[[]]]", true)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "[[[]]]]][[[[[[][[[]][]][][[][]][][[[]][]][[[]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[]]]][][][][[][][]][[[][]][[[][]]][[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]][[]]]][]]][[]]]", true)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "[[][]][[[]]][[][]][[[[[[[]]][[[][][][[[[[[[[][]][][[][[[[[]][[[]]]][][[[[]][[[]]]][][][]]][[[]][[[]]][[[[[[][[[[]][[[]]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "[[[[[[]]][]", true)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "[[[[]]][[][[[[]][[[]]]][[[[[[][[[[]][[[]]]]]][[[[[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "[[[]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][][][[][]]][[[]][]][[]]]", true)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "[[[][[[[][[[]]]][[[[[]][[[]]]]", true)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "[[[[]]][[][[[[][[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]]]][]", true)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "[[[[[][[[[][[[]]][]]]", true)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "[[[[]]][[][]][[[[[[[[[[[[]]][[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]][[[]]]]][[[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]][[[[[[[[[]]]][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]]]", true)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "[[[[[[[]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[[[[[[[]][[]]][[[[[][]][[[[[[]]][[[]][][]]][]]]]]]]]]][[[]]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][][]]][[]]]", true)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "[[[[][[[][]][][[][]]][[[][]][[]]]]]][[[]", true)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "]][[]][]][[]]][[[]][[[[", true)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "[[[[][[[][]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]]]]]][[[]", true)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "[[][[[[[[]]]]]][[]]]][[][]][[[[[[[[][]][[][[][]]][[[][]][[]]][[]][][]]", true)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "[[[][][[[]][][]][[[]]]]][[][]][[[[[]]]][[[]][[]]]", true)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "[[[]][][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "[[][[[[]]]][[[[[[][[[[]][]]][[]][]][]][[][]][[[[[[[]]][[[][]][[[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][][[]][[[[]][[[[[[[]]][[[[[]]]][[[[]]][[][[[[]]]]][]", true)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]][]][[[[[[]]][[][[[[][[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]]]][]]", true)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "]][[[][[[[[]]][[][]][[[[[[[[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][]]]][[[[[[][[[[][][[[]]]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "[[[][]][][[][]]]][[][]][[[[[]][[[]][[[][[]]][[[][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][]]]]]][][[[[]]]][[[]]]][][][[[[][]][][[][]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][[[[][]][[]]][[][]][[]]][]", true)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "[[[]]][[[[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]][[[]]][[[[]", true)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "[[[]][[[[[]][[[]]]]]][[]][][]][[[]]]][][][][][[][]]][[[]", true)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][][[]]]][][[]]][[[[[[[]]][[][]][[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "[[]][[[[[[[][[[][][[[]][][]][[[]]]]][[][]][[[[[]]]][[[]][[]]]", true)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "[[[[[]]][]]][][][]]][[]]]", true)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "[][[[]]][[[]", true)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "]][[][][[[[[][[[][]]][][[][]]][[[][]][[]]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][]][][[[][[]][[]]][", true)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "[[[]][[[]][][]][[[]]]]][][][][][[][]]][[[]][]][[]]]", true)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "[[]]][[[]]]]]", true)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "]][[[][[[[[[]][]][][[][]][][[[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]]]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[][[]]][[[", true)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "[[][][[]]][[[]]][[[[[]]]", true)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "[[[]][[[]][[[]]]][[[[[[][[[[[[]][[[]]]][[[[[[][[[[]][[[]]]][]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "[[[][[[[]][[[[][[[[]][[[]]]][[]]]]", true)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "[[]]][[[]]]]][[]]]][[[[[[[]][[[]][][]][[[]]]][[]][][][][[][]][]][[]]][", true)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "[[[]]][[][]][][[[[[[[[[[]]][[][]][[[[[[[[[[[[]]][[[[]]]]]][]]][[[]][][]][][[]]]][][][[[]]][[[]]]]][[]]]][[[[[[[]][[[]][][]][[[]]]][[]][][][][[][]][]][[]]][][[][]]][[[][][[[][]][][[][]][][][[][]][[]]][]][[]]][]][[[[[]]][][]][[]]][[]", true)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "[[[[[[[[]]]][[[]]][[[]]][][]][[[]]]][][][]][[][]]][[[][]]][[]]]]", true)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "[[][]][[[[[[]]][[[]][][]]][[[][[[]][][][[[][[]]]]]]]", true)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "[[[]][[[[[[[]", true)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[[][[[[][]]][[[]][[[]]]][[[[[[]]]]][]", true)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "[[[]]][[[][]]][[]]][[[[]]", true)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "[[[[[][[[]][][]]][]][][[]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "[[[]][[[]][][]][[[]]]][][][][][[][]]][[[]]][]][[]]]", true)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "]][[[]]][[][]][][[]][[]][]][[]]][[[[][]][[]]][[][[[", true)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "[[]][[][][][[[[[[[[][]][][[][]]][[[][[]][][]][[[]][[[[]", true)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "[[[]][[[][][[][]][][[[][]]][[[[]][[[]][][]][[[]]]][][][][][[][]]][[[][]]]", true)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[[][[[]][[[]][][]][[[]]]][][]][[]][]]][[[[[[[]]][[[][][][[][]]][[[[][]][[]]]][[[]][][]][][]][[[[]]][[][[[[][]]]][]]", true)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "]]][[][]][[[[[]]][[[", true)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]]]][[[[[[][[[[]][[[[]]]][[[[[[][[[]][]][][[][]][][[[]][]][[]]][][[[]][[[]]][][]][[[]]]][][[][][[][]]][[[][]]][[]]][[[[]][[[]]]][[[[[[]]][[[[]]]]][]", true)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "[[[]][[[]]]]][[[[[[][[[[]][[[][][[[[[][]][[[[]]]]]", true)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "[[[]][[[[]]][[]]][[][]][[[[[]]][[[]][[[[]][[[[[[[[[[[[]]][[[[]]]]][][[][[]]]][[[]][][]][[[]]]]][[][]][[[[[]]][[[][][[[[][]]][[[][[[[[[]]]][[]]]][[][[[]][[[]][][]][[[][[]]]][[[[[]][][[]]]][][][[]]]]]][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][][]][[[[[[]]][][[][]]][[[][]][[]]]][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "[[]]][[[[[[][[[[][[[]]][]]][[]]]]", true)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "[[[][]][][[][]]]][[][]][[[[[]][[[]][[[][[]]][[[][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][]]]]]][][[[[]]]][[[]]]][][][[[[][]][][[[][]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]]][[[]]][]][[]]][[[[][]][[]]][[][]][[]]][]", true)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "[[[]][]][][[][]][][[[]][]][[]]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "[[][]][[[]]][[][]][[[[[[[]]][[[]][[][[[[[[]][[[]]][[[[[[][[[[]][[[]]]][[[[[[]]]", true)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "[[[[]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]]][[[]][][[[[]][[[]]]][]", true)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "[[[[]]][[][]][[[[[[[[[[[[]]][[[[[[[[[[[[[[]]][[[]]][[[]]][][]][[[]][[[]]]]][[[[]][]][][[][]][][[[]][]]][[]]][][[[]][[[]]][][]][[[]]]][][][][[][]]][[[][]]][[]]][[]][[[[[[[[[]]][[]]]][[[[[[[]][[[]][][]][[[]]]][]][][][][[][]][]][[]]][][][][]][[][]]][[[][]]][[]]]][]]][][[][]]]][[]]]]", true)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "[[[]][[[]][][]][[[]]]]][][][][][[][]]][[[[[]]][][[[]][]][[]]]", true)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "[[][]][[[[[[][]][[[]][][]][]]]", true)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "][][[][]]][[[][]][[]]][[", true)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "[[]]][[[[[][]][[[[[[[[[][]][][[]]]][[[]]]][][][[[[][]][][[][]]][[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][[]][][]][[[][]][[]]][[][]][[]]][]]]][[[]][][]]][]]]]]]]]]", true)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "[[][]][[[[][[[[[[]]][]]]", true)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "[[[]][[[]][][]][[[]]]][][][][[][]]][[[][[[[][[[][]][][[][]]][[[][]][[]]]]][[[[][[[]][[[]][][]][[[]]]][]][][[][]]][[[[][]][[]]]][[[]][][]][][]][[[[]]][[][[[[][]]]][]]", true)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "[[[[[][]][][][]][]", true)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "[[[]][[[][]][[[[[]]][[][][[][]]][[[][]]][[]]]", true)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "[]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][][]][][[]][[[]]]][][[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "[]][]][[][]][[[[[[[[][]][][[][]]][[[][[]][[]]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]", true)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "[[]]]][[[[]][[][]][[[[[[[[[[]]]][[[[][]][][[][]]][[[][[]][[]]][[]", true)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "[[[[]][[]][[]][]][[[[[[[]][[[[[[]]][[][]][[[[[[[[]]][[][[[[][[[][]][][[][]][]]][[]][]][[[]][[[]][][]][[[]]]]][[][]][[[[[]]]][[[][][][][[][]]][[[][]][[]]]][[[[[[][]][[]]][]]]][][]][[[]]]][][[[[]][[[[[[[[[]]][[[]]][[[]]][][]][[[]]]][[][][]][[][]]][[[][]]][[]]]][]][[[[]]][[][[[[][]][[[[]]][[][[[[]]]]][]]][]]][][]][][[[[][[[[]]]][][][][[][][]][[[][]][[]]][[]]][[[[]][][]][[[]]]][][][][[][]]][[[][]][[]]][]][[[[[]]]", true)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "[[[[[][]][]][[][][][[[[[[[[][]][][[][]]][[[][[]][[]][]]]]", true)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "[[[][]][][[][[][]]][[[[]][[][]]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[]][[][]][[[[[[]]][[[]][][]]][]]][[][[[[]]]][[[[[[][[[[]]][[[]]]]]]]][[[[[[[][]][[][]][[[[[[[][]][][[]][[[[[]][[[]]]][][[[[]][[[]]]][][[[]]][[[[[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]]][[][]][[[[[[[[[]][[[]]]][][[]][][]][[[[]][]][[]]]]][[][[[][]]][[]]][]", true)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "[[[[]]][]][[]][[[[[]]]][][][][[][]]][[[][]][[[]][[[]]]][[[]]][[]]]]]][[[[[[[]]][[[[][]][[[[[]]][[[][[[]]]]", true)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, "[[][[[[[[]]]]][[]]]][[][]][[[[[[[[][]][][[][]]][[[][]][[]]][[]][][]][[[]][[[]][[[]]]][[[[[[][[[[[[]][[[]]]][[[[[[][[[[]][[[]]]][]][[[]]]][[][]][[[[[]]][[[[]]][][][[][]]][[[][]][[]]]", true)
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
	check(t, 1007, "[[[]][[[]][][]][[[[][][][[][]]][[[]][]][[]]]", true)
	if !t.Failed() { println("ok 1007 HEP_OK_TOKEN") }
	check(t, 1008, "[[][]][[[[[[[][[[[[[]]]][[][]]][[][]][[[[[[[][]][][[][][[[[[[]]]][[]]][][][][][]][]]][[[][[]][][]][]]]", true)
	if !t.Failed() { println("ok 1008 HEP_OK_TOKEN") }
	check(t, 1009, "[[[[]]][[[[[[[]]]][[[[]][[][]][[[[[[[[][]][][[][[[]][[[]]]][[[]]][]]][[[]]][[]]]", true)
	if !t.Failed() { println("ok 1009 HEP_OK_TOKEN") }
}
