package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	if got := DigitSum(s); got != expected {
		t.Fatalf("case %d: DigitSum(%q) = %d, expected %d", c, s, got, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "", 0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "abAB", 131)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "abcCd", 67)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "helloE", 69)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "woArBld", 131)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "aAaaaXa", 153)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, " How are yOu?", 151)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "You arE Very Smart", 327)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "123", 0)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "ABCD", 266)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "abcd", 0)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "HELLOworld", 372)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, ":;<=>?@[\\]^_`{|}~", 0)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "ABC123def456GHI", 414)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "  A  B C  D  ", 266)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "UPPER", 396)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "lowercase", 0)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "Ab56", 65)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "lowrcase", 0)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "ABC123def45l6GHlowrcaseI", 414)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "1123", 0)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, ":;<=>?@[\\]^_`{ABC123def456GHI", 414)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "HELLOworrld", 372)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "lowercalowercasese", 0)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "  A  B C  D ", 266)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "  A   B  C  D ", 266)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "1Ab56cacbcd23", 65)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "HELrLOworrld", 372)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "1123ABCD", 266)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "12:;<=>?@[\\]^_`{|}~ABC123def456GHI3", 414)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "Ab556", 65)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "112lowercalowercasese3", 0)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, ":;<=>?@[\\]^_`{_|}~", 0)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "lowercase123", 0)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "  A   B  C  D 23", 266)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "  A  C  D ", 200)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "1Ab56caacbcd23", 65)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "   A  C  D ", 200)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "HELLOworld  A  B C  D  ", 638)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "HELLrOworrld", 372)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "112lowercalowercasese31123", 0)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "abcd1123A12:;<=>?@[\\]^_`{|}~ABC123def456GHI3BCD", 680)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "  A   B  C   D ", 266)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "abc1Ab56cacbcd23d", 65)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "HELrLOworrlHELLOworld", 744)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "UPPRER", 478)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "abcd1123A1C123def456GHI3BCD", 549)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "  A  B CC  D ", 333)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, ":;<=>?@[]\\]^_`{|}~", 0)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "lowercasese31123", 0)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "  A  B   A  C  D  C  D  ", 466)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "  A   B C  D ", 266)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "  AHELrLOworrld   B C  D ", 638)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "  A   C  D ", 200)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "abc1Ab56cacd23d", 65)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "  A   B    A  C  D C  D 23", 466)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "  A   B       A  B C  D A  C 3", 529)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "DABCD", 334)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "  A    A   B C  D B CC  D ", 599)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "abcd1123A12:;<=>?@[\\]^_`3{|}~ABC123def456GHI3BCD", 680)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "lowercalowe1Ab56caacbcd23casese", 65)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "AB  A  C  D C123def456GHHI", 686)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "lowrcacse", 0)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, ":;<=>?@[]\\]^_`{|", 0)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "  AHELrLOwo  A   B  C  D d   B C  D ", 904)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, ":;<=>?@[]\\]^_`  A  B C  D  {|}~", 266)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "  :;<=>?@[\\]^_`{ABC123def456G  A   B       A  B C  D A  C 3HIA  B C  D ", 1209)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "abcd1123A12:;<=>?@[\\]^_`3{|}~ABC123def4lowercase56GHI3BCD", 680)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "ABC123deIf456GHI", 487)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "  AHELr1123ABCDLO   B C  1D ", 904)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, ":;<=>?@[\\]^:_`{ABC123def=456GHI", 414)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "  :;<=>?@lC 3HIA  B C  D ", 478)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "112lowercaercasese31123", 0)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "UPR", 247)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "alowerwercasese", 0)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "  AabcdHELr1123ABCDLO   B C  1D ", 904)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "abcd1123A12  A  B C  D  :;<=>?@[\\]^_`{|}~ABC123def456GHI3BCD", 946)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "ABC123def:;<=>?@[\\]^_`{|}~456GHI", 414)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, ":;<:;<=>?@[\\]^:_`{ABC123def=456GHID  {|}~", 482)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, " HELLOworrld A   B  C   D ", 638)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "  AabcdHELr1123ABCDLO   BC  1D ", 904)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "abc1HELLOworrldAb56cacbcd23d", 437)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, ":;<=>?@[]\\]^_`{  AabcdHELr1123ABCDLO   BC  1D |}~", 904)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "1Ab56ca1cbcd23", 65)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "H:;<:;<=>?@[\\]^:_`{ABC123def=456GHID  {|}~", 554)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "  A   B    A  C  D  C  D 23", 466)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "abcd1123A12:;<=>?@[\\]^_ HELLOworrld A   B  C   D `3{|}~ABC123def456GHI3BCD", 1318)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "lowercasese23", 0)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "  :;<=>?@[\\]^_`{ABC123def456G  A   B    A   A  B C  A   B  C  D 23  D A  C 3HIA  B C  D ", 1540)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "112lowercalow HELLOworrld A   B  C   D ercasese3", 638)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "   A abcd C  D ", 200)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, ":;<:=>?@AB  A  C  D C123def456GHHI6GHI", 902)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "ABC123deabcd1123A12:;<=>?@[\\]^_`3{|}~ABC123def4lowercase56GHI3BCDIf456GHI", 1167)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, ":;<:;<=>?@[\\]^:_`{ABC123def=456GHID  UPPER{|}~", 878)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "  A   B   A  C  D  C  D  ", 466)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "112lowercalrow HELLOworrld A   B  C   D ercasese3", 638)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "URPPRER", 560)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "l    :;<=>?@[\\]^_`>{ABC123def456G  A   B       A  B C  D A  C 3HIA  B C  D A   B  C  D 23owercase", 1475)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "  A   B  C   D", 266)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "12:;<=>?@[\\`]^_`{|}~ABC123def456GHI3", 414)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "  :;<=>?  AabcdHELr1123ABCDLO   BC  1D lC 3HIA  B C  D ", 1382)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "lowercalowesle", 0)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "HELL   A  C  D Oworld", 572)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "ABC123def1Ab56ca1cbcd23456GHI", 479)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "ABC123def1Ab56ca1cbcd  AabcdHELr1123ABCDLO   BC  1D 23456GHI", 1383)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, ":;<=>?@[\\]^_`{;_|}~", 0)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "  A   B    AHELr1123ABCDLO   B C  1D   AAb556", 1165)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "HEL  AHELrLOwo  A   B  C  D d   B C  D LOworld", 1276)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "1A$Bc&Def3@F", 269)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1197)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "THISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACES", 3975)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "ABCDEFGHIJKLMNOPQRSTUVWXYZ", 2015)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 5624)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "HELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.", 2262)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 8118)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890", 2089)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "tHisIsaCrazyMiXofUPPERandloWercaseLENTERS", 1401)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "This\nis\ta\ttest\twith\nnewlines\tand\ttabs", 84)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "with", 0)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "tHisIeLENTERS", 686)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "and", 0)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "tabs", 0)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACES", 3975)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS", 1483)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 6325)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "witWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 8202)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "is", 0)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "THISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACES", 6064)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2603)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "newlines", 0)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines", 2015)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "a", 0)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACES", 6970)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7371)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "ttabs", 0)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "tHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 9454)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESACES", 10945)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 4865)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 9974)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "This", 84)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "aHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.d", 2330)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 8498)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890", 10207)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloWeBrcaseLENTERS", 1736)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "Thhis", 84)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "ABCDEtHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSFGQRSTUVWXYZnewlines", 10785)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "witWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 13826)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "12345ABCDEFGHJIJKLMNOPTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nQRSTUVWXYZ67890", 6954)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "ABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesand", 2015)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2189)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2603)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 7639)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "ABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesand", 3212)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYELETTERS.WercaseLENTERS", 7887)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesandY?IHopDeYOURdayISgoingWELL.d", 5542)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "Thshisd", 84)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "tHisRIsaCrazyMiXofUPwitWOWTHIttabs.WercaseLENTERS", 1734)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 8586)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "newlwines", 0)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACES", 7042)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5n", 7054)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.JIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACES", 9232)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "newlinThhis", 84)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "ThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10058)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTCODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 4932)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 4865)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "This\nis\ta\ttest\twith\nnewlines\tans", 84)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "aaaaaABCDEFGHIJKLMNOPQRWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.STUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRZ", 11728)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7279)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "THISISALONGST12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890RINGWITHMANYUPPERCASELETTERSANDNOSPACES", 14182)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloWeBrcaseLENTERRS", 1818)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "iABCDEFGHIJKLMNOPQRSTUVWXYZs", 2015)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890", 10293)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "ABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesand", 10133)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTUVWXYZnewlind", 2099)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZ", 5701)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890", 9798)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5tABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesand4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 12736)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 8655)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thRy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sis5sn5t5M5t5n", 4382)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10300)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 15355)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ", 8122)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$Bc&Def3@FandloWeBrcaseLENTERRS", 11951)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BLENTERRS", 11660)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n", 3813)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "JZApAM", 371)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "nWOWTHISISSUCHALONGSLTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESASELETTERS.ewlinThhis", 14342)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11404)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 6414)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinesandY?IHopDeYOURdayISgoingWELL.d", 4552)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "newines", 0)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "ABCDEFGHIJKLMNOPMQRSTUVWXYZnewlines", 2092)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "JZMApAM", 448)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "tHisIsaCrazyMiXofUPPERandloWercaseLENaTERS", 1401)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 4570)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2272)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "12345AB0", 131)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890", 6718)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.PPER1A$Bc&Def3@FandloWeBrcaseLENTERRS", 10473)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "tHisIsaCrazyMiXofUPPERandseLENTERS", 1314)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "tHisIsaCrazyMiXofUPPER1A$Bc&Decf3@FandloWeBrcaseLENTERS", 1736)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n55t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2189)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 6426)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "weeZIF", 233)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "This\nis\ta\ttest\twith\nnewlines\tasns", 84)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "12345UVWXYZ67890", 525)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5n", 2195)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "ABCDEFGHIJKPQRSTUVWXYZnewlines", 1705)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2272)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n", 3813)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERS", 1481)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10056)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7890)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5n", 4688)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "tHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVEWRFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 9541)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "bsSPbpM", 240)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "12345ABCDEFGHJIJThis\nis\ta\ttest\twith\nnewlines\tansKLMNOPQRSTUVWXYZ67890", 2173)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "THISISALONGSTRINGWITHMANYUPTPERCASELETTisERSANDNOSPACESWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10384)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "isThis\nis\ta\ttest\twith\nnewlines\tand\ttabs", 84)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "12345UVWXYZ678W90", 612)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "newlinThhiTHISISALONGSTRINGWITHMANYUPTPERCASELETTisERSANDNOSPACESWLOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.s", 10544)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 11254)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOS12345ABCDEFGHJIJKLMNOPTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nQRSTUVWXYZ67890PACESWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 17254)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "WOWTHISIStHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 15779)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1267)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "T12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesandOSPACES", 6809)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "ansFGHIJKLMNOPQRSTUVWXYZnewlind", 1680)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOMWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10377)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "Thhihs", 84)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "tHisRIsaCraXzyMiXofUPPERandloWercaseLENTERS", 1571)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "This\nis\ta\ttest\twith\nnewleines\tand\ttabs", 84)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "12345AB20", 131)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloWeBrcaseLaENTERS", 1736)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "TtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYELETTERS.WercaseLENTERS", 7971)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "witWOWTHISISSUCHALOOREVENALARGBUFFER.ITASJUSTSOMANYUPPERCASELETTERS.", 4841)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "THISISALONGSTRIN12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890GWITHMANYUPPERCASELETTisERSANDNOSPACES", 14268)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTUUVVVVWWWXXXYYYZZMZ", 5617)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.QQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 11399)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "newiThhisnes", 84)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10547)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGiABCDEFGHIJKLMNOPQRSTUVWWXYZsIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 8528)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "tHisOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 5802)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "rpaKTAnTG", 379)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 5699)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.d", 4082)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQVVVWWWXXXYYYZZZ", 4447)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "ansFGHIJKLMNOPQRSTUVWXYZnewind", 1680)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "bsPSPbp", 243)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis\nis\ta\ttest\twith\nnewlines\tasnsZ67890", 4422)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "mPZHOE", 390)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOTUUVVVVWWWXXXYYYZZZ", 3986)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "ans", 0)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "isThis", 84)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 4942)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 11254)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIsaCrazyMiXofUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 9981)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10625)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQDRSTUVWXYZnewlind", 2167)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "ansFGHIJKLMNOPQDRSTUVWXYZnewlind", 1748)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "rpaKTAnTAG", 444)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ", 8362)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOv5t5sn5t5M5t5n", 3121)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "ABCDEThis\nis\ta\ttest\twith\nnewliTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nSTUVWXYZnewlind", 3714)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "rpaKKTAnTG", 454)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "This\nis\ta\ttest\twith\nnewleidnes\tand\ttabs", 84)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis", 4332)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "tHisIsaCrazyMABCDEFGHIJKLEMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BLENTERRS", 11729)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "new12345UVWXYZ678W90ines", 612)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "whitth", 0)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "1A$Bc&Dandef3@F", 269)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "aaaaMaABCDEIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ", 6249)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7279)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALIONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 6499)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nThhis", 4949)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERaTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACESseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 13770)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 11385)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "1XYZ67890", 267)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "newlinThhiTHISITh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nETTERS.s", 5882)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 21716)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNJOTUUVVVVWWWXXXYYYZZZ", 4060)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890", 16589)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "Thhhihs", 84)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2272)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "aaaaabbbbbbccccccddKdePQQQQVVVWWWXXXYYYZZZ", 1799)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "tHisRIscaCrazyMiXofUPPERandloWercaseLENTERS", 1483)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "ansFGHIJKLaHELLOthereWHATareYOUdoingTODAABCDtHisIsaCrazyMiXofUPPERandloWercaseLENaTERSEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dYZnewlind", 6173)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOMWFTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10447)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5S5T5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinesandY?IHopDeYOURdayISgoingWELL.d", 4552)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10056)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "12345ABCDEFGHJIJThis\nis\ta\ttest\twith\nnewlines\tansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890", 6505)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "HELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELtL.", 2262)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFRUPPERCASELETTERS.Z697890", 6800)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "ABCDMNOPMQRSTUVWXYZnewlines", 1512)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "This\nis\ta\ttest\tw\tith\nnewlines\tans", 84)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "ad", 0)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIrpaKTAnTGsaCrazyMiXofUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 10360)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "newleidnes", 0)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS", 4499)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "Th!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 6984)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 9911)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5ahCrazyMiXofUtPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 10952)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "whitth12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890", 2089)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "12345ABCDEFGH12345ABCDEFGHJIJThisJIJKLMNOPQRSTUVWXYZ67890", 2942)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWtELL.d", 4082)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "12345UVtHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.PPER1A$Bc&Def3@FandloWeBrcaseLENTERRS78W90", 10731)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "newlinThhiTHISISALONThis\nis\ta\ttest\twith\nnewlines\tasnsSWLOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.s", 7418)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "wh12345AB20itth", 131)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOWTHISCISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10367)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis", 4408)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJKLMNOPQRSTUVWXYZ67890", 3769)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "whitth12345ABCDEThis\nis\ta\ttest\twith\nnewlines\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890", 3440)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "ansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewind", 8650)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 5641)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5tERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3458)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJRKLMLNOPQRSTUVWXYZ67890", 3927)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "tHisOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS", 5421)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1285)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "12345UVWXYZaHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWtELL.dW90", 4694)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlind", 2099)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5tH5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10046)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BERRS", 11353)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5tTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACES5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 8239)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "1A$Bc&Dandef3", 199)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890", 27214)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "asnsZ67890", 90)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "tHisIsaCrazyMiXofUPPER1A$Bc&Decf3@FandloWeBrcaisThis\nis\ta\ttest\twith\nnewlines\tand\ttabsLENTERS", 1820)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "neewines", 0)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "neewinees", 0)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercasWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.eLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n", 11931)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKisKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZ", 5701)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWONDERIFITWILLOVERFLOWwh12345AB20itthMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10187)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "ZGxrhSo", 244)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "WOWLONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 5574)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "12345B20aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 5765)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "HELLOthereWHATareYOUdoingTODAY?IHYopeYOURdayISgoingWELtL.", 2351)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5shr5t5SS5t5v5t5sn5t5M5t5n", 1220)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "THISISALONGSTRandINGWITHMANYUPPERCASELETTisERSANDNOSPACESWOWTHISCISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 10367)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlind", 13484)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t55pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS", 4499)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKisKKKLLLLMMMMNNNNOOOOPPPQTTUUVVVTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYYYZZMZ", 5304)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "Thins\nis\ta\ttest\twith\nnewlines\tasns", 84)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "ansFGHIJKLaHELLOthereWHATareYOUdoingTODAABCDtHisIsaCrazyMiXofUPPERandloWercaseLENaTERSEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm55g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dYZnewlind", 6173)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "This\nTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESis\ta\ttest\twith\nnewleidnes\tdand\ttabss", 6148)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "tHisIsaCrazyMiXofUPPER1A$Bc&Decf3@FandloWeBrcaisThis", 1279)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATIareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 11458)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "1234B20", 66)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYTansFGHIJKLiMNOPQRSTUVWXYZnewlindhis\nis\ta\ttest\twith\nnewlines\tasnsZ67890", 6102)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "newisThis\nis\ta\ttest\twith\nnewlines\tand\ttabsines", 84)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPTHISISALONGCESACES", 8026)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "nenewiThhisneswlwines", 84)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "THISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESis", 6064)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "test", 0)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t55v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2272)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercasWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANmPZHOEYUPPERCASELETTERS.eLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n", 12321)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlind", 12299)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "HELLOthereWHATareYOUdoingTODAY?IHopeYOURdaeyISgoingWELL.", 2262)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "tHisIsaCroazyMiXofUPPERandloWercaseLENTERS", 1401)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "newlwineaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZs", 5701)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "12345ABCDEFGHJIJKLMNOIPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890", 10366)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "12345ABCDEFGHJIJKLMNOPQRSTUVTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5nsn5t5M5t5nTUVWWXYZsIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 14543)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "newlinesTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5neewinesthytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2272)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "1X6YZ6789ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5n0", 4955)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "aaaaabbbbbbccccccisKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZ", 4678)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "THISISALONGSTRINGWITHMANYUPPERCASELETTisERSANDNOSPWOWLONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.ACESWOWTHISCISSUCHALONGSTRINGIWONDEABCDMNOPMQRSTUVWXYZnewlinesLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 16373)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "THISISALONGSTRINGWITHMANYUPTPERCASELETTisERSANDNOSPACESWOWTHISISSUCHALONGSTRINGIWONDERIFaaaaabbbbbbccccccisKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 15062)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS", 24613)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "1A$Bc&Dand12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890f3@F", 2358)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "HELLOthereWHATODAY?IHopeYOURdayISgoingWELtL.", 1925)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Tht5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dans", 3847)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 4644)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "tHisIsaCrazyMiXofUPPER1A$Bcef3@FandloWeBrcaseLENTERRS", 1750)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "whitth12345ABCDEFGHJIJansFGHIJKLMNOPQRSTUVWXYZnewlindKLMNOPQRSTUVWXYZ67890", 3769)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890bbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890", 32866)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "tHisRIscaCrazyMiXofUPPERandloWetHisRIsaCrazyMiXofUPPERandloWercaseLENTERSrcaseLENTERS", 2966)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "ithwlwiwnes", 0)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "aaaaabbbbbbcccccbcdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 4644)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5ncm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n55n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7371)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "tHisIeLENTERTh!s!s$0nly4t3s12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5Nyn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890bbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890t!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS", 37365)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "aaaaabbbbbtHisIsaCrazyMiXofUPPERandloWercaseLENaTERSVVVTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYYYZZMZ", 3558)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "ABCDEFGHIJKLMisThiswlinesand", 1007)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2whitth12345ABCDEThis\nis\ta\ttest\twith\nnewlines\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10719)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTUVWXYZnewlindTSJUSTSOMANYELETTERS.WercaseLENTERS", 6850)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5mI5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS", 24686)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 14291)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Tht5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dansZGxrhSo", 4091)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t12345AB05Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1398)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "w", 0)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "dad", 0)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5tTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OSPACESNDNOSPACES5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 29955)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n55n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 6585)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5tS5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWtELL.d", 4165)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisILeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 21792)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "ABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesThis", 2099)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5mI5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPEThinsRCATERS.WercaseLENTERS", 24770)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "rpaKTAnnTAG", 444)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5ahCrazyMiXofUtPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.JIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESt5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 20184)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "ABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5Tn5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesand", 3296)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "ww", 0)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 10418)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "ABCDEThis", 419)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS55t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7279)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "tabsLENTERS", 541)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "neweines", 0)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "Th!s!HELLOthereWHATODAY?IHopeYOURdayISgoingWELtL.s$0nly42t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3192)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITIWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BERRS", 11426)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "newleidntHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSes", 8586)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCH12345ABCDEFGHJIJThis\nis\ta\ttest\twith\nnewlines\tansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThisLMNOPQRSTUVWXYZ67890ALONGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWONDERIFITWILLOVERFLOWwh12345AB20itthMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 16692)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "12345ABCDEFGHJIJKLMNOPQRSTUVJWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 6500)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5S5T5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinesandY?IHopDeYOURdayISgoingWELL.d305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOv5t5sn5t5M5t5n", 7673)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "ii", 0)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "THISISALONGST12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWO1NDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFETTERSANDNOSPACES", 9992)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "JZAJpAM", 445)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t12345AB05Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 7097)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "tHisRIzyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPRERCASELETTERS.WercaseLENTERS", 8601)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS", 9645)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJ2345ABCDEFGHJIJThisJIJKLMNOPQRSTUVWXYZ67890NNNNJOTUUVVVVWWWXXXYYYZZZ", 5542)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "Tishhhihs", 84)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "tHisRIsaCrazyMiXofUPPERandABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlindloWercaseLENTERS", 13782)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t123454ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11404)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHaaaaabbbbbbccccccdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 12283)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "xP", 80)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 12695)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "Thinsn\nis\ta\ttest\twith\nnewlines\tasns", 84)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "12345ABCDEFGHJ", 622)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "tHisRIsaCrazyMiXofLUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 8662)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "whitth1s\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890", 3021)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 11804)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISNISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890", 16667)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "newl12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlindXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisines", 16390)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisILeLENTERSercaseLENTERTS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 24696)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "12345ABCDEFGHJIJThis", 853)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "212345AB20", 131)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sns5t5M5t5nv5t5sn5t5M5t5nS", 4499)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "THISISALONGSTRINGWITHMANYUPPERCASEL12345ARBCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACES", 6146)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "Tishhhih1X6YZ6789ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5n0s", 5039)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZ12345ABCDEFGHJIJKLMNOIPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890ZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 32082)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "12345ABCDEFGHJIJKLMNOPQRSTU12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisVWXYWOWTHISISSUCHALIONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 12140)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "1678W90", 87)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 3035)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVEENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS", 9714)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "123FGHJIJThis", 518)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "tHisIsaCraaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZThisERS", 6229)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "btabs", 0)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$tHisIsaCrazyMABCDEFGHIJKLMNWOWTHISISSUCHALONGSTRINGIWONDERIFITIWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BERRS0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.d", 15508)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "ABCEDEThis", 488)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "tHisRIscaCrazyMiXofUPPERandloWercaseLENTERSd", 1483)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "ABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisILeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5Tn5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesand", 25088)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn15t5M5t5nUVWXYThis", 4408)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TdadS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5n", 2195)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "tHitWOWTHIttabs.WercaseLENTERS", 1182)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t55v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m55t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2272)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "whitth1s\tasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$-0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890", 3021)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENtHisRIscaCrazyMiXofUPPERandloWercaseLENTERSdeLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS", 5664)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "ZGxrhS", 244)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans", 24697)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5newlinThhiTHISITh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nETTERS.sCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 26466)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "Thshissd", 84)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "dmFWhHwdrnenewiThhisneswlwines", 313)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "aaaaMaABCDEIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nYYYZ", 13123)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJRKLMLNOPQRSTUVVWXYZ67890", 4013)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "newasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnes", 7870)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIansFGHIJKLMNOPQTHTHISISALONGSTRINGWITHMANYUPLPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 14367)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWCELLTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS", 7981)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "THISISALONGST12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890RINGWITHMANYUPPERCASELETTERSANDNOSPACES", 13938)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "tHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYRUPPERCASELETTERS.WercaseLENTERS", 9536)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "tHisRIsaCrazyMiXofUPPERandABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDZGxrhSoeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tansFGHIJKLiMNOPQRSTUVWXYZnewlindloWercaseLENTERS", 14026)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "tHisRIzyMiXofUPHALONGSTRINTGIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPRERCASELETTERS.WercaseLENTERS", 8065)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "112345UVWXYZ67890", 525)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVEENALARGBUFFER.ETef3@FaLndloWeBrcaseLENTERRS", 9790)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "WOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.", 10546)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "tabsines", 0)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "wwaaaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZd", 7639)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "ansK12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!", 2271)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SithS5t5v5t5sn5t5M5t5n", 7279)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5nZGxrhS", 4932)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "bPsSPbpM", 320)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "wwaaaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggXHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZd", 7727)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "12345ABCDEFGHJIs", 695)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "Tishs", 84)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "rpaKTtHisRIscaCrazyMiXofUPPERandloWercaseLENTERSdAnTG", 1862)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5Ut5n", 4773)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "ABCDEFGHIJKLMNOPQRSTUVWXYZn1A$Bc&Def3@Fewlinesand", 2284)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "aHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_.c@5ES.4305t5nn5t5v5ff5mm5g55gn5t5Tht5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5YZnewlinURdayISgoingWELL.dansZGxrhSo", 4091)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "12345B20", 66)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "aaaaabbbbbbcccccbcdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSSTTTTUUVTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5bsSPbpM5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nZZ", 5926)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "ABCDMNOPMQRSTUVWXYZinewlines", 1512)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "newleines", 0)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "dand", 0)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "12345Th!s!s$0nly4t3st!sng-1&2d%3*4@5_c@5ESnWOWTHISISSUCHALONGSLTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESASELETTERS.ewlinThhis.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nUVWXYThis", 18750)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5WmaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS55t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 15236)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n55n5t55Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 6585)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "THISISALONGSTRINGneewinesWITHMThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 21312)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdaoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@eFandloWeBrcaseLENTERRS", 9645)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "12345ABCDEFGHJIJKLMNOIGPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASErpaKTAnnTAGLETTERS.Z67890", 10881)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "tHisRIscaCrazyMiXofUPPtHisIsaCraaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZThisERSloWercaseLENTERSrcaseLENTERS", 8102)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "whitth12345ABCDEThis", 419)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRIWOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.NGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 20602)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "THTHISISALONGSTRINGWITHMANYUPPERCASEL1ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SithS5t5v5t5sn5t5M5t5nVWXYZ67890ETTERSANDNOSPACESNDNOSPACES", 12600)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES\nis\ta\ttest\twith\nnewlines\tanaaaaMaABCDEIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSbsSPbpMPACESNDNOSPACESTTTUUVVVVWWWXXXTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nYYYZsFGHIJKLiMNOPQRSTUVWXYZnewlind", 25422)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "1A$Bc&Dandef3aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHQHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 15635)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "12345Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERaTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACESseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nB20", 13836)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "aaaaaABCDEFGHIJKLMtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWABCDEThisNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 12873)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "aaaaaABCDEFGHIJKLMtHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWABCDEThisNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5S5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIIJJJJKKKKLLLLMMMMNNNPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 12479)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sTh!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS", 11084)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLSSTTTTUUVVVVWWWXXXYYYZZZ", 5645)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "ansFGHIJKLMNOPQRSTUVnWXYZnewind", 1680)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTOD5AY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5WmaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t55v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nzyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS55t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 17441)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "aaaaabbbbbbcccccbcdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQQRRRbRSSSSTTTTUUVVZZ", 4725)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "aaaaNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 2554)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "HELLOthereWHATareYOUdoingTODAY?IHYopeYOURdayThinsgWELtL.", 2279)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandlLoWeBrcaseLaENTERS", 1812)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "Th!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn512345ABCDEFGHJIJKLMNOPTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nQRSTUVWXYZ67890t5M5t5n", 13938)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "MSrP", 240)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "ansFGHIJKLMNOPQRSTUVWXYZnewliGnd", 1751)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "newasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5tT5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnes", 7954)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "Th!s!s$0nly4t3st!ng-1&2%3*4@5a_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2189)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLtabsLENTERSMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACES", 7583)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "newasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPaHELLOthereWHATareYOUdoingTODAABCDEFGHIJKLMTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNOnPQRSTUVWXYZnewlinesandY?IHopDeYOURdayISgoingWELL.dPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnes", 13412)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "12345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISNISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMAABCDMNOPMQRSTUVWXYZinewlinesNYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890", 18179)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "tHisIsaCrazyMiXofUPPER1A$Bc&Def3@FandloansFGHIJKLiMNOPQRSTUVWXYZnewlindXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisinesWeBrcaseLaENTERS", 5367)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "mw", 0)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "123O45Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nABCDMNOPMQRSTUVWXYZinewlinesOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 6847)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4KtHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETef3@FandloWeBrcaseLENTERRS5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans", 34342)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "newTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M!5t5nlinThhis", 3897)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOv5t5sn5t5M5t5nENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n", 6934)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "Tihshhhi123FGHJIJThishs", 602)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "tabsLEasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890NTERS", 3562)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "THISISALONGSTRINGWITHMANYUPaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJOPPPQQQQRRRbRSSSTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nSTTTTUUVVZZPERCASEL12345ARBCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACES", 17071)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLfENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 4942)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "rpaKnKTAnTG", 454)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTNERS\ta\ttest\twith\nnewlines\tans", 24775)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "btab", 0)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "This\nis\ta\ttelst\twith\nnewlines\tand\ttabs", 84)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "tHisIsaCrazyMiXofUPPLER1A$Bc&Decf3@FandloWeBrcaisThis\nis\ta\ttest\twith\nnewlines\tand\ttabsLENTERS", 1896)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLtabsLENTERSMNOPQRSTUVWXYZ67890ETTHERSANDNOS", 6469)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "rZGxrhS", 244)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "newlinThhiTHISITh!s!s$0nly4t3sHELLOthaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLYOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.QQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nETTERS.s", 17281)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "12345BAB0", 197)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yMn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TSt5SS5t5v5t5sn5t5M5t5n", 4877)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJJ2345ABCDEFGHJIJThisJIJKLMNOPQRSTUVWXYZ67890NNNNJOTUUVVVVWWWXXXYYYZZZ", 5616)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "THISISALONGSTRINGWITHMANYweeZIFRSANDNOSPACES", 3146)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJKLMNOPQRSTUVWXYZ678", 3769)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "rTpaKnKTAnTG", 538)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALOtHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sns5t5M5t5nv5t5sn5t5M5t5nSNGSTRINGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 14555)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "aHSgoingWELL.d", 463)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "asnsSWLOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.s", 6484)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "ansFrpaKTAnnTAGGHIJKLMNOPQRSTUVnWXYZne12345UVWXYZ678newleidntHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSes90wind", 11235)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "tHisRIsaCrazyMiXofUPwitWOWTHIttabs.Wercas12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGiABCDEFGHIJKLMNOPQRSTUVWWXYZsIWONDERIFITWILLOVERFLOWMELETTERS.Z67890eLENTERS", 10262)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "rnao", 0)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "THISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5ahCrazyMiXofUtPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5THTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHHELLOthereWHATarteYOUdoingTODAY?IHopeYOURdayISgoingWELL.JIJKLMNOPQRSTUVWXYZ67890ETTERSANDNOSPACESNDNOSPACESt5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nRSANDNOSPACES", 20184)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t55n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 9974)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "aaaaMaABCDEFGHIJKABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTUVWXYZnewlindLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZZ", 10221)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "asnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890", 3021)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "tabss", 0)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "tHisIsaCrazyMABCDEFGHIJKLMNWOWTROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.OPQRSTUVWXYZnwithewlinesandiXofUPPER1A$BLENTERRS", 7489)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "rpAnTAG", 285)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "tHisRaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLSSTTTTUUVVVVWWWXXXYYYZZZIsaCrazyMiXofUPwitWOWTHIttabs.WercaseLENTERS", 7379)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTER7890ETTERSANDNOSPACESNDNOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 5417)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "tHisIsaCrazyMiXofUWOWTHISISSUaHELLOthereWHATarERRS", 2347)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "witWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCERS.", 7672)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "T12345ABCDEFGHJIJKLMTHTHISISALONGSTRINGWITHMANYUPPERCASEL12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890ETTHERSANDNOSPACESNDNOSPACESNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONABCDEFGHIJKLMNOPQRSTUVWXYZnewlinesandOSPACES", 13851)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHaaaaabbbbbbccccccdddeeefffggggHHHHHIIIJIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVXYYYZZZ", 11846)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "Thins\nis\ta\ttest\twith\nnewlisnesns", 84)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFEMANYUPPERCASELETTERS.Z67890", 9483)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "tHisRIzyMiXofUPHALONGSTRINTGIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFXER.ITSJUSTSOMANYUPPRER.WercaseLENTERS", 7234)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "aaaaNNZGxrhSOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 2798)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "rGTpaKnKTAnTG", 609)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "12345B20aaaaabbbbbbccccccddKdeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOWWXXXYYYZZZ", 3446)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "aaaaMaABCDEFGHIJKABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQRSTThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5Ut5nUVWXYZnewlindLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaETTHERSANDNOSPACESNDNOSPACESTTTUUVVVVWWWXXXYYYZZJZ", 15068)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t55pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nWOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.S", 15045)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "aaaaabbbbbbccccccdddeThis\nis\ta\ttest\twith\nnewleines\tand\ttabseefffggggHHHHHIIIIJJJOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 3119)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "This\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOW5THISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans", 24697)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGABCDEtHisRIsaCrazyMiXofUPwitWOWTHISISSUCHALONGSTRINTGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSFGQRSTUVWXYZnewlinesSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFEMANYUPPERCASELETTERS.Z67890", 20268)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "ABCDEThis\nis\ta\ttest\twith\nnewlines\tansFGHIJKLMNOPQDRSiTUVWXYZnewlind", 2167)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "aaaaMaABCDEFGHIJKABCDEThis", 1266)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "hTiishhhihs", 84)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "123O45Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nABCDMNOPMQRSTUVWXYZinesOSPACESRSTUVWXYZnewindsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThis", 6847)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "tHisERIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIsaCrazyMiXofansFGHIJKLMNOPQDRSiTUVWXYZnewlindUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERS", 11798)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWONDERIFITWILLOVERFLOWwh12345AB20itthMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 7426)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITORORTHISISALONGSTRIN12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890GWITHMANYUPPERCASELETTisERSANDNOSPACESEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890", 24561)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "aaaaMaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNaaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNMNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZ", 15432)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5tThis\nistHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTE5RS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS\ta\ttest\twith\nnewlines\tans5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 25964)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mmY5g55gn5t5Th5t5yn5thy5ht5t5S5t5aaaaaABCDEFGHIJKLMNOPQRSTUVWXYZbbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZt5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10636)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "Thins", 84)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "aaaYaabbbWbbbccccccddKdePQQQQVVVWWWXXXYYYZZZ", 1975)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnThins\nis\ta\ttest\twith\nnewlisnesnsewindIJRKLMLNOPQRSTUVVWXYZ67890", 4097)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "aaaaNNOOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 2633)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n512345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONG5STRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFEMANYUPPERCASELETTERS.Z67890t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 10750)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "ABCDEThisTHISISALONGSTRINGWITHMANYUPPERCASELETTisEThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHoABCDEFGHIJKLMNOPQRSTUVWXYZTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th05t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsahCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5ABCDEFGHIJKLMNOPQRSTUVWXYZn1A$Bc&Def3@Fewlinesandt5v5t5sn5t5M5t5nRSANDNOSPACES", 14088)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t25v5t5sn5t5M5t5n", 4688)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "nRGf", 153)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "tHitWOWTHIttabs.WercaseLENTRS", 1113)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "Th!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercasWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5n", 10157)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "an", 0)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "ThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nv5t5sn5t5M5t5nv5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 17112)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "aaaOaNNOOOOPPPQQQQRRRbRSSSSTTTTUUVVZZ", 2633)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "ansFrpaKTAnnTAGGHIJKLMNOPQRSTUVnWXYZne12345UVWXYZ678newleidntHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERIFITWILLPERCASELETTERS.WercaseLENTERSes90wind", 7107)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "Th!s!s$0nly4t3sTt!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZMZn5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nwitWOWTHISISSUCHALONGSTRINTGIWONDERIFIaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZ12345ABCDEFGHJIJKLMNOIPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOVWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z67890ZZTWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 32166)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "TrpaKnKTAnTG", 538)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "12345ABCDEFGHJansFGHIJKLMNOPQRSTUVWXYZnewindIJRKLMLNOPQRSTUVWXYZ67890mOPZHOE", 4396)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "ThshissTd", 168)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "Th!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SSbtab5t5M5t5n", 1267)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "ThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnewlines5shr5t5SS5t5v5t5sn5t5M5t5nZGxrhttabs", 4849)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHATh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g5yS5gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSs5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890", 12070)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "hTiishhhiaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZhs", 5708)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "LjZfMMKsDj", 463)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "aithand", 0)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYO5URdayISgoingWELL.t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERThhiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 14923)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th55t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t55pn5t5shr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nWOWTHISISSUCHALONGSTRINGIWONDERIFIT.ETTERTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNONOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nS.S", 15123)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "tHisOVERFLOWMYTEXTEDITORORETh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5mI5t5nms5t4K5t5ms512345ABCDEFGHJIJKLMNOPQRSTUIVW12345ABCDEFGHJIJKLMNOPQRSTUVWXYWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSOMANYUPPERCASELETTERS.Z67890XYnewasnsFGHJIJKLMNOPQRSTUVWXTh!s!s$0nly4t3st!ng-1&2%3*4@5seLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nYZ67890%3*4@5_c@5ES.4305t5n5t5v5ff5maHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5neidnesWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFUPPERCASELETTERS.Z697890tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nVENALARGBUFFER.ITSJUSTSOMANYUPPERCATERS.WercaseLENTERS", 32556)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "tHisIeLENTERTh!s!s$0nly4t3st!ng-1&*2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERS5t5m5t5sTh!s!s$0nly4t3st!ng-1DERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.Z678905S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nn5t5sThisTh!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.t!ng-1&2ABCDEFGHIJKLMNOPQRSTUVWXYZnIewlines5shr5t5SS5t5v5t5sn5t5M5t5nhr5t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5sn5t5M5t5nS", 15845)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "12345ABCDEFGHJIJKLMNOPQRSTU12345Th!s!s$0nly4t3st!sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thytHisIeLENTERSercaseLENTERSL5t5m5t5sn5ST5TS5t5n5tHisRIsaCrazyMiXofUPHALONGSTRINTGIWONDERItHisRIrpaKTAnTGsaCrazyMiXofUPPERandloWercaseLENTERSFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.WercaseLENTERSt5n5t5Ar5t5pn5t5shr55t5SS5t5Th!s!s$0nly4t3sHELLOthereWHATareYOUdoingTODAY?IHope5t5sn5t5M5t5nv5t5tHisIsaCrazyMiXofUPPEPRandloWercaseLENaTERSWXYThisVWXYWOWTHISISSUCHALIONGSTRINGIWONDERIFITWILLOVERFLOWMELETTERS.Z67890", 22500)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "Ths", 84)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "ABCDEwhitthXYZnewlinesThis", 686)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t55S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar55t5M5t5n", 2437)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "bans", 0)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "WOWTHISISSUaHELLOthereWHATareYOUdoingTODAY?IHopDeYOURdayISgoingWELL.dCHALONGSTRITh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUPPERandloWercaseLENTERS5tTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5tHisRIsaCrazyMiXofUaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZS5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5m5t5sn5ST5TS5t55n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nNGtHisIsaCrazyMiXofUPPERandloWercaseLENTERSIWOaNDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ETTERS.", 20030)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, " ", 0)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, " aBcDeF12* ", 204)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "ABCabc", 198)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "A", 65)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "hellothere", 0)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "abc", 0)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "ABC", 198)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "AThis\nis\ta\ttest\twith\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 2099)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "THISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESThis", 4059)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ", 2034)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "THISISALONGSTRINGWITHMANYUPPERCASELERSANDNOSPACESThis", 3822)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1197)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSSALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 5311)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9798)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "ABCDEFKLMNOPQRSTUVWXYZ", 1725)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "tabsBCDEFGHIJKLMNOPQRSTUVThis", 1680)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3231)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1197)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3551)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\n1A$Bc&Def3@Fnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3500)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "tabsWXYZ", 354)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1045)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 11897)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "tHisIsaCrazyMiXofRUPPERandloWercaseLENTERS", 1483)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9798)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "witwh", 0)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERS", 1411)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSSALONGSTRINGWITHMANYUPPERCASELETTTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThisERSNDNOSPACES", 7714)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9868)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ", 2183)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "ttestsIsaCrazyMiXofRUzPPERandloWercaseLENTERS", 1411)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "ABCDEFGHIJLMNOPQRSTUVWXYZ", 1940)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "wittestsIsaCrazyMiXofRUPPERandloWercaseLENTERSth", 1411)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ", 2183)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "witwhtabsBCDEFGHIJKLMNOPQRESTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZ", 2252)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "ttestsIsaCrazyMiXLENTERS", 846)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9881)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth", 1197)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "withWOWTHISISSUCHALONGSTRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9959)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 7261)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "WOWTHISISSUFCHALtabsBCDEFGHIJKLMNOPQRSTUVThisONGSTRINGIWONDERIFFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 6852)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "uidRKhwDoJ", 299)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "witaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZZZh", 5624)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "THISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACES", 4044)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "ABCDEFKLMONOPQRSTUVWXYZ", 1804)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ", 1844)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASESLETTERS.", 9881)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "12345ABCSTUVWXYZ67890", 890)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\ttabsWDXYZ", 2102)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t1A$Bc&Def3@F5n", 1314)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "tabsWXTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESThisAThisZ", 4473)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 10152)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "wiwth", 0)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "dgtm", 0)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "ittabsBCDEFGHIOJKLMNOPQRSTUVThish", 1759)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ", 3946)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "THISISALONGSTRINGWITHMANYUPPERCASSELETTOERSANDNOSPACESThis", 4221)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "tteWercaseLENTERS", 628)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "tHisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLENTERS", 2511)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ", 4030)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZ67890", 2089)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "tabsWXYAThisZ", 503)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "ttestsIsaCrazyMiERS", 451)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "tabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ", 2634)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "AThis", 149)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth", 798)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "witwhtabsBCDEFGHIJKLMNOPQRESTUVThis", 1749)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "tettestsIsaCrazyMiXLENTERSstestt", 846)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "ittabsBCDEFGHIOJKLMNOPQRSsh", 1420)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMTANYUPPERCASELETTERS.", 9952)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "ittabsBCDEFGHIOJKLMNOPQRSTUVtabsWDXYZThish", 2181)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "iThis", 84)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "tabsbBCDEFs", 340)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "ittabsBCDEFGHIOJKLMNOPQRSTUVtabsWDXDYZThish", 2249)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "VtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZ", 2269)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsiYWXYAThisZ", 1933)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ", 10390)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "THISISALONGSTR12345ABCDEFGHJIJKLMNOPQRSTUVWXYZ67890NDNOSPACESThis", 4009)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSDNOSPACES", 7183)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "tabsBCDEFGHIJKLMNOPQRS", 1341)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "ittabsBCDEFGHIOQRSsh", 881)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "tabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ", 5513)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n", 672)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n", 1562)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ", 5262)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "VtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZ", 2269)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 12268)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIJKLMNOPQRSTUVThis", 2877)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUtabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ", 7755)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIJKLMNOPQRSTUVThis", 12758)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "wittestsIsaCrazyrcaseLENTERSth", 681)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "antabsWXYABCDEFGHIJLMNOPQRSTUVWXYZZd", 2294)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELEcTTERSNDNOSPACES", 7261)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDXYZ", 3946)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERS", 5429)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis", 2403)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "This\nis\ta\ttest\twith\nntestewlines\tand\ttabsWDXYZtabs", 506)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ", 15652)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERS", 5578)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 10107)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n", 756)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ", 3694)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "THISItHisIsaCrazyMiXofUPPERanAdloWerca12345ABCSTUVWXYZ67890seLENTERSStabsBCDEFGHIJKLMNOPQRSTUittabsBCDEFGHIOJKLMNOPQRSshVWXYZALONGSTRINGWITHMANYUPPERCASELEcTTERSNDNOSPACES", 9636)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "stabsWXYAThisZa", 503)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "tabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZ", 10400)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlineTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ", 4639)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "stabsWXThisZ", 349)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "tabsWXTHICSISALONGSTRINGWITHMANYUPPERCASELETTERSANDNhOSPACESThisAThisZ", 4540)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.IJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ", 5956)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5n", 464)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5tt5sn5t5M5t1A$Bc&Def3@F5n", 756)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "tabsWDXYZsaCrazyMiXofRUPPEWRandloWercaseLENTERS", 1847)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttOesst\ttabsWDXYZ", 4025)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "tabiThissBCDEFGHIJKLMNOPQRS", 1425)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "tabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis", 3247)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "ttestsIsaCrazyMiXofRUPPERPandloWercaseLENTERS", 1491)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "tteWeTrcaseLENTERS", 712)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "VtabsBCDEFGHIJKLMNOPQRSTUVThis\niWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.s\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZ", 12137)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "tabsBCDEFTGHIJKLMNOPQRSTUVThis", 1764)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "wiTh!s!s$0nly4t3s5t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth", 798)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "wiwtTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis", 2403)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 7329)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "1A$Bc&Def3@Fnewlines", 269)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 12608)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "tettestsIsaCrtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDXYZazyMiXLENTERSstestt", 4792)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "tabsBCDEFGHIJKLMNOPtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSQRS", 2824)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "tteWeTrcaseLeENTERS", 712)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "stabsWXTisZ", 349)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twitTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nh\nnewlines\tand\ttabsWXYAThisZ", 3041)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "witaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nRRRSSSSTTTTUUVVVVWWWXXXYYYZZZh", 7186)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5ttabsWDXYZazyMiXLENTERSstestt5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth", 2325)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5tn5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIJKLMNOPQRSTUVThis", 2877)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "witTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nh", 1197)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "ttwitwhtabsBCDEFGHIJKLMNOPQRSTUVThiseWercaseLENTERS", 2308)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZsaCraMiXofRUPPERandloWercaseLENTERS", 5429)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "ABCDEFKLMONOPQRSTUVWXYVtabsBCDEFGHIJKLMNOPQRSTUVThis\niWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.s\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZZ", 13941)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "dgtmtteTrcaseLeENTERSm", 625)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "tabstest", 0)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 2193)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 14080)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "ABCDEFGHIJKLMNOPQBRSTUVWXYZ", 2081)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "ttestsIsaTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESCrazyMiXofRUzPPERIandloWercaseLENTERS", 5459)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "tettsestsIsaCrazyMiXLENTERSstestt", 846)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vn", 968)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nt5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1869)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "tabsWDXYZazyMiXLENTERSstestt", 1128)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 10035)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "ttabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZbs", 2634)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "tabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 1950)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9877)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "ttestsIsaCrazyMiXofRUPPERandloWercaseLENRS", 1258)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ", 12319)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "CtabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis", 3314)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ", 13537)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5hwithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.t5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5ts5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11349)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewl5ines\tand\ttabsTS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth", 2136)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.", 10509)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "tettsestsIsaCrazyMiXLENTERtt", 763)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "Th!s!s$0nly4t3st!ng-f55S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5n", 380)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "tabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis", 2131)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "tetHisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLENTERSt", 2511)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZZZ", 16024)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "12345ABCSTUVWCXYZ67890", 957)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "1A$eBc&Def3@Fnewlines", 269)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "ittabsBCDEFGHIOJKLMNOPQRSTUVThishittabsBCDEFGHIOQRSsh", 2640)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthtabsWXYAThisZa\ttest\ttabsWDXYZ", 5143)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "tabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ", 3258)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "tabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZ", 2114)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis", 1680)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "withWOWTHISISSUCHALONGSTTh!s!s$0nly4t3st!ng-f55S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5nRINGIWONDMERIFITWILLOVERFLOWMYCTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 10406)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "tabsWDXYZsaCrazyMiXofRUPPEVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZWRandloWercaseLENTERS", 4116)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 21187)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPEERCASELETTERS.THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVaWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 17499)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "VtabsBCDEFGHIJKLMNOPQRSTUVTRhis\nis\ta\ttest\twitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h\nnewlines\tand\ttabsWXYAThisZ", 12219)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "s", 0)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACES", 7337)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 13311)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "THISItHisIsaCrazyMiXoIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 7402)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "tabsWXTHICSISALONGSTRINGWITHMANYUPPERCASELETTERisAThisZ", 3558)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twiRth\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZsaCraMiXofRUPPERandloWercaseLENTERS", 5511)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "tabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 6420)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "ABCQRSTUVWXYZ", 1053)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "ttwitwhtabsBCDEFGHIJKLMNOPQRSTUVThiseWABCQRSTUVWXYZercaseLENTERS", 3361)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "tabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 11631)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "ntestewlines", 0)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZY67890", 2178)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "THISItHisIsaCrazyMiXoIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES", 7475)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ", 12947)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11065)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "witabsiYWXYAThisZTh!s!s$0nly4t3s5t!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth", 1390)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "tabsBCDEtHisIsaCraztabsiYWXYAThisZyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis", 3839)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "tabsWXYAThisZZ", 593)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "This\nis\ta\ttest\twith\nntestestabsWXThiAThiswlines\tand\ttabsWDXYZtabs", 914)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "12345AHBCDEFGHJIJKLMN0OPQRSTUVWXYZY67890", 2250)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "Th!s!s$0tnly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1197)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "TATihiABCDEFKLMNOPQRSTUVWXYZstabsWXYAThisZa", 2461)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5mstabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsiYWXYAThisZ5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 5484)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis", 11737)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "THISItHisIsaCrazyMWiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 7416)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "witwhtabsBCDEFGHIJKLMNOPQRESQTUVThis", 1830)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITtettestsIsaCrtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDXYZazyMiXLENTERSstesttSJUSTSOMANYUPPERCASELETTERS.", 14590)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "tetHTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SSaaaaabbbbbbccccccdddeeefffggggHHHHHIIIHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.IJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ5t5v5t5sn5t5M5t5nLENTERSt", 9558)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ", 7438)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNPACES", 7175)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twitestth\nnewlines\tand\ttabsWXYAThisZHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 9598)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZ", 13301)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "wiRth", 82)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "tabsTS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth", 475)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ", 4639)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 10290)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "tHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERS", 5578)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "AThis\nis\ta\ttest\twithtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTaERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 25208)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSFTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 13381)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "VtabsBCDEFGHIJKLMNOPQRSTUVTRhis\nis\ta\ttest\twitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVYERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h\nnewlines\tand\ttabsWXYAThisZ", 12308)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQitAThis\nis\ta\ttest\twith\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 14707)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "tabsWXYAThisZHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 5552)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVEaCrtabsBCDEFGHIJKLMNOPQRSTUVThis", 8402)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5ttabsWDXYZazyMiXLENTERSstestt5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5ttest5SS5t5v5t5sn5t5M5t5nth", 2325)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "tabsTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5hwithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.t5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5ts5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11349)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "tabsWDXYZsaCtetHisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nLENTERStrazyMiXofRUPPERandloWercaseLENTERSsWXYZ", 4625)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5ttabsBCDEtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5n", 3919)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "tabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1148)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.twitwhtabsBCDEFGHIJKLMNOPQRSTUVThiseWABCQRSTUVWXYZercaseLENTERS", 13530)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCAtetHTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nisIsaCrazyMiXofUPPERaTh!s!s$0nly4t3sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SSaaaaabbbbbbccccccdddeeefffggggHHHHHIIIHELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWELL.IJJJJGHIJKLMNOPQRSTUVThisVVVVWWWXXXYYYZZZ5t5v5t5sn5t5M5t5nLENTERStSELETTERS.", 17676)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "tabsbBiThisEFs", 289)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThtabsbBCDEFsissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\tWOWTHISISSUFCHALtabsBCDEFGHIJKLMNOPQRSTUVThisONGSTRINGIWONDERIFFFER.ITSJUSTSOMANYUPPERCASELETTERS.a\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttetHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSst\ttabsWDXYZ", 18032)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "ttabsttestsIsaCrTazsyMiERSBCDEFGHIJKLMNOPQRSTUVThiest\twith\nnewlines\tand\ttabsWXYAThisZbs", 2718)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "itTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ntabsBCDEFGHIOQRSsh", 4112)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSFPTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 13461)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThis", 11409)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "1A$Bc&Def3@FnewliDnes", 337)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "tabsiYWXYAThisZ", 592)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5n5t5Ar5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 879)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "tabsWDXYCZsaCraMiXofRUPPERandloWercaseLEwitwhtabsBCDEFGHIJKLMNOPQRESTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZNTERS", 4079)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "tabsWXYATThisZHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 5636)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "THISISALONGSTRINEGWITHMANYUPPERCAtabsBCDEFGHIJKLMNOPtHisIsaCrazyMiXofRUPPERandloWercaseLENTERSQRSERSANDNOSPACES", 6403)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "ittabsBCDEFGHIOJKh", 784)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "wtabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZiwth", 11631)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "atabsbBCDEFs", 340)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3sttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthtabsWXYAThisZa\ttest\ttabsWDXYZ!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nt5yn5thy5ht5t5S5t5b5t5m5t5nm5tK5t5ms55t5m5t5n5t5r5testt55s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 7012)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "tabsWXYAThisZa", 503)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "wiTh!s!s$0nly4t3st!ng-1&2%tteWercaseLENTERS3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nn5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth", 12491)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "Th!s!s$0tnly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5nff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1197)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "tabiThissBCDEFGHI", 640)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "THISItHisIsaCrazyMiXoTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5mstabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsiYWXYAThisZ5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 12886)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "tabsWXYAThisZwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVYERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.h", 10460)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFGER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ", 10461)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "tabsWDXYZsaCrazyMiXofRUPPEVtabsBCDEFGHIJKLMNOPQRSTUVThis", 2816)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQitAThis", 5288)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "HELLOthereOURdayISgoingWELL.", 1082)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "itTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis", 2083)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "tabsBCDEFGHIJKLJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 3227)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVwittestsIsaCrazyMiXofRUPPERandloWercaseLENTERSthThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 11209)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms55v5t5sn5t5M5t1A$Bc&Def3@F5n", 672)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "tabsWDXYZsaCrazyMiXofRUPPEVtabsBCDEFLMNOPQRSTUVThis", 2451)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttTHISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACESestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ", 8683)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "12345ABCDEFGHJIJKLMN0OPQRSTUVWtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThisXYZY67890", 8471)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "tabsWXYAThisZwlines", 503)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "tabsBCDEFThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 4742)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "ABCQRSTUVWwithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFGER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZXYZ", 11514)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITtettestsIsaCrtabsBCDEFGHIJKLMNOPQRSTUVThis", 9511)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMASNYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11148)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ", 19877)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "ABCDEFGHIJKLMNOPQBSTUVWXYZ", 1999)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZiwth", 10290)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "CtabsBCDEtHisIsaCrazyMiXofRUPPERawitestthndloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis", 3314)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "tHisItabbsBCDEFGHIJKLMNOPQRSTUVThis", 1825)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "tabsttestsIsaCrazyMiERSBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\tteAThisZ", 2370)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILAThis\nis\ta\ttest\twith\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 14707)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "tabsBCDEFGsHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ", 3946)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDIgTOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThis", 11409)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "ttestsIsaCrarzyMiXofRUPPERandloWercaseLENTERS", 1411)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "tabsABCDEFThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 4807)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n\ta\ttest\twith\nnewlines\ta\ttest\ttabsWDXYZ", 4759)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 11720)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "WpMhOT", 327)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "tabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZ", 3966)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "WOWTHISISSUCHALONGSTRINGI12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZY67890WONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 12055)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "tabswithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTEROS.WXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 11108)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "yxGNyD", 217)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEABCDEFKLMONOPQRSTUVWXYZFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALAtabsWXYZRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 11956)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlineTh!s!s$0ttabsttestsIsaCrTazsyMiERSBCDEFGHIJKLMNOPQRSTUVThiestnly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ", 6854)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGwitaaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t12345ABCSTUVWXYZ67890estt5s5tt5v5t5sn5t5M5t1A$Bc&Def3@F5nRRRSSSSTTTTUUVVVVWWWXXXYYYZZZhIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 17221)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOTPQRSTUVWXYZsZ", 19961)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\tstabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ", 32824)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "witwhtabsBCDEFGHaIJKLMNOPQRESQTUVThis", 1830)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMtabsWXYAThisZaNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 14583)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "antabsWXYABCDEFGHIJLMaNOPQRSTUVWXYZZd", 2294)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSALARGBUFFER.ITSJUSTSOMANYUPPERCASELETtabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTKTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS..sbsWDXYZiwth", 22045)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "tabsWXYAThisZNTERS", 899)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "Thiwitestths", 84)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "witwhtabsBCDEFGHITHISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACESJKLMNOPQRESTUVThis", 5793)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "tabsBCDEtHisIsaCraztabsiYWXYAThisZyMiXofRUPPERastabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZndloWercaseLENTERSFTGHIJKLMNOPQRSTUVThis", 11277)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "atabstabsBCDEFGHIJKLMNOPQRSTUVThisbBCDEFs", 2020)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "This\nis\ta\ttestnes\tand\ttabs", 84)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttesiWOWTHISISSUCHALONGSTRINGIWONFDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZ", 13381)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "witwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThis", 2798)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "tabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tstabsWXYAThisZa\ttest\ttabsWDX", 3767)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZCDEFGHIJKLNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 11643)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "wiRith", 82)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5testt5s5tt5v5t5sn5tteWercaseLENTERSDef3@F5n", 1176)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "tabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDIgTOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThisUVThisLMNOPQRSTUVThis", 17702)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "ttestsIsaCrazyMiXofRUzPPERandloWercaseLENtettestsIsaCrazyMiXLENTERSstesttRS", 2104)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "Th!s!s$0nly4t3switwhtabsBCDEFGHIJKLMNOPQRESTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZt!ng-f55S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5nt5t5r5t1c&Def3@F5n", 2632)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabAThis", 4258)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 11970)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "witwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!nng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5mAThis5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThis", 2947)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "uidRKohwDoJ", 299)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPEERCASELETTERS.THISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVaWXSPACES", 14325)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "witwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TSn5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThis", 2798)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5Tt5Th5t5yn5thy5ht5t$Bc&Def3@F5n", 456)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "12345ABCSTUVWCXAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZYZ67890", 15037)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 4029)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "THISItHisIsaCrazyMiXoIfUPTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES", 14812)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "tabwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thytabsBCDEFGsHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZ5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t55M5t5ns\tand\ttabsWXYAThisZstest", 8585)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "tettestsIsaCrazyMiXLENTERSsteestt", 846)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3315)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "tabsiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbBiThisEFs", 10157)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis", 8628)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "tabsiYWXYAThisZ5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nIfUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 7951)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "tabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 9433)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "tabsBCDEFGHIJKLMNOPQRSTUVWXYZYZ67890", 2129)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mmV5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 3637)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "stabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest", 3258)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\tt5est\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ", 4639)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "tettrazyMiXLENTERtt", 623)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "tabsBCDEFGHIJKLMNOPQRSTUVWXYHZ", 2022)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "witwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlintabstesteTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttTHISISALONGSTRINEGWITHMANYUPPERCASELETTERSANDNOSPACESestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5Mn5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZ", 8760)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "withWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 4362)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "newl5ines", 0)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "Th!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5tTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONOGSTRINGWITHMANYUPPERCASELETTERSDNOSPACES5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5vn", 8230)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "t5est", 0)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "wittestsIsaCrazyMiXofRUPPERandloWercaseLENTERSthwiwtTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis", 3814)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "ttestsIsaCrazyMtabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZiXofRUzPPERandloWercaseLENTERS", 5377)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "stabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDtabiThissBCDEFGHIEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ", 14177)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "tabstabsWXYAThisZiYWXYAThisZ", 1095)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "i", 0)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "tabsWDXYZazyMiXLENTERstestt", 1045)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "WOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsWXTHISISALONGSTRINGWITHMANYUPPERCASELETTERSANDNOSPACESThisAThisZ", 12591)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "witwhtabsBCDEFGHIJKLMNOPQRESTUVThistabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttabstest\twith\nnewlines\tand\ttabsWXYAThisZ", 4790)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "THISItHisIsaCrazyMWiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 19684)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "aaaaabbbbbbccccccdddeeefffggggHHHHHIIIIJJJJKKKKLLLLMMMMNNNNOOOOPPPQQQQRRRRSSSSTTTTUUVVVVWWWXXXYYYZtabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBSTUVThis", 9486)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "withWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENtabsBCDEFGsHIJKLMwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.", 14073)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "tabsBCtabiThissBCDtAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQittabsBCDEFGHIOJKLMNOPQRSshROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTtabsbBCDEFsERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZabiThissBCDEFGHIEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ", 16506)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "tabstabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZWDXYZsaCrazyMiXofRUPPEVtabsBCDEFLMNOPQRSTUVThis", 4845)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "VtabsBCDEFGHIJKLMNOPQRSTUVThis", 1766)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "tabsBCDEFGHIJKLMNOPtesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSALARGBUFFER.ITSJUSTSOMANYUPPERCASELETtabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTKTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS..sbsWDXYZiwthQRSTUVThis", 23725)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "tteststIsaCrazyMiERS", 451)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "tabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5withWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVSThisXTEDRIgTOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.b5t5m5t5nm5t4KKLMNOPQRSTUVThisUVThisLMNOPQRSTUVThis", 17784)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMASNYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5", 11148)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "tabsBCDEFGHIJKLMNOPQRSTUVWXYZabiThissBDCDEFGHIEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZ", 5498)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "ThAThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnetabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZwlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZis", 14164)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIIWONDERIFITWILLOVERFLOWMYBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZ", 11817)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "tHisItabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twiRNTERS", 3644)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "THISISALONGSTRINGWITHMANYUPPERCTASELERSANDNOSPACESThis", 3906)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "tabsbBCDEF", 340)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "tabstabsWXYAThisZiYWYXYAThisZ", 1184)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "wiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5ttabsWDXYZarzyMiXLENTERSstestt5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nth", 2325)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "ATHISISALONGSTRINGWITHMANYUPPERCTASELERSANDNOSPACESThis", 3971)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "tabsWDXYZ5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5tn5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t55M5t5ns", 2710)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "wittestsIsaCrazyMiXofRUPPERandloWercawitwhtabsBCDEFGHaIJKLMNOPQRESTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TSn5t5n5t5Ar5t5pn5t5shr5t5SS5t5vnQTUVThisseLENTERSth", 4209)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "newlintabstesteTh!s!s$THISItHisIsaCrazyMiXoIfUPTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thytabsBCDEFGsHIJKLMNOPQRSTUVThis", 16660)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "Th!s!s$0nly4t3st!Sng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mmV5g55gn5t5ThTh!s5!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis", 2572)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "AThis\nis\ta\ttest\twithWOWTHISISSUCHALONGSTRINGIIWONDERIFITWILLOVERFLOWMYBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNTHISItHisIsaCrazyMiXofUPPEHRandloWercaseLENTERSStabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESTUVWXYZ", 18821)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "HELLOthereWHATareYOUdoingTODAY?IHopeYOURdayISgoingWEL.", 2186)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "tabsWXYAThisZwli", 503)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5ThtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5ttabsBCDEFGHIJKLMNOPQRSTUVThis", 6349)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3sttabsBCDEFGHIJKLMNOPQRSTUVThis", 2084)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "tHisIstesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTaERS.aCrazyMiXofUPPERandloWercaseLENTERS", 21489)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "ABCDEFGHIJNKLMNOPQBSTUVWXYZ", 2077)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "tabsBCDEFTGHIJKLMNOPQRSTUVThis\nis\ttabiThissBCDEFGHIJKLMNOPQRS\nistabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5nt5v5t5sn5t5M5t5n\ta\ttwitwhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlineTh!s!s$0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5ttestsIsaCrazyMiXofRUPPERandloWercaseLENTERSt5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5ns\tand\ttabsWXYAThisZest\twiEth\nnewlines\ta\ttest\ttabsWDXYZ", 9467)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "tabsBCDEFGHIJKLMttestsIsaCrazyMiXofRUPPERPandloWercaseLENTERSNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5tt5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthtabsWXYAThisZa\ttest\ttabsWDXYZ", 6634)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "tabsWDXYZWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.tabsiYWXYAThisZ", 8108)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "ittabsBCDwithWOWTHISISSUCHALONGSETRINGIWONDMERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS.EFGHIOQRSsh", 10988)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "Th!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testtwitWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMASNYUPPERCASELETTERS.h5s5t5n5n5M5t5s5t5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.sbsWDXYZiwthM5t5", 21438)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "tabsBCDEFTGHIJKLMbsWDXYZ", 1364)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\tstabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALA\nRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZ", 32824)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "WOWTHISISSUCHALONGSTRINisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 6031)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "ttestsIsaCrazRS", 305)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "newlintabstesteTh!s!s$THISItHisIsaCrazyMiXoIfUPTHISItHisIsaCrazyMiXofUPPERandloWercaseLENTERSSttabtHisItabsBCDEFGHIJKwithWOWTHISISSUCHALONGSTRINGIWONDERIFITtabsBCDEFTGHIJKLMNOPQRSTUVThisLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERSsWXYZabsBCDEFGHIJKLMNOPQRSTUVWXYZALONGSTRILNGWITHMANYUPPERCASELEcTTERSNDNOSPACESPERandloWercaseLENTERSStabsBCDEFGHIJKLMNDOPQRSTUVWXYZALONGSTRINGWIITHMANYUPPERCASELETTERSNDNOSPACES0nly4t3st!ng-f5mm5g55gn5t5Th5t5yn5thytabsBCDEFGsHIJKLMNOPQRSTUVThis", 27060)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "stabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\tstabsWXThiAThis\ni\ns\ta\ttest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZa\ttest\ttabsWDXYZEtabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYZsZRFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCtabiThissBCDEFGHIJKLMNOPQRSGHIJKLMNOPQRSTUVWXYZsZtest\twithWOWTHISISSUCIHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROREVENALA\nRGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZtabsWXYAThisZaZ", 33327)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "WOWTHISISSUCHATLONGSTRINGI12345ABCDEFGHJIJKLMN0OPQRSTUVWXYZY67890WONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEDITOROROEVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.", 12139)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "ittabsBCDEFGHIOJKLMNOPQRSTUVtabsWDXDDYZThish", 2317)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "tabsBCDEFGHIJKLMNOPQRSTUVWXYZOPQRSTUVWXYZALONGSTRINGWITHMANYUPPERCASELETTERSNDNOSPACES", 6406)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "iWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETTERS.s", 9868)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "tesiWOWTHISISSUCHALONGSTRINGIWONDERIFITWILLOVERFLOWMYTEtabsBCDEFGHIJKLMNOPQRSTUVThisXTEFDITOROREVENtHisItabbsBCDEFGHIJKLMNOPQRSTUVThis\nis\ttabsBCDEFGHIJKLMNOPQRS\nis\ta\ttest\twith\nnewlines\tand\tAThistabsWXYAThisZa\ttest\ttabsWDXYZsaCrazyMiXofRUPPERandloWercaseLENTERStabsTS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5nthALARGBUFFER.ITSJUSTSOMANYUPPERCASELETtTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5Th!s!s$0nly4t3sttabsBCDEFGHIJKLMNOPQRSTUVThisabsBCDEFGHIJKLMNOPQRSTUVWXYZDThisXTKTEDITOROREVENALARGBUFFER.ITSJUSTSOMANYUPPERCASELETOTERS..sbsWDXYZiwth", 24604)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "ttestsIsaCrazyMtabsBCDEFGsHIJKLMwitwhhtabsBCDEFGHIJKLMNOPQRSTUVThis\nis\ta\ttest\twith\nnewlines\tand\ttabsWXYAThisZabsWXYAThisZa\ttest\ttabsWDXYZiXofRUzPPERandloWercaseLENTERS", 5377)
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "tabsWXYZ5nm5t4K5t5ms5t5m5t5n5t5r5t5s5t5n5n5M5t5s5twiTh!s!s$0nly4t3st!ng-1&2%3*4@5_c@5ES.4305t5n5t5v5ff5mm5g55gn5t5Th5t5yn5thy5ht5t5S5t5b5t5m5t5nm5t4K5t5ms5t5m5t5n5t5r5testt5s5t5n5n5M5t55t5shr5t5SS5t5v5t5sn5t5M5t5nth5m5t5sn5ST5TS5t5n5t5n5t5Ar5t5pn5t5shr5t5SS5t5v5t5sn5t5M5t5n", 1946)
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
	check(t, 1006, "witwhtabsBCDEFGHIJKLMNOPQRESTUVTstabsWXThiAThis\ni\ns\ttteWercaseLENTERSa\ttest\twithWOWTHISISSUCIHALONGXSTRFFER.ITSJUSTSOMANYUPPERCASELETTERS.\nnewlines\tand\ttabsBCDEFGHIJKLMNOPQRSTUVWXYZsZhis", 9187)
	if !t.Failed() { println("ok 1006 HEP_OK_TOKEN") }
}
