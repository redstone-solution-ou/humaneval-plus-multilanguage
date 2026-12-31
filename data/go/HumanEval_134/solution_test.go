package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, txt string, expected bool) {
	t.Helper()
	result := CheckIfLastCharIsALetter(txt)
	if result != expected {
		t.Fatalf("case %d: CheckIfLastCharIsALetter(%q) = %t, expected %t", c, txt, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "apple", false)
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "apple pi e", true)
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "eeeee", false)
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "A", true)
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "Pumpkin pie ", false)
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "Pumpkin pie 1", false)
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "", false)
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "eeeee e ", false)
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "apple pie", false)
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "apple pi e ", false)
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "Pumpkin pi e", true)
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "Pumpkin pie!", false)
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "pUMPKIN PIE", false)
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "!", false)
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "aaaaa A", true)
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "aaaaa 1", false)
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "12", false)
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "apple pie!", false)
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "blueberry muffin!", false)
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "cake?", false)
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "pUMPKPIE", false)
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "aaaaaa 1", false)
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "cake?blueberry muffin!", false)
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "pUMPKPIEPumpkin pi e", true)
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "?blueberry muffin!", false)
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "Pumpkin pie!cake?", false)
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "Pumpkin e!", false)
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "applel pUMPKPIEPumpkin pi epie!", false)
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "caake?", false)
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "c?blueberry muffin!ke?", false)
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "aaaaa aaaaa 1A", false)
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "aaaaaa A", true)
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "aaaaaa aaaaa 1A", false)
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "cake?blueberrymuffin!", false)
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "cake?blueberrymuffinc!", false)
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "ceberrymuffinc!", false)
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "pUMPK", false)
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "aaaaa aaaaaa 1A", false)
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "1Pumpkin pie!cake?2", false)
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "ceberrymu12ffinc!", false)
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "?blueberruy muffin!", false)
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "ceberrymuffinc!Pumpkin pie!cake?", false)
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "acake?", false)
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "aaaaa aaa", false)
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "1Pumpkin pie!cake?applel pUMPKPIEPumpkin pi epie!2", false)
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "aaaaa 1cake?", false)
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "cakel?blueberrymuffinc!", false)
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "aaaaaa aaaa 1A", false)
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "cblueberry muffin!", false)
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "cake?blueberrymuffina!", false)
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "caaaaaaaa aaaaa 1Ake?", false)
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "cake?blueberrymufufinc!", false)
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "aaaaaaaaaa Aa aaa", false)
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "bluebepUMPKIN PIErry muffin!", false)
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "ceberrymunc!Pumpekin pie!ecake?", false)
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "ccake?", false)
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "blueberry muf", false)
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "cakel?blueberarymuffinc!", false)
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "bluebepUMEPKIN PIErry muffin!", false)
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "i?blueberry muffin!", false)
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "Pblueberry mufumpkin e!", false)
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "cakel?blupUMPKPIEPumpkin pi eeberrymuffinc!", false)
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "aaaaaa aaaaa 1?blueberruy muffin!A", false)
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "Pumpkin piie!cake?", false)
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "ccakapple pie!e?", false)
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "aaaaa pUMPKPIEPumpkin pi eaaaaa 1A", false)
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "blueberry ceberrymuffinc!Pumpkin pie!cake?muf", false)
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "Peumpkine pie!cake?", false)
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "pUMPcake?blueberrymufufinc!KPIEPulmpkin pi e", true)
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2", false)
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "applel pUMPKPIEPumpkin pi epiie!", false)
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "aaaaaa aaaaaa 1A", false)
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "cbluebeerry muffin!", false)
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "bluebepn!", false)
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "pUcake?blueberry muffin!IE", false)
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "jpBTU", false)
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "apple p!ie!", false)
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "OPxQV", false)
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "ccakceberrymuffinc!Pumpkin pie!cake?apple pcakel?blueberrymuffinc!iie!e?", false)
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "acceberrymuffinc!Pumpkin pie!cake?ake?", false)
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "pPUMPK", false)
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "blueberry mceberrymuffinc!Pumpkin pie!cake?in!", false)
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "aaaaaaaaaaaaaa 1cake?a pUcake?blueberry muffin!IEAa aaa", false)
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "21", false)
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "cakel?bluebec?blueberry muffin!ke?rarymuffinc!", false)
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "cake?blueberry mu ffin!", false)
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "aaaaapUMPK aaaaaa 1A", false)
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "aaaaacake?aa aaaaa 1A", false)
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "Pumie!cake?", false)
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "OPxQVV", false)
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "cmbluebeerry muffin!", false)
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "pUcake?blueberry muffnin!IE", false)
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "acake?blueberrymuffin!aaaa 1", false)
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "blueberry aaaaaa aaaaa 1An pie!cake?muf", false)
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "apple piaaaaaa aaaa 1Ae!", false)
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "cebOPxQVerrymuffinc!", false)
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "bluebepbUMEPKIN PIErccakceberrymuffinc!Pumpkin pie!cake?bapple pcakel?blueberrymuffinc!iie!e?muffin!", false)
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "bluebepUMEapple piaaaaaa aaaa 1Ae!muffinM!", false)
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "cebcbluebeerry muffin!errymuffcinc!", false)
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "aaa1Pumpkin pie!c ake?applel pUMPaaaaa aaaaa 1AKPIEPumpkin pi epie!2aaa A", true)
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "21Peumpkine pie!cake?", false)
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "cebcbluebeerry muffinPblueberry mufumpkin e!!errymuffcinc!", false)
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "cake?blueberrymufficebOPxQVerirymuffinc!n!", false)
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "cebcbluebeerry muffin!errymuffcinaaaaapUMPK aaaaaa 1Ac!", false)
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "pUMblueberry ceberrymuffinc!Pumpkin pie!cake?mufPKPIEPumpkin pi e", true)
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "applel pUMPKPIEPumpkin pi eppie!", false)
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "acake?bluebferrymuffin!aaaa 1", false)
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "cberry muffin!", false)
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "21Peumpki?", false)
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "aa1aaceberrymunc!Pumpekin pie!ecake?aa 1", false)
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "Apple $%^pie", false)
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "Hello, wor1d!", false)
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "The quick brown fox jumps over the lazy dogs.", false)
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "apple pie... or is it?", false)
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "My favorite food is fish, even though it swims.", false)
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "apple pi\ne", false)
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "the quick brown fox jumps over the lazy dogs", false)
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "apple pie! ", false)
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "appple pie 1 ", false)
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "A$pple $%^pie", false)
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "Apple $%^$p$%^pieie", false)
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "$%^$p$%^pieie", false)
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "food", false)
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "My favorite food is fish, even thougeh it swims.", false)
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.", false)
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "The", false)
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "Apple", false)
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "pi", false)
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "A$ppleapple pie!", false)
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "$%^$p$ieie", false)
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "aapple pie!pple pie!", false)
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "Hello, wor1d!!", false)
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "Apple $$%^pie", false)
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "A$ppl", false)
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "swims.", false)
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "p", true)
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "brown", false)
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "brwor1d!!own", false)
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "KeBambuP", false)
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "thApple $%^$p$%^pieieps over the lazy dogs", false)
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "over", false)
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "a", true)
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "apple piee! ", false)
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "My favorite food is fish, even though it swims", false)
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "ffish,", false)
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "My favorite food is fish, even thougeh it s$%^piewims.", false)
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "dogs", false)
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "woquickr1d!", false)
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "A$ppleapple piapple pie! e!", false)
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "ap", false)
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "My favorite food is fish, even tho,ugh it swims", false)
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "foofd", false)
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "s$%^piewims.swims.", false)
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "$%^$p$%^pieeie", false)
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "A$ppleappl!e pie!", false)
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "thApple", false)
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "aapplfavoritee pie!pple pie!", false)
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "ApA$pplple", false)
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "apple pi\neapple piee! ", false)
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "$%^$p$%^pieeie$%^$p$%^pieeie", false)
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "apple pie..A$ppleappl!e pie!. or is it?", false)
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "applpi\ne", false)
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "$%^$p$%^pieieps", false)
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "the quick brA$pplapple pie! eappl!es", false)
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "My favorite food is fish, even tho,ugh itjumps swims", false)
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "fooffd", false)
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "appl pie! ", false)
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "fofooffdod", false)
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "Apple $%^$p$%^p", false)
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "My favoriitte food is fiwims.", false)
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "ovoer", false)
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "wor!!", false)
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "broA$ppleappl!e pie!wn", false)
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "ofoofd", false)
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "apppl pie! ", false)
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "apple pie..A$ppleappl!e piei!. or is it?", false)
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "Apple $$%^ps$%^piewims.swims.ie", false)
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "Hello, wor1d!My favorite food is fish, even though it swims.", false)
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "apple pie..A$ppleappl!e pieipiapplet?", false)
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "ff", false)
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "appple pie 1brwor1d!!own", false)
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "apThe quick brown fox jumps over the lazy dogs.lpple pie 1 ", false)
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "fox", false)
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "A$ippleapple pie!", false)
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "My favorite food is fisheven tho,ugh it swims", false)
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "or", false)
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "A$ppleapplee pie!", false)
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "apple pie..A$ppleappl!e piei!. or is it?fopie!wnofd", false)
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "pieipiapplet?", false)
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "1brwor1d!!own", false)
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "woquickr1d!ap", false)
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "wor1appl pie! d!Mry", false)
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "A$ppleappl!e pie!ApA$pplple", false)
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "pie!ApA$pplple", false)
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "A$pple", false)
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "foxx", false)
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "Hello, woor1d!", false)
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "ee", false)
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "fooapppl pie! d", true)
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "Hello,", false)
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "quick", false)
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "foA$ippleappleoapppl pie! d", true)
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "foA$ippleoapppl pie! id", false)
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "lazy", false)
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "Helleo,", false)
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "ApA$ppl$%^$p$%^pe", false)
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "foA$ippleoapppl", false)
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "My favorite fod is fisheven tho,ugoh it swimse", false)
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "apple ", false)
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "jl", false)
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "My favorite food is fish, even though it swimis", false)
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "A$ppleappl!pie...e pie!ApA$pplple", false)
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "My favorite food is fish,My even tho,ugh it swims", false)
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "A$pp$le", false)
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "appiei!. or is itf?fopie!wnofd", false)
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "favorite", false)
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "jumps", false)
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "brA$pplapple", false)
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "Tehe", false)
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "!wor!!", false)
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "owoquickr1d!ap", false)
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "id", false)
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "wor1d!Mya", false)
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "fiwims.", false)
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "sdogs.", false)
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "bnnrown", false)
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "1brwor1wd!!own", false)
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "eHello, woor1d!", false)
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "MMy", false)
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "$$%^ps$%^piewims.swims.ie", false)
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "$%^e$p$%^p%ieeie$%^$p$%^pieeie", false)
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "bbroA$ppleappl!e", false)
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "$%^$p$%^pieeie$%^$p$%^pie", false)
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "My favorite food is fish, eveni tho,ugh it swims", false)
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "A$ppleappl!e fish,pie!ApA$pplple", false)
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "AA$ippleapple pie!", false)
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "appl apie! ", false)
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "broA$ppleae pie!wn", false)
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "My favorite food is fish, even though it swimisHello, wor1d!!", false)
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "it", false)
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "My favorite food is fems.", false)
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "pie!.", false)
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "swims.apppl pie! ", false)
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "t?", false)
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "brwor1d!1!own", false)
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "ppi", false)
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "1brwor1!d!!own", false)
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "Hello, 1woor1d!", false)
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "appe! ", false)
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "fofx", false)
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "n", true)
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "HelA$ippleapplelo,", false)
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "applpi", false)
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "appl", false)
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "fooffoxxd", false)
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "pp", false)
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "eveni", false)
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "bnnrobwn", false)
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "$%^$p$%^pieiepsfood", false)
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "piei!.", false)
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "ApplAe $aapple pie!pple pie!$%^ps$%^piewims.swims.i", false)
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "thHello, 1woor1d!Apple $%^$p$%^pieieps over the lazy dogs", false)
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "A$ppleapple", false)
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "appfisl", false)
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "t??", false)
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.", false)
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "pieipipie!wnapplet?woquickr1d!", false)
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "Appl$e $$%^ps$%^piewims.swims.ie", false)
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "A$ippleapple pi", false)
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "!!wor!!", false)
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "appl pie ! ", false)
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "fooffoA$ip$pleoapppld", false)
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "A$ppKeBambuP", false)
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "A$$pple $%^pie", false)
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "KeBambuPA$ippleapple pi", false)
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "hWwY", false)
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "!w!r!!", false)
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swims.A$pplple", false)
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "1woor1d!Apple", false)
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "oovoer", false)
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "the quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!es", false)
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "foA$ippl1eopapppl", false)
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "$%^pie", false)
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "Heo,", false)
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "A$ppKeBamb", false)
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "AApsp^My favorite food is fish, even tho,ugh itjumps swimspie", false)
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "dogsn", false)
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "Hello, wor1d!!i!.", false)
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "ppfish,pie!Hello,", false)
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "pie!pple", false)
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "ppfish,p,ie!Hello,", false)
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "d", true)
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "Hello, wor1,d!", false)
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "AA$ippleapple pThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dohgs.ie!", false)
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "ffof", false)
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "evewor1appli", false)
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "A$$pple", false)
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "nTehe", false)
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "$%^^pie", false)
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "applpieappl!es", false)
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "My favorite food is fish, even though imt swims.", false)
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "thApple $%^$p$%^pieieps over the laozy dogs", false)
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "ffofwor!!", false)
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "KeBambuPA$ippleapple", false)
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "pieswimisHello,!pple", false)
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "Hel wor1d!!", false)
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "zLkykywysmc", false)
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "swims", false)
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "zLkykwysmc", false)
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "foooffd", false)
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "appe!", false)
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "$%^$p$%^pieei$eo,", false)
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "broA$ppleappl!!wn", false)
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "thee quick brA$pplapplaA$ippleappleppple pie 1brwor1d!!owne pie! eappl!es", false)
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "apie!", false)
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "woaapple!!i!.", false)
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "The quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs.", false)
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "My favorite food, even thougeh it swims.", false)
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is fish, even though it swfoxims.A$pplple", false)
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "ppfish,piie!Hello,", false)
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p", false)
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "A$$pe", false)
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "OqmEHnVTg", false)
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "pie!$%^ps$%^piewims.swims.i", false)
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "the quick brA$pplapplappple pie 1Applerwor1d!!owne pie! eappl!es", false)
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "A$$applpieappl!es", false)
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "AA$ippleapie!", false)
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "fooapppl", false)
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "Hello,1 wor1d!!i!.", false)
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "d!Mry", false)
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "brA$pp$lapple", false)
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "My favoriote food is fish,My even tho,ugh i t swims", false)
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "KeBambuPA$ippleapplei", false)
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "MM", false)
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "thApple $%^$p$%^pieieps over the lazyit?fopie!wnofd dogs", false)
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "t", true)
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps over the lazy dohgs.", false)
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "aapplfavoritee pie!ppapple piee! le pie!", false)
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplple", false)
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple", false)
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "My favorite food is fish, even thougeh it s$%^ewims.", false)
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "A$A$ppleapplepp$le", false)
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "thApple $%^$p$%^pieieps over the lapie!nofd dogs", false)
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "appli apie! ", false)
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "brwor1d!woquickr1d!ap1!own", false)
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "Hel", false)
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "ffff", false)
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "pieipiappllet?", false)
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "HelloMy favorite food is fish, even thougeh it s$%^piewims.,", false)
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.^p", false)
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "upquicA$pple", false)
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "s$%^pieappiei!.wims.swims.", false)
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "szLkykywysmc", false)
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "thAppl", false)
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "sdogs.t??", false)
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "fven", false)
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "brA$pplapplaA$ippleappleppple", false)
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "oo", false)
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "quickbrwor1d!1!owfoA$ippleoapppl pie! idn", false)
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "$%^^pipe", false)
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "A$A$laozypp$le", false)
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "ii", false)
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "A$ppleapple piapple pie!e!", false)
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "aepplpieappl!es", false)
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "$%$^$p$%^pieie", false)
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "i", true)
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "apThe", false)
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "HelloMy favorite food is fish, even thougeh it s$%^piewims.,over", false)
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "A$ipHello, wor1d!My favorite food is fish, even though it swims.ple pi", false)
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "ofwor!!", false)
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "ppfish,p,ie!Hello,zLmc", false)
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "Appl$e $$%^ps$%^pi$%^$p$%^pieiepswims.ie", false)
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "A$ppleappl!e fish,pie!Hello, wori1d!My favorite food is fish, even though it swfoxims.A$pplple", false)
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "the quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!es", false)
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplple", false)
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "My fa vorite food is fish, even tho,ugh itjumps swims", false)
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "appple", false)
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^p", false)
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "iE", false)
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "The quick brown foxk jumps over the lazy dogs.", false)
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "A$eplple", false)
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "doogsn", false)
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "applMy favorite food is fish, even thougeh it s$%^ewim s.", false)
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "$aapple", false)
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "broA$ppleappl!e", false)
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "$%%^e$p$%^p%ieeie$%^$p$%^pieeie", false)
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "My favoriote food is fish,Mtho,ugh i t swims", false)
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "A$ppApple $%^pie pie!ApA$pplple", false)
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "apppe!", false)
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "My favoriote fMood is fish,Mtho,ugh i t swims", false)
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "orver", false)
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "is", false)
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "pie..A$ppleappl!e", false)
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "My favorite food is fish, eveni tho,ugh it swwor1d!Myhifms", false)
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "My favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.", false)
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.oppfish,p,ie!Hello,zLmcgs.^p", false)
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "HelloMy favorite food is fish, even thougeh it s$%^piewims.,overi", false)
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "Apple $%The qA$pp$leuick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.Apple $%^pie^p", false)
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "brpiei!.", false)
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "foxk", false)
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "lA$ppleapple piapple pie!e!", false)
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "apThe quick brown fox jumps over the fooapppllazy dogs.lpple pie 1 ", false)
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "Hllo,1", false)
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "fems.", false)
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "pie!", false)
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "zbrown", false)
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "My favorite ftood is fish, even though imt swims.", false)
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "apppapple pie!e!", false)
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "appee!  ", false)
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "swfolxims.A$pplpple", false)
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "fffof", false)
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "My favoriitteood is fiwims.", false)
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "eappe!", false)
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "ae", false)
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "pie!$%^ps$%^piewims.sA$ppleapplee pie!wims.i", false)
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "fooofd", false)
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "My favorite food is fish, evenMy favorite food is fewims", false)
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "pieipipie!wnapplet?woqui1d!", false)
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "ipiapple", false)
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "swims.A$pplple", false)
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "KeleBambuPA$ippleapple pi", false)
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple", false)
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "iit", false)
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "My favorite fod is fie", false)
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "!r!!", false)
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "fowor1d!!i!.x", false)
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "dosgs", false)
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "bbnnrown", false)
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "!w!r!!!", false)
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "aei\ne", false)
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "swfolxims.A$pplple", false)
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "Apidple", false)
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "A$A$Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le", false)
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "MylA$ppleapple favoriitte food is fiwims.", false)
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "Heollleo,", false)
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "!worMy favorite food is fish, even aapplfavoritee pie!pple pie!though imt swims.!!", false)
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "bnnroA$ppleapplee pie!bwn", false)
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "lHello, wor1d!!", false)
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi", false)
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "Apple $%^$$p$%^p", false)
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "foofA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfolxims.A$pplpled", false)
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "sUwxpM", false)
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "Hello,o woor1d!", false)
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "the quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!es", false)
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "A$A$ppleappl!e fish,pie!Hello, wor1d!My favorite food is firsh, even though it swims.A$pplple$pe", false)
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "fmJnMBo", false)
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "fmJfnMBo", false)
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swims", false)
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "My ifavorite food, even thougeh it swims.", false)
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "ifavoriteofwor!!", false)
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "A$ppleapeplee pie!", false)
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "A$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it MylA$ppleapplexims.A$pplple", false)
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "A$ppleappl!e fish,pie!ApA$pplpleswims.", false)
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "quickbrwor1d!1!owfoA$ippleoapppl", false)
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!Mryple", false)
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "ewims.", false)
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "app iei!. or is itf?fopie!wnofd", false)
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "the quick brA$pplapplappplee pie 1Athe quick brA$pplapplappple pie 1brwor1d!!owne pie! eappl!espplerwor1d!!owne pie! eappl!es", false)
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "ipialpple", false)
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "$%^$$p$%^p", false)
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "pi.", false)
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "ppi.", false)
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "foolA$ppleapple piapple pie!e!ofd", false)
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs.", false)
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "ffooffd", false)
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "lA$ppleapple piapple pieA$ppApple!e!", false)
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "Hel1brwor1d!!ownelo,", false)
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "pie!$%^ps$%^p^iewims.sA$pp!wims.i", false)
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "A$ppleappl!pie...we pie!ApA$pplwor1appl pie! d!ofwor!!Mryple", false)
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "ipialnTeheple", false)
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "A$ppleapplee", false)
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "$%^$p$%^pie^eie", false)
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "pie!$%^piewims.sA$ppleapplee pie!wims.i", false)
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "woaapple!!i!.MylA$ppleapple favoriitte food is fiwims.$%^$p$ieiA$ipHello, wor1d!My favorite food is fish, fofooffdodeven though it swims.ple pi", false)
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "A$ppleappl!e pie!AppipA$ppdogs.^plple", false)
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "foofA$pplefoxxd", false)
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "Hello, wor1d!My favorite food mis fish,ugms.", false)
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "s.", false)
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "dy!Mry", false)
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "Appl$e", false)
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "My ifavorite.", false)
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "KMy favorite food is fisheven tho,ugh it swimsueBapplpiambuPA$ippleapple", false)
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "appewim\ne", false)
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "fooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleapplee pie!wims.ild", false)
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "even", false)
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "Apple $$%^ppiee!", false)
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "rovoer", false)
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "fie", false)
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "app iei!. or is itf?fo!wnofd", false)
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "oovHel wor1d!!oApple $$%^ppiee!er", false)
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "My favoriitteood sis fiwims.over", false)
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "A$ppleapplee swimsie!", false)
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "atho,ugoe", false)
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "ewims.gxThe quick browthe quick zbrown fox jumps orver the lazy dogsn fox jumps ofvenver the lazy dohgs.", false)
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "My favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swiHel1brwor1d!!ownelo,ms", false)
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "iQVJS", false)
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "apppl", false)
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "fewims", false)
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "Hllo,1oo", false)
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "ipie!", false)
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "$$%^^pie", false)
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "Hello,o", false)
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "foxkk", false)
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "Zrm", false)
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "A$A$Apple", false)
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "dogs.", false)
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "pi..", false)
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "brwthApple $%^$p$%^pieieps over the lazy dogsor1d!!own", false)
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "aa", false)
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "a$$%^^piee pie! ", false)
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "$%p^$p$%^pieie", false)
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "a,ugoe", false)
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "pie!$%^ps$%^piewims.sA$ppleapplee", false)
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "My faovorite food is fish, even tho,ugh it swims", false)
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "The quick bro wn fofirsh,xk jumps over the lazy dogs.", false)
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!es", false)
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "thApple $%^$p$%^pieiepidns over the lazyit?fopie!wnofd dogs", false)
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "woMy favorite food is fish, even tApple $%foA$ippleappleoapppl^$$p$%^pho,ugh it swimsquickr1d!", false)
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "applMy", false)
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "$%^pie^p", false)
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "lA$ppleapple piapple pieA$ppApple!e!zLkykwysmc", false)
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "Apple $%The quick browthe quick brown fox jumps over the lazy dogsn fox jumps eover the lazy dogs.^p", false)
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "e$%^$p$%^pieeie", false)
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "1woor1d!Aappplpple", false)
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "brA$pplapplaA$ippleapie!thoughle", false)
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "Apple $$%^ps$zbrown%^piewims.swims.iie", false)
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "brwthApple $%^$p$%^pieieps over the laz$y dogsor1d!!own", false)
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "1brwor1d!!owne", false)
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "nA$ppleappl!e fish,pie!Hello, wor1d!My favorite fven though it swfoxims.A$pplpleTehe", false)
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "My fa vorite food ithe quick brA$pplapplappplee pie 1Applerwor1d!!owne pie! eappl!ess fish, even tho,ugh itjumps swims", false)
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "My favorite fod is fisheven th o,ugoh it swimse", false)
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "$%^$p$%^pfavoriitteoodieeie", false)
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "wor1d!!", false)
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "My favorite fod is fisheven th o,ugoh pie!.swimse", false)
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "ap!", false)
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "woraapplfavoritee pie!ppapple piee! le pie!1d!Mya", false)
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, ".dogs.", false)
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "wofoxkr1appl pie! d!Mry", false)
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "pfoA$ippl1eopapppliei!.", false)
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "fish,pie!ApA$pplpleswims.", false)
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "foofA$ppleappl!e", false)
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "fooapppllazy", false)
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "foA$ippleappleoaswimsueBapplpiambuPA$ippleapplepppl pie! d", true)
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "iQJswimsie!VJS", false)
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "thHello, 1wooer1d!Apple $%^$p$%^pieieps over the lazy dogs", false)
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "upquiHello, woor1d!cA$pple", false)
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "upquiHello,", false)
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "idn", false)
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "pfoA$ippl1eoppapppliei!.", false)
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "udoogsn", false)
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "$^%^$$p$%^p", false)
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "foooMy favorite food, even thougeh it swims.fd", false)
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "rbrownA$$pe", false)
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "$%apie!^$p$%^pieei$eo,", false)
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "woor1d!cpA$pple", false)
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "evewor1aHllo,1ppli", false)
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "A$pppleappl!e pie!AA$ppleapplp!e pie!ApA$pplplepA$pplple", false)
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "KMy favorite food is fisheven tho,ugh it swimsueBapplpiaembuPA$ippleapple", false)
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "upquicA$ppule", false)
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "apple pie..A$ppleap. or is it?", false)
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "eve$%^$p$%^pieiepsfoodn", false)
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "brwor1d!!n", false)
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "bThe quick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dogs.nnrown", false)
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "eveMy favorite food is fish, even tho,ugh it swimsoodn", false)
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "foooMy favorite food,swfoxims.A$pplpswimsele even thougeh it swims.fd", false)
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "A$A$Apple $%The equick browthe quick brown fox jumps over the lazy dogsn fox jumps over the lazy dfiwims.ogs.^pppleapplepp$le", false)
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "My favorite food is fish, even tApple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims", false)
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "wewims.gxTheor1d!!", false)
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "ethApple", false)
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "A$ppleappl!e fishA$A$ppleapplepp$le,pie!Hello, wor1d!My favorite food is firsh, eve n though it swims.A$pplple", false)
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "My favoriote food is fish,Mtho,ugh i t shwims", false)
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "$$%^thApple $%^$p$%^pieieps over the laozy dogspie", false)
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "appiei!.", false)
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, ".Hello, wor1d!My favorite food mis fish,ugms.", false)
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "KMy favorite food is fisheven tho,ugh it swimsueBapplpiampieA$ppApple!e!zLkykwysmcbuPA$imppleapple", false)
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "ftood", false)
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "wofoxkr1appl pie! d!", false)
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "apple pieei! ", false)
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "ththe quick brA$pplappplappplee pie 1Applerwor1d!!owne piel!esApple", false)
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "pie!$%^ps$%^p^iewims.sA$pp!wiA$ppleappl!ems.i", false)
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "$$%^i$p$%^pie^eie", false)
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "lHello, wo!!", false)
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "swimsueBapplpiambuPA$ippleapple", false)
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "brA$pplapplappple", false)
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "My favorite food is p$%^pieieho,ugh it swims", false)
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "$$%^ps$%^piewims.sweims.ie", false)
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "thHellA$ppleappleo, 1wooer1d!Apple $%^$p$%^pieieps o1ver the lazy dogs", false)
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "pie!1d!Mya", false)
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "thApple $%^$p$%^pieiepidns over ^the lazyit?fopie!wnofd dogs", false)
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "favoriitte", false)
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "pie!wims.i", false)
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "eapple", false)
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "1brr1d!!owne", false)
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "ffoofffd", false)
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "A$ppleapple epiapple pie!e!", false)
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "d!!ownelo,", false)
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "apThe quick brown fox jumps over thfe fooapppllazy dogs.lpple pie 1 ", false)
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "oovHel wor1A$ippleapple pid!!oApple $$%^ppiee!er", false)
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "wor1dapplpi\ne!!", false)
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "s$%^ewim", false)
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "!worMy favorite fththeood is fish, even aapplfavoritee pie!pple pie!though imt swims.!!", false)
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "swimisHello,", false)
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "dfood,", false)
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "wn", false)
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "My faveorite food is fish, even tAppple $%foA$ippleappleoappp$%p^$p$%^pieieho,ugh it swims", false)
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "AfooffofooffoA$ip$pleoappppieswims.ple!$%^piewims.sA$ppleappleexxd", false)
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "appppe!", false)
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "foofA$pptleappl!e fish,pie!Hello, wor1d!My the quick brA$pplappplappplee pi e 1Apprite ftood is fish, even though imt swims.el!esfavorite fven though it swfolxims.A$pplpled", false)
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "woquickr!1d!ap", false)
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "ppA$ppleapple pie!i", false)
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "apple pie!foooMy favorite food, even thougeh it swims.fd", false)
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "Hello, wor1d!My favorite food is fish, e ven though it swims.", false)
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "appple pieei! ", false)
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "A$ppleappl!e", false)
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "A$pppleapple", false)
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "brworwor1dfood,d!!!1!own", false)
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "k ", false)
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "e1 ", false)
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, ".", false)
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, " ", false)
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "1", false)
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "                 ", false)
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "Z", true)
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "aeiou", false)
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "AEIOU", false)
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "quickover", false)
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "apple pitie!", false)
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "the quick brown foox jumps over the lazy dogs", false)
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "My", false)
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "Hello, d!", false)
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "pie", false)
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "The quick brown fox jumps over zy dogs.", false)
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "foox", false)
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "appple pitie!", false)
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "appple pie! ", false)
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "apple piie!", false)
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "app1le pitie!", false)
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "qkuicky", false)
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "fish,", false)
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "The quick brown fox jumps over zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "HHello, d!", false)
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "Apple $%appple pitie!^pie", false)
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "The quick brown fox jump app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "applefavorite pifoox\ne", false)
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "nGwMUkIwSw", false)
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "pifoox", false)
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "jThe quick brown fox jumps over zy app1le pitie!dogs.umps", false)
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "The quick brown Hello,fox jumps over the lazy dogs.", false)
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "fooxit?", false)
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "quiover", false)
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "The quickapple pitie! brown fox jumps oapple piie!gs.", false)
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "The quick brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "app1lee piti", false)
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "pitie!^piepie", false)
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "piie!", false)
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "applApple $%appple pitie!^pieefavoritequickapple pifoox\ne", false)
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "foxMy", false)
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "Myy", false)
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!", false)
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "qkuickky", false)
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "wor1d!", false)
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "The quick brown Hello,fox jumsps over the lazy dogs.", false)
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "e", true)
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "apple pie... or  is it?", false)
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "$%^piwor1d!e", false)
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "applefavep pifoox\ne", false)
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "eeThe quickapple pitie! brown fox jumps oapple piie!gs.", false)
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "Apple $%appple ppitie!^pie", false)
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "The quickapple pitie! brown fox jumps oapiple piie!gs.", false)
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "appapplApple", false)
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "applejump pie... or is it?", false)
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "aThe quick brown fox jump app1le 1le pitie!", false)
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "applApple $%appppitie!dogs.umps^pieefavoritequickapple pifoox\ne", false)
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "app1l", false)
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "Apple $%appple ppiptie!^pie", false)
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "appplappple pie! e 1 ", false)
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "HHello,d d!", false)
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "pitie!dogs.umps", false)
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "dgs", false)
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "pie!zy", false)
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "My favorite food is fish,jThe even though it swims.", false)
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "My favori$%apppletse food is fish,jThe even though it swims.", false)
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "appapplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!", false)
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "app1", false)
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "applApple $%appple ppitie!^pieefavoritequickapple pifoox\ne", false)
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "The quick brown fox jumps over zy app1le pitie!dogTs.", false)
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "$%appple", false)
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "browwn", false)
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "pitie!dogs!.", false)
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "The quickapple pitie! bTrown fox jumps oapple piie!gs.", false)
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "$%apppleThe quick brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "The qupick brown fox jump app1le pitie!dogs.pitie!dogs!.", false)
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "quickk", false)
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "$%apppleThe quick brown fox jumps over apple pie!zy app1lgs.", false)
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "ppitie!^pie", false)
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "The quick brown fy dogs.", false)
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "appitie!dogs.umpsap1l", false)
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "wd!", false)
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "Apple $%appple ppiltie!^pie", false)
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "Apple $%e^pie", false)
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "The quick brown foxver zy dogs.", false)
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "Hllo, wor1d!", false)
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "though", false)
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "applx\ne", false)
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "eeThe", false)
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "piie!gs.", false)
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "Apple $%appple ppiptthe quick brown fox jumps over the lazy dogsie!^pie", false)
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "piti", false)
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "HHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!", false)
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "br", false)
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "applejump pie.. or is it?", false)
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "appleApple $%appple ppiltie!^piejump pie.. or is it?", false)
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "foxMyplx\ne", false)
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "broapple", false)
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "YRtcLsP", false)
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "iapplejump pie... or is it?", false)
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "swims.!", false)
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "pitie!^fish,jThepiepi", false)
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "quswims.!ickk", false)
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "favori$%apppletse", false)
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "The qupick brown fox  app1le pitie!dogs.pitie!ddogs!.", false)
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "qick", false)
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "$%e^pie", false)
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "Apple $%a ppple ppiltie!^pie", false)
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "applefavorite HHello, d!pifoox\ne", false)
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "appplappple piep! e 1 ", false)
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "quickoHello, wor1d!ver", false)
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "Apple iee", false)
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "jThe quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "applx", false)
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "appe pitie!", false)
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "The quck brown fox jump app1le piptie!dogs.", false)
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "pitie!ogs.umps", false)
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "appfavoritequickapple pifox\ne", false)
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "The qupappe pitie!ick brown fox jump app1le pitie!dogs.pitie!dogs!.", false)
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "$%^piw1or1d!e", false)
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "$%^piwor", false)
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "HHello,", false)
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "pitie!", false)
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "jumsps", false)
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "jumpus", false)
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "appplappple piep! dgse 1 ", false)
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "favotrite", false)
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "Apple $%^pipe", false)
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "piifoox$%^piwor1d!e", false)
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "applAp^pipeefavoritequickapple pifoox\ne", false)
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "bron", false)
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "The quick brown fox jump app1le pitie!dogso.", false)
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "The quick brown fox jumps over zy app1le pis.", false)
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "foodwd!", false)
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "pitie!dogs.", false)
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "appplapitie!^fish,jThepiepippple piep! dgse 1 ", false)
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "quck", false)
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "piptie!dogs.", false)
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "appapplApple $%appple pitie!^pieefavoriteqckapple pifoox\nele pitie!", false)
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "pitie!pdogs.", false)
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "My favorite ms.", false)
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "jThe quick broiswn fox jumps over zy app1le pitie!dogs.umps", false)
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "!wd!", false)
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "pis.", false)
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "Hello, wor1djump !", false)
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "pitie!^quickoHello, wor1d!verfish,jThepiepi", false)
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "$%apppleThe quickthough brown fox jumps over apple pie!zy app1lgs.", false)
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "aThe", false)
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "apple pie...p s it?", false)
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "jThe quick brown fox jumps over zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumpsp oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "favoripitie!dogs!.te", false)
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "aT", false)
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "jumspappfavoritejquickappleHHello,s", false)
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "bappthe quick brown foox jumpls over the lazy dogs ", false)
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "applefavoritte", false)
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "pifoeleox", false)
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "apeepleApple $%appple ppquickthoughiltie!^piejump pie.. or is it?", false)
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "vXshDwOJiX", false)
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "jThe quick brown fox jumps over zy app1le pitie!dogs.umThmpsp oape!gs.ps", false)
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "favoritee", false)
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "ox$%^piwor1d!e", false)
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "$%^pi$e", false)
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "pitie!dogTs.", false)
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "HHelljumplso, d!", false)
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "pie...p", false)
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "pitie!^pieefavoritequickapple", false)
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "The quick brown fox juppiltie!^piejumpmp app1le pitie!dogso.", false)
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "pitie!^fish,Hello, d!jThepiepi", false)
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "aThe quick brown fox juppiltie!^piejumpmp app1ele pitie!dogso.pplx\ne", false)
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "The qupdogs!.", false)
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "pitie!^pieefavoritapple", false)
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "foxver", false)
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "Apple $l%^pipe", false)
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "appplapitie!^fish,jThepiepippple", false)
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "ppiltie!^piejump", false)
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "pitie!dogHHello,d dMy favori$%apppletse food is fish,jThe even though it swims.!s.", false)
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "appe", false)
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "pitipitie!dogs.umThmpsp", false)
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "appee pitie!", false)
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "The quickapple pitie! birown fox jumps oapple piie!gs.brown", false)
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "pitie!dogso.", false)
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.", false)
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "The quickapple pitie! birown fThe quickapple pitie! bTrown fox jumps oapple piie!gs.ox jumps oapple piie!gs.brown", false)
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "HHello,applAp^pipeefavoritequickapple pifoox\ne d!", false)
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "TThe", false)
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "feover", false)
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "ps", false)
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "ipitie!", false)
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "ppitie!^pieefavoritequickapple", false)
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "favoripitie!dogsbrown!.te", false)
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "The quick brown fox evenApplejumps over zy app1le pitie!dogTs.", false)
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "ppiptie!^pie", false)
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "pietie!dogso.", false)
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "qkuickkypifoox", false)
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "favoripritie!dogsbrown!.te", false)
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "My favori$%apppletse food is fish,jThe evenApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe thoufavoripitie!dogsbrown!.tegh it swims.", false)
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "appfavoritequickapple", false)
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "iee", false)
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "My favori$%apppletse food is fish,jThe evepapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.", false)
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "The quick brown fox jHHello,d d!apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "Meleyy", false)
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "qkuickoHello, wor1d!ver", false)
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "hh", false)
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "MeapeepleAppleleyy", false)
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "d!pifoox", false)
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "qupick", false)
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "The quck brown fox jump app1lfye piptie!dogs.", false)
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "pitie!!dogs!.", false)
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "thhough", false)
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "eee", false)
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "piiee!", false)
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "d!!", false)
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "$%apppleThe quick brown fox jumps over apple pqupickapp1lgs.", false)
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "pitie!s", false)
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "nGwwMappple pie! UkIwSw", false)
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "The qthe quick brown fox jumps over the lazy dogsuick brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "appplapp ple piep! e 1 ", false)
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "piep!", false)
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "faveoritee", false)
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "pitie!dogso.pplx", false)
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peick", false)
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "pitdogsuickie!dogTs.", false)
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "quickthough", false)
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "pitile!^quickoHello, wor1d!verfish,jThepiepi", false)
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "d!jThepiepi", false)
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "eitie!^peick", false)
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "pitie!^pieefav$%^piwor1d!eoritapple", false)
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "foood", false)
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "pitie!dogHHello,d", false)
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "appapplApple $%appple pitie!^pieefavoritequicMyykapple pifoox\nele pitie!", false)
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "My favorite food is fish,jThe evHHello,applAp^pipeefavoritequickappleen though it swims.", false)
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "pietie!dogjumpso.", false)
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "pitiepitie!^fish,Hello,!dogs.umpsor", false)
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "The app1leqjuck brown fox jump app1lfye piptie!dogs.", false)
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitie!dogs!.", false)
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "The quickapple pitie!qupick brown fox jumps oapple piie!gs.", false)
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "Apple $%e^piswims.!s.e", false)
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "qkuickoHello,", false)
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "piapp1leqjucktise!ogs.umps", false)
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "applAp^pipeefavoritequickaplple pifoox\ne", false)
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "quickapple", false)
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "appappapplApplepplAppl$%^piwor1d!ee $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!", false)
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "piapp1leqjucktise!dogsuickofavoritegs.umps", false)
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "ovepitie!^fish,jThepiepiapplxr", false)
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "11", false)
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "bTrown", false)
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "appapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!", false)
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "foxMypiptie!dogs.", false)
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "ppitifavoriteee!^pie", false)
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "pitie!ogs.dogs.ps", false)
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "qkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!foox", false)
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!", false)
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "qpitdogsuickie!dogTs.uck", false)
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "appplapp", false)
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "applAp^pipeefavoritequickaplaple pifoox\ne", false)
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "$%apppleThe quick brown fox jumps over af$%apppleTheoxpple pie!zy app1lgs.", false)
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "The qupickapple pitie!qupick brown fox jumps oapple piie!gs", false)
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "fd", false)
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "evHHello,applAp^pipeefavoritequickappleen", false)
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "pitie!doigTs.", false)
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "pitie!^pieefavoriteqckapple", false)
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "appappapplApplepplAppl$%^piwor1d!eepie", false)
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "My fadogs.vorite food is fish, even though it swims.", false)
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "jjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus", false)
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "pifoThe quick brown fox evenApplejumps over zy app1le pitie!dogTs.ox", false)
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "appplejump pie... or is it?", false)
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "Hellod, d!", false)
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "appappapplApplepplAppl$%^piwor1d!ee", false)
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "jumppitie!^pies", false)
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "Apple pie", false)
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "pitie!dog.pplx", false)
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "ppitie!^pieeHello, wor1djump !favoritequickapple", false)
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "apd!applepe pitie!", false)
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "The quick brown fox jump app1 le pitie!dogso.", false)
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "even!wd!", false)
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "YIjGPAGiyb", false)
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "appllAp^pipeefavoritequickapple pifoox\ne", false)
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "Hello, wor1djuomp !", false)
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "aaT", false)
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "rbro", false)
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "My favori$%apppletse food isle ppitie!^pieefavoritequickapple pifoox\neitie!^pe though it swims.", false)
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "jjThe quick brown fox jumps ovepitie!^fish,jThepiepiiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpus", false)
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "awor1djuomp! ", false)
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "the quick brownpie.. foox jumps over the lazy dogspitie!dogs.", false)
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "applApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\ne", false)
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "$%apppleThe quick brown fox jumps over appple pie!zy app1lgs.", false)
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "pitiee!^pieefavoritapple", false)
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "piie!gs", false)
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "Apppiltie!^piejumpe pitie!^pie", false)
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "aaTeThe qupappe pitie!ick bropwn fox jump! app1le ppitie!sitie!dogs.pitie!dogs!.", false)
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "swims.!s.", false)
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "appplappple pie! e HHello,applAp^pipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 ", false)
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "apple pie... or .is it?", false)
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "appplepitie!qupick pie! ", false)
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "The quick brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "jumspappfavoritejquickapplpitie!dogs.pitie!dogs!.eHHello,s", false)
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "1le", false)
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "pie.pitie!s..", false)
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "applAp^pipeefavoox\ne", false)
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "pitie!dogs.pitie!dogs!.", false)
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "d!d1", false)
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "eApple $%^pie", false)
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "ppapplApple", false)
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "eitie!^p^eick", false)
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "ewd!favoriteqfavoripritie!dogsbrown!.teuickapple!", false)
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "aqkuickyThe", false)
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "TMy fadogs.vorite food is fish, even though it swims.", false)
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "MyjThe", false)
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "jThe quick brown fox jump,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "ppquickthoughiltie!^piejump", false)
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "doguick", false)
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "pitie!dogs.umThmpsp", false)
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "pitie!dogs.ppitie!^pieefavoritequickapple", false)
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "lapplx\ne", false)
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "favoriprqkuickkypiappapplApple $%appple pitie!^pieefavoritequickapple pifoox\nele pitie!piiee!fooxitie!dogsbrown!.te", false)
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "Applie pie", false)
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "The quickpiifoox$%^piwor1d!e brown fox jHHelo,d d!apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "$%apppleThTThee quick brown fox jumps over af$%apppleTheoxpple pie!zy iapp1lgs.", false)
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "RcRJCoSsej", false)
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "appplappple pie! e HHello,applAp^pbTrownipeefavoritapplAp^pipeefavoritequickaplpleequickapple pifoox\ne d!1 ", false)
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "pietijjThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.psumpuse!dogso.", false)
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "qupickapple", false)
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "Applet  $%appdgsppitie!dogs.pitie!ddogs!.le ppitie!^pie", false)
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "favoripitie!dpie...pogs!.te", false)
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "pitie!dogs.ppkitie!^pieefavoritequic$%apppleThe quick brown f$%apppleTheox jumps over apple pie!zy app1le pitie!dogs.ple", false)
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "ox$%^piwor1d!eapplx\ne", false)
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "jThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s", false)
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "ppip^tie!^pie", false)
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "the quick brownpie.. foox jumps over the lazy dogspitie!dogs.piie!gs.brown", false)
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "$%apppleTheck brown fox jumps over apple pie!zy app1le pitie!dogs.", false)
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "rbo", false)
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "pitile!^quTMyickoHello, wor1d!verfish,jThepiepi", false)
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "$%apppleThecak", false)
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "pit$^%^piwor1d!eie!^piieefavoritapple", false)
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "the quick brownpie.. qupApple $%appple ppapplApple $%appple ppitie!^pieefavoritequickapple pifoox\neitie!^peickfoox jumps over the lazy dogspitie!dogs.", false)
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "Apple $%appple ppii$%ae!^pie", false)
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "pitie!dogs.fppitie!^pieefavoritequickapple", false)
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "Apple pieappplepitie!qupiick pie! ", false)
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "pitie!^piepefavoritapple", false)
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "MeapeepleAppleleyey", false)
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "brownpie..", false)
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "apeepleApple $%appple ppquiappple pie!  it?", false)
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "hquickthough", false)
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "dapplApple $%appple pitie!dogs.ppitie!^pieefavoritequickapple pifoox\neick", false)
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "appplejump", false)
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "REVTbqcIZ", false)
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "ipit!ie!", false)
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "jTh e quick brown fox jumps ovepitie!^fish,jThepiepir zy app1le pitie!dogs.umThe quickapple pitie! brown fox jumps oapple piie!gs.ps", false)
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "the", false)
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "aThe quick brown fox juppiltie!^piejumpmp app1equswims.!ickkle pitie!dogso.pplx\ne", false)
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "pitie!dogHHello,d dMy favori$%apppletse f$%apppleThTTheeood is fish,jThe even though it swims.!s.", false)
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "apple pie... pitie!dogTs.oxr .is it?", false)
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "qupicekapple", false)
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "pitie!^pieefav$%^poiwor1d!ieoritapple", false)
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "eThe qupappe pitie!ick bropwn fox jump app1le pitie!dogs.pitieppiltie!^pie!dogs!.", false)
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "piitie!dogs.ple", false)
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "ox$MeapeepleAppleleyy%dgse^piwor1d!e", false)
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "piieewor1d!!", false)
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "appljThe quick brown fox jumps ovepitie!^fish,jThepiepiapplxr zy app1le pitiegs.umThe quickapple pitie! brown fox jumps oapple piie!s pitie!", false)
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "ApEuple $%a ppple ppiltie!^pie", false)
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "swims.!.", false)
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "pitie!dogHHello,d dMy favori$%apppletse food i$%apppleThecaks fish,jThe even though it swims.!s.", false)
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "Hello,  d!", false)
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "pitie!dogs.ppitie!^pieeifavoritequickapple", false)
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "The quick brown fox jumps over apppp1le pitie!dogs.", false)
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "qucqqk", false)
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "pitie!^pieefavoritequicMyykapple", false)
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "Apple $%e^pieThe quick brown fox jumps over zy app1le pis.", false)
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "applApple $le pitiepppie...ple pifoox\ne", false)
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "appppple1le pitie!", false)
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "pitie!dogs.pepitie!^pieefavoritequickapple", false)
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "hhox$%^piwor1d!eapplx", false)
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "le", false)
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "Hello, wor1!djuomp !", false)
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "pitiegs.umThe", false)
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "appleApplepie... $%appple ppiltie!^piejump pie.. or is it?", false)
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "Apple $%appple ppipitie!^pie", false)
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "jusmps", false)
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "ppitie!sitie!dogs.pitie!dogs!.", false)
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
}
