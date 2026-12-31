package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected int) {
	t.Helper()
	result := CountDistinctCharacters(s)
	if result != expected {
		t.Fatalf("case %d: CountDistinctCharacters(%q) = %d, expected %d", c, s, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "", 0)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "abcde", 5)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "abcdecadeCADE", 5)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "aaaaAAAAaaaa", 1)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "Jerry jERRY JeRRRY", 5)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "AbCdEfG", 7)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "banana", 3)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "1234567890", 10)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "hello123", 7)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "The quick brown fox jumps over the lazy dog", 27)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "THISISALONGSTRINGWITHNOSPACES", 14)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "aaaabbbbccccddddeeeeffffgggghhhhiiii", 9)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "AaBbCcDdEeFfGgHhIi", 9)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "hello world", 8)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "1,2,3... go!", 9)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "The quick brown fox jumps over the lazy doAbCdEfGg", 27)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "hellold", 5)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "1,2,3... gog!", 9)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "lhello wworld", 8)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "1,2,3... go123hello12345The quick brown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfGg67890g!", 40)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "AaBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi", 27)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "AaBbCcThe quichelloldk brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi", 27)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "1,2,3.hellold.. gog!", 13)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "hello wThe quick brown fox jumps over the lazy doAbCdEfGgorld", 27)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "hell1,2,3... go!o world", 15)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "AbCdE", 5)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "hellAbCdE world", 11)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "1,2,3.AaBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi.. go!", 33)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "hello wThe quick brown fox jumps over e lazy doAbCdEfGgorld", 27)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "1,2,3... go123hello12345The quick bbrown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!", 40)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "THISISALONGSTSRINGWITHNOSPPACES", 14)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "1,2,3hellold.hel,lold.. 2gog!", 13)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "AEbCdE", 5)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "The quick brcown fox jumps over the lazy doAbCdEfGg", 27)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "CdE", 3)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "1,2,3hellhelhelloldloldold.hel,lold.. 2gog!", 13)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!", 40)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "The oquick brown fox jumps overg", 22)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "AaBbCcThe qldGgHhIi", 12)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "The quick brown fox jumps over t1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!he lazy doAbCdEfGg", 40)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "hello wThe quick brrown fox jumps over e lazy doAbCdEfGgorld", 27)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "Cd1,2,3hellhelhellol.dloldold.hel,lold.. 2gog!E", 14)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "helllold", 5)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "hellr1,2,3... go!o world", 15)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "THISISALONNGSTRINGWITHNOSPACES", 14)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "AahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi", 27)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "bananCd1,2,3ellhelhellol.dloldold.hel,lold.. 2gog!E", 17)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "1,2,3..Cd1,2,3hellhelhellol.dloldold.hel,lold.. 2gog!E. go!", 14)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "lhello wTHISISALONGSTRINGWITHNOSPACES", 15)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "hello wo1,2,3... gog!rld", 15)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "The quick brrown fox jumps over tehe lazy dog", 27)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "hello wo1,2,3 gog!rld", 14)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "The quick brcown cfox jumps over the lazy doAbCdEfGg", 27)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "AaBbCcThe quichelloldk brown fox jumhelloldps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIi", 27)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "hellAbCdE worhld", 11)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "AaBbCcThe quichelloldk brown fox jumhelloldps over thello wThe quick brown fox jumps over e lazy doAbCdEfGgorldhe lazy doAbCdEfGgDdEeFfhello worldGgHhIi", 27)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "THISISALONGSTRINGWITHNOSPACESThe quick brown fox jumps over the lazy doAbCdEfGg", 27)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "1,2,3hellhelhelloldloldol1234567890d.hel,lold.. 2gog!", 20)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "AaBbCcThe quichelloldk brown fox jumpsAaBbCcDdEeFfGgHhIiver the lazy doAbCdEfGgDdEeFfhello worldGgHhIi", 27)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "123456789aaaabbbbccccddddeeeeffffgggghhhhiiii0", 19)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "1,2,3.AaBbCcThe quick brown fox jumps over thhello worlde lazy doAbCdEfGgDdEeFfhello worldGgHhIi.. go!", 33)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "The quick brcowen fox jumps over the lazy doAbCdEfGg", 27)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "123456078980", 10)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "12The quick brown fox jumps over t1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!he lazy doAbCdEfGg3456789aaaabbbbccccddddeeeeffffgggghhhhiiii0", 40)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "THISISALONGSTSRIGWITHNOSPPACES", 14)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "1,2,3.hellohello wo1,2,3 gog!rldld.. gog!", 15)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "1,2,3hellhelhelloldloldol12345671,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!890d.hel,lold.. 2gog!", 40)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "1,2,3hellhelhelloldloldTHISISALONNGSTRINGWITHNOSPACESol1234567890d.hel,lold.. 2gog!", 29)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "ACbCdEfG", 7)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "The quick brown fox bCdEfGg", 18)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "aaaabbbbccccddddeeeeffffggggAbCdEfGhhhhiiii", 9)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "AahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldAGgHhIi", 27)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "aaaabbbbccccddddeeeeffffggCdEgghhhhiiii", 9)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "1,2,3.AaBbCcThe quick brown  fox jumps over thhello worlde lazy dofAbCdEfGgDdEeFfhello worldGgHhIi.. go!", 33)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "AbCdEAahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG", 27)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "AbCdEAahelloldBbCcThe quick browAaBbCcThe quichelloldk brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIin fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG", 27)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "1,2,3hellhelhelloldloldol12345671,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumpsl ovTHISISALONGSTRINGWITHNOSPACESer the liazy doAbCdEfSGg67890g!890d.hel,lold.. 2gog!", 40)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "THISISALONGSTAaBbCcThe qldGgHhIiSRINGWITHNOSPPACES", 18)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "THISISALONNGSTRINIGWITHNOSPACES", 14)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "helAahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldAGgHhIilo123", 30)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "AbCAaBbCcThe quichelloldk brown fox jumhelloldps over thello wThe quick brown fox jumps over e lazy doAbCdEfGgorldhe lazy doAbCdEfGgDdEeFfhello worldGgHhIidEfG", 27)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "BKktjaBaaaabbbbccccddddeeeeffffgggghhhhiiiiKkh", 12)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "The quick broTHISISALONGSTAaBbCcThe qldGgHhIiSRINGWITHNOSPPACESwn fox jumps over the lazy dog", 27)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "1,2,3.hellold.. ghello wo1,2,3 gog!rldog!", 15)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "The oquick brown fox jumps ove rg", 22)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "The quick brown fox jumps over t1,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumps ovTHISSISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!he lazy doAbCdEfGg", 40)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "CTHISISALONGSTSRIGWITHNOSPPACESdE", 15)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "AbCdEAahelloldBbCcThe qCTHISISALONGSTSRIGWITHNOSPPACESdEuick brown fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG", 27)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "1,2,3hellhelhelloldloldol12345671,2,3... go123hello12345The quick bbrown foxhellAbCdE world jumpsl ovTHISISALONGSTRINGWITHNOSPACESer the liazy doAbCdEfSGg67890g!890d.hel,lold.. 2gWog!", 40)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "hellAbCdE wor1,2,3.hellohello wo1,2,l3 gog!rldld.. gog!hld", 18)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "AbCdEAahelloldBbCcThe quick brown fox jumps over the lazy doAbCdEfGgDdEe Ffhello worldGgHhIifG", 27)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "CTHISISALONGSTSRIGWITHNOSPPAdE", 15)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "AbCdEAahelloldBbCcThe qCTHISISALONGSTSRIGWITHNOSPPACESdEuick brown fox jumps over tThe oquick brown fox jumps overghe lazy doAbCdEfGgDdEeFfhello worldGgHhIifG", 27)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "AbCdEAahelloldBbCcThe quick browAaBbCcThe quichelloldk brown fox jumps over othe lazy doAbCdEfGgDdEeFfhello worldGgHhIin fox jumps over the lazy doAbCdEfGgDdEeFfhello worldGgHhIifG", 27)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "BKktjaBaaaabbbbccccddddeeeeffffAaBbCcDdEeFfGgHhIigggghhhhiiiiKkh", 12)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "The quick brown fox jumpsg over tThe quick brown foxl jumps over the lazy doAbCdEfGgazy doAbCdEfGg", 27)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "The quick brown fox jumpsg over tThe quick brown foxl jumps over the lazy doAbCdEfGdEfGg", 27)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "hello wThe quick brown fox jump1,2,3... go123hello12345The quick brown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfGg67890g!s over the lazy doAbCdEfGgorld", 40)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "The quick brown fox jumpsg over tThe quick brown foxl jumps oCver the lazy doAbCdEfGdEfGg", 27)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "1,2,3.hellold.. The quick broTHISISALONGSTAaBbCcThe qldGgHhIiSRINGWITHNOSPPACESwn fox jumps over the lazy doggog!", 33)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "1,2,3.hellohello wo1,2,3 go g!rldld.. gog!", 15)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "AaBbCcThe quichelloldk brown fox jumps over the lazy doAbCdEfGgDdEeFfhello HworldGgHhIi", 27)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "1,2,3... go123hello12345The quick bbrPown fox jumps oTRINGWITHNOSPACESer the lazy doAbCdEfSGg67890g!", 39)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "1,2,3... g,o123hello12345The quick brown fox jumps ovTHISISALONGSTRINGWITHNOSPACESer the lazy doAbCdEfGg67890g!", 40)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "THISISALONNGSTRINGITHNOSPACES", 13)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "pneumonoultramicroscopicsilicovolcanoconiosis", 14)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "\"I am a complex sentence, with lots of punctuation!\" said the fox.", 22)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "1234$%?!@", 9)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "The quick brown fox jumps over the lazy dog. 1234567890", 38)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`", 30)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "This is a sentence with repeating characters, such as \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "This is another sentence with repeating characters, such as \"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.", 22)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.", 30)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "22", 1)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "distinct.", 7)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, with lots of punctuation!\" said the fox.", 31)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "Then quick bro1234$%?!@wn fox jumps over the lazy dog", 36)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "\"h\",", 3)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "am", 2)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "222", 1)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "complex", 7)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "The quick brown fox jumptreateds ovebro1234$%?!@wn the lazy dog. 1234567890", 43)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "such", 4)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "return", 5)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "\"n\".", 3)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "This is another sentenlazycters.", 15)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "repeating", 8)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "fox.lowercase", 11)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "repcombinedeating", 13)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "This is anoth\"i\".", 10)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "vD22ZtLSjt", 8)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "fox", 3)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "repeaing", 7)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "ureturn", 5)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "repcombinedeaticontainsng", 14)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "\"i\".", 3)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "repting", 7)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "of", 2)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "aam", 2)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "26of", 4)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "fsox.Thenlowercase", 14)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "distinThe quick brown fox jumps over the lazy dog. 1234567890ct.", 38)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "ovebro1234$%?!@wn", 16)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "treated", 5)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "\"i\"i.", 3)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown foxasg.", 24)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "vD22ZtLsenatencedistinTheSjt", 14)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "quick", 5)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "lazy", 4)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "This sentence has repeating chasentenceracters such as \"t\", \"h\", and \"s\". The quick brown foxasg.", 24)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "a", 1)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "\"e\",", 3)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "commplex", 7)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "This is a sentence with repeating characters, such arepeatings \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "\"s\",", 3)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "comcomplexplex", 7)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "reepeating", 8)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "\"e\"e,", 3)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.", 30)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "The quick brown fox jumps ovy dog", 24)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "dogex222", 6)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "comcomplanoth\"i\".explex", 14)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "The quick brown fox jumptreateds ovebro1anotherg. 1234567890", 35)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "lletters,", 6)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "bro1234$%?!@wn", 14)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "laazy", 4)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "lots", 4)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "distinct", 6)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "repting222", 8)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "as", 2)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "characters,", 8)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "ofis", 4)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "characterrs,", 8)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "commpplex", 7)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "re\"h\",pting222", 11)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "fox.", 4)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "The quick brown fox jumps orepcombinedeaticontainsngazy dog. 1234567890", 36)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "comcomplanotx", 9)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "bro123$4$%?@!@wn", 14)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "123?4$\"e\",%?!@", 12)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "quic", 4)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "uch", 3)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "This is  a sentence with repeating characters, such as \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "commbrownpplex", 11)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "uuch", 3)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick bruown fox jumps over the lazy dog.fox.lowercase", 30)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "ovebro1234$%?!@@wn", 16)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "comtwombrownpplex", 12)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "222distinct", 7)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "bro1234$%?!123?4$\"e\",%?!@@wn", 17)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "dWesgo", 6)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "uppercase", 7)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "dogex", 5)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "x", 1)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "pting", 5)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "colex", 5)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "combined", 8)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "edog.fox.lowerdogcase26of", 15)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "all", 2)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "dogegx", 5)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "comcomplcommplexanotx", 10)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "uchh", 3)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "comtworownpplex", 11)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "This is  a sentence with repeating cdWesgosuch as \"s\", \"e\", and \"n\".", 19)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "comcomplanoth\"i\"explex", 13)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "chasentenceracters", 8)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "\"t\",", 3)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "comtwo1234$%?!@mbrownpplex", 21)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "ofpneumonoultramicroscopicsilicovolcanoconiosis", 15)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "chsalowercaseracters,", 11)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "uThis is  a sentence with repeating cdWesgosuch as \"s\", \"e\", and \"n\".ch", 19)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "This is another senthenlazycters.", 15)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "sentence", 5)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "\",", 2)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "llettuppercaseers,", 10)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "comcomplcommpl\"I am a complex sentence, with lots of punctuation!\" said the fox.exanotx", 22)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "re\"h\",pting2\"22", 11)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "fo\"e\"e,x", 6)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "rQXXxau", 5)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "bruown", 6)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "comcompmlcommplexanotx", 10)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "bro1n234$%?!!@wn", 14)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "This is another sentence with repeating characters, such as \"t\", \"h\", combinedand \"i\". The two sentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "charas,", 6)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "26oof", 4)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "comcomplexplexting", 11)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "\"I am a complex sentence, with lots of punctuation!\" said  the fox.", 22)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "characterrcs,", 8)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "comtwo1234$%?!@mbrownre\"h\",pting222pplex", 26)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "characters.", 8)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "ovcomtwo1234$%?!@mbrownre\"h\",pting222pplexebro1234$%?!@@@wn", 27)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "uquic", 4)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "disitinct", 6)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "This is a sentence with repeating characters, such as \"s\", foxasg.\"e\", and \"n\".", 21)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "\"I", 2)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "22re\"h\",pting2222", 11)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "combinedand", 9)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "comcomplcexplexting", 11)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "\"i\"i1234567890.", 13)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "bro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.!@wn", 31)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "combineThedand", 11)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "This is  a sentence with repeating cdWesgosuch as \"s\", \"ee\", and \"n\".", 19)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "dogo.", 4)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "Thith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".", 33)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "lowercase", 8)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "ubro1234$%?!123?4$\"e\",%?!@@wnuch", 20)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "Then quick bro1234$%?z?!@wn fox jumps over the lazy dog", 36)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "quiqc", 4)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "repeainbeg", 8)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "and", 3)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick bruozy dog.fox.lowercase", 27)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "fox.lowercasThith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".e", 33)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "This sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog.", 30)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "uppercasee", 7)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "Thisall", 6)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "aall", 2)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "do2gex222", 6)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "ofpunctuation!\"", 11)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "!\"\u00a3$charas,%^&*()_+-={}[]|\\:;\"<>,.?/~`", 35)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "distinct.!@wnting", 11)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "Thisallchasentenceracters", 10)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/^~`", 30)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxasg.", 24)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "comcomplcommpl\"I am a complex senh lots of punctuation!\" said the fox.exanotx", 20)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "vAhhv", 3)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, with lots of pion!\" said the fox.", 31)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "repeabroThis is another sentenlazycters.s", 17)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "ubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch", 24)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "amm", 2)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "qCrF", 4)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "brruown", 6)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "The quick brown fox jumorepcombinedeaticontainsngazyptreateds ovebro1anotherg. 1234567890", 37)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "This", 4)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "Thith", 3)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "\"I am a complThex quick brown fox jumps over the lazy dogex sentence, with lots of punctuation!\" said the fox.", 31)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "\"Iubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch", 25)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "ubro1234$%?!123commpplex?4$\"e\",%?!bro123@wn@@wnuch", 24)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "brrun", 4)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "ZaojBy", 6)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "chsalowercaseracters", 10)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "dogegThis sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.", 30)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "repeeainbeg", 8)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "characterrcsr,", 8)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "222distidnsct", 7)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "comcomplcexple\"i\"i.xting", 13)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "2t", 2)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "combineThecomtworownpplex", 14)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "fox.lowercasThith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as anoth\"i\".distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".e", 33)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "chaxsentenceracters", 9)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "This is a sentence wtheith repeating characters, suchcomcomplcexplexting\".", 21)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "brno1234$%?!@wn", 14)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "is", 2)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "said", 4)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "jumptreateds", 10)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "pion!\"", 6)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "The quick brown fox jumps over the lazy dog. 123456789", 37)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "\"I am a comcharacterrs,plex sentence, with lots of punctuation!\" said the fox.", 23)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "iss", 2)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "\"I am a complThex quick brown fox jumps over the lazy dogex sentence, with lots nof punctuatiotn!\" said the fox.", 31)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "comtworowncomcompmlcommplexanotxlex", 12)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "fox.exanotx", 8)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "\"h\"vD22ZtLsenatencedistinTheSjt,", 16)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "comcomplcommplexanotxofis", 13)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "26o", 3)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "pirepeainbegon!\"", 11)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "\"IdogegThis", 9)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "This sentences has repeating characters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxasg.", 24)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "ddogex222", 6)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "JdmjOJcRx", 7)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "\"s\"\",", 3)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "repeabroshould1234$%?This", 20)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "chasentenceeracters", 8)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "ofpunbrrunctuuation!\"", 13)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, with lots of pion!\" said the foxh.", 31)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "2tt", 2)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "combibned", 8)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "kEjzTF", 6)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "22re\"hsenh\",pting2222", 12)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "aallsescomcharacterrs,plexhouldntenlazycters.", 19)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "suchcomcomplcexplexting\".", 16)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "uppercae", 6)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "comcompl1234567890explex", 17)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "bro1234$%?z?!@wn", 15)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "repeabroThis", 10)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "comcompmlcoThis is anoth\"i\".mmplexanotx", 16)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "cdWesgosuch", 9)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxrepeainbegasg.", 24)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "jumps", 5)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "@mbrownpplex", 11)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "\"Iubro1234$%?!123commpplex?w4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch", 25)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "ammchasentenceracters", 9)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "\"comcomplexplexi\".", 10)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "\"I am a complex sentence, with lots of punct26ofuation!\" said the fox.", 24)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "characterrss,", 8)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "\"I am a complThe quick brown fox jumps over the lazy dogex sentence, wdistinThe quick brown fox jumps over the lazy dog. 1234567890ct.ith 26.", 40)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "containins", 7)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "rQXXQxau", 5)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "26anoth\"i\".mmplexanotxf", 16)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "jumpps", 5)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "fox.lowercasThith", 14)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "fsox.Thennlowercase", 14)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "tureturn", 5)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "Thitcharacters,h", 9)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "This sentence has repeating chasentencer acters suc\"s\".and \"s\". The quick brown foxasg.", 23)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "Then quick bro1234$%?!@wn fox jumps over the dog.lazy dog", 37)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "laaazy", 4)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "\"i\"i.fox", 6)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "This sentence has repea ting characters such as \"et\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog.", 30)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "This is a a sentence with repeating characters, such as \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "comccharacterrcs,omplcexple\"i\"i.xting", 18)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "cmplex", 6)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "ereepeating", 8)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "ng\".", 4)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "repea", 4)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "repeabro1234$%?This", 17)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "cormtworownppubro1234$%?!123commpplex?4$\"e\",%?!bro123@wn@@wnuchlex", 25)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "OTAcPh", 6)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "bro1234$%?!123?4$\"e\"i\"i1234567890.\",%?!@@wn", 25)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "dog", 3)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "camharacterrcs,", 9)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "jumpsdWesgo", 10)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "This sentences has repeating charhacters such as \"t\", \"h\", and \"s\". The quick brown uuchfoxasg.", 24)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "1234567890ct.ith", 15)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, ".\"i\"..", 3)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "chsaloweraamcaseracters,", 12)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "\"Iubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$bro1234$%?Thisn@@wnuch", 27)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "comtworownpplereepeatingex", 14)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "The quick brown fox jumps orepcombinedeaticonta2insngazy dog. 1234567890", 36)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "lSJrRmZld", 7)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "characters", 7)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "aallsescomcharacter,rs,plexhouldntenlazycters.", 19)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "osuchcomcomplcexplexting\".vebro1234$%?!@@wn", 29)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "characterrcstreated,", 9)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "t enlazycters.", 12)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "123456789", 9)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "foxh.", 5)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "gureptingquic", 10)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn the lazy dog. 1234567890\",", 45)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "chraracterrss,", 8)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "iissss", 2)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "aaam", 2)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "This sentence has repea ting characters such as \"tam\", \"h\", and \"s\". The quick bruozy dog.faamox.lowercase", 28)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "Thitchareacters,h", 9)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "iis", 2)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "1234567890ct.", 13)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "ovebro1234$%?!@@!wn", 16)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "dog.lazy", 8)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "comabineThedlowercaseand", 15)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "distinct.!@wn", 10)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "Thitcharactersh,h", 9)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "ddoge22", 5)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "anoth\"i\".", 8)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "JdmjOJcRdx", 7)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "comcomplanoth\"i\".aexplex", 14)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "sentence\"h\",", 8)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "er@mbrownpplexeepeating", 15)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "iidog.lazyssss", 10)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "comcomplelxplexting", 11)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "r\"ee\",eepeating", 10)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "comtmbrownpplex", 12)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "characcterrcs,", 8)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "This sentence has rcepeating characters such as \"t\", \"h\", and \"s\". The quick brown foxasg.", 24)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn t\"Ihe lazy dog. 123456780\",", 44)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "!.\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/^~`", 30)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "distincnt.", 7)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "comcomplanoth\"i\".expex", 14)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "cowmtworownpplex", 11)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "ovy", 3)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "dcharaccterrcs,o2gex222", 13)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "Then quick bro1234$%?!@wn fox jumps over the dog.lazy bro1n234$%?!!@wndog", 37)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "fsox.Thenlowercasxe", 14)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "comcompletreatedlxplelxting", 14)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "bro1234$%kEjzTF?!123?4$\"e\",%?!@@wn", 22)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "fsox.Thennedog.fox.lowerdogcase26ofowercase", 18)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "ddog.oglletters,o.", 10)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "dogeuchhx", 8)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "osuchcomcomplcexplexting\".vebrThisallchasentenceracters%?!@@wn", 25)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "distinct.!commbrownpplex@wnting", 19)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "comtwo1234$%?!@mb?rownre\"1234567890ct.h\",pting222pplex", 33)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "\",,h\",,", 3)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "osuchcomcodogegThis sentence has repea ting characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.mplcexplexting\".vebro1234$%?!@@wn", 39)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "fox.lowerandcasThith", 16)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "ovcomtwo1234$%?!@mcomtwo1234$%?!@mbrownre\"h\",pting222pplexbrownre\"h\",pting222pplexebro1234$%?!@@@wn", 27)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "rereepeatingea", 8)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "o4veb34$%?!@wn", 13)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "This is a sentence with repeating characters, such arepeatings \"s\" \"n\".", 17)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "ovebro1comcompletreatedlxplelxting234$%?!@wn", 26)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "Then", 4)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "sbro1234$%kEjzTF?!123?4$\"ew\",%foxasg.?!@@wn", 27)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "comcomplexpcharacters,lextin", 15)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "comccharacterrcs,omplcexple\"i\"ixting", 17)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "suc", 3)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "comcomplanoth\"i\"", 11)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "disitinict", 6)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, ",\",", 2)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "This sentence has rcepeating characters such acommplexs \"t\", \"h\", and \"s\". The quick brown foxasg.", 26)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "anoth\"i\".distinct.!@wnticngTsentence\"h\",", 17)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "ng\"\".", 4)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "ano\"nh\",", 6)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "\"t\",combineThedand", 13)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "comcompmlcommplexanotxcomtwo1234$%?!@mbrownre\"h\",pting222pplex", 27)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "aaldisitinct", 8)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "\"i\"i1234567890.This sentence has repea ting characters such as \"et\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog.", 40)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "2characcterrcs,6o", 11)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "This is another senthenlazycters.gureptingquic", 19)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "complThex", 9)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "!.\"\u00a3$%^rQXXQxau&*()_+-={}[1234567890\",]|\\:;\"<>,.?/^~`", 45)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "ofpunbrruncjuemptreatedswithtuuation!\"", 20)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "rRrToH", 4)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "nX", 2)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "asbro1234$%kEjzTF?!123?4$\"ew\",%foxasg.?!@@w2nm", 28)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "reepeeating", 8)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "rQXXaQxau", 5)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "Thitcharacte,h", 8)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn t\"Ihe lazy dog. \"123456780\",", 44)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "rQXaaamXQxau", 6)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "fox.lowaercasThith", 14)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "This is  a sentence with repea ting characters, such as \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "o222repcombinedeaticontainsngazy", 17)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "focomplThexxh.", 11)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "This is  a sentenece with repeating characters, such as \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "JdmjOJcfoxasg.Rdx", 12)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "ovebofpunbrruncjuemptreatedswithtuuation!\"ro1234$%?!@@!wn", 29)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "acomcomplanotx", 9)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "This is a sentence with repeatieng characters, such asrepeatings \"s\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "comcharacterrs,plex", 13)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "The quick brown fox lazy dog. 1234567890", 33)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "enlazyrs.", 9)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "\"\".", 2)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "pirepeainbegoncomtwo1234$%?!@mbrownre\"h\",pting222pplex\"", 27)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "comcomplanooth\"i\".expex", 14)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "foxasg.", 7)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "\"Iubro1234$%?!123commppchasentencerlex?4$\"e\",%?!bro1234$%?!123?4$bro1234$%?Thisn@@wnuch", 28)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "123456789This is anoth\"i\".0ct.ith", 21)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "\"comcomplexplexei\".", 10)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "uccommbrownpplex", 12)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "bronwn", 5)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "ani\".", 5)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "nof", 3)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "renbeg", 5)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "ibruowns", 8)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "This is a sentence with repeatieng characters, such asrepThis is a sentence wtheith repeating characters, suchcomcomplcexplexting\".eatings \"s\", \"e\", and \"n\".", 22)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "\"i\"i1234567890.This sentencefoxh. has repea ting characters such ast \"et\", \"h\", and \"s\". The quick brown fox jumps over the ldazy dog.", 40)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "reptingereepeating", 8)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "bro1234$%?4This", 14)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "22re\"hsenh\",pting2JdThe quick brown fox lazy dog. 1234567890mjOJcfoxasg.Rdx222", 39)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "comcomplanorepeabroThistx", 15)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "asbro11234$%kEjzTF?!123?4$\"ew\",%foxasg.?!@@w2nm", 28)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "ovebro1anotherg.", 12)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "fox.lower@mbrownpplexandcasThith", 20)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "anoth\"i\".distinct.!@wnticngT\",", 16)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "re\"h\",pti222", 9)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "This is a sentence with repeatieng characters, such asrepThis is a sencexplexting\".eatings \"s\", \"e\", and \"n\".", 20)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "\"Iubro1234$%?!123commibruownspplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuch", 26)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "@mbrolex", 8)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, ",222distidnsct\",", 9)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "combineTcharacterrcstreated,hecomtworownpplexdogo.", 20)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "comabiaseand", 10)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "ng\"\".umps", 8)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "ofpunbmptreatedswithtuuation!\"", 18)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "ldazy", 5)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "g\"f punctuation!\" said the fox.ureptingquic", 21)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "\"s\"\",,", 3)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "JdmjOfoxasg.Rdx", 11)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "col", 3)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "\"s\"", 2)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "ovebofpunbrruncj$%?!@@!wn", 17)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "uThis is  a sentence withs repeating cdWesgosuch as \"s\", \"e\", and \"n\".chrQXXQxau", 21)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "uuchfoxrepeainbegasg.", 16)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "PZactersF", 9)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "ting", 4)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "fox.repeabro1234$%?Thisxot", 20)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "Thitchabro123$4$%?@!@wnracters,h", 22)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "fox.ureptingquic", 14)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "nfox.lowercasThith repeabro1234$%?This sentence contains a mix of uppercase and lowercase letters, but all characters should be treated as anoth\"i\".distinct.!@wnting charactarepea, such as \"s\", \"e\", and \"n\".eg\"\".umps", 33)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "uuchThis is another tsentence with repeating characters, such as \"t\", \"h\", combinedand \"i\". The two sentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "The quick brown fox \"Iubro1234$%?!123commpplex?w4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuchjumps ovy dog", 36)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "retturn", 5)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "jcomtwo1234$%?!@mbrownpplexumptreateds", 26)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "rQXXxu", 4)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "anoth\"i\".distinct.!@wani\".nting", 15)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "rejum\"i\"i.foxrepeatingpsdWesgonbeg", 20)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "commbrowcnpplex", 11)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "Thitcharactersh", 8)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "12345689", 8)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "fsox.Thbrrunenlowercase", 16)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "This is another sentenlazyctersThith.", 15)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "The quick brown fox jumptreateds ovebro1234$%zy dog. 1234567890", 39)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "combineTcharacterrcstreated,hecomtworownpplexdogo\"hThe quick brown fox jumptreateds ovebro1234$%?!@wn t\"Ihe lazy dog. 123456780\",.", 44)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "llettupper\"i\"i1234567890.Thisrs,", 22)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "osuchcomcomplcexple2xting\".vebro1234$%?!@@wn", 29)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "acommplexs", 9)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "nfox.lowercasThith", 15)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "ovebro1234$%@wn", 14)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "This sentence has repeating characteras such as \"t\",comcomplcommpl\"I am a complex senh lots of punctuation!\" said the fox.exanotx \"h\", and \"s\". The quick brown foxasg.", 27)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "JdmjjOJcRdx", 7)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "anoth\"i\".odistinct.!@wani\".nting", 15)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "another", 7)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "!.\"\u00a3$%^rQXXovebro1234$%?!@@!wnQxau&*()_+-={}[1234567890\",]|\\:;\"<>,.?/^~`", 52)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "comcompletreatedlmxplelxting", 14)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "dogegThis", 8)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "comcompletreatemdlxplelxting", 14)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "2chpion!\"araccterrcs,6o", 16)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "\"II", 2)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "\"t\"bro1234$%?!123?4$\"e\",%?!@@wn,", 18)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "chsaloweraamcasefox.ureptingquicracters,", 21)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "anno\"nh\",", 6)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "\"123bro1234$%?!123?4$\"e\",%?!@@wn\",", 17)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "ovebrdisitincto1234$%?!@wn", 21)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "g\"f", 3)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "acoOTAcPhmmplexs", 11)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "22ore\"hsenh\",pting2JdThe quick brown fox lazy dog. 12345678902x222", 38)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "\"e\"", 2)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "letters,", 6)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "afBra", 4)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "The quick b9", 11)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "2ttt", 2)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "mix", 3)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "This is ancomtworownpplexothycters.", 18)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "coxmmpplex", 7)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "distinThe", 7)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "\"Iubro1234$%?!123commpplex?w4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!@@wn@@wnuchjumps", 27)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "cThis is ancomtworownpplexothycters.haras,", 19)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "uThis", 5)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "This is a sentence wtheith repeating chahracters, suchcomcomplcexplexting\".", 21)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "mam", 2)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "txilaO", 6)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "ovebofpunebrruncjuemptreatedswithtuuation!\"ro1234$%?!@@!wn", 29)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "lletters", 5)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "contains", 7)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "22re\"hsing2JdThe", 12)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "fox.lowaercasThithubro1234$%?!123commpplex?4$\"e\",%?!bro123@wn@@wnuch", 30)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "\"n\".chrQXXQxau", 10)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "t enlsazycsters.", 12)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "fsox.ThbThis senreepeatingtence has repea ting characters such as \"tam\", \"h\", and \"s\". The quick bruozy dog.faamox.lowercaserrunenlowercase", 28)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "This sentence contains a mix of uppercase and lowercharacter s should be treated as distinct.", 21)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "uppecrcasee", 7)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "ovebro1comcompletreatedlxplelx!@wn", 18)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "\"comcomplexplex\"IIi\".", 10)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "b,\",%ro123$4$%?@!@wn", 16)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "disck brown fox jumps over the lazy dog. 1234567890ct.", 37)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "iisss", 2)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "reepepeating", 8)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "ddogex222comtwombrownpplex", 15)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "anoth\"i\".dist\"comcomplexplex\"IIi\".t.!@wani\".ntin", 19)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "o222repcombinedeaticontainsngazzy", 17)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "omptreateddswithtuuation!\"ro1234$%?!@@!wn", 24)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "This is another sentenlazyct ersThith.", 15)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "ddocomtmbrownpplexge22", 15)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "sentenciissseex", 7)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "dog.faamox.lowercaserrunenlowercase", 16)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "ThitTcharactersh,h", 9)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "docharadcterrss,go.", 12)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "disitinuucht", 8)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "Then quick bro1234$%?!@wn fox jumps over the dog.lazydWesgo dog", 37)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "\"co,\",mcomplexplex\"IIi\".", 11)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "\"\"i\"i.", 3)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "This is  a sentenece with repeating characters, such as \"srereepeatingea\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "suchcomcompexplexting\".", 16)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "@mx", 3)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "disictinuuchtcomcomplcommpl\"I", 13)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "\"Iubro1234$%?!123commpplex?4$\"e\",%?!bro1234$%?!123?4$\"e\",%?!chsaloweraamcaseracters,@@wn@@wnuch", 28)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "rQXXxuu", 4)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "accomtwombrownpplexomcomplanotx", 13)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "Then quick bro1234$%?!@wn afox jumps over the dog.lazydWesgo dog", 37)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "ovcomtwo1234$%?!@mcomtwo1234ownre\"h\",pting222pplexbrownre\"h\",pting222pplexebro1234$%?!@@@wn", 27)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "rQXxau", 5)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "ovebro1anotenlazycters.herg.", 17)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "sencexplexting\".eatings", 13)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "This is anooverth\"i\".", 13)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "characomcomplexplextingcters,", 16)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "1111", 1)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "$%^&*aA", 6)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA", 1)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "\u0430\u0431\u0432\u0433\u0434\u0435\u0451\u0436\u0437\u0438\u0439\u043a\u043b\u043c\u043d\u043e\u043f\u0440\u0441\u0442\u0443\u0444\u0445\u0446\u0447\u0448\u0449\u044a\u044b\u044d\u044e\u044f", 32)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "aaaaa", 1)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ", 26)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "\u0928\u092e\u0938\u094d\u0924\u0947", 6)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "\u3053\u3093\u306b\u3061\u306f", 5)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "The quick brown fox jucomplexmps over the lazy dog. 1234567890", 38)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "ocharactersvver", 9)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "\"I am a complex sentence, with lotsaid the fox.", 20)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "sentence,", 6)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "returtn", 5)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@", 39)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "over", 4)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "1This sentence has repeating characters such as \"t\", \"hsentence\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@", 39)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "jucomplexmps", 10)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "ocharactersvve", 9)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.", 30)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "pneocharactersvveumonoultramicroscopicsilicovolcanoconiosis", 15)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "The quick brown fs over the lazy dog. 1234567890", 34)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "This sentence has repeating characters such as \"t\", 26\"h\", and \"s\". The quick brown fox jumps over the lazy dog.", 32)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "uuppercase", 7)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "The quick brown fox jucomplexmps over the  lazy d0", 27)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "\"I am a complex sentence, with lotsaid ", 18)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@", 39)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "1This sentence has repeating characte ssuch \"Ias \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@", 39)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "suchlots", 7)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "This sentence has repeating characters suchuppercaselots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "This is another sentence with repeating characteers, suc two sentences combined should return 26 distinct characters.", 23)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "ocharactersr", 8)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "The quick brown fs over tocharactersrhe lazy dog. 1234567890", 34)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "teheas", 5)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "stetnce,", 6)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "1234$%%?!@", 9)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "sttetnce,", 6)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@", 22)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "!\"\u00a3$%^&*()_+-={suchuppercaselots}[]|\\:;\"<>,.?/~`", 41)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "The qThis sentence has repeating characters such as \"t\", 26\"h\", and \"s\". The quick brown fox jumps over the lazy dog.uick brown fs over tocharactersrhe lazy dog. 1234567890", 40)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "pu!!\"", 4)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "jucompplexmpjs", 10)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "brown", 5)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "This is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.", 32)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "This is another se26\"h\",nt6ence with repeating characteers, suc two sentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "This is a sentence with repeating characters, such as \"s.\", \"e\", and \"n\".", 18)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "This sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "1This sentence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@", 22)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "ssuch", 4)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@", 35)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "1234$%%?!3@", 9)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "lase", 4)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy .", 30)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "This sentence has repeating characters such as \"t\", 26\"h\", and \"rs\". The quick brown fox jumps over the lazy dog.", 32)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "fs", 2)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "pneumonoultramiicroscopicsilicovolcanoconiosis", 14)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "octeheasharactersvver", 9)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "This sentence contains a mix of uppercThis sentence has repeating characters suchuppercaselots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.ase and lowercase letters, but all characters should be treated as distinct.", 30)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "!\"\u00a3$%^&*()_+-={squickuchuppercaselots}[]|\\:;\"<>,.?/~`", 44)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "This is another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters.", 25)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "This is twoanother sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences bined should return 26 distinct characters.", 23)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "octeheasharvver", 9)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "1This sentstetnce,ence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@", 22)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "t\"h\",eheas", 7)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "\"I am a complex sentence, with lots of punctuatsion!\" said the fox.", 22)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over the rlazy dog.", 39)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "The quick brown fox jucomplexmps overThis sentence has repeating chcaracters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy . the  lazy d0", 31)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "sttocteheasharactersvveretnce,", 11)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "punctuation!\"", 10)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "should", 6)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "lotsaid", 7)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "!\"\u00a3$%^&*()_+-={squickuchuppercaselots}[]|]\\:;\"<>,.?/~`", 44)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "tehheas", 5)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "The quick brown fox jucomplexmps ovocharactersvverer the  lazy d0", 27)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "\"I am a complex sentence, mwith lotsaid the fox.", 20)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"sttetnce,h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over the rlazy dog.", 39)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "las\"IIe", 6)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, ",sttetnce,", 6)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "\"\"I", 2)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "\"sttetnce,h\",", 8)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "oThis sentence has repeteheasg.cteheasharvver", 15)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "This is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct c haracters.", 32)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "This is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "the", 3)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quiclowercasever the rlazy dog.", 24)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "This sentence contains a mix of uppercase and lowercase letters, but all characnters should be treated as distinct.", 22)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "This sentence has repeatlowercaseumps over the lazy dog.", 22)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "1234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@", 35)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the \"t\",rlazy .", 30)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "Th1This", 5)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "lotd", 4)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "brownn", 5)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "repeatlowercaseumps", 12)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "The quick brown fox jumps over the lasttetnce,zy dog", 28)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "\"I am a complex Thissentence, with lotsaid ", 18)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "suchuppercaselots", 11)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "lotrneturtnd", 8)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "laocharactersvvezy", 12)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "haracters.mix", 11)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "laoc\"IIharactersvvese26\"h\",nt6encezy", 18)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "charactThisersfs", 9)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "1234$%?!@\"t\",", 12)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "\"\"\"Ichcaracters", 9)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"sttetnce,h\", and \"s\". Th1This sentence has repeating cha!@e quick brown fox jumps over the rlazy dog.", 33)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "t\"h\",e\"\"\"Ichcaractersas", 10)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"h\",e\"\"\"Ichcaractersassentences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "punbrownnon!\"", 9)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "oc1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@haractersr", 23)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I am a complex sentence, with lots of punctuatsion!\" said the fox.", 52)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.This is twoanoither sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences bined should return 26 distinct characters.", 32)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "This sentence has repeating ci\"Iasharacters suchlots as \"t\", \"sttetnce,h\", and \"s\". Th1This sentence has repeating cha!@e quick brown fox jumps over the rlazy dog.", 33)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "\"st\"tetnce,h\",", 8)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "ocharactcersr", 8)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.", 39)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "laoc\"IIhmixaractersvvese26\"h\",nt6encezy", 20)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "\"I!@", 4)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "\"I am a complex senttuatsion!\" said the fox.", 20)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "This is anothdistincter sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.", 32)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "!\"\u00a3$%^&*()_+oc1This-={squickuchuppercts}[]|\\:;\"<>,.?/~`", 43)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "\"I am a complex sentence, mwith lotsaid the ffox.", 20)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "suchuppercaspelots", 11)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "This sentence has repeatinrg characters such as \"t\", 26\"h\", and \"s\". The quick brow lazy dog.", 27)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "ssucsh", 4)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "oThis", 5)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "!\"\u00a3$%^&*()_+-={squiThis sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`", 62)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I", 35)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "ci\"Iasharacters", 9)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, ",strespeatingetnce,", 11)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "FDJcjR", 5)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "The quick brown fox jucothe lazy dog. 1234567890", 34)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "\"charactiers,I am a complex sentence, with lots of punctuation!\" said the fox.", 23)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "\"sttetnceThis is another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters.,h\",", 26)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte is@e quick brown fox jumps over the rlazy dog.", 32)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "suc\"!I!@hlots", 11)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "\"", 1)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "doge", 4)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "\"\"\"Ichc!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`aracters", 38)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "\"I am a complex Thissentence,  with lotsaid ", 18)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "lasesaid", 6)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "vQ", 2)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "toThis sentence has repeteheasg.cteheasharvver", 15)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "dasaidndog", 7)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "toThis sentence haThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the lazy dog.This is twoanoither sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two sentences bined should return 26 distinct characters.s repeteheasg.cteheasharvver", 32)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "doge,sttetnce,,", 9)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "This is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sttocteheasharactersvveretnce,sentences combined should return 26 distinct characters.", 25)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "haThis", 5)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "The quick brown fox jumps over the lasttetnce,zy dogmix", 28)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "suchuppercasspelots", 11)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "las", 3)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "uupperucase", 7)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "brownThe quick brown fox jumps over the lasttetnce,zy dogn", 28)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "d0", 2)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "This sentence contaof uppercase and lowercase letters, but all characters should be trearted as dogedistinct.", 21)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "This sentence has repeatinrg char1This sentence has repeating characte ssuch \"Ias \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@quick brow lazy dog.", 39)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "haThisstetnce,", 9)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "p\"u!!\"", 4)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "haracters.", 8)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "This sentence contains a mix of uppercase and lowercase letters, but all characters  treated as distinct.", 22)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "characters.s", 8)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "liasesaid", 6)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "p\"u\"!!\"", 4)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "1oThis234$%?!@\"t\",", 16)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "ssuch1234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@", 39)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "t\"h\",e\"\"\"IchcaractersassentencesThis", 11)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "jucompplexmps", 10)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "!\"\u00a3$%^&*()_+-={squickuchuppercaselohts}[]|]\\:;\"<>,.?/~`", 44)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "Thi\"Iass sentence has repeatlowercaseumps ovier the lazy dog.", 23)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "0d0", 2)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "ocharactcersrrlazy", 11)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "This sentence has repeating characters sThis is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct c haracters.ch as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.", 40)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "\"s.\",", 4)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "Thee og. 1234567890", 17)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "\"s\".This is another sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", and \"i\". The two sentences combined should return 26 distinct c haracters.", 32)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "This is anothdistincter sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.", 32)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "charactThiseThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characters.rsfs", 25)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "\"Ias", 4)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "rlazyeturn", 9)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "\"s..\",", 4)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "This sentence has repeating characters such as \"t\", \"h\", \"and \"s\". The quick brown fox jumps over the lazy dog.", 30)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "sentencesall", 7)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "\"charactiers,I am a uupperucaseon!\" said the fox.", 21)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "respeating", 9)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "oThiTs", 5)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "The qu 1234567890", 16)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "octeheashrarvver", 9)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "This sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte is@e quick brown fox j rlazy dog.", 30)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "oc1This", 7)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "This sentence has repcontainseating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the \"t\",rlazy .", 30)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "ocharactce1oThis234$%?!@\"t\",rsrrlazy0d0", 25)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`", 30)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy dog.r", 30)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "haracters.ch", 8)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "laocharactesvvezy", 12)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "\"Iaas", 4)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "The quick brown fox jucomplexmps overThis sentence havs repeating chcaracters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy . the  lazy d0", 31)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "The quick brown fs over the lazy dog. 1234567890This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.", 40)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "Thee og. 41234567890", 17)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "ocharaactersvve", 9)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "Th1Ths", 4)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "alll", 2)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "sttee,", 4)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "stnetnce,", 6)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "ffox.", 4)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "t\"h\",e\"\"\"Ichcaractersassentences", 11)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazyog.", 30)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "!\"\u00a3$%^&*()_+-={squiThis sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown foshouldx jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`", 62)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "rownn", 4)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "sttocte\"heasharactersvveretncet,", 12)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "This is another se26\"h\",nt6ence with repeating characse26\"h\",nt6encetences combined should return 26 distinct characters.", 24)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "ocharacersvver", 8)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "1234$%%%?!3@", 9)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "is@e", 4)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "ocactersr", 7)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "rlazyetuurn", 9)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "pu!p!foxcharacters.\"", 15)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "\"ee\"", 2)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "ocharactcersrrlaz1This sentstetnce,ence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@", 25)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "Th1Thi1s", 5)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "This is another se26\"h\",nt6ence with repeating characse26\"h\",nt6encetences combined should retusentencern 26 distinct characters.", 24)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "1Thi1s", 5)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "\"I am a complex sentence, with lo tsaid ", 18)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "\"s..,\",", 4)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "a1This sentstetnce,ence has respeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@", 22)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "\"charactiers,I", 10)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "Thisci\"Iasharacters sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.", 39)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "laochThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.aractersvvezy", 30)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "1This sentence has repeating charters such as \"t\", \"h\", and \"s\". The quick \"I!@", 22)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "octeheasharacThistersvver", 10)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "octeheasharacterchcaracterssvver", 9)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "1This", 5)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy.", 30)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,?/~`\"I", 34)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"h\",e\"\"\"Ichcaractersassentences combined should return 26 distinct characters.~`@", 55)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "This ies another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters.", 25)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "122394567890", 10)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "This is twoanother sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The twoThe quick brown fox jumps over the lasttetnce,zy dog sentences bined should return 26 distinct characters.", 32)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "\"charactiaers,I am a uupperucaseon!\" said the fox.", 21)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "laochThis senetence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.aractersvvezy", 30)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "\"This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the \"t\",rlazy .Iaas", 30)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". Th!\"\u00a3$%^&*()_+-={suchuppercaselots}[]|\\:;\"<>,.?/~`quick brown fox jumps over the rlazy.", 57)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "This is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sttocteheasharactersvveretnce,sces combined should return 26 distinct characters.", 25)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "The quick brown fox jumps over the lasttetnce,suchzy dogmix", 28)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "1234$charactThisersfs%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@", 44)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "\"This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox \"jumps over the \"t\",rlazy .Iaas", 30)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "26\"h\",", 5)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "p\"u!!\"laocharactesvvezy", 16)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "octeThis sentence contains a mix of uppercase and lowercase letters, but all characnters should be treated as distinct.heasharactersvver", 23)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "retrtn", 4)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "This is anothdistinctercharacters.rsfs sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.", 33)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "\"In am a complex sentence, with lotsaid the fox.", 20)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "ci\"Iasharaacters", 9)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "t\"h\",e\"\"\"Ichcaractersassentencesog.This", 14)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "dThis is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"h\",e\"\"\"Ichcaractersassentences combined should return 26 distinct characters.og", 24)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "!\"\u00a3$%^&*()_+-c={squickuchuppercaselots}[]|]\\:;\"<>,This ies another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters..?/~`", 55)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "The brownnzy dog. 1234567890", 24)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "This is another sentence bined should return 26 distinct characters.", 18)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "\"In am a complex sentence, waith lotsaid the fox.", 20)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "1Thi1", 4)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quiclowercever the rlazy dog.", 24)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "The", 3)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "ste", 3)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "distinct.heasharactersvver", 12)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "p\"u!!\"laocharThis is anothdistincter sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.actesvvezy", 35)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "is@ee", 4)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "dogtrearted", 7)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "EQJmbBXT", 7)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "tehe", 3)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "\"t\",rlazy", 8)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, ",sufoxcharacters.,h\",chuppercaspelots", 16)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "foshoulThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sttocteheasharactersvveretnce,sces combined should return 26 distinct characters.dxocharactcersr", 27)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "retetn", 4)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "punctuatsioncharacters.!\"", 15)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "dog.uick", 8)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "ssuchh", 4)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "aThee og. 1234567890llll", 19)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "characteers,", 8)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "dotehheasg.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`", 30)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "tocharacters.rsfss", 10)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "pneocharactersvveumonoultramicroscopicsilicovolcanocs", 15)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "lastztetnce,zy", 10)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, ".\"s..,\"\",", 4)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "122394567be890", 12)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "The qu 1234567890.", 17)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "uuupperucase", 7)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "t\"hracoters.og\",e\"\"\"Ichcaractersas", 13)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "retetnliasesaid", 9)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "\"s", 2)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "twoaThe quick brown fox jumps over the lasttetnce,suchzy dogmixnoither", 28)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "\"In am  a complex sentence, waith lotsaid the fox.", 20)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "aThe1e og. 1234567890laochThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over tehe rlazy dog.aractersvvezyllll", 40)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "jucomplex!\"\u00a3$%^&*()_+-={squickuchuppercaselohts}This is another sentence with repeating characteers, suc two sentences combined should return 26 distinct foxcharacters.[]|]\\:;\"<>,.?/~`mps", 56)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\"anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy dog.r. The quick brown fox jumps over the rlazy dog.r", 30)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "p\"u!!\"haracters.chlaochara1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"hnces combined should return 26 distinct characters.~`@zy", 57)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "!\"\u00a3$%^&*()_+-={}p\"u!!\"[]|\\:;\"<>,.?/~`", 32)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "The quick brown fox juco7890", 21)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "p\"u!!\"haracters.chlaochara121234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@\", \"h\", and \"i\". The two t\"hnces combined should return 26 distinct characters.~`@zy", 56)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "senntencesa", 6)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "repeteheasg.cteheasharvver", 11)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "doge,stotetnce,,", 9)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "al1iThi1l", 6)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "octeheashrarvverdog.lastztetnce,zye", 17)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "charactThiseThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characcters.rsfs", 25)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "lasttetnce,zy", 10)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "This is a sentence with repeating characters, such as \"s.\", \"e\", atnd \"n\".", 18)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "pneocharactersvveumonoultramicroscopicsilrepcontainseatingicovolcanocs", 16)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "122394567be8The quick brown fox juco789090", 27)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "122394trearted90", 11)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "!\"\u00a3$%^&*()_+oc1This-={squ1234$charactThisersfs%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@ickuchuppercts}[]|\\:;\"<>,.?/~`", 49)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "Thisdistinct. sentence has repeatlowercaseumps over the lazy dog.", 22)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "This sentence has repeating characters suchlots as \"t\", \"h\", anhd \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "Thpis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps ovechar1Thisr the rlazy .", 31)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "conjumpstaof", 11)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "Thpis sentence has repeating characters such as \"t\", \"h\", and \"s\". The t\"hracoters.og\",e\"\"\"Ichcaractersasechar1Thisr anothdistinctercharacters.rsfsthe rlazy .", 23)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "suchs", 4)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "\"\"\"This is anothdistinctercharacters.rsfs sentence with repeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.Ichc!\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`aracters", 56)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "jucomplex!\"\u00a3$%^&*()_+-={squickuchuppercaselohts}This is another sentence with repeating characteers, suc two sentences combined should returnm 26 distinct foxchara\\:;\"<>,.?/~`mps", 53)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "chcaracters", 7)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "\"s\"\".", 3)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "laThis sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy.sesaid", 30)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "punctuatsionchara\"cta\"", 12)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "characters..s", 8)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "ocharactervQr", 9)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "dotrearted", 6)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "twoThe", 5)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, ",sttetcnce,", 6)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "charactTrhiserslofs", 11)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "anotheThis sentence has repeating characters suchlots as \"t\", \"h\", asaidnd \"s\". The quick brown fox jumps over the rlazy do.r", 30)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "ojucomplexmpsc1This", 14)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "This setwoaThech as \"t\", \"h\", \"and \"s\". The quick brown fox jumps overthe the lazy dog.", 30)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "This is another sentence binequickturn .\"s..,\"\",26 distinct characters.", 21)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "This sentence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog", 30)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "jucompp", 6)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I am a comt\"h\",e\"\"\"Ichcaractersassentences said the fox.", 49)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "ihaThis", 5)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "rlazy.", 6)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "1This sentenc\", and \"s\". The quick \"I!@", 19)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "repet\"sttetnceThisasharvver", 12)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "!\"\u00a3$%^&*()_+-={squickuchuppercaselshouldots}[]|]\\:;\"<>,.?/~`", 45)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "26\"\"h\",", 5)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "punctuatscionchara\"cta\"", 12)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "!\"\u00a3$%^&*()_+-={squickuchuppercaselshouldots}[]|]\\:;\"</~`", 41)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "charactThiseThis is another sentence with repeatingpunctuatsioncharacters.!\"ters, such as \"te\", \"h\", and \"i\". The two sentences combined should return 26 distinct characcters.rsfs", 26)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "ovioevr", 5)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "oschararctersvver", 9)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "\"s\".", 3)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"aI!@", 22)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "se", 2)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "characteerse,", 8)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "foxcharacters.", 11)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "do.r", 4)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "\"I afoshouldxm a complex sentence, with lots of punctuatsison!\" said the fox.", 22)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "\"\"s\"is\"\".", 4)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "r\"epeatingpunctuatsioncharacters.!\"ters,", 17)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "doge,tsttetnce,,", 9)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "twoanoither", 9)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "This is twoanother sentence with repeating characteers, such as \"t\", \"h\", aocharactervQrnd \"i\". The two sentences bined should return 26 dibutstinct characters.", 25)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "\"sanother\"\".", 10)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`\"I am a comt\"h\",e\"\"\"Ichcaracterces said the x.", 47)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "Thisdistinct.", 8)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "The quick bro\"hsentence\",wn fox jumps over the lasttetnce,zy tdogmix", 29)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "!\"\u00a3$%^&*()_+oc1This-={squ1234$charactThisersfs%%?!$!;\"\u00a3{$%^&*()_+-={}[]|\\:;\"<>,.?/~`@ickuchuppercts}[]|\\:;\"<>,.?/~`", 49)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "sentstetnce,ence", 6)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "!\"\u00a3$%^&*()_+-={squiThis sentence has repeating c\"Iasharacters suchlots as \"t\", \"h\", ande \"s\". Th1This sentence has repeating characte ssuch as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.234$%?!@e quick brown fox jumps over thThis sentence has repeatlowercaseumps over the lazy dog.e rlazy dog.ckuchuppercaselots}[]|]\\:;\"<>,.?/~`", 62)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "Thisdistinct.oc1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@haractersr", 23)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "binequickturn", 10)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "sttocteheasharactersvveretnce,sces", 11)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "This sentence has repeating characters such as \"t\", \"h\", aand \"s\". Th!\"\u00a3$%^&*()_\"aI!@+-={suchuppercaselots}[]|\\:;\"<>,.?/~`quick brown fox jumps over the rlazy.", 58)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "This is anothdistinctercharacters.rsfs sentence with renpeating charactiers, such as 1234$%?!@\"t\", \"h\", .and \"i\". The two sentences combined should return 26 distinct characters.", 33)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "dog.This", 8)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "charters", 7)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "This sentence has repeating c\"Iashcharactearacters suchlots as \"t\", \"h\", and \"s\". Th1This sentence has repeating characte is@e quick brown fox jumps over the rlazy dog.", 32)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "jucomThis sentence has repeating characters such as \"t\", 26\"h\", and \"s\". The quick brown fox jumps over the lazy dog.pplexmps", 32)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "haracrenpeatingters.ch", 12)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "esttee,", 4)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "This sentence has\"s repeating characters such as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy.", 30)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "\"\"s", 2)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "two", 3)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "hasucracters.", 9)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "sentsteisne", 5)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "\"\"charactiers,I am a complex sentence, with lots of punctuation!\" said the fox.I", 23)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "foshoulThis is another sentence with repeating characters, such as \"te\", \"h\", and \"i\".doge,tsttetnce,, The two sttocteheasharactersvveretnce,sces combined should return 26 distinct characters.dxocharactcersr", 27)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "afoshouldxm", 10)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "ocharactce1oThis234$%?!@\"t\",rsrr\"lazy0d0", 25)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "\"e\"\"", 2)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "This sThis sentence has repeatlowercaseumps over the lazy dog.entence has repeating characters suchlots as \"t\", \"h\", and \"s\". The quick brown fox jumps over the rlazy dog.", 30)
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "st1234$%%?!$!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/~`@netnce,", 40)
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "\"In am  a compelex sente1This sentence has repeating characters such as \"t\", \"h\", and \"s\". The quick \"I!@nce, waith lotsaid the fox.", 28)
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, ".and", 4)
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "p\"u!!\"haracters.chlaochara1234$%%?!!;\"\u00a3$%^&*()_+-={}[]|\\:;\"<>,.?/This is another sentence with repeating characteers, such as \"t\", \"h\", and \"i\". The two t\"hnces combined sharacters.chhould return 26 distinct characters.~`@zy", 57)
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
}
