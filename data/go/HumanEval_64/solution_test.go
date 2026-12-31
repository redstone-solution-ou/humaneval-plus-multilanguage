package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := VowelsCount(s)
	if result != expected {
		t.Fatalf("case %d: VowelsCount(%q) = %d, expected %d", c, s, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "abcde", 2)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "Alone", 3)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "key", 2)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "bye", 1)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "keY", 2)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "bYe", 1)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "ACEDY", 3)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "hello", 2)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "apple", 2)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "time", 2)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "glue", 2)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "candy", 2)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "parody", 3)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "monkey", 3)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "why", 1)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "bay", 2)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "aeiouy", 6)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "JBXFOFH", 1)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "c", 0)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "aeiouyaeiouy", 11)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "aeiouoy", 7)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "applebay", 4)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "eaeiouy", 7)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "applebaglue", 5)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "glumonkeye", 4)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "ndy", 1)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "ctieme", 3)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "wyhy", 1)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "parpody", 3)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "apndyple", 2)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "glumonglluekeye", 6)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "ctiparpodyecme", 5)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "aeicouyaeiouy", 11)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "pplebay", 3)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "glumonglluekewyhyye", 6)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "aeiooy", 6)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "applaebay", 5)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "bpplebay", 3)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "bayy", 2)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "hwhy", 1)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "aeioyoy", 6)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "aaappleeioauy", 10)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "candaeioyoyyndy", 7)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "candaeioyoyynad", 7)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "glumonappleglluekeye", 8)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "aeioowyhyy", 6)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "cthelloieme", 5)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "ctiieme", 4)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "glumonkeyee", 5)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "aeuyaeibayouy", 10)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "bcandaeioyoyynadpplebay", 10)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "eaeiy", 5)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "aeioappleuyaeiouy", 13)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "bcandaeioyoeyynadpplebay", 11)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "aeuyaeibayoyuy", 10)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "applebaglueaeiye", 9)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "aeictiemeoappleuyaeiouy", 16)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "ttimeime", 4)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "aeiouyaeglumonkeyeiouy", 15)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "aeioydndyoy", 6)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "aeioowyhyoy", 7)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "ahelloaappleeioauy", 12)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "glumone", 3)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "aeiyy", 4)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "gluemone", 4)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "bcandyndaeioapplebaglueyoyynadpplebay", 15)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "ctiparpodyaecme", 6)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "glumoaeioowyhyyne", 8)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "applebaglueaeiyectiieme", 13)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "ba", 1)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "nddy", 1)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "eaeeiouy", 8)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "pardy", 2)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "aba", 2)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "glumopnappleglluekeye", 8)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "applebagluyeaeiye", 9)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "aeicandaeioyoyynadooewyhyy", 14)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "glumlonkoeaeioowyhyoyyee", 12)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "aeuyaeeibayouy", 11)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "teglumonglluekeyeime", 9)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "cmonkeyandy", 4)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "candaeioyd", 5)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "canddaeyd", 3)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "aeiouwyhyyaeglumonkeyeiouy", 15)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "cthelloiecanddyndyme", 6)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "pzUzSiO", 3)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "aeyaeibayoyuy", 9)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "aeeyaeibayoyuy", 10)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "bcandyndaeioapplaebaglueyoyynadpplebay", 16)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "aeiyycandaeioyoyynad", 10)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "ctiemictiiemee", 8)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "aeicandaeioyoyynadooewyhyyaeiouyaeiouypzUzSiO", 26)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "hKaAyE", 3)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "canddy", 2)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "gluemglumlonkoeaeioowyhyoyyeaeiouoye", 20)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "applaebbaglumonglluekewyhyyey", 11)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "aeiyycandaeihwhyoyoyynad", 10)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "applebaglueaeiyectiieeme", 14)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "aeuyaeiyuy", 8)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "aeioappleuyaeiiouy", 14)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "y", 1)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "applebageluyeaeiye", 10)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "eapple", 3)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "ctipttimeimearpodyaeceme", 11)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "acanddyteglumonapplaebbaglumonglluekewyhyyeyglluekeyeimeeyaeibayoyuy", 29)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "ctmeimearpodyaeceme", 9)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "pctiparpodyecmearpody", 8)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "bcdfghjklmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "aAAaAaaAaaaaa", 13)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "ABCDEFGHIJKLMNOPQRSTUVWXYZ", 5)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "AEIOUYXW", 5)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "cryptography", 3)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "psychology", 3)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "dizziness", 3)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "abstemiousness", 6)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "facetiousness", 6)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "bcdfghjklmnpabstemiousnessqrstvwxyz", 6)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "bcdfghjklmnpabstemiousnessqrstvxyz", 6)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "aeiouyfacetiousness", 11)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "asbstemiousness", 6)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "psypsychology", 3)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "facetioubcdfghjklmnpqrstvwxyzsness", 6)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "ABCDEFGHIJKLMNOPQRSTUVWXZ", 5)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "AEIOUYYXW", 5)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "cpsychology", 3)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "cryptograpy", 3)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "aAEIOUYXWouy", 9)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "cryptographcy", 3)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "aeioaAAaAaaAaaaaauyfacetiousness", 24)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "psypsycfacetioubcdfghjklmnpqrstvwxyzsnesshology", 9)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "iaeaeiouyfacetiousnessioouy", 19)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "bcdfgjhjklmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "AEW", 2)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "cryptogracpy", 3)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "facetioubcdffghjklmnpqrstvwxyzsness", 6)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "aAAaAaaAaaa", 11)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "iaeaeiouyfacetiousnessioAEIOUYYXWouy", 24)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "aOAEIOUYXWouy", 10)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "cryptograpyy", 3)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "psyc", 0)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "cpsyccryptographyhology", 5)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "cryptograacpsychologyOAEIOUYXWouycpy", 14)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "aieiouy", 7)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouycpy", 14)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "aeioaAAaAaaAaaaaauyfacfacetiousnessetiousness", 30)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "aeioiaeaeiouyfacetiousnessioouyuy", 24)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "aeiouyfaceftiousness", 11)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "aeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuy", 28)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "aAAaaAaaAaaaaa", 14)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "aoeiouyfaceaeiouyfacetiousnessss", 19)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "psypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhology", 24)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "aieioABCDEFGHIJKLMNOPQRSTUVWXZuy", 12)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "dizzinesds", 3)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "iaeaeiiouyfacetiousnessioouy", 20)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "aaaAaaa", 7)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "oaAEIOUYXWouy", 10)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "cpsbcdfghjklmnpabstemiousnessqrstvwxyzology", 9)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "bcdfgbhjklmnpabstemiousnessqrstvxyz", 6)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "aeiocryptographcyuyfacetiousness", 13)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "pssypsychology", 3)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "asbstemiousnessaeiouyfaceftiousness", 17)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "facetioubcdffghjklfmnpqrstvwxyzsness", 6)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "bcdfghjklgmnpabstemiousnessqrstvwxyz", 6)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "facetioubcdffbcdfghjklmnpabstemiousnessqrstvxyzghjklmnpqrstvwxyzsness", 12)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaa", 32)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "iaeaeiiouyfacetioiusnessioouy", 21)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "bcdfgjhabstemiousnessjklmnpqrstvwxyz", 6)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuynessjklmnpqrstvwxyz", 30)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "psiaeaeiiouyfacetioiusnessioouyyc", 20)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "aeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyenns", 28)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "aeipsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyholuyuy", 28)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "bcdfgjhabstemiousnessjklmnpqrstvvwxyz", 6)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyz", 32)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "iaeaeiiouyfacetiocryptograacpsychologyOAEIOUYXWouycpyiusnessioouy", 34)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyz", 32)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "cryptogracaAEIOUYXWouypy", 11)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "crypotography", 4)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "aieioABCDEFGHIJKCLMNOPQRSTUVWXZuy", 12)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "aeipsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychsologyOAEIOUYXWouycpyholuyuy", 28)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "cryptogracfacetioubcdffghjklfmnpqrstvwxyzsnesspy", 9)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "afacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousness", 36)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "facetioubcdffghjklmnpqrswxyzsness", 6)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "pbcdfghjklgmnpabstemiousnessqrstvwxyzlogy", 8)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "facetioubcdffghjklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzstvwxyzsness", 38)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "bcdfgjhabstfecryptogracaAEIOUYXWouypymiousnessjklmnpqrstvvwxyz", 16)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "aieieouy", 8)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "aeioiaeaeiouyfacetiousnesasbstemiousnesssioouyuy", 30)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "bcdfghjklgmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "psycpbcdfghjklgmnpabstemiousnessqrstvwxyzlogy", 8)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "afacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiousness", 42)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "facetioubcdfghjwxyzsness", 6)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "bcdfgbhjklmnpabstemiousnessqrstvaOAEIOUYXWouyxyz", 15)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "aieiiouy", 8)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "aaaaaAaaaa", 10)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "iaeaeiiouyfacetiousaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy", 47)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "aipbcdfghjklgmnpabstemiousnessqrstvwxyzlogyeiiouy", 15)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "OAEIOUYXW", 6)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "cryptiaeaeiouyfacetiousnessioAEIOUYYXWouyogracpy", 26)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "psypsycfacetioubcdfghjklmnpqrstvwxyfzsnesshology", 9)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "facetioubcdffghjklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouss", 34)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "bcdfgjhabstemiousnessjklmnpqrstvvxwxyz", 6)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "crypttographcy", 3)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "aeiouyfaceftiousnesasbstemiousness", 17)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "aeioiaeaeiocpsyccryptographyhologyouyfacetiousssioouyuy", 28)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "aeiouyfaceftiousneness", 12)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "bcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyxyz", 11)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "psiaeaeiiobcdfghjcetioiusnessioouyyc", 18)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "aeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyenns", 29)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "bcdfghjklmnpqrstvyz", 0)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousness", 36)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "psypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhology", 30)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "afacetinessetiousness", 10)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "aeiouyfacetiousnessy", 12)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "aeiouyfacetiousnbcdfghjklmnpqrstvyzessy", 12)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "fazcetioubcdffghjklmnpqrstvwxyzsness", 6)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "psyypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxysouycpyhology", 19)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 25)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "facetioubcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 32)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "afacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousness", 43)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "aeioiaeaeiocpsyccryptographyhologyuyfacouyuy", 21)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "OAEaAAaaAaaAaaaaaUYXW", 18)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "aoeiouyfaceaeiouyfacetieousnessss", 20)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "facetioubcdffghstvwxyzsness", 6)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "ai", 2)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "aiei", 4)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "yy", 1)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "pcsypsycfacetioubcdfghjklmnpqrstvwxyzsnesshology", 9)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "facetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslmnpqrstvwxyzsness", 31)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "aOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnessWouy", 21)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "aaaaaAapsychologyaaa", 12)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "aeiiociaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyenns", 29)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "abs", 1)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "psypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychyologyOAEIOUYXWouycpyhology", 30)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "aAAaaAaafacetioubcdffghjklmnpqrstvwxyzsnessAaaaaa", 20)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "facettioubcdffghstvwxyzsness", 6)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "iaeaeiouyfacetiousnessiioAEIOUYYXWouy", 25)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "aeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetiousnessy", 18)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "aAAaaAaacrypotographyAaaaaa", 17)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "aeioiaeaeiocpsyccryptographyhologyuyfacetiousnessiaoouyuyenns", 29)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "aAEIcryptograpyOUYXWouy", 11)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "facetioubcdaeiouyfacetiousnbcdfghjklmnpqrstvyzessyffghjklmnpqrstvwxyzsness", 17)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy", 14)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "iaeaoeiiouyfacetiousnessioouy", 21)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "aeioiaeaeiocpsyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyhologyouyfacetiousssioouyuy", 52)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "aAEIaAAaaAaaAaaaaaograpyOUYXWouy", 25)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "facetioubcdffghjpbcdfghjklgmnpabstemiousnessqrstvwaAEIOUYXWouyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 40)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "cryptbcdfgjhjklmnaieioABCDEFGHIJKCLMNOPQRSTUVWXZuycdfgjhjklmnpqrstvwxyzcpy", 12)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "psypsycfacetioubcdfghjklmdizziycpyhology", 10)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "AEIYOUYYXW", 5)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "aipbcdfghjklgmnpabstemiousnessqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "bcdfgjhabqrstvwxyz", 1)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "aeiocryptographcyuyfacetpsycinousness", 13)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "afacetioubcdfghjklmnfacetioubcdfghjwxyzsnesspqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnesssiousness", 48)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "psypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessXWouycpyhology", 49)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyhology", 34)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "crypytograpyy", 3)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstograpahyhology", 35)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "aeiocryptographcyyuyfacetpsycinousness", 13)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "afacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousness", 44)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "cryptogracaAEIOUYXWoucpsyccryptographyhologyypy", 15)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "cryptbaeiouycdfgjhjklmnpqrstvwxyzograacpsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy", 20)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "iaeaoeiiouyfacetiioouy", 18)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "facettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWess", 24)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "bcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyyz", 11)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "aaaaaaAapsychologyaaai", 14)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "aOAEIOUYXWaeiocryptographcyuyfacetiousnessouy", 23)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "asbstemioussnessaeiouyfaceftiousness", 17)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "asbstemiousnessaeioouyfaceftiousnesis", 19)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "kBhhbjyoPZ", 1)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "aeioiabsaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuy", 29)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "aeiocryAEWptographcyyuyfacetpsycinousness", 15)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "facetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzs", 38)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "aAAaaAaaAaaiacryptogracaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyz", 46)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "cpsycholaaaaaaAapsychologyaaaiogy", 17)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "aaeiouyfaceftiousnenessieiiouy", 20)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "afacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqfacetioubcdffghstvwxyzsnesssiAousness", 49)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "facetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzsness", 23)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "aeipsypsycfacetoubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyholuyuy", 27)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "iaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy", 58)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "aAAaaAaaAaaiacryptogracaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfaacetiousnessioouyaaabcdfghjklmnvwxyz", 47)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "iaeaeiiouyfacetiocryptograacpsychologyOAEIOUYXWoguycpyiusnessioouy", 34)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "aeioiaeaeiocpsyccryptographyholaogyuyfacetiousnessioouyuyenns", 29)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "bcdfgbhjklmnpabstemiousneABCDEFGHIJKLMNOPQRSTUVWXZssqrstvxyz", 11)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "bcdfghjklgmnpqrtvwxyz", 0)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "aeipbcdfghjklgmnpabstemiousnessqrzlogyeiiouy", 16)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "aeiiociaeaeiocpsyccryptographyhologyuyfacetiousnyenns", 23)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "aAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz", 40)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "aAAaaAaaAaaiaeaeiouyfacetiaousnessioouyaaa", 33)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "aAAaAaaAaaaaaa", 14)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "bcdfgbhjklmnpabsbcdfgbhjklmnpabstemiousnessqrstvaOAEIOUYXWouyxyztemiousnseABCDEFGHIJKLMNOPQRSTUVWXZssqrstvxyz", 26)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "aOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouy", 21)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "facetioubcdffbcdmfghjklmnpabstemiousnessqrstvxyzghjklmnpqrstvwxyzsness", 12)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "OAEIOUYXOW", 7)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "bcdfgbhjklmnpabsteemiousnessqrstvxyz", 7)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "iaeaeiouyfacetiouaeioiaeaeiocpsyccryptographyhologyuyfacouyuysnessioAEIOUYYXWouy", 44)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy", 44)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "aeipbcdfghjklgmnpabstemiousnessqrzlogyyeiiouy", 16)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "pcsypsycfacebcdfghjklgmnpqrstvwxyzrstvwxyzsnesshology", 6)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "aeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy", 26)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "aeiouyfacetiousneses", 12)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "aipbcdfghjklgmnpabstepmiousnessqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "basbstemiousness", 6)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "ABCDEFGHIJKLMNOPQRSTUYZ", 5)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "facetioubcdffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 38)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "dizzifacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWessness", 27)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetiousinessioouyuynessjklmnpqrstvwxyz", 31)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "aieioABCDEFGHIJKLMNOPQRiaeaeiiouyfacetiousnessioouySTUVWXZuy", 31)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "aAAaaAaaAaaniaeaeiouyfacetiousnessioouyaaa", 32)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "iaeaoeiiouyfacetiiooaeioiabsaeaeiocpsyccryptographyhologyuyfacetiousnessioaAAaaAaafacetioubcdffghjklmnpqrstvwxyzsnessAaaaaaouyuyuy", 66)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "iaeaeiouyfacetiousnessioAEIYXWouy", 22)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "facetioubcdffghjklfmniaeaeiiouyfacetiouspsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessXWouycpyhologynessioouypqrstvwxyzsness", 73)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "aOAEIOUYXfazcetioubcdffghjklAEIaeiocryptographcyuyfacetiousnessOUYXWmnpqrstvwxyzsnessWouy", 34)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "crypytograpaeioiaeaeiocpsyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyy", 54)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "bcdfgjhabstemiousnessjdklmnpqrstvwxyz", 6)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "asbstemiousnessaeioouyfaceftiousnesais", 20)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "cryptogracfacetioubcdffghjklfmnpqrstvwxyzsneaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzsspyaeiouyfacetiousnbcdfghjklmnpqrstvyzessy", 52)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "dizzinesdcryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouycpys", 16)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "facetioubcdffghjpbcdfghjklgmnpabstemiousneaeiouyfaceftiousnnesasbstemiousnessYXWouyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 51)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "bcdfghjklmnpabstemiousnessqrsstvwxyz", 6)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "aeiouyfaceftiousneneuss", 13)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "aAAaaAaaAaaiacryptogrWacaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfaacetiousnessioouyaaabcdfghjklmnvwxyz", 47)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "bcdfcrypytograpyyghjklmnpabstemiousnessqrsstvwxyz", 8)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "aeioiaeaeiocpsyccryptogaoeiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuy", 53)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnesspsyc", 36)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXWouaeiouyfacetiousnesesy", 26)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "bcdfghjklmnpabstemiousnesssqrsstvwxyz", 6)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "gAaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy", 27)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "aOAyEIOUYXWouy", 10)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "cryptogracaAEIOUYXWoucpsycocryptographyhologyypy", 16)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "aieiiaaaAaaaouy", 15)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "aeiouyfaceeftiousness", 12)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "asbstemiousnessaeiouyfac", 12)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "afacetineousness", 8)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "psypsycfacetioubcdfghjklmnpqqrstvwxyzsnesshology", 9)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "cpsyccrypaeiioiaeaeiocpsyccryptographyhoglogyuyfacetiousnessioouyuyennstograpahyhology", 35)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "iAEIOUYYXWaeaeiiouyfacetaaaaaAapsychologyaaaiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy", 75)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "asbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsness", 51)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrsdizzinesstvwxyzsiaeaeiouyfacetiousnessioouyness", 46)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "iaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetioioouyaaabcdfghjklmnvwxyzy", 56)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "aoeiouyfaceaeiouyfacetiousnescsss", 19)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "bcdfghjklgmnpqrstvwxyzai", 2)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "aeioiaoeaeiocpsyccryptographyhologyouyfaceteiousssioouyuy", 30)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "cryptog", 1)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "rcrypotography", 4)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "ciaeaeiouyfacetiousnessioouy", 19)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "cryptogracpyaAEIOUYXWouy", 11)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "casbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsness", 51)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "asbstemioussnessaeioucryptogracfacetioubcdffghjklfmnpqrstvwxyzsnesspyyfaceftiousness", 25)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "psypsycfacetioubcdfghjklmdizziyycpyhology", 10)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "aipcbcdfghjklgmnpabstepmiousnessqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "aAAaaaAaaAaaaaa", 15)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "dizziaieABCDEFGHIJKLMNOPQRSTUYZiness", 12)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "afacetinessetiousnness", 10)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "aieieoyuy", 8)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 58)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "cpsycholog", 2)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "fazcryptogcetioubcdffghjklmnpqrstvwxyzsness", 7)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "aa", 2)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "facettioubcdffghstvwxyzsfnOAEaAAaaAaaAaaaaaUYXWess", 24)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 32)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "aAAaAaaAaafacetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessa", 43)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "afacetioubcdfghjklmnpuyfacfacetiousnessetiousness", 19)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 94)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnesaisaaauyfacfacetiousnessetiousness", 38)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "aAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyz", 77)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "aAAaAaaAaafacetioubgcousnessioouypqrstvwxyzsnessa", 24)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "aeiocryptographccpsychologfacetpsyaicinousness", 16)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "asfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussnessaeiouyfaceftiousness", 46)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "cpsyccrypaeiioiaeaeiuocpsyccryptographyhologyuyfacetiousnessioouyuyennstograpahyhology", 36)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "f", 0)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "afacetineousnesss", 8)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "ABCDEFGHIJKLrcrypotographyMNOPQRSTUYZ", 8)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "facetioubcdffbcdmfghjklmnpabstaeioiaeaeiouyfacetiousnesasbstemiousnesssioouyuy", 36)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "iaeaoeiiouyfacetiouisnessioouy", 22)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyhOAEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy", 14)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "aieioABCDEFGHIJKLMNOPQRSTUVWXZpsiaeaeiiobcdfghjcecpsyccryptographyhologytioiusnessioouyycuy", 34)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 143)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiousnessessjklmnpqrstvwxyz", 63)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "facetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslcryptogracaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness", 46)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "OUYXW", 2)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "cpsaAEIcryptograpyOUYXWouyychology", 13)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "aeiouyffazcetioubcdcpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyhologyffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy", 59)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "aeiouyfaceftiousnesasbstemiousnuess", 18)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "aeiaeaoeiiouyfacetiouisnessioouyipsypsycfacetoubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyholuyuy", 48)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "bcdfghjklmnpabsteusnessqrstyyvxyz", 4)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "aAAaieioABCDEFGHIJKLMNOPQRSTUVaAAaaAaacrypotographyAaaaaaWXZuyaAaaAaafacetioubgcousnessioouypqrstvwxyzsnessa", 52)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "absaipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy", 45)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfafacetineousnessghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy", 52)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYdizzifacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWessnesscpyhologyessqrzlogyeiiouy", 69)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "eiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy", 25)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogynessioouypqrstvwxyzsness", 18)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "aeiouyfaceftiousnesfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzsness", 34)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "cpsyccrypaeiioiaeaeiuocpsyccryptographyhologyuyfacetiousnessioouyuyennscpsyccryptographyhologytograpahyhology", 40)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "bcdfgjhabstfecryptogracaAEIOUYXWouygpymiousnessjklmnpqrstvvwxyz", 16)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "aeiouyffazcetioubcsnessy", 12)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "hhZCavYLHr", 1)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "facetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslcryptogracaaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness", 49)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "asfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussneytiousness", 39)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "aoeiouyfaceaeiouyfaceetieousnessss", 21)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "psypsycfacetioubcdfghjklmnpqrstvwxyfzsnesshologyfazcetioubcdffghjklmnpqrstvwxyzsness", 14)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "AaeioiaeaeiocpsyccryptogaoeiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyIOUYXW", 56)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "facetioubcdffghjpbcdfghjklgmnpabstemiousnessqrstvwaAEIOUYXWoutyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 40)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "aeibcdfghjklmnpabstemiousnessqrsstvwxyzouyfacetiaousness", 18)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "aAAaaAaaAaaiaeaeiouyfacetiousneouyaaabcdfghjklmnpqrstvwbcdfghjklgmnpqrstvwxyzz", 30)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "aieioABCDEoFGHIJKCLMNOPaAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzQRSTUVWXZuy", 90)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "aaeiouyfaceftiousnenesouy", 16)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetaAEIOUYXWouyiousnessy", 51)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "aaeiouyefaceftiousnaenessieiiouy", 22)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "bcdfghjklpcsypsycfacetioubcdfghjklmnpqrstvwxyzsnesshologymnpabstemiousnessqrsstvwxyz", 14)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "cpsghjklmnpabstemiousnessqrstvwxyzology", 9)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "crcpy", 1)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz", 41)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessiosness", 30)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "ioAEIYXWouy", 8)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "AYXsZdlSV", 1)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetioouyuyennstograpahyhology", 31)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "aeioaAAaAaaAaaaaauyfacfacetiousnessetiousnessABCDEFGHIJKLrcrypotographyMNOPQRSTUYZ", 38)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "aeioaAAdizziaieABCDEFGHIJKLMNOPQRSTUYZinessaAaaAaaaaauyfacetiousness", 36)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "aeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsonesaisaaauyfacfacetiousnessetiousness", 39)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "bcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPRSTUVWXZuyxyz", 11)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "afacetioubcdfghjklmnpuyfacfacetiousnessetiosness", 18)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "absaipbcdfghjklgmnpabstemiousnpsypsycfacetiouaieiiouybcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYXWouycpyhologyessqrzlogyeiiouy", 52)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "aOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxaeiouyffazcetioubcsnessyeyuy", 31)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "facetifoubcdffghjklfmnpqrustvwxyzsness", 7)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "aaeiouyfaceftiofusnenesouy", 16)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "sGYls", 0)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "bcaAAaaAaaAaaaaadfgjhabstemiousnessjdklmnpqrstvwxyz", 20)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "facetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessslcryptogracaaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness", 49)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "facetiobcdfghjklmnpqrstvyzubcdffghjklmnpqrstvwxyzsness", 6)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "cryptbcdfgjhjklmnpqrstvwxyzograacpsychologyOAEIOUYXcpy", 12)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "abcdfgbhjklmnpabsteemiousnessfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessaAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzabcdfghjklmnpqrstvwxyzsqrstvxyzAAaAaaAaaaaaa", 130)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklggmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 58)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "cpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyafacetioubcdfghjklmnfacetioubcdfghjwxyzsnesspqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnesaieioABCDEFGHIJKLMNOPQRSTUVWXZuysetfacetioubcdffghjklfmnpqrstvwxyzsnesssiousnesshology", 93)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "aOAEIOUYXWouafacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousnessy", 54)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "cpology", 3)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "psypsycfqacetioubcdfghjklmnpqrstvwxyzsnesshology", 9)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "aieioABCDEFologyypyZuy", 11)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "dizziaieABCDEFGHIJKLMNOPQRSTUYZinessyaaabcdfghjklmnvwxyz", 15)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "facetioubgcdffghjpbcdfghjklgmnpabstemiousnessqrstvwxyzldizziaieABCDEFGHIJKLMNOPQRSTUYZinessyaaabcdfghjklmnvwxyzogykaipbcdfghjklgmnpabstemiousnessqrstvwxyzlogyeiiouyessioouypqrsstvwxyzsness", 47)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "aieioABCDEFGHIJKLMNOPQRSTUVWXZpsiaeaeiiobcdfghjcecpsyccrypbtographyhologytioiusnessioouyycuy", 34)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "crypytograpaeioiaeaeiocpsyaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetiousnessyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyy", 71)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "cryptograIOUYXWouy", 8)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "asbsiousness", 5)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "facetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklggmcryptogracaAEIOUYXWouypynpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouysness", 68)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "cpsycholaaaaaaAapsyafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnesschologyaaaiogy", 53)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "aAAaAaaAaafacetiaeibcdfghjklmnpabstemiousnessqrsstvwxyzouyfacetiaousnessoubgcousnessioouypqrstvwxyzsnessa", 42)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "AEIYXW", 3)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "ciaeaeiouyfacefacetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslmnpqrstvwxyzsnessousnessioouy", 49)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "asbstemiousnessaeioouyfaceftiousnciaeaeiouyfacetiousnessioouyesais", 38)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "iaaAAaAaaAaaaaaeaoeiiouyfacetiiooaeioiabsaeaeiocpsyccryptographyhologyuyfacetiousnessioaAAaaAaafacetioubcdffghjklmnpqrstvwxyzsnessAaaaaaouyuyuy", 79)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "aipbcdfghjklgmnpabstemiousnpsypsycfacetioubcdfghjklmdizzinfacetioubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptograacpsychologyOAEIOUYdizzifacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaabcdfgjhjklmnpqrstvwxyzyhologyessqrzlogyeiiouy", 64)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "psiaeaeiiobcdfghjcetioiusneasbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsnessssioouyyc", 69)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "psypsychologyOUYXW", 4)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 143)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "iaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetioioouyaaabcdcryptogracpyaAEIOUYXWouyfghjklmnvwxyzy", 66)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "bcdfgbhjkllmnpabstee", 3)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "abcdfgbhjklmnpabstciaeaeiouyfacetiousnessioouyeemiousnessfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessaAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzabcdfghjklmnpqrstvwxyzsqrstvxyzAAaAaaAaaaaaa", 148)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "aeioiaeaeiocpsyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyaOAyEIOUYXWouycetiousssioouyuy", 56)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "aipcbcdfghjklgmnpabstepmiousnenssqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "aeioiaeaeiocpsyccryptographyhologyoaAAaaAaaAaaiacryptogrWacaAEIOUYXWoucpsyccryptographyhologyypyeaeiouyfaacetiousnessioouyaaabcdfghjklmnvwxyzousssioouyuy", 71)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "aoeiouyfaceaeiouyfacetieousnessaeiiociaeaeiocpsyccryptographyhologyuyfacpsypsycfacetioubcdfghjklmdizziyycpyhologyetiousnyennsss", 52)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "bcdfgbhjklmnpabstemiousnessqrstvaOAEInOUYXWouyxyz", 15)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "aeioiaeabcdfghjklgmnpabstemiousnessqrstvwxyzs", 14)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "tcrypttographcy", 3)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "aipbcdsfghjklgmnpabstemiaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzousnessqrzlogyeiiouy", 47)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "asbstemiousnesfacetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 149)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "aeiiouyfaceftiousneness", 13)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "icpsychologyAEIOUYYXWaeaeiiouyfacetaaaaaAapsychologyaaaiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzy", 77)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "cpoloygyaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuy", 30)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "aeioiaeaeiocpsyccryptographyhcolaogyuyfacetiousnessioouyuyenns", 29)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 145)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "facetioubcdffghjklfmniaeaeiiouyfsacetiousnessioouypqrstvwxyzsness", 25)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "facetioubcdffghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouydffghjpbcdfghfacetioubcdfghjwxyzsnessjklggmcrypbcdfgjhabstemiousnessjdklmnpqrstvwxyztogracaAEIOUYXWouypynpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouysnessjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 99)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "fazAEIYOUYYXWcetiofubcdffghjklmnpqrstvwxyzsness", 11)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "bcdfgjhabstemiosusnessjklmnpqrstvvwxyz", 6)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "faceatioubcffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzs", 39)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "dizznebcdfghjklmnpabstemiousnesssqrsstvwxyzss", 8)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "aOAyEIOUaeiouyfaceftiousnessYXWouy", 21)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "cryptbaeiouycdfgjhjklmnpqrstvwxyzogruaacpsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy", 21)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "rcgrypotographoy", 5)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "cryptogracfacetioubcdffghjklfmnpqrstvwxyzsneaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrsbcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyxyztvwxyzsspyaeiouyfacetiousnbcdfghjklmnpqrstvyzessy", 63)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "aipbcdfghjklgmnpabstgepmiousnessqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "OOAEIOaeiouyfaceftiousneneussUYXW", 20)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "aoeiouyfaceaeifacetioubcdffghjklmnpqrstvwxyzsnessouyfacetieousnessss", 26)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "craeioiaeaeiocpsyfaceatioubcffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzsccryptogaoeiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyptograacpsychologyOAEIOUYXWouycpy", 105)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "aeioiaeaeiocpsyccryptogaoeiouyfaceaaieaieiouyfacetieousnessssraphyaOAyEIOUYXWouycetiousssioouyuy", 57)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "aipbcdfghjklgmnpabstepmiousnessqrzlofacettioubcdffghstvwxyzsnOAEaAAaaAaaAaaaaaUYXWessgyeiiouy", 39)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "psiaeaeiiobcdfghjcetioiusneasbstemiousnessaeiasbstemiousnessaeivouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsnessssioouyyc", 69)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "asybstemioussnessaeiouyfaceftiousness", 17)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "afacetneousnesss", 7)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "asbstemiousnessaeioouyfaceftiousnesiaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetioioouyaaabcdcryptogracpyaAEIOUYXWouyfghjklmnvwxyzyis", 84)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz", 42)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "iaeaeiouyfaceftiousnesasbstemiousnuessaeiouyfacetiousnessioAEIYXWouy", 40)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "aipbcdfghjklgmnpabstemciousnessqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "psypsycholoogy", 4)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "cryptogracpOyaAEIOUYXWouy", 12)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "aeiiociaeaeiocpsyccusnyenns", 14)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetidoubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 145)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "facetioubcdffbcdmfghjklmnpabstemiousnessqrstvxyzghjkflmnpqrstvwxyzsness", 12)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "aeioiaeaeiocpsyccryptographyholaogyuyfacetiousnessioouyuyennns", 29)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabstogyxyz", 36)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "fghjklmnpabstemiousnessqrstvxyz", 6)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetidoubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessf", 145)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "cryptogaoeiouyfaceaeifacetioubcdffghjklmnpqrstvwxyzsnessouyfacetieousnessss", 27)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "aAAaaAaaAaayniaeaeiouyfacetiousnessioouyaaa", 32)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrsttvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 145)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "aipcbcdfghjklgaieiouyenssqrzlogyeiiouy", 16)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "aieiaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyouy", 27)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "abss", 1)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "cryptbaeiouycdfgjhjklmnpqrstvwxyzogruaacypsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy", 21)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "cpsyccrypaeiioiaeaeiuocpsyccryptographyholorgyuyfacetiousnessioouyuyennscpsyccryptographyhologytograpahyhology", 40)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "aeiocryptographcycinousness", 10)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "aeiouyfacetioucsness", 11)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "aeiocryAEWptographcyyuaAEIOUYXWouyess", 18)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "aeioaAAaAaaAaafacetioubcdffghjklmaOaeiouyfacetiousnessAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxaeiouyffazcetioubcsnessyeyuynpqrswxyzsnessaaauyfacfacetiousnessetiousness", 77)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "aAAaaAaafacetioufbcdffghjklmnpqrstvwxyzsnessAaaaaa", 20)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "facetioubcdffbcdmfghjklmnpabstemiousnessqrstvxyzghjkflmnpqrstvwxytcrypttographcyzsness", 14)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "facetioubcdffghjklmnpqrstvwxyzsnessAaaaaa", 12)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "fss", 0)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "fazcrypstogcetioubcdffghjklmnpqrstvwxyzsness", 7)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "aeiiouyfaceftiousnneness", 13)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "asbstemiousnessaeioouyfaceftiousnesiaeabcdfgbhjklmnpabstemiousnessqrstvxyzyfghjklmnvwxyzyis", 29)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "bcdfghaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousnesspsycjklmnpqrstvyz", 36)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "bcdfgjhabstemiousnesvsjdklmnpqrstvwxyz", 6)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "aipbcdsfghjklgmnpabstemiaAAaaAaaAaaiaeaeiouyfacetiousnessiiouy", 35)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "yyyy", 1)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "aAAaaAaaAaaiaieioABCDEFologyypyZuyaeaeiouyfacetiousnessioouyaaa", 42)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "aAAaAaaAaafacetiaeibcdfghjklmnpabfacetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslcrypnessa", 51)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "aieiaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwuxyzsnnessWouyouy", 28)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "gAaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessaceaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyztaAEIOUYXWouyiousnessy", 59)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "nxPZx", 0)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "psypsychologyfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzs", 40)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "psypsycfacetioubcdfghjklmdizzinhology", 10)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "aAAaaAaacrypotographyAAaaaaa", 18)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "afacetinefssetiousness", 10)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "aeioiaeaeiocpsyccroyptographyhologyuyfacetiousnessioouyuy", 29)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "psypsycfacetioubcdfghjklmdbizzinhology", 10)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "aAAaaAaaAaaiaeaeiouyfacetiaaousnessiooaoeiouyfaceaeifacetioubcdffghjklmnpqrstvwxyzsnessouyfacetieousnessssuyaaa", 60)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "aeiouyfaceatiousneses", 13)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "hOUYXfacetioubcdfghjklmnpqrstvwxyzsnessWhZCavYLHr", 9)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "facetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaatabcdfghjklmnpqrstvwxyzs", 38)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "psypsycfsacetioubcdfghjklmnpqrstvwxyzssnesshology", 9)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "afacetioubcasfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussnessaeiouyfaceftiousnessdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousness", 90)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "bcdfgjhabstemaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuynessjklmcnpqrstvwxyz", 30)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "bcdfgjhabstfecryptogracaAmEIOUYXWouypymiousnessjklmnpqrstvvwxyz", 16)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "facetoiouabcdffghjkfacetaaeiouyfaceftiousnenesouyioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessslcryptogracaaAEIOUYXWoucpsycocryptographyhologyypymnpqrstvwxyzsness", 64)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "afacetioubcdfghjklmnfacetioubcdfghjwxyzsnesspqrstvwxyiaeaoeiiouyfacetiousnessioouyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnesssiousness", 68)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "biaeaeiiouyfacetiousaAAaaAaaAaaiaaieioABCDEFGHIJKLMNOPQRSTUVWXZuyeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyzycdfghjklmnpqrstvwxyz", 57)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "aeiocryptographcyuyfacs", 8)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "aeioiaeaeiocpsyccryptographyhcolaogyuyfacetiopsypsychologyfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrstvwxyzsusnessioouyuyenns", 69)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "facetoiouabcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessslcryptogracaaAEIOUYXWoucpsycocryptographoyhologyypymnpqrstvwxyzsness", 50)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "aeiiociaeaeiocpsyccusniyenns", 15)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "cryptbaeiouycdfgjhjklmnpqrstvwxyzogbcdfghjklmnpabstemiousnessqrstvwxyzruaacpsychologyOAUEIOUYXWouybcdfgjhjklmnpqrstvwxyzcpy", 27)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "dizziaieABCDEFGHIJKLMNOPQRSTUYZinessyaaabaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnessWouycdfghjklmnvwxyz", 35)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "aeioiaeaeiouyfacetiousniessioouyuy", 25)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "aeioiaeaeiouyfacetiousniuessioouyuy", 26)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "tcrycryptogracpyaphcy", 4)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "aeiouyffazcetioubcdcpsyccrypaeiioiaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennstographyhologyffghjklmnpqrstvwxyzsnessacetaAEIOAEIYXWUYXWouyiousnessy", 62)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "craeioiaeaeiocpsyfaceatioubcffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeioiouyfaceaaieieoiouyfacetieousnessssraphyhologyouyfacetiousssioouyuyyptograacpsychologyOAEIOUYXWouycpy", 87)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "cpy", 1)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "facetioubcdffghjpbcdfghaeiiociaeaeiocpsyccryptographyhologyuyfacetiousnessioouyuyennsjklgmnpabstemiousneaeiouyfaceftiousnnesasbstemiousnessYXWouyxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 80)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "abbss", 1)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "bcdfghjklmnpqrsaieioABCDEFGHaieioABCDEFGHIJKLMNOPQRiaeaeiiouyfacetiousnessioouySTUVWXZuyIJKLMNOPQRSTUVWXZuyxyz", 41)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "aipcbcdfghjklgmnpabstepmihousnessqrzlogyeiiouy", 15)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "aOAEIOUYXWouafacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaApsypsycfacetioubcdfghjklmdizzinessnpqrstvwxyscryptograacpsychologyOAEIOUYfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessXWouycpyhologyaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsnessiAousnessy", 102)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "psypsychologyfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaabcdwfghjklmnpqrstvwxyzs", 20)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "heBLBaAAaaAaaAaaiaeaeiouyfacetioafacetinefssetiousnessusnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstvwxyzologyxyz", 52)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "afactetinessetiousnness", 10)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "abstemiouaaeiouyfaceftiofusnenesouysnss", 20)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrsdizzinessafacetinessetiousnesstvwxyzsiaeaeiouyfacetiousnessioouyness", 56)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "psypsycfacetioubcdfghjklmdizzinfacetiAEIYXWoubcdffghjklmnpqrswxyzsnessessnpqrstvwxyscryptografacetioubcdffbcdmfghjklmnpabstaeioiaeaeiouyfacetiousnesasbstemiousnesssioouyuyacpsychologyOAEIOUYXWouycpyhoslogy", 68)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "facetioubcdffghjkfacetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnesslmnpqrstvwxycryptographyzsness", 33)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "ABCDEFGHIJKLrcrypotographyMNOZ", 7)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "bcdfpsypsycfacetioubcdfghjklmnpqqrstvwxyzsnesshologygjhabstfecryptogracaAmEIOUYXWouypymiousnessjklmnpqrstvvwxyz", 24)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "aAAaaAaaAaaiaeaeiouyfetiousnessioouyaaabcdfghjklmnpqrstvwxyz", 31)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "aieiaOAEIOUYXfaUYXWmnpqrstvwxyzsnnessWouyouy", 19)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "afacetioubcdfghjklmnpuyfacfacetiousnesseticrypotographyousness", 22)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "bcdfgjhabstfecryptogracaAEIOUYXWouypymiousnessjklcryptogracfacetioubcdffghjklfmnpqrstvwxyzsneaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnpqrsbcdfghjklmnpqrsaieioABCDEFGHIJKLMNOPQRSTUVWXZuyxyztvwxyzsspyaeiouyfacetiousnbcdfghjklmnpqrstvyzessymnpqrstvvwxyz", 78)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "asbstemiousnessaeioouyfis", 13)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "aAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqsrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxy", 78)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "psypsycfacetioubcdfghjklmnpqrstvwxyxfzsnesshologyfazcetioubcdffghjklmnpqrstvwxyzsness", 14)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "facetifoubcudffghjklfmnpqqrustvwxyzsness", 8)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "craaeiouyfaceftiofusnenesouyypotography", 19)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "iaeaeiiouyfacetiousaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaabcdfghjklmnvwxyazy", 48)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "aeioiaeaeyccryptogaoeiouyfaceaaieieiouyfacetieousnessssraphyaOAyEIOUYXWouycetiousssioouyuy", 54)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "cpsyccrypcpsaAEIcryptograpyOUYXWouyychologyennscpsyccryptographyhologytograpahyhology", 23)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "cryptogracaAEIOUYXWoucpsyccryptographyhologyaeiiociaeaeiocpsyccusniyennsypy", 30)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "hOUYXfacetioubcdfghjklmnpqravYLHr", 8)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "afactetinessetious", 9)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfghjklmnpabscryptogracpOyaAEIOUYXWouytogyxyz", 47)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "crasbstemiousnessaeiasbstemiousnessaeiouyfaceftiousnessouyfaceaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouyfsnesstographyhologyypy", 56)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "aAAaaAaaAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqsrswxyzsnessaaauyfacfacetiousnessetiousnessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpvwxyzologyxy", 71)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "iaeaeiiouyfacetiousaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaAAaaAaaAaaiaeaeiouyfetiousnessioouyaaabcdfghjklmnpqrstvwxyzaabcdfghjklmnvwxyzy", 78)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "facetioubcdffghjaAAaaAaafacetioufbcdffghjklmnpqrstvwxyzsnessAaaaaaklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouss", 54)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "heBLBaAAaaAaaAaaiaeaeiouyfacetidfacetioubcdfghjklmnpqrstvwxyzsnessfghjklmnpabstogyxyz", 31)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "rcgrypotograpaOAEIOUYXfazcetioubcdffghjklAEIaeiocryptographcyuyfacetiousnessOUYXWmnpqrstvwxyzsnessWouyhoabssy", 39)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "aAAaaAaafacetioufbcpsypsycfacetioubcdfghjklmdizziycpyhologydffghjklmnpqrstvwxyzsnessAaaaaa", 29)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "facetioubcdffghjxyzsnessAaaaaaklmnpqraAAaaAaaAaaiaeaeiouyfacetiousnessioouss", 41)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "fazcryptogcetioubcdffghjklmnpqrstvwxyaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetiousnessyzsness", 24)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "aOAEIOUYXWouafacetioubcdfghjklmnpqrstvwaxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetfacetioubcdffghjklfmnpqrstvwxyzsneasfacetioaAAaaAaacrypotographyAaaaaaubcdfghjklmnpqrstvwxyzbcdfghjklmnpabstemiousnessqrstvxyzsnessbstemioussneytiousnessssiAousnessy", 93)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "abcdfgbhjklmnpabsteemiousnessfacetioubcdffghjklmnpqrswxyzsnesaAAaaAaaAaaiaeaeiouyfacetiousnessaAAaaAaaaeiouyfaceftiousneneussAaaiaeaeiouyfacetiousnessioaeioaAAaAaaAaafacetioubcdffghjklmnpqrswxyzsnessaaauyfacfacetiousnessetiousniaeaeiiouyfacetiousnessioouyessouyaaabcdfghjklmnpqrstvwcpsbcdfghjklmnpabstemiousnessqrstevwxyzologyxyzabcdfghjklmnpqrstvwxyzsqrstvxyzAAaAaaAaaaaaa", 162)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "heBLBaAAaaAaaAaaiaeaeiouyfacetiousnessioouyaaaibcdfghjklmnpqrstvwcpsbcdfgbcaAAaaAaaAaaaaadfgjhabstemiousnessjdklmnpqrstvwxyzhjklmnpabstogyxyz", 56)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "aeioaAAaAaaAaaaaauyfacfacetiousnessetyiousness", 30)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "aAEuIOUYXWouy", 10)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "facetioubcdfaeiouyfacetiousnessyfghjpbcdfghfacetioubcdfghfacetioubcaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqrstvwxyzsnnessWouafacetioubcdfghjklmnpqrstvwxyzsnesseioaAAaAaaAaaaaauyfacfacetiousnessetiousnessydffghjpbcdfghfcacetioubcdfghjwxyzsnessjklgmnpabstemiousnessqrsttvwxyzlozgyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfcryptogracpymniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 145)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "aoeiouyfacouyfacetieousnessaeiiociaeaeiocpsyccryptographyhologyuyfacpsypsycfacetioubcdfghjklmdizziyycpyhologyetiousnyennsss", 48)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "bcdfghjklmnpaieiieouyabstemioussnesssqrsstvwxyz", 14)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "aeipbcdfghjklgmnpabstaeiocryptographcyuyfacetiousnessemiousnessqrzlogyeiiouy", 29)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "fazcryptogcaoeiouyfacouyfacetieousnessaeiiociaeaeiocpsyccryptographyhologyuyfacpsypsycfacetioubcdfghjklmdizziyycpyhologyetiousnyennsssetioubcdffghjklmnpqrstvwxyzsnesscpology", 58)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "facetioubcdffghjpbcdfghfacetioubcdbcdfghjklmnpabsteusnessqrstyyvxyzfghjwxyzsnessjklgmnpabstemiousnessqrstvwxyzlogyklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsness", 42)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "facetioubcdffghjklfmniaeaeiiouyfacetiousnessioouypqrstvwxyzsnessaeiouyffazcetioubcdffghjklmnpqrstvwxyzsnessacetauAEIOUYXWouyiousnessy", 52)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "aAAaaAaaAaaiaeaeiouyfacetibcdfgbhjklmnpabstemiousneABCDEFGHIJKLMNdOPQRSTUVWXZsisqrstvxyzaousnessioouyaaa", 45)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "aieiaOAEIOUYXfazcetioubcdffghjklAEIOUYXWmnpqaeiocryptographcyyuyfacetpsycinousnessrstvwxyzsnnessWouyouy", 40)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "aAAaaAaaAaaiaeaeiouyfacetiousneiaeaoeiiouyfacetiousnessioouyfghjklmnpqrstvwxyz", 45)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "bcdfgjhabaeioiaeaeiocpsyccryptographyhologyuyfacetiousnessiaoouyuyennsstemiousnessjklmnpqrstvwxyz", 35)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "Y", 1)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "Yy", 1)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "bb", 0)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "BCDFGHJKLMPQRSTVWXZ", 0)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "aeiou", 5)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "AEIOU", 5)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "AEIOUY", 6)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "Yaeiou", 5)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "AEIOUy", 6)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "tbcdfghjklmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "absetemiousneaeiouyss", 12)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "aeioaeiouyuy", 11)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "aedizzinessiouy", 9)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "cryptaedizzinessiouyography", 11)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "cryptaedizzinessiouyoegraphy", 12)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "asiouyAaaaaa", 10)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "aeio", 4)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "crypteaedizzinessiouyoegraphy", 13)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "aedizzinessiou", 8)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "cryptopgraphy", 3)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "AEIOUYaeioaeiouyuyXW", 15)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "absstemiousness", 6)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "faasiouyAaaaaacetiousness", 16)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "AEIOUYX", 5)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "tbcdfghjklmnpaeiotvwxyz", 4)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "abstem", 2)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "caeiouyryptopgraphy", 8)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "cryptofacetiousnesspgraphy", 9)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "absstemioussness", 6)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "cryptofacetieousnesspgraphy", 10)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "aeioaeiocryiptofacetiousnesspgyuy", 18)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "bckdfghjklmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "aeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphy", 30)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "EEcryptofacetiousnesspgraphyTfnuhVC", 11)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "UCuMNjTHX", 2)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "cryptographty", 3)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "yptograp", 2)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "cryptoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphy", 27)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "ABCDEIFGHIJKLSGTUVWXYZ", 5)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "ybcdfghjklmnpqrstvwxyztograp", 2)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "aAAaAaaAaaaaatbcdfghjklmnpqrstvwxyz", 13)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "aAAaAaaAaaaaatbcdfghjklmnvpqrstvwxyz", 13)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "caeiouyryptopgriaphy", 9)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "yptograAEIOUYaeioaeiouyuyXWp", 17)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "aAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyz", 13)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "bcdfghjklmnpqrdizzinessstvwx", 3)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "aAAcryptoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa", 39)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "aeiiy", 5)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "aedizzinesaAAaAaaAaaaaa", 18)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "absbtem", 2)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "AEIOUYfaasiouyAaaaXaacetiousnessXW", 21)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "dizzizness", 3)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "aAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa", 47)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "UCuMNjTCHX", 2)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "psychol", 1)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "tbcdfghdizzinessjklmnpqrstvwxyz", 3)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "bvwxaedizzinessiouyyz", 8)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "tbcdfghdizzinessjklmnpqrstvwxyzcryptofacetieousnesspgraphy", 13)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "abstaeiiyem", 6)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "bAGAJ", 2)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "aAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaa", 32)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "ypgtograp", 2)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "cryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphy", 59)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "aedizzinesaAAaAaaApsycholaaaaa", 19)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "aycrypteaedizzinessiouyoegraphy", 14)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "abstaieiiyem", 7)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz", 29)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaaaaa", 38)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "tbcdfghjklaeiiymnpqrstvwxyz", 4)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "absaedizzinessioubtem", 10)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "aoeioaeiouyeuy", 13)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgraphyceaaAaaaaa", 43)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "aAAcryptoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphynaAaaAaaaaa", 39)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "dizziznesns", 3)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "cryptografacetiousnessphty", 9)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "tbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwxyz", 17)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "aeioaeiocrpyiptofacetiousnesspgyuy", 18)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "AAEYXW", 3)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "aAAaAaaAaaaaatbabstemvpqrstvwxyz", 15)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW", 45)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "aedizzineAsaAAaAaaAaaaaa", 19)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "aAAaAaaAaaaaatbtcdfghjklmnpqrstvwxyz", 13)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaaaaatofacetieousnesspgraphy", 51)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyz", 26)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "abssteminoussness", 6)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "ographty", 3)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "UCuMNujTHX", 3)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "aw", 1)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "aeicrypteaedizzinessiouyoegraphyoaeiouyuy", 23)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "absAAEYXWtemiousness", 9)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "tbcdfghdizzinessjklmnpqrstvxwxyz", 3)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "tbcdfghdizzitnessjmnpqrstvwxyz", 3)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "aAAaAaaAaaaaatbcdfghjklmnpqrstvwxybcdfghjklmnpqrstvwxyztograpyz", 15)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "aoeio", 5)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "aedizzinessioeuy", 10)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "AEIOUYfaasiouyAaaaXaacetiousnessXoW", 22)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtem", 68)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "oKyvC", 1)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "aeiifacetiousnessy", 11)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaa", 44)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "UCuoaoeioaeiouyeuyMNujTHX", 16)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "caedizzinessiouyryptaedizzinessiouyography", 19)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "aedizzinesaAAaAaaApsycholaaacryptografacetiousnessphtyaa", 27)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "cryptoaphty", 3)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "aAAcrypcaeiouyryptopgriaphytoaeiypgtograpoaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa", 49)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "fnacetiousness", 6)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "AaAAaAaaWAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW", 45)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "tbcdfghjklmnvwxyz", 0)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "bcdfghjklmnpqrstvwxaAAaAaaAaaaaatbabstemvpqrstvwxyzyz", 15)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "UCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaa", 34)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "ooio", 4)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "iaeiiy", 6)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "crypteaedizzinessiouyoegraphaedizzinessiouy", 21)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "tbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyz", 17)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "bcdfghjsklmnpqrdizzinessstvwx", 3)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "UCuoaaedizzinessiouoeioaeiouyeuyMNujTHX", 24)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "UCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaaa", 33)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaetbcdfghdizzinessioaeiouyuyXW", 48)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "UCuMNujTX", 3)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "caeiouyryptoaedizzinesaAAaAaaAaaaaapgraphy", 26)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaa", 88)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "aAAcrypcaeioeiabstemiousnessopaeiocryiptofaceaaAaaaaa", 32)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "aAAcrypcaeiabsstemiousnessouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaa", 38)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "aAAcaaAaaaaa", 11)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "tbcdfghjlmnpaeiotvwxyz", 4)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "aoeiocaedizzinessiouyryptaedizzinessiouyography", 24)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "bcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyz", 28)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "bcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgypuycrypteaedizzinessiouyz", 28)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "tbcdfgdhjklmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "aAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAbckdfghjklmnpqrstvwxyzaaaaa", 32)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "tbcdfghjklmnpyptograAEIOUYaeioaeiouyurstvwtxyz", 17)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "UCuMNujX", 3)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzm", 49)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "AMQRI", 2)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgrapshyceaaAaaaaa", 44)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "bcdfghjklcryptopgraphymnaeabsAAEYXWtemiousnessioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyz", 37)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "phsogy", 2)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "UCuMphsogyNjTHX", 3)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "didzziness", 3)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "cryptaedizzaAAcrypbcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzcaeiouyryptopgriaphytoaeioaeiocryiptofahyaAaaAaaaaainessiouyoegraphy", 71)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieousnesspgraphy", 119)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "fnacetiousnaedizzinesaAAaAaaApsycholaaaaaess", 25)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "abcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphy", 56)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyography", 112)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "diztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness", 20)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "aAAaAaaAAaaaaa", 14)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "aeiao", 5)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "aedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphyzzinessioeuy", 68)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "abssaeioaeiouyuytemiousness", 16)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "aeioaeiocryiyptofacetiousnesspgyuycrypteaedizzinessiouyoegraphy", 30)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "aAAcrypcaeiouyryptopgriaphytoaeioaeriocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaa", 47)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "aedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspegraphyzzinessioeuy", 43)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "tbcdfghdizzpinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieousnesspgraphy", 119)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyaedizzinessiouryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaaaaatofacetieousnesspgraphy", 59)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "abssteminoAAEYXWussness", 9)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "crytptoapcryptaedizzinessiouyographyhty", 13)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessioeuyz", 27)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "aAAcrypcaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaaaiaeiiyeioeiabstemiousnessopaeiocryiptofaceaaAaaaaa", 84)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxyz", 15)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "s", 0)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "AaedizzinesaAAaAaaAaaaaaI", 20)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "AEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaaauyXW", 48)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "abssteminoAAuEYXWussness", 10)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "AaAAaAaaWAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnoaeiouyuyXW", 40)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatbcdfghjklmnpqrstvwxyz", 72)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "aAAaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaaAaaAaaaaa", 45)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "UCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaa", 32)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "aAAaAAcrypcaecaeiouyryptopgraphyiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaaAaaAaaaaa", 52)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzm", 57)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "psycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogy", 28)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "oKyvcrypteaedizzinessiouyoegraphyC", 13)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "aAAaAAcrypcaecaeiouyryptopgraphyiouyryptopgriaphytoaeioaeiocryiptofaceaAEIOUYXaAaaaaaaAaaAaaaaa", 57)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "", 0)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "absaedizzicryptaedUCuMNujTHXegraphynessioubtemaaaatbcdfghjklmnpqrstvwxyz", 21)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "aAAaAaaAaaaaatlbcdfghjklmnpqrstvwxfyz", 13)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "abstaeiiypsycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogyem", 33)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "tbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyz", 36)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "aAAatbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwxyzAaaAaaaaatbcdfghjklmnpqrstvwxyz", 30)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "tbcdfghjklmnpyptograAEIOUYaeioaeiouyurstvwtxydz", 17)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "aeioaeiocryiyptofacetiousnesspgyuycrypteabstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmaedizzinessiouyoegraphy", 87)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "caeiouyryptoaedizzinesaAAaAaabstemiousnessaAaaaaapgraphy", 32)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "AEIOUYaeioaeiouyiuyXW", 16)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "yptograAEIOUYaeioaeiotbcdfghjlmnpaeiotvwxyzyXWp", 19)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwaxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW", 46)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "tbcdfghdizzinessjklmnpqrstvwxwxyz", 3)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "sss", 0)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "caeiouyryptoaedizzinesaAAaAaabstcryptofacetieousnesspgraphyemiousnessaAaaaaapgraphy", 41)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "iaaeiiy", 7)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "UCuoaaedizzinessiouoeiooaeiouyeuyMNujTHX", 25)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "tbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouz", 44)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "bcdfghjklmnpqrstvwxaAAaAaaaaaAaaAaaaaatbabstemvpqrstvwxyzyz", 21)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "aeiouuy", 7)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "bcdfghjkvlmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "tbcdfghdizzinessjklmnpqrstvwxzyz", 3)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "aoeiozcaediozzinessiouyryptaedizzinessiouyography", 25)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "tbcdsfghjklmnpyptograAEIOUYaeiobckdfghjklmnpqrstvwxyzaeiouyurstvwtxyz", 17)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "tbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiobAGAJuz", 46)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "crpyptography", 3)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "aediazzinesaAAaAaaApsychoaaaaa", 20)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "AEIOUYaeioaeiouyaAAcrypofaceaaAaaaaauyXWaAAaAaaAaaaaatbcdfghjklmnpqrstvwxyz", 42)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "caeiouyryptoaedizzinesaAAaAaabstetbcdfghdizzinessjklmnpqrstvwxzyzmiousnessaAaaaaapgraphy", 35)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "aAAaAaaAaaaaatlbcdfghjklmnpqrstvawxyz", 14)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "abssbcdfghjklmnaeioaeiocryiptofacetiousnesspggyuycrypteaedizzinessioeuyzteminoussness", 33)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "zoKyvcrypteaedizzinessiouyoegraphyC", 13)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "AEIOUYfaasiouyAaaatXaacetiousnessXoW", 22)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "aeioyaeiocryiptofacetiousnesspgyuy", 18)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "UCuAEIOUYaeioaeiouyiuyXWTX", 18)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "bcdfghjklmnpqrdizzinessstvtbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyzwx", 39)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "tbcdfghjkmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "aUCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaaaAAAEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaaauyXWaAaaAAaaaaa", 95)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "caeiouyryabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemhy", 74)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "AaAAaAaaAaaaaatlbcdfghjklmnpqrstvwaxyzEIOUyaeioaeiocrpyipAEIOUYXWtofacetiousnesspgyuyYaeioaeiouyuyXW", 51)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "aoeiAEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaaauyXW", 52)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "absasteminoAAuEYXWussness", 11)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzninessiouypzaaAaaaaatbabstemvpqrstvwxyzyzm", 57)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "absaedizzicryptaedUCuMNujTHXegraphynessioubtemaaaatbcdfghjklmnpqrstwvwxyz", 21)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgrapaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaahyceaaAaaaaa", 90)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "fnacetiousnahedizzinesaAAaAaaApsycholaaaaaaess", 26)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "UCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptaycrypteaedizzinessiouyoegraphyofaceaaAaaaaa", 47)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaeiouyaAaaaaainessiouyoegraphynessioubtemaaaatbcdfghjklmnpqrstvwxyz", 77)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnesssopaeiocryiptofaceaaAaaaaa", 38)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "psycohol", 2)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieoussnesspgraphy", 119)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "cryptyoaphty", 3)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "cryptofacetieousnesspgraphyAaAAaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyipawuyYaetbcdfghdizzinessioaeiouyuyXW", 51)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "UCuAEIOUYaeuioaeiouyiuyXWTX", 19)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "ovCKyvvC", 1)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "dizness", 2)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "absas", 2)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "aeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness", 30)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "ypgtogryarp", 2)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "tbcdfghjklmnpyptograAEIOUYaeioaeioueyurstvwbtxydz", 18)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "absaedizzicryptaedUCuMNujTHXegraphynessioubtemaxyz", 18)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "tbcdfgdhjkylmnpqrstvwxyz", 0)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "caeiouyryptoaedizzinesaAAaAaabstetbcdfghdizzinessjklmnpqrstvwxmzyzmiousnessaAaaaaapgraphy", 35)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "psylchlol", 1)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "bcdfghjklmnaeioaeiaeiiyocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz", 33)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "AaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXW", 58)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "ssss", 0)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "tbcdfghjklmnvwxyzcryptoaphty", 3)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "caedizzinessiodizziznessssiouyography", 16)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "dizzinesscaedizzinessiouyryptaedizzinessiouyography", 22)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "aeioaeiiouyuy", 12)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "fnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaaaaaess", 52)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "bcdfghjklmnaeioaeiaeiiyocryiptofacetiespsylchlolspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz", 32)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "aoefnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaaaaaesso", 56)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "pslychol", 1)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyz", 40)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "aedizzineAsaAAaaAaaAaaaaa", 20)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "UCuoaoeioaeiouyeuayMNujTHX", 17)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "AMQRaAAcrypcaeiabsstemiousnessouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaI", 40)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "tbcdfghdizzitnessjmnpqrstvyptograAEIOUYaeioaeiotbcdfghjlmnpaeiotvwxyzyXWpyz", 22)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "aAAaAaaAaaaaapqrstvwxyz", 13)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "ABCDEIFGHIJKLSGTUVfnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaaaaaessWXYZ", 57)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "absbtbem", 2)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "aAAaAAcrypcaecaeiouyryptopgyiouyryptopgriaphytoaaoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyographyeioaeiocryiptofaceaaAaaaaaaAaaAaaaaa", 162)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "aeioaeiocryiyptofacetiousnesspgyuycrypteabstaeiiyebcdfghjklmnpqrstvwxaAAaAbicdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmaedizzinessiouyoegraphy", 88)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "bcdfghaaAaaaaatbabstemvpqrstvwxyzyz", 10)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "tbcdfghjklmoueyurstvwbtxyldz", 4)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "aooeioaouyeuy", 12)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "tbcdfghjklmnpyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouz", 45)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "aAAaAaaAaaaaatlbcadfghjklmnpqrstvwxyz", 14)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "tbcdfgzhdizzinessjklmnpqrstvwxwxyz", 3)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "aAAaAaaAaaaaatbcdfghjklmnvpqrsybdfghjklmnpqrstvwxyztograpxyz", 15)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "bcz", 0)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "absmtaieiiyem", 7)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "aediazzineAsaAAaAaaAaaaaa", 20)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "caeiouyryabsaediabstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaeiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmzzicryptaedizzaAAcryphcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemhy", 123)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "bcdfghjklmnpqrdizzinesvwx", 3)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "absaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaeiouyaAaaaaphynessioubtemaaaatbcdfghjklmnpqrstvwxyz", 68)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "bcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegratvwxyz", 29)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "aeypgtogryarpiao", 7)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "aeiifacetiousnessydiztbcdfghjklmnpyaoeiozcaediozzinessiouyryptaedizzinessiouyographyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness", 54)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "tbcdfgdhjklmnpqrqstvwxyz", 0)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "aoefnfnacetiousnahedizzinesaAAaAaaApsycholaaaaaaessacetiousnahedizzinesaAAaAaaApsycholaaayaaaesso", 56)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "tbcdfghdizzinnessjklmnpqrstvwxzyz", 3)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "caeiouyryabsaedizzicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraeioaphynessioubtemhy", 78)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocrytofacetiousnesspgraphyceaaAaaaaa", 44)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "tbcdfghjkmnpqraAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaatvwxyz", 88)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "AEIOUYYX", 5)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "abssteminoaAAaAaaAaaaaatbtcdfghjklmnpqrstvwxyzAAuEYXWussness", 23)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "AEIOUYaeioaeiouyaAAcrypcaeioeiabstemioousnessopaeiocryiptofaceaaAaaaAAaAaaAaaaaatbtcdfghjklmnpqrstvwxyzaaauyXW", 61)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgUCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaraphyceaaAaaaaa", 75)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "aAAcryptoayptographynaAaaiaaeiiyAaaaaa", 23)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "pslychpsycohol", 2)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "tbcdfghjklmnpyptpsycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogyograAEIOUYaeioaeiouyurstvwtxyz", 44)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "bcdfjklmnpqrdizzinesvwx", 3)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "crroKyrvCyptopgraphy", 4)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "UCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaa", 32)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "tbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouz", 46)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "UCUuMNNujX", 4)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "atbcdfghdizzinessjklmnpqrstvwxwxyzoeio", 8)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "tbcdfgdhdjklmnpqrqstvwxyz", 0)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "aAAaAAcrypcaecaaeiouyryptopgraphyiouyryptopgriaphytoaeioaeiocryiptofaceaAEIOaeioaeiocryiaAAcryptoayptographynaAaaiaaeiiyAaaaaaptofacetiousnesspgyuyaaaaAaaAaaaaa", 93)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "UCuWlDVSrhNaoaoeioaeiouyeuayMNujTHX", 18)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "cryptograpabsaedizzicryptaedUCuMNujTHXegraphynessioubtemaxyzhty", 21)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "aeioaeiocryipntofacetiousnesspgyuy", 18)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "tbcdfghAaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXWjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyz", 94)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnhessopaaeiocryptoffacetiousnesspgraphyceaaAaaaaaaazinessiouyography", 70)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "absbtabsstemioussnessem", 8)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "abcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousUCuMNujXnesspgyuycryepteaedizzinessiouyoegraphy", 60)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "aedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacbckdfghjklmnpqrstvwxyzetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphyzzinessioeuy", 68)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "bcdfghjsklmnpaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgUCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaraphyceaaAaaaaaqrdizzinessstvwx", 78)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "aAAaAaaAaaaaatbcdfghjklmnpqrstcdfghjkAlmnpqrstvwxyztograpyz", 16)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "ovCKyvvKC", 1)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "bcdfghjklncryptopgraphytbcdfghjkmnpqraAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaatvwxyzinessiouyz", 95)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "AEIOUYXXW", 5)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "tbcdfghAaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaeiouyuyXWjklmnpyptograAEIOUYaeioaeioouyaAAcrypauyXWuyuyXWpqrsyz", 82)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "abstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocmryiptohfacetiousnesspgyuycrypteaedizzninessiouypzaaAaaaaatbabstemvpqrstvwxyzyzm", 57)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "abssteminoAkBlAEYXWussness", 9)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousneeaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaa", 74)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "crayptopgraphy", 4)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "abcdfghjklmnaoeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousUCuMNujXnesspgyuycryepteaedizzinessiouyoegraphy", 61)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "bvwxaedizzinessiocaeiouyryptoaedizzinesaAAaAaabstemiousnessaAaaaaapgraphyuyyz", 39)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "aeioaeiocryiyptofacetiousnesspaedizzinessiouyoegraphy", 28)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "AAEYX", 3)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "oKyvcrypteaeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdiznessaedizzinessiouyoegraphyC", 43)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "UCUuMcaedizzinessiouyryptaedizzinessiouyographyNNujX", 22)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "crypteaedizzinoessiouyoegratbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzphy", 60)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "aAAaAaaAafnacetiousnessaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyz", 46)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "abvwxaedizzinessiouyyzediazzineAsaAAaAaaAaaaaa", 28)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "bcdfghjklcryptopgraphymnaeioaeiyocryiptohfacetiousnesspgypuycrypteaedizzinessiouyz", 28)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "py", 1)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "tbcgdfghjkhz", 0)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "aeioaeiocrytbcdsfghjklmnpyptograAEIOUYaeiobckdfghjklmnpqrstvwxyzaeiouyurstvwtxyziyptofacetiousnesspgyuycrypteabstaeiiyebcdfghjklmnpqrstvwxaAAaAbicdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzinessiouyzaaAaaaaatbabstemvpqrstvwxyzyzmaedizzinessiouyoegraphy", 105)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "ogrraphty", 3)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "atbctbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzio", 49)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "bcdfghjklmnaeioaeiocryiptofacetiousnessAEIOUYYXpgyuycrypteaedizzinessiouyoegratvwxyz", 34)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "UCuMNjaAAcrypcaeiabstaeitbcdfghjklmnvwxyzcryptoaphtyiyemeioaeiocryiptofaceaaAaaaaa", 35)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "diztbcdfghjklmnpypztograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdizness", 20)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "AEIOUYfaasiouyAaIaaXaacetiousnessXoW", 23)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "oKyvcrypteaeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouypsycholcaeiouyryptoaedizzinesaAAaAaaAaaaaapgraphyogyuyXWpqrstvwtxyzzdiznessaedizzinessiouyoegraphyC", 70)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "UCTX", 1)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "tbcdfghAaAAaycrypteaedizzinessiouyoegraphyaAaaAaaaaatlbcdfghjklmnpqrstvwxyzEIOUyaeioaeiocrpyiptofacetiousnesspgyuyYaeioaebcdfghjsklmnpaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryptofacetiousnesspgUCuMNjaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaraphyceaaAaaaaaqrdizzinessstvwxoaeiouyaAAcrypauyXWuyuyXWpqrsyz", 145)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "aeiouutbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyzy", 43)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "aooeio", 6)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeusnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyography", 107)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "diznabstaeiiyebcdfghjklmnpqrstvwxaAAaAbcdfghjklcryptopgraphymnaeioaecaeiouyryptopgriaphyiocryiptohfacetiousnesspgyuycrypteaedizzninessiouypzaaAaaaaatbabstemvpqrstvwxyzyzms", 58)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "caeiouyryptoaedizzinesaAAacryptopgraphyAaabstetbcdfghdizzinessjUCuoaoeioaeiouyeuyMNujTHXklmnpqrstvwxzyzmiousnessaAaaaaapgraphy", 53)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiabssteminoAkBlAEYXWussnessouyryptoaedizzinesaAAaAaaAaaaaapgraphyz", 49)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "abcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiotbcdfghjklmnvwxyzcryptoaphtyuyoegraphy", 58)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "aeeio", 5)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "aoeiocaedizzinessiouyryptaedizaAAcrypuyography", 23)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "bcdfAMQRIghjklmnpqrstvwxyz", 2)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "bcdfghjkUCuoaaedizzinessiouoeioaeiouyeuyMNujaAAaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofaceaaAaaaaaaAaaAaaaaaTHXlmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphypqrstvwxyz", 98)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "caeiouyryptoaeedizzinesaAAaAaabstetbcdxzyzamiousnessaAaaaaapgraphy", 34)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "aAAatbcdfghjklmnvwxyzAaaAaaaaatlbcadfghjklmnpqrstvwxyz", 14)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyrycryptoaphtyptopgriaphytoaeiabstemiousnhessopaaeiocryptoffacetiousnesspgraphyceaaAaaaaaaazinessiouyography", 72)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "abbsas", 2)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "crypteaedizzinoessiouyoegratbcdfghjklmnpoKyvCyptograAEabsasIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzphy", 62)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "caeioaedicryptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspeegraphyzzinessioeuyuyryptopgriaphy", 52)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeiouyryptoaeioaeiiouyuyaedizzinesaAAaAaaAaaaaapgraphyz", 51)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "aeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdidizzinesszness", 33)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "tbcdfghdizzinessjklmnpqrstvwxyzcrypaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaeiocryiptofaceaaAaabsaedizzicriyptaedizzaAAcrypcaeiouyryptopgriaphytoaeioaeiocryiptofacetiousnesspgyuyfacetieousnesspgraphyaAaaAaaaaainessiouyoegraphynessioubtemaaaatofacetieoussnesspgraphy", 120)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "absaedizzicryptaedUCuMNujTHXegraphynessioubtemaaaatbcdfghjklmnpqirstvwxyz", 22)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "tbcdfghajklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyz", 18)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "aAAcrypcaeiouyryptopgriaphytoaeiypgtogryarpabstemiousnessopaaeiocrytofacetiousnesspgraphyceaaAaaaaa", 46)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "caeiouyryptoaedizzinesaAAaAaabstetbcdfghdizzinessjklmnpqrstvwxzyzmiousnessUCuMNjaAAcrypcaeiabstaeiiyemeioaeiocryiptofaceaaAaaaaaAaaaaapgraphy", 67)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "aAAcrypcaeiouyryptopgriaphAMQRIytoaeiypgtogryarpabstemiousnessopaaeiocrytofacetiousnesspgraphyceaaAaaaaa", 48)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "aaw", 2)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "aAAaAaaAaaaaatbcdfghjkllmnpqrstvwxyz", 13)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "yuyYaeioaeiouyuyXW", 11)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "aAAaAaaAaaaaatbcdfghjklmnvpqrsybcdfghjklmnpqrstvwxyztograpxycaeioaAAaAaaAaaaaatbabstemvpqrstvwxyzuyryptoaeioaeiiouyuyaedizzinesaAAaAaaAaaaaapgraphyz", 66)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "aAAaAaaAaaaaatlbcadfghjklmnpqrstvwxtbcdfghdizzitnessjmnpqrstvyptograAEIOUYaeioaeiotbcdfghjlmnpaeiotvwxyzyXWpyzyz", 36)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "AaedizzinesaAAaAaAaaaaaI", 19)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "yptograAEIOUYaeioaeiottbEcdfyXWp", 16)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "aoeiocaedizzinessiouyryptaedizaAAcrypcaeiouyryptopgriaphytoaeiabstemiousinessopaaeaiocryptofacetiousnesspgraphyceaaAaaaaAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocryptofacetiousnesspgraphyceaaAaaaaaaazinessiouyography", 114)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "pslychpsyctbcdfghajklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyz", 18)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "oKCyvC", 1)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "UCuMNaeioaeiocryiptofacetiousnessapgyuy", 21)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "aedizzineAsaAAaaAaaAaaaaaUCuAEIOUYaeuioaeiouyiuyXWTX", 39)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "UCuMNjaAAcrypcaeiouyryptopaeiouutbcdfghjklmnpyptograAEIOUYaeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuyXWpqrsyzygriaphytoaeioaeiocryiptofaceaaAaaa", 74)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "abAAEYXWtems", 5)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "aeiifacetiousnessydiztbcdfghjklmnpyptograAEIOUYaeioaeiouyuyXWpqrstvwtxyzzdidizzinesszneabcdfghjklmnaeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyzeioaeiocryiptofacetiousnesspgyuycrypteaedizzinessiouyoegraphyss", 88)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "aAAcrypcaeiouyryptopgriaphytoaeiabstemiousnessopaaeiocrayptofacetiousnesspgraphyceaaAaaaaa", 45)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "UCuMNjaAAcrypcaeiouyryptopgriapphytoaeioaeiocryiptofaceacrayptopg", 29)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "clUaEPUIN", 5)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "aedizzineAsaAAaaabstemiousnessAaaAaaaaa", 26)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "apiao", 4)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "ABCDEIFGHIJKLSGTUVfnfnacetiousnahediinesaAAaAaaApsycholaaaaaaessWXYZ", 31)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "tbcdfghjklmoueybtxyldz", 3)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "absaeddizzinesscaedizzinessiouyryptaedizzinessiouyographyizzicryptaedUCuMNujaphynessioubtemaaaatbcdfghjklmnpqirstvwxyz", 42)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "crypteaedizziouyoegratbcdfghjklmnpoKyvCyptograAEIOUYaeeioaeioAEIOUYaeioaeiouyaAAcrypauyXWuyuaedizzinessiouzphy", 57)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "bvwxaedizzinessiocaeiouyryptoUCuWlDVSrhNaoaoeioaeiouyeuayMNujTHXaedizzinesaAAaAaabstemiousnessaAaaaaapgraphyuyyz", 57)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
}
