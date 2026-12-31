package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s, chars, wantResult string, wantPalindrome bool) {
	t.Helper()
	gotResult, gotPalindrome := ReverseDelete(s, chars)
	if gotResult != wantResult || gotPalindrome != wantPalindrome {
		t.Fatalf("case %d: ReverseDelete(%q, %q) = (%q, %t), expected (%q, %t)",
			c, s, chars, gotResult, gotPalindrome, wantResult, wantPalindrome)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "abcde", "ae", "bcd", false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "abcdef", "b", "acdef", false)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "abcdedcba", "ab", "cdedc", true)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "dwik", "w", "dik", false)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "a", "a", "", true)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "abcdedcba", "", "abcdedcba", true)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "abcdedcba", "v", "abcdedcba", true)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "vabba", "v", "abba", true)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "mamma", "mia", "", true)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "racecar", "ace", "rr", true)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "level", "ve", "ll", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "noon", "on", "", true)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "abcba", "bc", "aa", true)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "kayak", "ka", "y", true)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "deified", "de", "ifi", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "radar", "ad", "rr", true)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "tenet", "ne", "tt", true)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "reviver", "er", "viv", true)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "refer", "fe", "rr", true)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "non", "on", "", true)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "abcba", "ne", "abcba", true)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "radar", "a", "rdr", true)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "vee", "ve", "", true)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "ave", "ve", "a", true)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "level", "ave", "ll", true)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "ve", "ve", "", true)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "er", "ervee", "", true)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "bc", "ervee", "bc", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "noon", "ve", "noon", true)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "ve", "v", "e", true)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "", "ve", "", true)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "deified", "ne", "difid", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "WqHkuRXIf", "WqHkuRXIf", "", true)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "ervee", "vrefere", "", true)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "vnonrefere", "ve", "nonrfr", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "nooon", "noon", "", true)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "vrevivere", "ve", "rir", true)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "racecar", "racecar", "", true)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "ratcetenetcar", "racetenetcar", "", true)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "deified", "deifiedracecar", "", true)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "vnonrefere", "v", "nonrefere", false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "er", "e", "r", true)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "noonoa", "noona", "", true)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "ve", "WqHkuRXIf", "ve", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "racetenetcar", "racetenetcar", "", true)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "", "e", "", true)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "tenet", "tenet", "", true)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "vreviveere", "vrevivere", "", true)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "tenet", "radar", "tenet", true)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "racecar", "deace", "rr", true)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "refer", "er", "f", true)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "racecar", "vrevivere", "acca", true)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "dei", "deified", "", true)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "re", "rer", "", true)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "vnonvreviveererefere", "v", "nonreieererefere", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "accce", "acce", "", true)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "vnoone", "v", "noone", false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "deifiedve", "deified", "v", true)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "noner", "ervee", "non", true)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "refer", "vfe", "rr", true)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "refer", "vnonvreviveererefere", "", true)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "deifeied", "deified", "", true)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "racet", "racetenetcar", "", true)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "abcba", "abcba", "", true)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "radar", "", "radar", true)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "refer", "refer", "", true)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "", "", "", true)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "vnoone", "xUJIA", "vnoone", false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "onooon", "nooon", "", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "tdetenet", "tenet", "d", true)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "ve", "WqHXIf", "ve", false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "dveeifieacced", "dveeified", "acc", false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "tenetvnonvreviveererefere", "tenet", "vovrvivrrfr", false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "dedi", "e", "ddi", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "dedi", "dedi", "", true)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "r", "reviver", "", true)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "referr", "refer", "", true)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "kaonyak", "kayak", "on", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "radarr", "radar", "", true)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "tdetenet", "ve", "tdtnt", false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "reviver", "de", "rvivr", true)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "radarr", "radarr", "", true)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "non", "non", "", true)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "raderveenar", "deifiedracecara", "vn", false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "dei", "ne", "di", false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "racetenvfeetcar", "racetenettcar", "vf", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "ne", "", "ne", false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "avreviveerebcba", "bc", "avreviveerea", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "erve", "ervee", "", true)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "noxUJIAn", "non", "xUJIA", false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "racecar", "ne", "raccar", true)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "vffe", "vfe", "", true)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "bc", "bc", "", true)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "e", "ee", "", true)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "none", "vfe", "non", true)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "vnonreeferrer", "v", "nonreeferrer", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "onooon", "onooon", "", true)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "raderveenar", "raderveenar", "", true)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "ve", "eve", "", true)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "nonnon", "nonnon", "", true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "raderveenar", "ve", "radrnar", false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "vee", "vee", "", true)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "lelvel", "ave", "lll", true)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "vededie", "vee", "ddi", false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "raceetenvfeetcar", "", "raceetenvfeetcar", false)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "refer", "fee", "rr", true)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "acreferrcce", "accce", "rfrr", false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "racetenvftcar", "noxUJIAn", "racetevftcar", false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "dde", "deified", "", true)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "racecar", "aei", "rccr", true)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "kayak", "xyz", "kaak", true)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "madam", "ab", "mdm", true)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "rotator", "z", "rotator", true)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "tattarrattat", "bcdfghjklmnpqvwxyz", "tattarrattat", true)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "abcedeba", "aceb", "d", true)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "level", "ev", "ll", true)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "racecar", "a", "rcecr", true)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "rotator", "t", "roaor", true)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "asymmetrical", "lme", "asytrica", false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "asymmetr", "asymmetrical", "", true)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "mmadam", "ab", "mmdm", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "lme", "lme", "", true)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "aceb", "lme", "acb", false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "kayak", "lme", "kayak", true)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "racecaeir", "racecaeir", "", true)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "abcedeba", "abcedeba", "", true)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "t", "t", "", true)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "xyz", "xyz", "", true)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "racecar", "raccecar", "", true)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "racecaeir", "t", "racecaeir", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "kkayk", "xyz", "kkak", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "mmadadm", "mmaadam", "", true)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "kayakaceb", "abcedeba", "kyk", true)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "mmadadm", "dmmaadam", "", true)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "racecaeir", "racmadamecaeir", "", true)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "lme", "a", "lme", false)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "mmadadm", "bcdfghjklmnpqvwxyz", "aa", true)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "rotator", "asymmetr", "oo", true)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "kayak", "ev", "kayak", true)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "madam", "aab", "mdm", true)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "racecaeir", "ev", "raccair", false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "mmadaaeim", "dmmaadam", "ei", false)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "aab", "asymmetrical", "b", true)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "kayak", "racmadamecaeir", "kyk", true)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "ammadadm", "mmadadm", "", true)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "asymmetrical", "lmme", "asytrica", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "kayakasymmetr", "kayak", "smmetr", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "t", "xxyz", "t", true)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "aei", "mmaadam", "ei", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "bcdfghjklmnpqvqwxyz", "mmadadm", "bcfghjklnpqvqwxyz", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "bcdfghraccecarjklmnpqvkkaykwxyz", "bcdfghjklmnpqvwxyz", "raeara", false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "adm", "mmaadam", "", true)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "madbcdfghraccecarjklmnpqvkkaykwxyzam", "madam", "bcfghrccecrjklnpqvkkykwxyz", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "kaadmyak", "xyz", "kaadmak", false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "aceb", "aceb", "", true)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "rotrator", "rotrator", "", true)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "bcdfghjklmnpqvwxyz", "ev", "bcdfghjklmnpqwxyz", false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "ab", "ab", "", true)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "bcdfghjklmnpqvqwxyz", "bcdfghjklmnpqvqwxyz", "", true)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "tattarrattat", "xxyz", "tattarrattat", true)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "racecar", "", "racecar", true)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "elevelv", "ev", "ll", true)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "ev", "ev", "", true)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "racecaeir", "rotator", "cecei", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "mmaadam", "mdam", "", true)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "asymmetrical", "bcdfghraccecarjklmnpqvkkaykwxyz", "sti", false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "kayakaceb", "", "kayakaceb", false)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "rotrator", "ab", "rotrtor", true)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "elevzelv", "emadbcdfghraccecarjklmnpqvkkaykwxyzamv", "", true)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "racecar", "racecear", "", true)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "mmaddadm", "mmadadm", "", true)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "tattarrattat", "mdam", "tttrrttt", true)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "madbcdfghraccecarjklmnpqvkkaykwxyzam", "maraceceardam", "bfghjklnpqvkkykwxyz", false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "madam", "acebb", "mdm", true)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "bcdfghjklmnpqvqwxyz", "eacebbv", "dfghjklmnpqqwxyz", false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "lme", "xyz", "lme", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "tattarrattat", "mddmam", "tttrrttt", true)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "ammadadme", "ev", "ammadadm", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "t", "xadmxzyz", "t", true)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "rotator", "racecear", "otto", true)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "kaadmyak", "kaadmyak", "", true)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "abcedeba", "a", "bcedeb", false)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "bcdfqvwxyz", "bcdfghjklmnpqvwxyz", "", true)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "madam", "elevzelv", "madam", true)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "abceadmdeba", "abceadmdeba", "", true)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "mmadadm", "mmadadm", "", true)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "kayak", "lmxxyz", "kaak", true)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "abctattarrattatedeba", "abcedeba", "tttrrttt", true)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "racecaeir", "xadmxzyz", "rceceir", false)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "kayaak", "lmemmadam", "kyk", true)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "ammadadm", "madam", "", true)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "kayakaceb", "mmadadm", "kykceb", false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "asymmetrical", "l", "asymmetrica", false)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "mmadadm", "rotrator", "mmddm", false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "bcdfghraccecarjklmmnpqvkkaykwxyz", "bcdfghraccecarjklmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "maraceceardam", "racecear", "mdm", true)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "asymmetrical", "asymmetrical", "", true)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "bcdfghjklmnpqvqwxyz", "bcdfghjklmnpqvqwxz", "y", true)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "tattarrattaasymmetricalt", "xxyz", "tattarrattaasmmetricalt", false)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "xadmxzyz", "lmemmadam", "xxzyz", false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "dmmaaeacebbvdam", "mmadaaeim", "cbbv", false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "raceccear", "racecear", "", true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "raccecar", "a", "rccecr", false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "asymmetr", "asymmetr", "", true)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "aab", "racecarab", "", true)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "kkayk", "tattarrattat", "kkyk", false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "racecaeir", "racmadameceaeir", "", true)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "kayak", "lmemmadam", "kyk", true)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "bcdfghraccecakrjklmnpqvkkaykwxyz", "adm", "bcfghrcceckrjklnpqvkkykwxyz", false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "elevzelv", "xxyz", "elevelv", false)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "bcdfghraccecarjklmmnpqvkkaykwxyz", "mdam", "bcfghrccecrjklnpqvkkykwxyz", false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "mddmam", "bcdfghjklmnpqasymmetricalvwxyz", "", true)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "bcdfqvwxyz", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "teacebbvattarrraattat", "tattarraattat", "ecebbv", false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "maraceceardam", "maraceceaarda", "", true)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "xylmxxyzz", "lme", "xyxxyzz", false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "asytr", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "s", true)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "madbcdfghraccecarjklmnpqvkkkaykwxyzam", "madam", "bcfghrccecrjklnpqvkkkykwxyz", false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "bcdfghraccecarjklmanpqvkkaykwxyzxyz", "bcdfghraccecarjklmnpqvkkaykwxyzxyz", "", true)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "racecaeir", "", "racecaeir", false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "asymmetrical", "teacebbvattarrraattat", "symmil", false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "xxyz", "abcedeba", "xxyz", false)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "ammadadm", "maraceceaarda", "", true)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "racaecaeir", "racmadameceaeir", "", true)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "asytrmmadam", "ab", "sytrmmdm", false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "rotrator", "kayaak", "rotrtor", true)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "rotrr", "rotraatasymmetrr", "", true)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "racecear", "bcdfghraccecarjklmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "tattarrakayakasymmetrttat", "bcdfghcccjlnpqvwxz", false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "racmadameceaeabcedebair", "racmadameceaeir", "bb", true)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "tattarrattat", "bcdfghjlmnpqvwxyz", "tattarrattat", true)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "abcedebaxxyzxadmxzyz", "abcedebaxadmxzyz", "", true)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "abcedebaxxyzxadmxzyz", "racmadameceaeir", "bbxxyzxxzyz", false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "eccecar", "madbcdfghraccecarjklmnpqvkkkaykwxyzam", "", true)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "asymmetr", "mdam", "syetr", false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "lmxxyz", "bcdfghjklmnpqvqwxz", "y", true)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "t", "tt", "", true)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "tattarrammaddadmttat", "tattarrattat", "mmdddm", false)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "asymmetr", "aceb", "symmtr", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "kayakaceb", "abcedceba", "kyk", true)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "kaadmyak", "madbcdfghraccecarjklmnpqvkkkaykwxyzam", "", true)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "elevze", "xxyrotator", "elevze", false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "xxyz", "ab", "xxyz", false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "ammadadm", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "ledmmaadamvel", "level", "dmmaadam", false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "xadmxzyz", "bcdfghraccecarjklmnpqvkkaykwxyzxyz", "", true)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "rotat", "rotator", "", true)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "eelevze", "lmemmadam", "vz", false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "xadmxzy", "xadmxzyz", "", true)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "l", "tattarrattat", "l", true)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "ab", "lme", "ab", false)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "tattarrattammadadmat", "tattarrattat", "mmddm", false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "elevzelv", "elevzelv", "", true)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "kayakaceb", "mmadmmadadmadm", "kykceb", false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "tattarrattat", "abcedeba", "tttrrttt", true)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "mdam", "t", "mdam", false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "eteacebbvattarrraattatv", "eteacebbvattarrradmmaadamattatv", "", true)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "racmaeteacebbvattarrraattatvdebair", "racmadameceaeabcedebair", "tvtttttv", false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "kmmadaaeimk", "xyz", "kmmadaaeimk", false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "mmaddadm", "eteacebbvattarrradmmaadamattatv", "", true)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "lmme", "mamadadm", "le", false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "asymttical", "asymttical", "", true)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "eelevzelv", "eelevzelv", "", true)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "racmadameceaeir", "lmemmadam", "rccir", false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "racecr", "ammadaadm", "rcecr", true)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "racmadameceaeabtattarrattaasymmetricaltcedebair", "racmadameceaeir", "btttttsytltb", false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "kaadmyak", "kaadmak", "y", true)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "mmadam", "batattarrammaddadmttatb", "", true)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "mdam", "xxyz", "mdam", false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "mmaasymmetrdadkmmadaaeimk", "mmmadadm", "syetrkeik", false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "kayamamadadmk", "xyz", "kaamamadadmk", false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "asytrmmadam", "adm", "sytr", false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "ammadadm", "tattarrattartbcdfghraccdecarjklmmnpz", "", true)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "mmaadamm", "mmaadamm", "", true)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "xxydmmaaeacebbvdamz", "xxyz", "dmmaaeacebbvdam", false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "eteacebbvattarrraattatv", "eteacebbvattarrradmmaadamaelevzettatv", "", true)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "racecea", "racecear", "", true)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "kkayk", "xyracecarz", "kkk", true)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "lmem", "lmemmadam", "", true)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "asytrmmadam", "tattarrammaddadmttat", "sy", false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "dmmmmaadamam", "dmmaadam", "", true)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "racrecaeeir", "racrecaeir", "", true)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "abcedebaxadmxzyz", "mmaadam", "bceebxxzyz", false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "racecarab", "", "racecarab", false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "mdam", "ledmmaadamvel", "", true)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "aceracecarabbb", "acebb", "rr", true)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "acbcdfghjklmnpqvqwxyzeb", "aceb", "dfghjklmnpqvqwxyz", false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "raccecar", "raccecar", "", true)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "mdam", "asymttical", "d", true)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "mmadadm", "lmemmadam", "", true)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "eteacebbvattarrradmmaadamattatv", "abcedeba", "tvttrrrmmmtttv", false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "ace", "asymmetr", "c", true)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "tattrotrrarrakayakasymmetrttat", "bcdfghcccjlnpqvwxz", false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "abceadmdeba", "ev", "abcadmdba", false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "", "xxyz", "", true)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "kaadmak", "raccecar", "kdmk", false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "ammadalmxxyz", "abcedceba", "mmlmxxyz", false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "mmadadm", "mmaadadm", "", true)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "acracecare", "asymmetr", "ccc", true)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "asymmrical", "lme", "asyrica", false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "ammadalmxxyz", "kayakaceb", "mmdlmxxz", false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "asymmetrical", "lmee", "asytrica", false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "abctattrtrattatedeba", "abcedeba", "tttrtrttt", true)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "kayamkamadadmk", "xyz", "kaamkamadadmk", false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "abcedebaxxyzxadmxzyz", "tattarraattat", "bcedebxxyzxdmxzyz", false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "level", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "lmee", "lmee", "", true)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "asytrmmadam", "lmxxyz", "astrada", false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "asymmetriabcedebaxxyzxadmxzyzl", "", "asymmetriabcedebaxxyzxadmxzyzl", false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "lmee", "xyz", "lmee", false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "asymtr", "mdaxadmxzyzm", "str", false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "eelevlevelzelv", "eelevzzelv", "", true)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "rrotrator", "ammmadaadmmdam", "rrotrtor", false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "ledmmaadamvel", "ll", "edmmaadamve", false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "acebb", "kayakattceb", "", true)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "lmee", "eteacebbvattarrradmmaadamattatv", "l", true)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "abcedaeba", "tattarrattat", "bcedeb", false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "lme", "xxyrotator", "lme", false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "bcdfghjklmnpqvwxyz", "lmeeev", "bcdfghjknpqwxyz", false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "lmme", "asymtticaldadm", "e", true)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "asymdaxadmxzyzmtrmmadam", "asytrmmadam", "xxzz", false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "lmme", "abcedeba", "lmm", false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "mmadam", "madam", "", true)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "acracecare", "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv", "", true)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "racmmaddadmmadameceaeir", "racmadameceaeir", "", true)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "levevl", "ledmmaadamvel", "", true)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "tattrarrattat", "racecea", "tttttt", true)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "xxx", "xxyz", "", true)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "tattarrattat", "abcedaeba", "tttrrttt", true)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "teacebbvattarrraattat", "xyracecarz", "tbbvttttt", false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "bcdfghjklmnpqvqwxyz", "bcdfghjklmnpqvqwabxyz", "", true)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "abceadmacebdeba", "abceadmdeba", "", true)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "kkaadmyak", "madbcdfghraccecarjklmnpqvkaykwxyzam", "", true)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "xxyzlmemmadam", "abccedeba", "xxyzlmmmm", false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "kayakasymmetr", "a", "kyksymmetr", false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "mddmam", "tattarrattat", "mddmm", false)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamv", "acracecare", "mdbdfghjklmnpqvkkykwlmmxyzmv", false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "eteacebbvattarrraattabatattarrammaddadmttatbtv", "eteacebbvattarrradmmaadamattatv", "", true)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "abcezadmdeba", "rotator", "bcezdmdeb", false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "lmemmadam", "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk", "", true)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "t", "lmemmadam", "t", true)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "lme", "ledmmaadamvel", "", true)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam", "acracecare", "mdbdfghjklmnpqvkkykwlmmxyzmsytmmdm", false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "racmadameceaeabtattarrattaasymmetricaltcedebair", "racecea", "mdmbtttttsymmtiltdbi", false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "ammadaadm", "rotator", "mmddm", false)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "mddam", "asymtticaxyzl", "dd", true)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "lmme", "lme", "", true)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "asymtdticaldadm", "asyimtticaldadm", "", true)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "asyimtticaldadm", "asyimtticaldadm", "", true)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "lmee", "ledmmaadamvel", "", true)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "mamadadm", "mmaasymmetrdadkmmadaaeimk", "", true)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "asymmetriabcedebaxxyzxadmxzyzl", "asymmetriabcedebaxxyzxadmxzyzl", "", true)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "racecarab", "racecarab", "", true)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "ledmmaadamvel", "leve", "dmmaadam", false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "rotator", "rotator", "", true)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "rrotrator", "lme", "rrotrator", false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "asyimtticaldadm", "a", "syimtticlddm", false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "xxyzlmemmadam", "rotator", "xxyzlmemmdm", false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "ma", "madam", "", true)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "elevze", "xxyraceceartor", "lvz", false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "bcdfghjklmnpqvqwxyz", "emamadadmacebbv", "fghjklnpqqwxyz", false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "reteacebbvattarrradmmaadamattatvotrator", "rotrator", "eecebbvdmmdmv", false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "abcedaeba", "mfghrrjklmnpqvkkykwxyzm", false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "raceckayakaceb", "abcedceba", "rkyk", false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "mmdam", "mdam", "", true)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "mamadaeacebbv", "mmaasymmetrdadkmmadaaeimk", "cbbv", false)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "abcdeba", "abcedeba", "", true)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "adm", "tattarrammaddadmttat", "", true)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "lmem", "raceckayakaceb", "lmm", false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "xxyraceceartor", "bdfghjklmmnpqvkkkwz", false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "madbcdfghracabcdebaadmcecnarjklmnpqvkaykwxyzam", "madbcdfghracabcdebaadmbcdfghjklmnpqvwxyzcecarjklmnpqvkaykwxyzam", "", true)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "abcdeba", "racecaeir", "bdb", true)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "maeccecardmam", "acebb", "mrdmm", false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "kaadmyak", "eteacebbvattarrradmmaadamattatvkaadmyaceak", "", true)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "asymmetr", "lmxxyz", "asetr", false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "ammadalmxxyz", "abcedcracmadameceaeabtattarrattaasymmetricaltcedebaira", "xxz", false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam", "mmaadam", "bcecrceceebtttrrttsyetricltceebir", false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "mddmamyz", "xyz", "mddmam", false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "tattrarrattat", "xymxxyzz", "tattrarrattat", false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "ammadalmxxyz", "ammadalmxxyz", "", true)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "asytrmmadam", "asytrmmadam", "", true)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "madbcdfghraccecarjklmnpqvkkkaykwxyzam", "y", "madbcdfghraccecarjklmnpqvkkkakwxzam", false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "elerotratore", "tattarrattammadadmat", "eleooe", false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "racmadameceaeabtattarrattaasymmetricaltcedebair", "racmadameceaeabtattarrattaasymmetricaltcedebair", "", true)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "racecar", "asymmrical", "e", true)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "lme", "xadmxzyz", "le", false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "asymmmetr", "asymmetr", "", true)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairam", "mmaadaabcedcracmadameceaeabtattarrattaasymmetricaltcedebairasymmetram", "", true)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "abctattrtrattatedeba", "tt", "abcarraaedeba", false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "bcdfghjklmnpqvqwxyz", "batattarrammaddadmttatb", "cfghjklnpqvqwxyz", false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "mddam", "bcdfghjlmnpqvwxyz", "a", true)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "racecar", "rtattarrattaasymmetricaltacecear", "", true)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "tattrarrattat", "racecekayakaceb", "tttttt", true)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "adm", "tattarrammaddadmtatat", "", true)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "xylmxxyzz", "lmme", "xyxxyzz", false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "ledmmaadamvel", "racecekayakaceb", "ldmmdmvl", false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "eelevzzelv", "rtattarrattaasymmetricaltacecear", "vzzv", true)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "bcdfghraccecarjklmnpqvkkaykwxyzxyz", "dmmaadam", "bcfghrccecrjklnpqvkkykwxyzxyz", false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "ammadadm", "maraceceaardra", "", true)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "kaadmak", "bcfghrccecrjlnpqvywxyzbceeb", false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "eelevlevelzelv", "racecr", "lvlvlzlv", false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "mmadmmadadmadm", "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "", true)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "ll", "ev", "ll", true)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "teacebbvattarrraattat", "elevze", "tacbbattarrraattat", false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "rrotrator", "rrotrator", "", true)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "ll", "vev", "ll", true)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "emamadadmacebbv", "elelvze", "mamadadmacbb", false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "kkaadmyak", "xyz", "kkaadmak", false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "tattarrattaasymmetricalt", "tattarrattaasymmetricalt", "", true)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "lmacebraccecarbe", "lme", "acbracccarb", false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "mmlme", "mlme", "", true)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "rotrr", "aa", "rotrr", false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "kaayakasymmetr", "kayakasymmetr", "", true)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "xylmxxyzzz", "xylmxxyzz", "", true)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "kkakyk", "kkayk", "", true)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "abcezadmdeba", "adm", "bcezeb", false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "ma", "lmxxyz", "a", true)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "eteacebbvattarrraattatv", "eteacebbvattarrmaadamattatv", "", true)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "bcdfghjklmnpqvqwxz", "bcdfghjklmnpqvqwxyz", "", true)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "ical", "asymmettrical", "", true)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "kayakattceb", "acebbb", "kyktt", false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "asymtdticaldadm", "rotat", "symdiclddm", false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "arelerotratoresymmetr", "asymmetr", "loo", false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "ev", "evlmacebraccecarbe", "", true)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "aa", "tttrrttrtbcdfghrccecrjklmmnpqvkkykwxyz", false)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "abcedeceba", "abcedceba", "", true)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "rotatr", "rotar", "", true)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "mmaddadm", "abcezadmdeba", "", true)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "lmee", "raceecarab", "lm", false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "kkaykmddmam", "eabcedcebav", "kkykmmm", false)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "bcdfghraccecarjklmnpaqvkkaykwxyz", "bcdfghraccecarjklmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "t", "", "t", true)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "asymtdticaldadm", "asymtdtticaldadm", "", true)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "lmmlmeme", "lme", "", true)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "rotraatasymmetrr", "abcedcracmadamece", "ottsyt", false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "tattkaayakasymmetrarrattat", "abcedeba", "tttkyksymmtrrrttt", false)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "kayakasymmetr", "kayaammadadmk", "setr", false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "kkaakdmyak", "bcdfghraccecarjklmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz", "abcedebaxxyzxadmxzyz", "fghrrjklnpqvkkkw", false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "teacebbvattarrraattat", "teacebbvattarrraattat", "", true)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "eteacebbvattarrraattatv", "eteacebbvkaadmyakattarrradmmaadamv", "", true)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "abdcedeba", "abcedeba", "", true)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "lmeacebe", "asymmetrical", "b", true)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "asymmetr", "asymmetrtattarrattaasymmetricaltacecearriabcedebaxxyzxadmxzyzl", "", true)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "kaadmadmyak", "eteacebbvattarrradmmaadamattatvkaadmyaceak", "", true)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "t", "xxxyz", "t", true)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "mddmam", "atattarrattat", "mddmm", false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "raacecar", "racecar", "", true)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "abcedceba", "abcedceba", "", true)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "kaadmadmyak", "asymmetr", "kddk", true)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "dmmaaelerotratoreadam", "dmmaaelerotratoreadam", "", true)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "abcedeba", "rrotratracecarabor", "d", true)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "raccecar", "bcdfghraccecarjklmmnpqvkkaykwx", "", true)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "mrrotratormaadam", "lmxxyz", "rrotratoraada", false)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "raceckayakaceb", "asymdaxadmxzyzmtrmmadam", "ceckkceb", false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk", "kayaamadbcdfghraccecarjklmnpqvkkkaykwxyzamk", "", true)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "elerotratore", "abcedebaxadmxzyz", "lrotrtor", false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "mmaddadm", "xyz", "mmaddadm", false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "racecaeir", "ttemadbcdfghraccecarjklmnpqvkkaykwlmmexyzv", "i", true)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "tattarraattat", "tattarraattat", "", true)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "aa", "lmmlmeme", "aa", true)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "racracecrecaeir", "lmeeev", "racraccrcair", false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "kaadkmyak", "rotalmeetxyz", "kdkk", false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "raceckayakaceb", "eteacebbvkaadmyakattarrradmmaadamv", "", true)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "kkaykmddmam", "bcfghrccecrjlnpqvwxzbceeb", false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "z", "racmadameceaeir", "z", true)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "madbcdfghraccecarjm", "kaaadmyak", "bcfghrccecrj", false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "mmlmtattaammadadmrrattate", "mmlmtattarrattate", "dd", true)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "madbcdfghraccecarjklmasymmetricalnpqvkkaykwxyzam", "madbcdfghraccecarjklmnpqvkkaykwxyzam", "sti", false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "maraceceardam", "mmlme", "araccarda", false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "ammdadadm", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "mddraceceaam", "asymtticaxyzl", "ddree", false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "dmmaadam", "mmadam", "", true)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "asymdaxadmxzyzmtrmmadam", "abcezadmdeba", "syxxytr", false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "kayaameteacebbvattarrmaadamattatvmadadmk", "kayaammadadmk", "etecebbvttrrtttv", false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "racecear", "racece", "", true)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "racmadamecaeir", "bcdfghraccecarjklmmnpqvkkaykwxyz", "i", true)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "xyz", "yxyz", "", true)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "tattarratttat", "xymxxyzz", "tattarratttat", false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "maceddam", "raacecar", "mddm", true)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "aacbebbb", "acebbb", "", true)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "mmlmtattaammadadmrrattate", "lmxxyz", "tattaaadadrrattate", false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "t", "racrecaeeir", "t", true)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "raacecar", "ammadalmxxyz", "rcecr", true)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "tattararattammadadmat", "elerotratore", "mmddm", false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "tattrotrrarrakayakasymmetrttat", "tattarrammaddadmttat", "okyksye", false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "teacebbvattarrraattat", "taraceckayakacebttarraattat", "v", true)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "kayak", "elevelv", "kayak", true)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "racmadameceaeir", "mmaadamm", "rceceeir", false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "mdm", "mdm", "", true)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "racmmaddadmmadameceaeir", "abcedceba", "rmmmmmir", false)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "asytrmlevelmadam", "adm", "sytrlevel", false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "abcattateba", "abceadmdtattarraattateba", "", true)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "eelevlevelzzeelv", "eelevlevelzeelv", "", true)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "emadbcdfdghracczecarjklmnpqvkkaykwlmmexyzamv", "acracecare", "mdbdfdghzjklmnpqvkkykwlmmxyzmv", false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "asymmetriabcedebaxxyzxadmxzyzl", "ev", "asymmtriabcdbaxxyzxadmxzyzl", false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "bcdfghjlmnpqvwxyz", "abcdeba", "fghjlmnpqvwxyz", false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "asymmetriabcedebaxxyzxadmxzyzl", "acracecareev", "symmtibdbxxyzxdmxzyzl", false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "abceadmdebbcdfghjklmnpqvwxyza", "abceadmdeba", "fghjklnpqvwxyz", false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "emadbcdfghraccecarjklmnpqvkkaykwlmmexyzamasytrmmadam", "bcdfghjklmnpqvwxyz", "earaearaeaastraa", false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "ammadayz", "ammadalmxxyz", "", true)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "bcdfdqvwxyz", "bcdfqvwxeccecaryz", "", true)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "atattarrattat", "mmaddadm", "tttrrttt", true)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "racmadamecaeir", "bcdfghraccecarjklmmnpqvkkaytattarrakayakasymmetrttatkwxyz", "i", true)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "tt", "racrecaeeir", "tt", true)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "kayakaaceb", "kayakaaceb", "", true)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "rrotrator", "ma", "rrotrtor", false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "bcdfghfjklmnpqvqwabxyz", "bcdfghjklmnpqvqwxyz", "a", true)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "eteacebbvattdmmaadamattatvkaadmyaceak", "eteacebbvattarrradmmaadamattatvkaadmyaceak", "", true)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "kayaracecarameteacebbvattarrmaadamattatvmadadmk", "kayaammadadmk", "rcecretecebbvttrrtttv", false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "lmbcdfghraccecakrjklmnpqvkkaykwxyze", "asymmetrical", "bdfghkjknpqvkkkwxz", false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "y", "aab", "y", true)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "lmeeev", "lmeeev", "", true)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "abceadmdebaaba", "ev", "abcadmdbaaba", false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "raabcedebaxxyzxadmxzyzcecaeir", "racecaeir", "bdbxxyzxdmxzyz", false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "racracecrecaeir", "bcdfgasymtticaldadmhjklmnpqvwxyz", "rrereer", false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "asymtticaldadm", "raceccear", "symttilddm", false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "mmaadam", "mmaadaam", "", true)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "bcdfghraccecakrjklmnpqvkkaykwxyz", "admxymxxyzz", "bcfghrcceckrjklnpqvkkkw", false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "tattarraattat", "lme", "tattarraattat", false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "abcezadmdeba", "l", "abcezadmdeba", false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "mddam", "mddam", "", true)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "bcdfghraccecarjklmnpqvkkaykwxrotatoryz", "xxyraceceartor", "bdfghjklmnpqvkkkwz", false)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "tattarrammaddadmtatat", "dmmaadam", "tttrrttt", true)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "maraceceardam", "maracecekayaracecarameteacebbvattarrmaadamattatvmadadmkaarda", "", true)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "pqvkkaykwxyz", "bcdfghraccecarjklmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "abcedebaxxyzxadmxzyz", "tattarraatatat", "bcedebxxyzxdmxzyz", false)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "ba", "mmadadm", "b", true)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "kaayakasymmetr", "", "kaayakasymmetr", false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "asymmettricammadalmxxyzal", "abcedebaxadmxzyz", "sttrill", false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "reaeir", "lmemmadam", "rir", true)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "asymdaxadmxzyzmtrmmadam", "aab", "symdxdmxzyzmtrmmdm", false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "racceecar", "bcdfghracceckwx", "", true)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "mdam", "tattarrattat", "mdm", true)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "eteacebbvattarrradmmaadamattatv", "dabcedeba", "tvttrrrmmmtttv", false)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "bcdfghjklmnpqvqwxyz", "tattarrakayakasymmetrttat", "bcdfghjlnpqvqwxz", false)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "asymemexxydmmaaeacebbvdamzr", "asymmetr", "xxdcbbvdz", false)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar", "rtattarrattaasymmetricaltar", "dbdfghjknpqvkkkwxzbdbk", false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "", "xadmxzyz", "", true)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "kaadmak", "kaaadmak", "", true)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "xabcattatebayz", "xyz", "abcattateba", false)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "aracecaraba", "aa", "rcecrb", false)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "maraceceaardra", "maraceceaardra", "", true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "mmadim", "dmmaaeacebbvdam", "i", true)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "mmadadm", "amadbcdfghraccecarjklmnpqvkkaykwxyzambcedaeba", "", true)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "mmaadaam", "bcdfghfjklmnpqvqwabxyz", "", true)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "bcdfghraccecarjklmnpqvkkaykwxyzxyz", "dmmmaadam", "bcfghrccecrjklnpqvkkykwxyzxyz", false)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "kayamamadadmk", "kayakaceb", "mmddm", false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair", "racmadamasymmettricaleceaeabtattarrattaasymmetricaltcedebair", "", true)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "tattrarrattat", "racecmaeccecardmam", "tttttt", true)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "ledmmaadamvebcdfqvwxeccecaryzl", "xadmxzyz", "levebcfqvweccecrl", false)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "abceadmdebbcdfghjklmnpqhvwxyza", "abceadmdeba", "fghjklnpqhvwxyz", false)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "bcdfghfjklmnpqvqwabxyz", "bcdfghjklmnpqvvqwxyz", "a", true)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "mmaadaam", "bcdfghklmnpqvqwabxyz", "", true)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "reacecaeir", "", "reacecaeir", false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "acbcdfghjklmnpqvqwxyzeb", "dmmaadam", "cbcfghjklnpqvqwxyzeb", false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "racecara", "racecarab", "", true)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "lmeeev", "eelevlevelzeelv", "m", true)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "lmmemmadam", "lmemmadam", "", true)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "mmle", "mmlme", "", true)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "asymmrical", "asymmrical", "", true)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "kayaameteeacebbvattarrmaadamattatvmadadmk", "reaeir", "kymtcbbvttmdmtttvmddmk", false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "emamadadmacebbv", "reaeirmmaddadm", "cbbv", false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "asyimtticasymemexxydmmaaeacebbvdamzr", "asyimtticaldadm", "eexxeebbvzr", false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "admm", "tattarrammaddadmttat", "", true)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "tattarrattartbcdfghraccekayakattcebcarjklmmnpqvkkaykwxyz", "tattarrattartbcdfghraccecarjklmmnpqvkkaykwxyz", "", true)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "asymmrical", "rtattarrattaasymmetricaltacemaceddamcear", "", true)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "kyak", "llme", "kyak", false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "mdam", "ll", "mdam", false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "lmemmamadam", "lmemmadam", "", true)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "abcedebaxxyzxadmxzyz", "tattarraatata", "bcedebxxyzxdmxzyz", false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "abceadmdtattarraattateba", "asymmrical", "beddtttttteb", false)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "mrotararaceceardam", "maraceceardam", "ot", false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "asytrmmadam", "atattarrattat", "symmdm", false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "racceecar", "racecear", "", true)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "ammadamlmxz", "ammadalmxz", "", true)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "tattarraattat", "lm", "tattarraattat", false)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "asymtdticaldadm", "kmmadaaeimmk", "syttcl", false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "asymdaxadmxzyzmtrmmadaeteacebbvattdmmaadamattatvkaadmyaceak", "asymdaxadmxzyzmtrmmadam", "eecebbvvkcek", false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "elevzvelv", "elevzvelv", "", true)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "racmadamecaeir", "racmadamecaeir", "", true)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "lmme", "asymttticaldadm", "e", true)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "abcedebaxadmlmeacebeyzxadmxzyz", "abcedebaxxyzxadmxzyz", "l", true)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "el", "elevzelv", "", true)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "xxyrotator", "xxyrotator", "", true)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "abcedeba", "akaaadmyakceb", "", true)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "racmmaddadmmadameceaeirtattarraattat", "teacebbvattarrraattat", "mmdddmmdmi", false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "asymttticaldadm", "racrecaeir", "symtttlddm", false)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "asymtdtticaldadm", "asymtdtticaldadm", "", true)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "lme", "abcedcracmadamece", "l", true)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "abcedebaxxyzxbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz", "abcedebaxxyzxbbcdfghraccecarjklmnpqvkkaykwxyzxyzadmxzyz", "", true)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "mdamyz", "abcedeba", "mmyz", false)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "axymxxyzzsymdaxadmxzyzmtrmmadam", "asymdaxadmxzymzmtrmmadam", "", true)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "tearcebbvattarrraattat", "teacebbvattarrraattat", "", true)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "abcedexbaxxyzxadmxzyz", "tattarasymtticaldadmata", "beexbxxzxxzz", false)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "asymmrical", "mmlmtattaammadadmrrattate", "syic", false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "mdamm", "mdam", "", true)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "ammdadadm", "tattarrattartbcdqvkkaykwxyz", "mmm", true)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "rrokaayakasymmetrtor", "aeai", "rrokyksymmtrtor", false)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "abcezadmdeba", "abcezadmdeba", "", true)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "asymmettrical", "mmaadam", "syettricl", false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "mledmmaadamvebcdfqvwxeccecaryzleardam", "mledmmaadamvebcdfqvwxeccecaryzleardam", "", true)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "kkaykmddmam", "rotrator", "kkykmddmm", false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "bcdfghjklmnpqvqwxasymmricalyz", "eacebbv", "dfghjklmnpqqwxsymmrilyz", false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "racceecar", "bcdfghrakcceckwx", "", true)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "mledmmaadamvebcdfqvwxeccecaryzleardam", "raceamadbcdfghraccecarjklmnpqvkkaykwxyzambcedaebayakar", "", true)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "kayakackaayakasymmetreb", "abcedceba", "kykkyksymmtr", false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "reaeirmmaddadm", "reaeirmmaddadm", "", true)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "tattarrakayakasymmetrttat", "tattarrakayakasymmetrttat", "", true)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "elevlv", "elevlv", "", true)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "tattarraaattat", "acracecareev", "tttttt", true)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "raceecarab", "raceecarab", "", true)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "xadmxzyz", "kaaadmyak", "xxzz", false)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "abcdebea", "madbcdfghraccecarjklmnpqvkaykwxyzam", "", true)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "racceecar", "asymmetr", "ccc", true)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "asymttticttaldadm", "asymttticttaldadm", "", true)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "abc", "", "abc", false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "abc", "abc", "", true)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "aaaaaaaaaa", "b", "aaaaaaaaaa", true)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "abcde", "fghij", "abcde", false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "abcb", "b", "ac", false)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "abcdcba", "ac", "bdb", true)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "aasymmetrical", "asymmetrical", "", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "racecar", "aa", "rcecr", true)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "madaam", "ab", "mdm", true)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "asymmetrical", "asymmetical", "r", true)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "bcdfghjklmnpqvwxyz", "bcdfghjklmnpqvwxyz", "", true)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "asymmetical", "asymmetrical", "", true)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "racecar", "eaei", "rccr", true)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "asymmeetrical", "asymmetical", "r", true)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "aasymmetrical", "lasymmetrical", "", true)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "asymrical", "asymmetical", "r", true)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "abcedeba", "xyz", "abcedeba", false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "ba", "xyz", "ba", false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "aasymmetacebcal", "lasymmetrical", "b", true)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "aei", "aei", "", true)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "level", "level", "", true)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "asymriical", "asymrical", "", true)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "aasyammetrical", "aasyammetrical", "", true)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "tattarrattat", "asymriical", "tttttt", true)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "eaei", "aasyamcal", "eei", false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "aei", "aasymmetacebcal", "i", true)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "a", "bcdfghjklmnpqvwxyz", "a", true)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "madaamasymmetical", "ab", "mdmsymmeticl", false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "basymmetrbicala", "ba", "symmetricl", false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "abcedeba", "aceeb", "d", true)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "tricaasymmeticall", "asymmetrical", "", true)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "z", "or", "z", true)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "tricaatsymmeticall", "asymmetrical", "", true)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "xyyz", "xyz", "", true)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "abcedeba", "xy", "abcedeba", false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "mamdam", "abracecar", "mmdm", false)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "level", "tattarrattatev", "ll", true)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "aceb", "z", "aceb", false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "mamadam", "abracecar", "mmdm", false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "tricaatsymmeteicall", "tricaatsymmeticall", "", true)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "aei", "tatxyyzatev", "i", true)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "asymmeetricalkayak", "xyz", "asmmeetricalkaak", false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "bcdfghjklwxyz", "ab", "cdfghjklwxyz", false)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "mamadaam", "abracecar", "mmdm", false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "mamad", "abracaecar", "mmd", false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "aasymmetrical", "mamadam", "syetricl", false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "asymmeetrtattarrattaticalkayak", "asymmeetricalkayak", "", true)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "ba", "level", "ba", false)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "tatxyyzatev", "xyz", "tatatev", false)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "aseaeiymrical", "madaamasymmetical", "r", true)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "xlmeyz", "xyz", "lme", false)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "abcedebaba", "xy", "abcedebaba", false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "abracaecar", "abracaecmamadaamar", "", true)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "xyz", "xyxz", "", true)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "asyormmeetricalkayak", "level", "asyormmtricakayak", false)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "xbcdfghjklmnpqvwxyzz", "xbcdfghjklmnpqvwxyzz", "", true)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "ev", "tricaatsymmeteicall", "v", true)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "asymriical", "level", "asymriica", false)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "ror", "level", "ror", true)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "bcdfghjklwxyz", "ba", "cdfghjklwxyz", false)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "madaamasymmetical", "xlmeyz", "adaaastica", false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "aasymmetrical", "tricaatsymmeticall", "", true)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "asymmriical", "asymriical", "", true)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "t", "aa", "t", true)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "tattarrattat", "tattarrattat", "", true)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "abrmamadamacecar", "abracecar", "mmdm", false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "abmrmamadamacecar", "abracecar", "mmmdm", false)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "abcedasymmriicaleba", "asymmeetricalkayak", "bdb", true)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "basymmetrbicala", "basymmetrbicala", "", true)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "asymriical", "asymriical", "", true)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "aeai", "aeei", "", true)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "aasymmetrical", "aracecar", "symmtil", false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "level", "leevel", "", true)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "mamadaaam", "abracecar", "mmdm", false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "xyxz", "asyormmeetricalkayak", "xxz", false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "abracecar", "mamadam", "brcecr", false)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "aasymmetrical", "aasymmetrical", "", true)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "abasymriical", "mabmrmamadamacecaradam", "syiil", false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "arxyzacecacr", "arxyzacecar", "", true)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "aasymmetrical", "madaam", "syetricl", false)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "asymmeetricalkayark", "asymmeetricalkayak", "", true)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "abracaecar", "mamad", "brcecr", false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "abmrmamadamacecar", "ab", "mrmmdmcecr", false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "kayak", "kayak", "", true)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "abracecar", "abracecar", "", true)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "xyxz", "xyz", "", true)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "asymtmetrical", "caceeb", "symtmtril", false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "caceeb", "bcdfghjklmnpqvwxyz", "aee", false)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "aei", "aasymmetacebcaal", "i", true)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "abracecar", "abrmamadamacecar", "", true)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "asymmetical", "asytrical", "mme", false)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "bcdfghjklmnpqvwxyfz", "bcdfghjklmnpqvwxyz", "", true)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "aeai", "aasymmetrical", "", true)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "mamadaam", "xlmeyz", "aadaa", true)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "asyormmeetricalkayak", "aasymmetacebcal", "orrikk", false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "asymmeetrical", "mabmrmamadamacecaradam", "sytil", false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "aasymmetacebcaal", "abracecar", "symmtl", false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "arxyzacecacrxy", "arxyzacecacr", "", true)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "mabmrmamadamacecaradam", "xyz", "mabmrmamadamacecaradam", false)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "xy", "xy", "", true)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "level", "ltricaasymmeticalleevel", "", true)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "tattarrattat", "level", "tattarrattat", true)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "aei", "aasymmaeaietacebcaal", "", true)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "tatxyyzatev", "aasyamcal", "ttxztev", false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "z", "z", "", true)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "rmamadamacecar", "abracecar", "mmdm", false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "lme", "HM", "lme", false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "caceeb", "t", "caceeb", false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "abcedeba", "xtattarrattat", "bcedeb", false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "abcedeba", "acasymriicaleeb", "d", true)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "madaamasymmetical", "xllmeyz", "adaaastica", false)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "caceeb", "caceeb", "", true)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "arxyzacecacr", "arxyzacecaeaiar", "", true)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "eaei", "", "eaei", false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "xtyz", "xyxz", "t", true)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "tricaasymmeticalacasymriicaleebl", "xyz", "tricaasmmeticalacasmriicaleebl", false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "asytrical", "ab", "sytricl", false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "aeei", "kayak", "eei", false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "ab", "madaamasymmetical", "b", true)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "asymyriyical", "asymriyical", "", true)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "xyabcedebabaz", "xyabcedebabaz", "", true)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "rotbcdfghjklmnpqvwxyzator", "rotator", "bcdfghjklmnpqvwxyz", false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "asymtmetrical", "asymtmetrical", "", true)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "rmamadamacecaraeei", "aaei", "rmmdmccr", false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "arxyzacecacrxy", "arxyzaccecaacr", "", true)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "mabmrmamadamacecaraadam", "xyz", "mabmrmamadamacecaraadam", false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "madaamasiymmetical", "ab", "mdmsiymmeticl", false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "aasymmaaasyammeatricaleaietacebcaal", "aasymmaaasyammeatricaleaietacebcaal", "", true)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "tricaasymmeticall", "asymmetrotbcdfghjklmnpqvwxyzatorrical", "", true)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "aasyamcal", "aasyamcal", "", true)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "aasymmetmrical", "aasymmetrical", "", true)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "arxyzacecacr", "arxyzacecacr", "", true)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "aseaeiymrica", "madaamasyaseaeiymricalmmetical", "", true)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "aasymmaeaietacebcaal", "aaesymmaeaeietacebcaal", "", true)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "aasymmetrical", "madmaam", "syetricl", false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "bcdfghjklmnpqvwxypz", "bcdfghjklmnpqvwxyz", "", true)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "z", "abracecar", "z", true)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "aseaeiymrical", "aseaeiymrical", "", true)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "aasymmetacebcal", "xyz", "aasmmetacebcal", false)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "level", "leel", "v", true)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "asymriyical", "eaei", "symrycl", false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "tricaasymmeticalacasymriicaaleebl", "xyz", "tricaasmmeticalacasmriicaaleebl", false)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "tattarrattat", "aasymmetrical", "", true)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "asymmeetrical", "mabmrmamadamacecaram", "sytil", false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "level", "arxyzaccecaacrleevel", "", true)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "aammetrical", "aracecar", "mmtil", false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "madaamasyaseaeiymricalmmetical", "tattarrattat", "mdmsyseeiymiclmmeicl", false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "mamad", "xylmmeyz", "aad", false)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "aammetrical", "aacecar", "mmtil", false)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "aa", "z", "aa", true)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "xtyz", "xtyz", "", true)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "madaamasymmetical", "asytrical", "mdmmme", false)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "madaam", "madaam", "", true)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "bcdfghjklmnpqvwxypz", "asytrical", "bdfghjkmnpqvwxpz", false)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "marxyzaccecaacmrmadamabmrmamadamacecaram", "mabmrmamadamacecaram", "xyz", false)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "madaamasyasceaeiymricalmmetical", "madaamasyaseaeiymricalmmetical", "", true)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "xyz", "asymmeetrical", "xz", false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "zz", "abracecar", "zz", true)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "asyaasymmetacebcalmmetrical", "rotato", "sysymmecebclmmeicl", false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "xtyz", "xtymadmaamz", "", true)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "aeiaasymmetacebcaal", "aei", "symmtcbcl", false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "rmamadamacecaraeei", "mabmrmamadamacecaraadam", "i", true)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "lelvel", "level", "", true)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "caceeb", "aasyamcal", "eeb", false)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "aeiaasymmetacebcaal", "madam", "eisyetcebcl", false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "asymmeetricalkayark", "asymmeetricalkayark", "", true)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "abceedeba", "abcedeba", "", true)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "abceedeba", "abcedaeaia", "", true)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "arxyzcacecacrxy", "arxyzacecacrxy", "", true)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "iaei", "iaei", "", true)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "arxyzacecacrxy", "madam", "rxyzceccrxy", false)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "asymmriical", "ev", "asymmriical", false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "bcdfghjklwxyz", "bcdfghjklwxyz", "", true)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "tricaasymmeticalacasymriicaleebl", "madmaam", "tricsyeticlcsyriicleebl", false)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "iaeiasyaasymmetacebcalmmetrical", "asymmetrotbcdfghjklmnpqvwxyzatorrical", "", true)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "xbcdfghjklmnpqvwxyzzaa", "aa", "xbcdfghjklmnpqvwxyzz", false)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "asymmeetrical", "amadaamasyaseaeiymricalmmeticalbcedeba", "", true)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "asymmetrotbcdfghjklmnpqvwxyzatorrical", "madaam", "syetrotbcfghjklnpqvwxyztorricl", false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "aaor", "z", "aaor", false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "XtMIzX", "tMIzX", "", true)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "rotator", "ba", "rottor", true)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "asymrical", "abcedebaasymmetical", "r", true)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "aasymmetaycbasytricalebcaal", "aasymmetaycasytricalebcaal", "", true)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "asymmeetrical", "asymmeetrical", "", true)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "leel", "leel", "", true)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "mabmrmamadamacm", "xyz", "mabmrmamadamacm", false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "tatxyyzatev", "t", "axyyzaev", false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "arxyzacecar", "xyz", "aracecar", false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "madaamasyasceaeiymricalmmetical", "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical", "", true)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "madaam", "madaamasyaseaeiymricalmmetical", "", true)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "bcdfcghjklwxaacecatryz", "baba", "cdfcghjklwxcectryz", false)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "tatxyyzatev", "xyabrmamadamacecarz", "tttv", false)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "asytricalasytrical", "asytricalasytrical", "", true)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "aaor", "aaor", "", true)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "asymmriical", "abracecar", "symmiil", false)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "abracaecar", "abracaecmamadaaasymmaeaietaceabcaalamar", "", true)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "ambmrmamadamcar", "ab", "mmrmmdmcr", false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "aseaeiymrical", "aseaeriymrical", "", true)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "bcdfghjkllwxyz", "ab", "cdfghjkllwxyz", false)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "abceedeba", "abceedeba", "", true)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "asymmeetricalkayak", "abracecar", "symmtilkyk", false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "aasymmetacebcaal", "aracbecar", "symmtl", false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "mamadaam", "mamadaam", "", true)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "mamadaaamabceedeba", "abcedaeaia", "mmm", true)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "rotbcdfghjklmnplqvwxyzator", "rotbcdfghjklmnpqvwxyzator", "", true)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "tricaaasymmeetricalkayarksymmeticall", "tricaatsymmeteicall", "kk", true)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "ba", "bcdfghjklwxyz", "a", true)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "asymmetrotbcdfghjklmnpqvwxyzatorrical", "asymmetrotbcdfghjklmnpqvwxyzatorrical", "", true)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "ambmrmamadamcarXtMIzX", "XtMIzX", "ambmrmamadamcar", false)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "abraccecar", "abracecar", "", true)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "bcdpfghjklmnpqvwxypz", "bcdfghjklmnpqvwxypz", "", true)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "xylmeyyz", "xylmeyz", "", true)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "level", "leasymricalel", "v", true)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "asymrical", "asymrical", "", true)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "abceedeba", "lelvel", "abcdba", false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "madaamasyaseaeiymricalmmetical", "tatatarrattat", "mdmsyseeiymiclmmeicl", false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "ev", "asymmetrical", "v", true)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "rmamadamacecaraeei", "aei", "rmmdmccr", false)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "xtyaammetricalz", "asymmetical", "xrz", false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "mamada", "abracecar", "mmd", false)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "ba", "basymmetrbicala", "", true)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "mabmrmamadamacm", "xy", "mabmrmamadamacm", false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "arxyzacecarxy", "madam", "rxyzcecrxy", false)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "z", "zz", "", true)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "asymmetical", "yasymmetical", "", true)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "xyz", "xabracecartatatarrattatyz", "", true)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "taaasymmetmricalrrattat", "level", "taaasymmtmricarrattat", false)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "xtyaammetrz", "xtyaammetricalz", "", true)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "zz", "or", "zz", true)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "ev", "evabraccecar", "", true)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "aasyammetrical", "aseaeiymrical", "t", true)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "aaeeisymrical", "Jlxtasymmecal", "iri", true)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "xbcdfghjklmabmrmamadamacecarnpqvwxyzz", "xbcdfghjklmnpqvwxyzz", "araaaaear", false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "kaayak", "kaayak", "", true)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "tricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaall", "xyz", "tricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaall", false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "aei", "arxyzacecacrxy", "i", true)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "aasymmetacebcaal", "bcdfghjebaz", "symmtl", false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "maamad", "xylmmeyz", "aaad", false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "rotattor", "rotator", "", true)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "madaamasymmetical", "ror", "madaamasymmetical", false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "aasymmaetrical", "lasymmetrical", "", true)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "abracaecmamadaamaer", "abracaecmamadaamar", "", true)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "asymmetical", "madaamasiymmeticalasymmetical", "", true)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "aceb", "xy", "aceb", false)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "racecar", "aaa", "rcecr", true)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical", "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical", "", true)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "maadaammadamasymmetical", "maadaamasymmetical", "", true)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "racecaar", "eaei", "rccr", true)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "asyormmeetricalkayak", "asyormmeetricalkayak", "", true)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "mabmrmamadamacm", "xtricaasymmeticall", "bd", false)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "tricaasymmeeticalacasymriicaleebl", "madmaam", "tricsyeeticlcsyriicleebl", false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "aammetirical", "aracecar", "mmtiil", false)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "ba", "bcdfghjklwxy", "a", true)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "asymmeetrical", "mabmrmamadamacecaradamasymmeetrtattarrattaticalkayak", "", true)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "madaammammadaambcdfghjklmnpqvwxyfzasymmetical", "madaammammadaamasymmetical", "bfghjknpqvwxfz", false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "z", "oor", "z", true)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "asyaasymmaeeietacebcalmmetrical", "asyaasymmetacebcmalmmetrical", "", true)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba", "tricaatsymmeticall", "dvbdb", false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "bcdfghjklwabracaecmamadaaasymmaeaietaceabcaalamarxyz", "bcdfghjklwxyz", "araaemamaaaasmmaeaietaeaaaamar", false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "aatricaasymmeticaasymmaaasyammeatricmadaamasyasceaeiymricalmmeticalleaietacebcaallsymmetacebcal", "xyz", "aatricaasmmeticaasmmaaasammeatricmadaamasasceaeimricalmmeticalleaietacebcaallsmmetacebcal", false)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "asasymmeetricalytrical", "asyormmeetricalkayak", "", true)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "eaeei", "aasyamcal", "eeei", false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "bcdpfghjklmnpqvwxypz", "madaamasyaseaeiymricalmmetical", "bpfghjknpqvwxpz", false)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "aasymmaetrical", "ylasymmetrical", "", true)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "asymriyical", "abracaecar", "symiyil", false)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "bcdpfghjklmnpqvwxypz", "madaamasyaseaeiymricalammetical", "bpfghjknpqvwxpz", false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "aasymmaetrical", "aasymmaetrical", "", true)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "mabmrmamadamacm", "mabmrmamadamacm", "", true)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "asykormmeetricalkayak", "madmaam", "sykoreetriclkyk", false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "eaei", "mabmrmamadamacecaJlxtadam", "i", true)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "xyxz", "xyxz", "", true)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "madam", "aabracaecarb", "mdm", true)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "aseaeiymrical", "madaamasymetical", "r", true)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "bba", "ba", "", true)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "basymmetrbmaadaamasymmeticalicala", "aba", "symmetrmdmsymmeticlicl", false)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "tatxyyzatev", "tatxyyzatev", "", true)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "bcdfghjklmnpkqvwxypvz", "bcdfghjklmnpqvwxyz", "", true)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "aaei", "aaei", "", true)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "mamad", "mamad", "", true)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "madaamasyasceaeiymricalmmetical", "asymmetrical", "d", true)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "yasymmetal", "aracecar", "ysymmtl", false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "bba", "aracecar", "bb", true)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "abracaecmamadaaasymmaeaietaceabcaalam", "abracaecmamadaaasymmaeaietaceabcaalamar", "", true)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "tatxyyzzatev", "tatxyyzatev", "", true)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "rotator", "abracecar", "otto", true)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "aseasymmeticalaeasymmriicalmrical", "aseaemrical", "yty", true)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "tricasymmeticall", "tricaatsymmeticall", "", true)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "aaeeisymrical", "bcdfghjklmnpqvwxyz", "aaeeisria", false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "bcdfghjklmnpqvwxyz", "or", "bcdfghjklmnpqvwxyz", false)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "tattarttat", "aasymmetrical", "", true)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "yasymmetical", "tricaaasymmeetricalkayarksymmeticall", "", true)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "asymmasymmetrotbcdfghjklmnpqvwxyzatorricaletrical", "kayak", "smmsmmetrotbcdfghjlmnpqvwxztorricletricl", false)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "mamdam", "oylasymmetricalasykormmeetricalkayak", "d", true)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "aassymmetrical", "aracecar", "ssymmtil", false)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "asymmeetrtattarrattaticalkayak", "aei", "symmtrtttrrtttclkyk", false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "aeiasymriical", "asymriical", "e", true)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak", "aasymmetacebcal", "orririkrkirikk", false)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "asyormmalkayak", "asyormmeetricalkayak", "", true)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "lasymmetrical", "lasymmetrical", "", true)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "tricaasymmeticalacasymriicaleebl", "tricaasymmeticalacasymriicaleebl", "", true)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "level", "ltricaasymmeticel", "v", true)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "xtattarrattleasymricalelt", "xtattarrattleasymricalelt", "", true)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "xtattarrattat", "z", "xtattarrattat", false)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "abracecar", "abrmabcdfghjebazcecar", "", true)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "asymmetricalz", "oor", "asymmeticalz", false)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "acaeb", "xyy", "acaeb", false)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "abcedasym", "abcedasymmra", "", true)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "xxymlmmeyyzy", "xxylmeyzy", "", true)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "lasymmetrical", "aasymmetacebcal", "ri", false)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "zz", "asymical", "zz", true)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "tatxyyzatev", "aeai", "ttxyyztv", false)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "iaeiasyaasymmetacebcalmmetrical", "iaeiasyaasymmetacebcalmmetrical", "", true)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "abmrmamadamacecar", "bcdfghjklwxyz", "amrmamaamaear", false)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "alsymriyical", "asymriyical", "", true)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "xtyz", "xty", "z", true)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "or", "or", "", true)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "z", "abracecear", "z", true)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "asymrical", "tricaasymmeticalacasymriicaleebl", "", true)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "aasymmetrical", "aasymmetmrical", "", true)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "easymmeetricalkayark", "asymmeetricalkayarkev", "", true)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletrical", "asymmasymmetrotbcydfghjklmnpqvwxyzatorricaletrical", "", true)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "z", "amadaamasyaseaeiymricalmmeticalbcedeba", "z", true)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "z", "madaamasyaseaeiymricalamadaamasyaseaeiymricalmmeticalbcedebammetical", "z", true)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "rotator", "asyormmeettricaaasymmeetricalkayarksymmeticallricalkayak", "", true)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "xyxz", "xlmeyz", "", true)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "leracecarveracecarl", "leasymricalel", "v", true)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "aasymmetacebcaal", "ev", "aasymmtacbcaal", false)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "abaxylmyzmeyz", "xylmyzmeyz", "aba", true)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "ylasymmetrical", "ylasymmetrical", "", true)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "arrxyzacecacr", "arxyzacecaeaiar", "", true)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "asymmriical", "xxylmeyzy", "asriica", false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "abcaceeb", "bab", "ccee", false)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "caaceeb", "arxyzacecaeaiar", "b", true)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "asasymmeetricalytrical", "amadaamatattarrattatevsyaseaeiymricalmmeticalbcedeba", "", true)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "bcdfghjkllwxyz", "xylmeyz", "bcdfghjkw", false)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "rotatorxylmmeyz", "z", "rotatorxylmmey", false)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "bab", "rmamadamacrotbcdfghjklmnpqvwxyzatorecaraeei", "", true)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "racecaar", "cracecaar", "", true)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "cecaraadam", "xyz", "cecaraadam", false)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "lelel", "madaamasymetical", "", true)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "madaamasymmetical", "bcdfghjklmnpqvwxyz", "aaaasetia", false)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "ev", "aasymmetacebcaal", "v", true)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "asymmetmadaamrxyxzical", "aasymmetaycbasytricalebcaal", "dxxz", false)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "lelvel", "abceedeba", "llvl", false)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "yasymmetal", "aracecaaaar", "ysymmtl", false)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "aseaeiymrica", "aseaeiymrica", "", true)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "xyabrmamadamacecarz", "aracecar", "xybmmdmz", false)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "aeiasymriical", "asymamadaamatattarrattatevsyaseaeiymricalmmeticalbcedebaiical", "", true)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "aaei", "cecaraadam", "i", true)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "basymmetrbmaadaamasymmeticalicala", "abba", "symmetrmdmsymmeticlicl", false)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "asymmetical", "asymrical", "et", false)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "madaamasyaseaeiymrtattarrattatevicalammetical", "aacecar", "mdmsysiymttttttvilmmtil", false)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "aei", "ev", "ai", false)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "madaamasymmetical", "leevel", "madaamasymmtica", false)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "iasymmetical", "asymmetrical", "", true)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "abracecear", "madmaam", "brcecer", false)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "xtyaammetrz", "xyzaaei", "tmmtr", false)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "XtMIzX", "tMaceebIzX", "", true)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "xxymlmmeyyzy", "asytricalabcedasym", "xxz", false)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "ltricaasymmeticel", "ltricaasymmeticel", "", true)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "abcedasym", "abmadaamasyasceaeiymricalmmeticalcedasymmra", "", true)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "rmamadamacecar", "abcedasymmriicaleba", "", true)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "bcdfghjklmnpqvwxlyz", "abcedasym", "fghjklnpqvwxlz", false)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "mamdaam", "madaam", "", true)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "asasymmeetriasymmeticalicalytrical", "asyormmeetricalkayak", "", true)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "asymmeetrical", "asymmeetricasl", "", true)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "xbcdfghjklmrmamadamacecarnpqvwxyzz", "xbcdfghjklmnpqvwxyzz", "raaaaear", false)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "madaam", "mbcdfghjebazaam", "", true)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "aasymmaetrical", "ylmasymmetrical", "", true)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "abcedeba", "xabracecartatatarrattatyz", "d", true)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "tricaasymmeeticalacasymriicaleebl", "aaor", "ticsymmeeticlcsymiicleebl", false)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "bcdfghjebaz", "bcdfghjebaz", "", true)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "arxyzazcecacr", "arxyzacecar", "", true)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "level", "eleevel", "", true)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "tricaasymmeticalacasymriicaleebl", "tricaasymmeticalacasymriicaebl", "", true)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "aaeasyormmeettricaaasymmeetricalkayarksymmeticallricalkayaki", "aaei", "syormmttrcsymmtrclkyrksymmtcllrclkyk", false)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "aasymmaetrical", "ylacal", "smmetri", false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "arxyzazcecacr", "ylmasymmettricaasymmeticalacasymriicaleeblrical", "xzz", false)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "xyabcedebabaz", "kayak", "xbcedebbz", false)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "maam", "xylmmeyz", "aa", true)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "abba", "abba", "", true)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "amamada", "lmxbcdfghjklmnpqvwxyzzaa", "", true)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "asymmasymmetrotbcdfghjklmpqvwxyzatorricaletricalam", "am", "sysyetrotbcdfghjklpqvwxyztorricletricl", false)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "arxyzacecacr", "xllmeyz", "araccacr", false)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "mamabmrmamadamacecaradambmrmamadamacm", "mabmrmamadamacm", "e", true)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "asasymmeetricalytrical", "yasymmetical", "rr", true)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "XtMIzX", "xllmeyz", "XtMIX", false)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "madaamasyasearoreiymricalmmetical", "tatatarlasymyriyicaltricaasymmeticeltat", "do", false)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "cacebasymmetrbicalaeb", "cacebasymmetrbicalaeb", "", true)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
}
