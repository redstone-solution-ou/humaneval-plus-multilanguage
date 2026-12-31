package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, text string, expected string) {
	t.Helper()
	result := RemoveVowels(text)
	if result != expected {
		t.Fatalf("case %d: RemoveVowels(%q) = %q, expected %q", c, text, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "", "")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "abcdef\nghijklm", "bcdf\nghjklm")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "fedcba", "fdcb")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "eeeee", "")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "acBAA", "cB")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "EcBOO", "cB")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "ybcd", "ybcd")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "hello", "hll")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "This is a Test!", "Ths s  Tst!")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "i am using python", " m sng pythn")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "The quick brown fox jumps over the lazy dog.", "Th qck brwn fx jmps vr th lzy dg.")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "This sentence has vowels: aeiou", "Ths sntnc hs vwls: ")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "strawberries and cream", "strwbrrs nd crm")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "Programming is fun", "Prgrmmng s fn")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "1234567890", "1234567890")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "Python is awesome!", "Pythn s wsm!")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "How are you today?", "Hw r y tdy?")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "This is ai am using python Test!", "Ths s  m sng pythn Tst!")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "1234561207890", "1234561207890")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "1234561207890This is ai am using python Test!", "1234561207890Ths s  m sng pythn Tst!")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "Thise sentence haaei:ou", "Ths sntnc h:")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "The quick over the This sentence has vowels: aeioulazy dog.", "Th qck vr th Ths sntnc hs vwls: lzy dg.")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "1234567890This sentence has vowels: aeiou", "1234567890Ths sntnc hs vwls: ")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "st1234567890m", "st1234567890m")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "123456789The quick over the This sentence has vowels: aeioulazy dog.0", "123456789Th qck vr th Ths sntnc hs vwls: lzy dg.0")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "Pyt hon is awesome!", "Pyt hn s wsm!")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "1234567890This sesntence has vowels: aeiou", "1234567890Ths ssntnc hs vwls: ")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "hel", "hl")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "hellhelloo", "hllhll")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "hel12344567890This sesntence has vowels: aeiou", "hl12344567890Ths ssntnc hs vwls: ")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "strawberries and creaPyt hon is awesome!m", "strwbrrs nd crPyt hn s wsm!m")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "This is ahellhellooi am using python Test!", "Ths s hllhll m sng pythn Tst!")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "This is a T1234561207890This is ai am using python Test!est!", "Ths s  T1234561207890Ths s  m sng pythn Tst!st!")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "This sentence has vowels: a", "Ths sntnc hs vwls: ")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "How are youy today?", "Hw r yy tdy?")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "12345687890", "12345687890")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "123456789The quick over the This sentence has vowels: aeioulazy dogThis is ai am using python Test!.0", "123456789Th qck vr th Ths sntnc hs vwls: lzy dgThs s  m sng pythn Tst!.0")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "hel1234567890l", "hl1234567890l")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "12345629890", "12345629890")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "This sentt!: a", "Ths sntt!: ")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "123465687890", "123465687890")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "123456789The quicThis sentence has vowels: areiouk over t he This sentence has vowels: aeioulazy dog.0", "123456789Th qcThs sntnc hs vwls: rk vr t h Ths sntnc hs vwls: lzy dg.0")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "Pyt hon is awmesome!", "Pyt hn s wmsm!")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, "hel12344567890This sesntehellhelloonce has vowels: aeiou", "hl12344567890Ths ssnthllhllnc hs vwls: ")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "helloThis is ai am using python Test!", "hllThs s  m sng pythn Tst!")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "i am using pyt12345687890hon", " m sng pyt12345687890hn")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "1234Python is awesome!5629890", "1234Pythn s wsm!5629890")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "Thhel12344567890This sesntehellhelloonce has vowels: aeioue quick brown fox jumps over azy dog.", "Thhl12344567890Ths ssnthllhllnc hs vwls:  qck brwn fx jmps vr zy dg.")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "How are youyHow are you today? today?", "Hw r yyHw r y tdy? tdy?")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "hel12344567890This sesntehellhelloonce has vowels: aei123465687890ou", "hl12344567890Ths ssnthllhllnc hs vwls: 123465687890")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "123445691207890", "123445691207890")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "This sent t!: a", "Ths snt t!: ")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "Thise ence haaei:ou", "Ths nc h:")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "This sentence has vowels: aeHow are you today?iou", "Ths sntnc hs vwls: Hw r y tdy?")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "Progmming is fun", "Prgmmng s fn")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "i am usinng python", " m snng pythn")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "12314561207890", "12314561207890")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "This senheltence has vowels: aeiou", "Ths snhltnc hs vwls: ")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "hel12344567890This sesntehellhelloonce has vowels: iou", "hl12344567890Ths ssnthllhllnc hs vwls: ")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "This is a T1234561207890This is ai am using pythomn Test!est!", "Ths s  T1234561207890Ths s  m sng pythmn Tst!st!")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "123456789The quick  the This sentence has vowels: aeioulazy dog.0", "123456789Th qck  th Ths sntnc hs vwls: lzy dg.0")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "172345678890", "172345678890")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "The quick over the This senntence has vowels: aeioulazy dog.", "Th qck vr th Ths snntnc hs vwls: lzy dg.")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "1234456912807890", "1234456912807890")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "123456789The quick  sthe This sentence has vowels: aeioulazThis is a T1234561207890This is ai am using python Test!est!y dog.0", "123456789Th qck  sth Ths sntnc hs vwls: lzThs s  T1234561207890Ths s  m sng pythn Tst!st!y dg.0")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "This is a Testi!", "Ths s  Tst!")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "ProgThise ence haaei:oumming is fun1234567890This sentence has vowels: aeiou", "PrgThs nc h:mmng s fn1234567890Ths sntnc hs vwls: ")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "The quick over the This sentence has vowels: aeiouy dog.", "Th qck vr th Ths sntnc hs vwls: y dg.")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "1234Python This is a Test!is awesome!5629890", "1234Pythn Ths s  Tst!s wsm!5629890")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "strawberries an12345687890d cream", "strwbrrs n12345687890d crm")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "Ths sent t!: a", "Ths snt t!: ")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "Thstrawberriehs an12345687890d c a", "Thstrwbrrhs n12345687890d c ")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "Thisa is a Testi!", "Ths s  Tst!")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "This is ahellhellooi am This sentence has vowels: ausing python Test!", "Ths s hllhll m Ths sntnc hs vwls: sng pythn Tst!")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "123140", "123140")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "This is ahellst1234567890mg python Test!", "Ths s hllst1234567890mg pythn Tst!")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "12734567890", "12734567890")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "How are you t oday?", "Hw r y t dy?")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "123445691280789This sentence has vowels: aeHow are you today?iou0", "123445691280789Ths sntnc hs vwls: Hw r y tdy?0")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "CX", "CX")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "This senheltence has v1234568789s: aeiou", "Ths snhltnc hs v1234568789s: ")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "1234656helloThis is ai am using python Test!0", "1234656hllThs s  m sng pythn Tst!0")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "CCX", "CCX")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "Progmminig is fun", "Prgmmng s fn")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "121234Python This is a Test!is awesome!56298903445691207890", "121234Pythn Ths s  Tst!s wsm!56298903445691207890")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, "123456121234Python This is a Test!is awesome!562989034456912078901207890", "123456121234Pythn Ths s  Tst!s wsm!562989034456912078901207890")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "Thisa This is a T1234561207890This is ai am using pythomn Test!est!is a Testi!", "Ths Ths s  T1234561207890Ths s  m sng pythmn Tst!st!s  Tst!")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "1234This sentence has vowels: a561207890This is ai am using python Test!", "1234Ths sntnc hs vwls: 561207890Ths s  m sng pythn Tst!")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "hel12344567890This sesntehThise sentence haaei:ouellhelloonce has vowels: waei123465687890ou", "hl12344567890Ths ssnthThs sntnc h:llhllnc hs vwls: w123465687890")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "This is ahhellhellooellhellooi am using python Test!", "Ths s hhllhllllhll m sng pythn Tst!")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "This sentence has vowels: aeiouC", "Ths sntnc hs vwls: C")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "1232140", "1232140")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "1234Python is awesome!123456789The quicThis sentence has vowels: areiouk over t he This sentence has vowels: aeioulazy dog.0", "1234Pythn s wsm!123456789Th qcThs sntnc hs vwls: rk vr t h Ths sntnc hs vwls: lzy dg.0")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "1234562989012344569Programming is fun1207890", "1234562989012344569Prgrmmng s fn1207890")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "123456789The quick e the This sentence has 3vowels: aeioulazy dog.0", "123456789Th qck  th Ths sntnc hs 3vwls: lzy dg.0")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "1236912807890", "1236912807890")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "This is ahhellhellooelThis sentt!: alhellooi am using python Test!", "Ths s hhllhlllThs sntt!: lhll m sng pythn Tst!")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "This sentence has vowelss: aeHow are you today?iou", "Ths sntnc hs vwlss: Hw r y tdy?")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "This senThis is a Test!t t!: a", "Ths snThs s  Tst!t t!: ")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "This is ahhellhellooelThis sentt!helloThis is ai am using python Test!: alhellooi am using python Test!", "Ths s hhllhlllThs sntt!hllThs s  m sng pythn Tst!: lhll m sng pythn Tst!")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "This 123445691280789This sentence has vowels: aeHow are you today?iou0ssentence has vowels: a", "Ths 123445691280789Ths sntnc hs vwls: Hw r y tdy?0ssntnc hs vwls: ")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "i am 123140using python", " m 123140sng pythn")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "Thais sentence has vowels: aeHow are you today?iou", "Ths sntnc hs vwls: Hw r y tdy?")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "This sentence has vowels: aeHowThais sentence has vowels: aeHow are you today?iou are you today?iou", "Ths sntnc hs vwls: HwThs sntnc hs vwls: Hw r y tdy? r y tdy?")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "This sentence hsas vowelss: aeHow are you today?iou", "Ths sntnc hss vwlss: Hw r y tdy?")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "Thisa iProgThise ence haaei:oumming is fun1234567890This sentence has vowels: aeious a Testi!", "Ths PrgThs nc h:mmng s fn1234567890Ths sntnc hs vwls: s  Tst!")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "How ahelloThis is ai am using python Test!re you today?", "Hw hllThs s  m sng pythn Tst!r y tdy?")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "AEIOUaeiouq", "q")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "abcd\n\n\n\nefghijklmnopqrstuvwxyz", "bcd\n\n\n\nfghjklmnpqrstvwxyz")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, "Hello, how are you today?", "Hll, hw r y tdy?")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "aaaaAAAABBBCCCdddDEEEE!", "BBBCCCdddD!")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "xXyYzZ", "xXyYzZ")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "Hello world!", "Hll wrld!")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz", "12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "example@example.com", "xmpl@xmpl.cm")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vr!s cps.")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "Th!s", "Th!s")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "Hello worlld!", "Hll wrlld!")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "w!th", "w!th")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "AE", "")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "AxXyYzZE", "xXyYzZ")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "abcd", "bcd")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "Acaps.xXyYzZE", "cps.xXyYzZ")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "AxZXyYzZE", "xZXyYzZ")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "the", "th")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "CaaaaAAAABBBCCCdddDEEEE!", "CBBBCCCdddD!")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "are", "r")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "ATh!s 1s @ str!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "caps.", "cps.")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "worlld!", "wrlld!")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "Hello", "Hll")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "puuat!on,", "pt!n,")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "abquickcd", "bqckcd")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "The", "Th")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "The quitoday?ck brown fo x jumps over the l azy dog.", "Th qtdy?ck brwn f x jmps vr th l zy dg.")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "xXyYZzZ", "xXyYZzZ")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "you", "y")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "w!twh", "w!twh")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "aaaaAAAABBBCCCdddDaEEEE!", "BBBCCCdddD!")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "AEIOUaeioiuq", "q")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "var!ous", "vr!s")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "x", "x")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "AxZX", "xZX")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "vvar!ousar!ous", "vvr!sr!s")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "dog.Hello", "dg.Hll")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "w!wtwh", "w!wtwh")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "over", "vr")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "fo", "f")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "Hello worldThe!", "Hll wrldTh!")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "aaaaAAAABBBCCCfoxdddDaEEEE!", "BBBCCCfxdddD!")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, "world!", "wrld!")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZ")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "doelloo", "dll")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "ww!wtwh", "ww!wtwh")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "Hello worlAcaps.xXyYzZEhe!!", "Hll wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "vvar!world!ousar!ous", "vvr!wrld!sr!s")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "vvar!ousar!aaaaAAAABBBCCCdddDaEEEE!", "vvr!sr!BBBCCCdddD!")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "oveHello worlAcaps.xXyYzZEhe!!", "vHll wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "numb3rs,", "nmb3rs,")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "1a2b3c4d5e6f7g8h9i10jklmnopqrstworldThe!zzzzzzz", "12b3c4d56f7g8h910jklmnpqrstwrldTh!zzzzzzz")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "Hello worllquitoday?ck!", "Hll wrllqtdy?ck!")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "how", "hw")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "aAEIOUaeiouqndd", "qndd")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "example@example.colm", "xmpl@xmpl.clm")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "efghijklmnopqrstuvwxyz", "fghjklmnpqrstvwxyz")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "Helww!wtwhlo", "Hlww!wtwhl")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "doelo", "dl")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, "1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzz", "12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "anopqrstuvwxyxXyYZzZz", "npqrstvwxyxXyYZzZz")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXyYZzZ!s cps.YxXyYzZ")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "anazyl", "nzyl")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "thhe", "thh")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "l", "l")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "abcd\n\n\n\nefghlijklmnopqrstuvwxyz", "bcd\n\n\n\nfghljklmnpqrstvwxyz")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "worllquitoday?ck!", "wrllqtdy?ck!")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "lAxZX", "lxZX")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "tworlAcaps.xXyYzZEhe!!hhhe", "twrlcps.xXyYzZh!!hhh")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "caps.AYxXyYzZE", "cps.YxXyYzZ")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "brownAEIOUaeioiuq", "brwnq")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "anorstuvwxyxXyYZzZz", "nrstvwxyxXyYZzZz")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "ATh!s 1s @ strHello,!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "caps.AEAYxXyYzZE", "cps.YxXyYzZ")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "exampletworlAcaps.xXyYzZEhe!!hhhe@example.colm", "xmpltwrlcps.xXyYzZh!!hhh@xmpl.clm")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "Hello worhe!", "Hll wrh!")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "lftoSCkoD", "lftSCkD")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "vvar!worcaps.AYxXyYzZEld!ousar!ous", "vvr!wrcps.YxXyYzZld!sr!s")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "and", "nd")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "ll", "ll")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "Hello wor", "Hll wr")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "str!ng", "str!ng")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "Hello,", "Hll,")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "oveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!", "vHll wstrHll,!ngrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "Hello worllquy?ck!", "Hll wrllqy?ck!")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "quick", "qck")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "strHello,!ng", "strHll,!ng")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "@", "@")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "punctuat!on,", "pnctt!n,")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "sSsS", "sSsS")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "pp", "pp")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "AxXyYwzZEworllquitoday?ck!", "xXyYwzZwrllqtdy?ck!")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "dog.", "dg.")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "aaaaAAAABBBCCCfovvar!world!ousar!ousxdddDaEEEE!", "BBBCCCfvvr!wrld!sr!sxdddD!")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "punctuat!oHello worlld!n,", "pnctt!Hll wrlld!n,")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, AxZXand vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, xZXnd vvr!srxXyYZzZ!s cps.YxXyYzZ")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "Th!s 1s @ str!ng wt!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng wt!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "CaaaaAAAABBBCCCdddDEEEEE!", "CBBBCCCdddD!")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "vvar!ousar!ABBBCCCdddDaEEEE!", "vvr!sr!BBBCCCdddD!")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "HTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEello world!", "HTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZll wrld!")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "over1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz", "vr12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "Th!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "doeloIZdDL", "dlZdDL")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "AxZXyYzZbrownE", "xZXyYzZbrwn")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, "Hello wd!", "Hll wd!")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, "lazy", "lzy")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "xXyYzdoeloIZdDLZ", "xXyYzdlZdDLZ")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "lftoSCkotD", "lftSCktD")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "quitoday?ck", "qtdy?ck")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "Hello theworllquitoday?ck!", "Hll thwrllqtdy?ck!")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, "wor", "wr")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "brown", "brwn")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "caps.xXyYzZE", "cps.xXyYzZ")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "abqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcd", "bqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcd")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "1s", "1s")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "thvvayYZzZ!ouse", "thvvyYZzZ!s")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8kh9i10jklmnopqrstuvwxyzzzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8kh910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "ATh!s 1s @ straHello,!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i", "12b3c4d56fzxXyYzZ7gcps.8h9")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "Hlo wor", "Hl wr")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "wd!", "wd!")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "The quick brown fox jumps over the lazdog.", "Th qck brwn fx jmps vr th lzdg.")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "AxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE", "xZXyYzZbrBBBCCCdddD!wn")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "Hello  worlld!", "Hll  wrlld!")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "AxZXyYzEZE", "xZXyYzZ")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "vvar!ouusarxXyYZzZ!ous", "vvr!srxXyYZzZ!s")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "aaaaAAAABBBCCCfEoxdddDaEEEE!", "BBBCCCfxdddD!")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "w!h", "w!h")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "howoveHello worlAcaps.xXyYzZEhe!!", "hwvHll wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "worlAcaps.xXyYzZEhe!!", "wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "AEIOHlo woroiuq", "Hl wrq")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "ww!wtwth", "ww!wtwth")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "aaaaACCCdddDaEEEE!", "CCCdddD!")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "w!thHello wd!", "w!thHll wd!")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "oveello worlAcaps.xXyYzZEhe!!", "vll wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!ousar!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!sr!s cps.")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "wdoeloIZdDL", "wdlZdDL")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "over1a2b3c4d5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz", "vr12b3c4d5npqrstvwxyxXyYZzZzvwxyzzzzzzz")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, "mFjXdJWPBt", "mFjXdJWPBt")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "The quick brown fox jumps ovelftoSCkoDr the lazdog.", "Th qck brwn fx jmps vlftSCkDr th lzdg.")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "HTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!", "HTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "bHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!", "bHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "anazylyou", "nzyly")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "anopqrstuvwTh!sxyxXyYZzZz", "npqrstvwTh!sxyxXyYZzZz")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! worldThe!", "Hll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wrldTh!")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "bHTh!s 1s @ str!ng w!world!, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!", "bHTh!s 1s @ str!ng w!wrld!, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "tworlAcaps.xXyyYzZEhe!!hhhe", "twrlcps.xXyyYzZh!!hhh")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "Helww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYzZbrBBBCCCdddD!wn")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "worlld!n,", "wrlld!n,")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "braaaaAAAABBBCCCfEoxdddDaEEEEn", "brBBBCCCfxdddDn")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!srr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "anazaaaaAAAABBBCCCdddDEEEE!yl", "nzBBBCCCdddD!yl")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "cps.YxXyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "wd!aAAAAAxZXyYzEZEBBBCCCdddDEEEE!", "wd!xZXyYzZBBBCCCdddD!")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "AEIOlHlo woroiuq", "lHl wrq")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "eHello worllquy?ck!wdoeloIZdDL", "Hll wrllqy?ck!wdlZdDL")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "worllquy?ck!wdoeloIZdDL", "wrllqy?ck!wdlZdDL")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "mFjoveHello wstrHello,!ngorlAcaps.xXyYzYZEhe!!JWPBt", "mFjvHll wstrHll,!ngrlcps.xXyYzYZh!!JWPBt")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jkldlZdDLxyzzzzzzzHll wd!BBBCCCdddD!")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "AEE", "")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "doeCaaaaAAAABBBCCCdddDEEEE!lloo", "dCBBBCCCdddD!ll")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "caps.AYxXyYzZEAxZXyYzZE", "cps.YxXyYzZxZXyYzZ")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "lAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoD", "lxZXyYzZbrBBBCCCdddD!wnftSCkD")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "worll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "wrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "AEIOlHlo", "lHl")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "AAxZX", "xZX")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "vousar!ous", "vsr!s")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "vvar!ousar!ABBBCCCdddDaEEBEE!", "vvr!sr!BBBCCCdddDB!")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLxyzzzzzzzaaaHello", "12b3c4d56fz7g8h910jkldlZdDLxyzzzzzzzHll")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "AEIOlareHlo", "lrHl")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "doworoiuqelo", "dwrql")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "Hello theworllquitodacaps.AzZEy?ck!", "Hll thwrllqtdcps.zZy?ck!")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "anorstuvwxyxXyYZzZzdoeloIZdDL", "nrstvwxyxXyYZzZzdlZdDL")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "worlAcaps.xsXyYzZEheAxZXyYzZE!!", "wrlcps.xsXyYzZhxZXyYzZ!!")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "lazyy", "lzyy")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "oveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!!", "vHll wrlcHll wrllqy?ck!ps.xXyYzZh!!")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "over1awt!th2b3c4d5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz", "vr1wt!th2b3c4d5npqrstvwxyxXyYZzZzvwxyzzzzzzz")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "HelAxZXyYzZbrownElo worldThe!", "HlxZXyYzZbrwnl wrldTh!")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "over1a2b3c4d5e6f7g8h9i10jklmnopqrstuvCaaaaAAAABBBCCCdddDEEEEE!wxyzzzzzzz", "vr12b3c4d56f7g8h910jklmnpqrstvCBBBCCCdddD!wxyzzzzzzz")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "tIZdDLhvvayYZzZ!ouse", "tZdDLhvvyYZzZ!s")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "oveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!caps.xXyYzZE!", "vHll wrlcHll wrllqy?ck!ps.xXyYzZh!cps.xXyYzZ!")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "1a2b3c4dmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4dmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, "Hlo wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoDr", "Hl wlxZXyYzZbrBBBCCCdddD!wnftSCkDr")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello", "Hll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "vvar!ous!ar!ous", "vvr!s!r!s")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "yYzZbraaaaAAAABBBCCCdddDaEEEE!ownE", "yYzZbrBBBCCCdddD!wn")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "ww!wtwefghijklmnopqrstuvwxyzuickvcdarr!oush", "ww!wtwfghjklmnpqrstvwxyzckvcdrr!sh")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "wwor", "wwr")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzazzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "punctuat!on,brown", "pnctt!n,brwn")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "Helww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCCCdddD!wn")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "AxXyworlAxcaps.xXyYzZEhe!!YzZE", "xXywrlxcps.xXyYzZh!!YzZ")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "mFjXdJWPBmt", "mFjXdJWPBmt")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "1a2b3c4d5e6f7g8h9i10jklmnopstworldThe!zzzzzzz", "12b3c4d56f7g8h910jklmnpstwrldTh!zzzzzzz")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "1a2b3c4dmnopqrstuvwxyzzzzzzzaaaHello", "12b3c4dmnpqrstvwxyzzzzzzzHll")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "ww!wtwtwh", "ww!wtwtwh")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "1a2b3c4dmnopqrstuvwxyzzzzzzzaabrownaHello", "12b3c4dmnpqrstvwxyzzzzzzzbrwnHll")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "Hestsr!ngllo  worlld!", "Hstsr!ngll  wrlld!")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "eT", "T")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "ov", "v")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "ofo", "f")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "thanopqrstuvwTh!sxyxXyYZzZz", "thnpqrstvwTh!sxyxXyYZzZz")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "AEIOHlo woroiuql", "Hl wrql")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "efghijklmnopqrstuvwxyzuickvcdarr!ous", "fghjklmnpqrstvwxyzckvcdrr!s")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "oveHeleHellolo worlAcaps.xXyYzZEhe!!", "vHlHlll wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "oveHeleHellolo", "vHlHlll")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "var!xXyYZzZous", "vr!xXyYZzZs")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "vvar!ouosar!ous", "vvr!sr!s")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAA1AABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzz1BBBCCCdddD!")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "oveello", "vll")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXZ")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "oveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!lazy", "vHll wstrHll,!ngrlcps.xXyYzZh!!lzy")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrsaaaaAAAABBBCCCfEoxdddDaEEEE!tuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYEzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrsBBBCCCfxdddD!tvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "Hellcaps.o,", "Hllcps.,")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "over1a2b3c4dt5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz", "vr12b3c4dt5npqrstvwxyxXyYZzZzvwxyzzzzzzz")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "lftoSCkoDl", "lftSCkDl")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "HellHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! wdoeloIZdDLworldThe!yYzZEhe!!", "HllHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wdlZdDLwrldTh!yYzZh!!")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "over1a2b3c4d5e6f7rstuvwxyzzzzzzz", "vr12b3c4d56f7rstvwxyzzzzzzz")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "anzazylyou", "nzzyly")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "caps.AYxXyYzZEworllquy?ck!AxZXyYzZE", "cps.YxXyYzZwrllqy?ck!xZXyYzZ")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "AEIOlHlEo", "lHl")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "AxXyYwzZEworllquitoday?ck!AxXyworlAxcaps.xXyYzZEhe!!YzZE", "xXyYwzZwrllqtdy?ck!xXywrlxcps.xXyYzZh!!YzZ")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "@anazyl", "@nzyl")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "c1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!apZE", "c12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!pZ")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "quitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "qtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "AxZXyYzZbrotIZdDLhvvayYZzZ!ousewnE", "xZXyYzZbrtZdDLhvvyYZzZ!swn")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "aHello,nazylyou", "Hll,nzyly")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "Helww!wtwhloAxZXyYy?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYy?ck!zZbrBBBCCCdddD!wn")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "ATh!s 1s @ stsr!ng w!th numb3rs, punworllquy?ck!wdoeloIZdDLctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnwrllqy?ck!wdlZdDLctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "vvar!ouusarxXZE", "vvr!srxXZ")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "Hello worl!", "Hll wrl!")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "efghistuvwxyz", "fghstvwxyz")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "hthe", "hth")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "1a2b3cvvar!ouusarxXyYZuzZ!ous4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello", "12b3cvvr!srxXyYZzZ!s4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvBCCCdddDEEEtE!", "12b3c4d56fz7g8h910jklmnpqrstvBCCCdddDt!")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "IZdDL", "ZdDL")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "tworlAcaps.xyyYzZEhe!!hhhe", "twrlcps.xyyYzZh!!hhh")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "dog.HelllftoSCkoDlo", "dg.HlllftSCkDl")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "efghijklmnopqrsttuvwxyz", "fghjklmnpqrsttvwxyz")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "Hello theworllquritoday?ck!", "Hll thwrllqrtdy?ck!")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "Hlo", "Hl")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "worlld!ln,", "wrlld!ln,")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "andbrown", "ndbrwn")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "Hl", "Hl")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "anorstuvwxyxXyYZzZzzdoeloIZdDL", "nrstvwxyxXyYZzZzzdlZdDL")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "abquicckcd", "bqcckcd")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "Helww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownE", "Hlww!wtwhlxZXyYzZbrBBBCCCdpt!n,ddD!wn")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "Helww!wtwhloAxZXyYzZbraaaaworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!AAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYzZbrwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!BBBCCCdddD!wn")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "howoveHello worl!!", "hwvHll wrl!!")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "mFjoveHello", "mFjvHll")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "AAxcaps.AYxXyYzZEAxZXyYzZEZX", "xcps.YxXyYzZxZXyYzZZX")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "abqabcd\n\n\n\nefghijnklmnopqrstuvwxyzuickvcd", "bqbcd\n\n\n\nfghjnklmnpqrstvwxyzckvcd")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "ae", "")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "HelllAxZXo worlAcaps.xXyYzZEhe!!", "HlllxZX wrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "AxZXand", "xZXnd")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, a nd vvar!ousar!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n,  nd vvr!sr!s cps.YxXyYzZ")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "1a2b3cz4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz", "12b3cz4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "ATh!s 1s @ str!ng w!th anazylyounumb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ str!ng w!th nzylynmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "exaemple@exaHelAxZXyYzZbrownElomple.com", "xmpl@xHlxZXyYzZbrwnlmpl.cm")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "ATh!s 1s @ straHello,!ng w!tATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!tTh!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ cps.xXyYzZ")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "abcd\n\nww!wtwh\n\nefghlijklmnopqrstuvwxyz", "bcd\n\nww!wtwh\n\nfghljklmnpqrstvwxyz")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "vousarr!sous", "vsrr!ss")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "oHelww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownEveelvlo", "Hlww!wtwhlxZXyYzZbrBBBCCCdpt!n,ddD!wnvlvl")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "ppAcaps.xXyYzZE", "ppcps.xXyYzZ")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "oveello worlAcaps.xXyYzZEhhe!!", "vll wrlcps.xXyYzZhh!!")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "strHo,!ng", "strH,!ng")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "stsr!ng", "stsr!ng")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "efghijklmnopqrstuvwxyzhow", "fghjklmnpqrstvwxyzhw")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "Th!s 1s @ str!ng w1!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng w1!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "numb3randsAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE,", "nmb3rndsxZXyYzZbrBBBCCCdddD!wn,")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "ofoo", "f")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuv8wxyzzzzzzz", "12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstv8wxyzzzzzzz")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "tworlAcaps.xXyyYzZEhe!h!hhhe", "twrlcps.xXyyYzZh!h!hhh")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "AxZXyYzAcaps.xXyYzZEZE", "xZXyYzcps.xXyYzZZ")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "efghistvuvwxyz", "fghstvvwxyz")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "Th!s 1s @ str!ng w1!th nuHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! worldThe!mb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng w1!th nHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wrldTh!mb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "The quick brown fox jumps overppAcaps.xXyYzZE lthe lazdog.", "Th qck brwn fx jmps vrppcps.xXyYzZ lth lzdg.")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "lAxazyZX", "lxzyZX")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!ousar!ous ca.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!sr!s c.")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "Th!s 1s @ str!ng w!th nuoveello worlAcaps.xXyYzZEhe!!mb3rs, punctuat!on, and vvar!ouusarxXyYZzZ!ousand caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nvll wrlcps.xXyYzZh!!mb3rs, pnctt!n, nd vvr!srxXyYZzZ!snd cps.YxXyYzZ")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "worll1a2b3c4d5e6f7g8h9iworlld!ln,10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "wrll12b3c4d56f7g8h9wrlld!ln,10jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "twhabcd\n\n\n\nefghijklmnopqrstuvwxyz", "twhbcd\n\n\n\nfghjklmnpqrstvwxyz")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "wdd!", "wdd!")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "aefghistvuvwxyzbcd", "fghstvvwxyzbcd")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8kh9i10jklmnopqrstuvwxyzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8kh910jklmnpqrstvwxyzzzzzqckBBBCCCdddD!")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "HbHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vv", "HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vv")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZ")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "UVzMKnT", "VzMKnT")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "w!thh", "w!thh")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "Th!s 1s @ stsr!ngworlld! w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ngwrlld! w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "dodeloIZdDL", "ddlZdDL")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "1a2b3c4d5e6fzAxXyYzZE7gcap5s.8h9i", "12b3c4d56fzxXyYzZ7gcp5s.8h9")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, ", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, ")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "vanorstuvwxyxXyYZzZzzdoeloIZdDLousarr!sous", "vnrstvwxyxXyYZzZzzdlZdDLsrr!ss")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "capaov.", "cpv.")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "AEIOlHlo uq", "lHl q")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "Thn!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZE", "Thn!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZ")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "efgijklmnopqrstuvwxyzhow", "fgjklmnpqrstvwxyzhw")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "quitodayd?ck", "qtdyd?ck")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "YFx", "YFx")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "dodeloIZd", "ddlZd")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "wwworlld!or", "wwwrlld!r")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "anoorstuvwxyxXyYZzZz", "nrstvwxyxXyYZzZz")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "apuncabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdtuat!on,brown", "pncbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdtt!n,brwn")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "Thn!s 1s @ ouusavrxXZE", "Thn!s 1s @ svrxXZ")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "AEIOlHlo wo", "lHl w")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "w!thHello", "w!thHll")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "wt!th", "wt!th")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "tworlAcaps.xXyyYzZEhe!!hdog.Hellohhe", "twrlcps.xXyyYzZh!!hdg.Hllhh")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "efghijnklmnopqrstuvwxyzuickvcd", "fghjnklmnpqrstvwxyzckvcd")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "HepllHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! wdoeloIZdDLworldThe!yYzZEhe!!", "HpllHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wdlZdDLwrldTh!yYzZh!!")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "vvar!ouusavrxXZE", "vvr!svrxXZ")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "Thn!s 1ss @ ouunsavrxXZE", "Thn!s 1ss @ nsvrxXZ")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "theworllquitodacapwdd!s.AzZEy?ck!", "thwrllqtdcpwdd!s.zZy?ck!")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "eww!wtwhT", "ww!wtwhT")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "efghijklmnopqtIZdDLhvvayYZzZ!ouserstuvwxyz", "fghjklmnpqtZdDLhvvyYZzZ!srstvwxyz")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "braaaaAAAABBBCCCHello worldThe!fEoxdddDaEEEEn", "brBBBCCCHll wrldTh!fxdddDn")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "1a2b3c4dmwnopqrstuvwxyzzzzzzzaabrownaHello", "12b3c4dmwnpqrstvwxyzzzzzzzbrwnHll")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "1a2b3c4d5e6fworldThe!pstworldThe!zzzzzzz", "12b3c4d56fwrldTh!pstwrldTh!zzzzzzz")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "AxHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABthheBBCCCdddDEEEE! worldThe!ZXyYzZDE", "xHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BthhBBCCCdddD! wrldTh!ZXyYzZD")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "bHTh!s 1s @ str!ng w!th numb3vvar!ouusarxXZErs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!", "bHTh!s 1s @ str!ng w!th nmb3vvr!srxXZrs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "Thn!s 1s @ ouussavrxXZE", "Thn!s 1s @ ssvrxXZ")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "ATh!s 1s @ straHello,!ng w!th numb3rs, punctuat!.on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!.n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "vousar!o", "vsr!")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, "eHello worllquy?ck!wdouunsavrxXZEloIZdDL", "Hll wrllqy?ck!wdnsvrxXZlZdDL")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "Th!s 1s @ str!ng w1!th numb3rs, puzZE", "Th!s 1s @ str!ng w1!th nmb3rs, pzZ")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "AxXyYwzZEworllquitoday?ck!xcaps.xXyYzZEhe!!YzZE", "xXyYwzZwrllqtdy?ck!xcps.xXyYzZh!!YzZ")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "vv", "vv")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "twporlAcaps.xXyyYzefgijklmnopqrstuvwxyzhowhe", "twprlcps.xXyyYzfgjklmnpqrstvwxyzhwh")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "dog.Hellworhe!o", "dg.Hllwrh!")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "twhawbcd", "twhwbcd")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "ouunsavrxXZE", "nsvrxXZ")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "f1a2b3c4d5e6fz7g8h9i10jklmnopqrTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXZEstuvBCCCdddDEEEtE!", "f12b3c4d56fz7g8h910jklmnpqrTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXZstvBCCCdddDt!")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "ndoveHello worlAcaps.xXyYzZEhe!!d", "ndvHll wrlcps.xXyYzZh!!d")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "Hello1a2b3c4d5e6fz7g8h9i10jklHelww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownEdoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello", "Hll12b3c4d56fz7g8h910jklHlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCCCdddD!wndlZdDLmnpqrstvwxyzzzzzzzHll")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "exampletworlAycaps.xXyYzZEhe!!hhhe@example.colm", "xmpltwrlycps.xXyYzZh!!hhh@xmpl.clm")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "anorstuvwxyxXHello theworllquitodacaps.AzZEy?ck!L", "nrstvwxyxXHll thwrllqtdcps.zZy?ck!L")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "ooveello", "vll")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "HbHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvl", "HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvl")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "mpYworld!rownw!thHelloSq", "mpYwrld!rwnw!thHllSq")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "wwwstrHello,!ngorlAcaps.xXyYzZEhe!!lazy!wtwth", "wwwstrHll,!ngrlcps.xXyYzZh!!lzy!wtwth")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "efghijklmnopqtIZdDLhvvayYZzZ!ouserstuvwxyzAE", "fghjklmnpqtZdDLhvvyYZzZ!srstvwxyz")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, "anorstuvwxyxXHello theexample@example.comworllquitodacaps.AzZEy?ck!L", "nrstvwxyxXHll thxmpl@xmpl.cmwrllqtdcps.zZy?ck!L")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "mFjoeHello", "mFjHll")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "oworlAcaps.xsXyYzZEheAxZXyYzZE!!fo", "wrlcps.xsXyYzZhxZXyYzZ!!f")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "ww!wtwefghijklmnopqrstuvwxyzuickanzazylyouvcdarr!oush", "ww!wtwfghjklmnpqrstvwxyzcknzzylyvcdrr!sh")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "Th!s 1s @ str!ng w!th num.b3rs, punctuat!on, and vvnar!ousar!ous caps.", "Th!s 1s @ str!ng w!th nm.b3rs, pnctt!n, nd vvnr!sr!s cps.")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "vvnar!ousar!ous", "vvnr!sr!s")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "vstsr!ngar!xXyYZzZous", "vstsr!ngr!xXyYZzZs")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "oveHelworlAcaps.xXyYzZEhe!!", "vHlwrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "ppAcquitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!aps.xXyYzZE", "ppcqtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!ps.xXyYzZ")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "dw!thHello wd!", "dw!thHll wd!")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "evvar!ouusarxXyYZzZ!ousandfghijnklmnopqrstuvwxyzuickvd", "vvr!srxXyYZzZ!sndfghjnklmnpqrstvwxyzckvd")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "efghijklmnwopqrstuvwxyz", "fghjklmnwpqrstvwxyz")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "1amnopqrstuvwxyzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "1mnpqrstvwxyzzzzzqckBBBCCCdddD!")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "efghijklmnopqtaaaaACCCdddDaEEEE!ouserstuvwxyz", "fghjklmnpqtCCCdddD!srstvwxyz")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "AAx1a2b3c4d5e6f7g8h9i10jklmnopstworldThe!zzzzzzzZX", "x12b3c4d56f7g8h910jklmnpstwrldTh!zzzzzzzZX")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyY zZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyY zZ")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "Ththeworllquritoday?ck!n!s 1ssThn!s 1s @ str!ng w!th numb3rs, punctuat!onHello worldThe!, and vvar!ouusavrxXZE @ ouunsavrxXZE", "Ththwrllqrtdy?ck!n!s 1ssThn!s 1s @ str!ng w!th nmb3rs, pnctt!nHll wrldTh!, nd vvr!svrxXZ @ nsvrxXZ")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "AxZXyYzZbraaaaAAAABBBCCCdAEIOHlo woroiuqddDaEEEE!ownE", "xZXyYzZbrBBBCCCdHl wrqddD!wn")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "mFjX1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!dJWPBmmt", "mFjX12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!dJWPBmmt")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "Hellwo world!", "Hllw wrld!")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "w!wwtwh", "w!wwtwh")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlo woroiuqddDaEEEE!ownE", "xZXyYzZbrBBBCCCdHl wrqddD!wn")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "The quick brown fox juumpos ovelftoSCkoDr the lazdog.", "Th qck brwn fx jmps vlftSCkDr th lzdg.")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "xXCaaaaAEEEE!yYzdoeloIZdDLZ", "xXC!yYzdlZdDLZ")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "Hellcaabcdps.o,", "Hllcbcdps.,")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "oHlabquickcdo", "Hlbqckcd")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "Th!s 1s @ stsr!ngworlld! w!and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ngwrlld! w!nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "worl!", "wrl!")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "He!llwo world!", "H!llw wrld!")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "punctuat!oHello", "pnctt!Hll")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "1a2b3c4d5e6fz7g8hC9i10jklmnopqrstuvBCCCdddDEEEtE!", "12b3c4d56fz7g8hC910jklmnpqrstvBCCCdddDt!")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "a", "")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!owusar!ous ca.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!wsr!s c.")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "oo", "")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "aaaaACCCquitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!dddDaEEEEC!", "CCCqtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!dddDC!")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "world!rownw!thHello", "wrld!rwnw!thHll")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "anoorstuvwxyxXYZzZz", "nrstvwxyxXYZzZz")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "anopqrstvvar!ZouusavrxXZEXyYZzZz", "npqrstvvr!ZsvrxXZXyYZzZz")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "The quick brown fox jumpos overppAcaps.xXyYzZE lthe lazdog.", "Th qck brwn fx jmps vrppcps.xXyYzZ lth lzdg.")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "anazzylyou", "nzzyly")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "JmFjXdJWPBt", "JmFjXdJWPBt")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "yYzATh!s 1s @ stsr!ng AxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEw!th numb3rs, punctuat!on, ZbraaaaAAAABBBCCCdddDaEEEE!ownE", "yYzTh!s 1s @ stsr!ng xZXyYzZbrBBBCCCdddD!wnw!th nmb3rs, pnctt!n, ZbrBBBCCCdddD!wn")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "worll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqr!stuvwxyzzzzzzuitoday?ck!", "wrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqr!stvwxyzzzzzztdy?ck!")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "The quick brown fox jumpos overptworlAcaps.xXyyYzZEhe!!hhheaps.xXyYzZE lthe lazdog.", "Th qck brwn fx jmps vrptwrlcps.xXyyYzZh!!hhhps.xXyYzZ lth lzdg.")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "aapuncabqabcd", "pncbqbcd")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "wdorld!", "wdrld!")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "eeT", "T")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "punctuwat!oHello worlld!n,", "pnctwt!Hll wrlld!n,")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "exww!wtwthampletwortlAycaps.xXyYzZEhee!!hhhe@example.colm", "xww!wtwthmpltwrtlycps.xXyYzZh!!hhh@xmpl.clm")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "HbHTh!s 1s @ stur!ng w!th numb3rs, punctuat!on,brown and vvl", "HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvl")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "aaaaAAAABBBCCCfoxdddDaEEEEoveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!", "BBBCCCfxdddDvHll wstrHll,!ngrlcps.xXyYzZh!!")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "caps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE", "cps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "anorstuvwxyxXyYZzZzdoelTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZEoIZdDL", "nrstvwxyxXyYZzZzdlTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZZdDL")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "vxXyYZzZvar!ousar!ABBBCCCdddDaEEBEE!", "vxXyYZzZvr!sr!BBBCCCdddDB!")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "AxXyYwzZEworllquitoday?ck!AxXyworlAxcaps.xXyYzZEohe!!YzZE", "xXyYwzZwrllqtdy?ck!xXywrlxcps.xXyYzZh!!YzZ")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "1a2b3c4d5e6f7g8h9i110jklmnopqrstworldThe!zzzzzzz", "12b3c4d56f7g8h9110jklmnpqrstwrldTh!zzzzzzz")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "andbrow1a2b3c4d5e6f7g8h9i110jklmnotworlAcaps.xXyyYzZEhe!h!hhhepqrstworldThe!zzzzzzz", "ndbrw12b3c4d56f7g8h9110jklmntwrlcps.xXyyYzZh!h!hhhpqrstwrldTh!zzzzzzz")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "worll!quy?ck!wdoeloIZdDL", "wrll!qy?ck!wdlZdDL")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "He!llwo", "H!llw")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "over1awt!th2b3c4d5anopqrstuvwxyxXyYyZzZzvwxyzzzzzzz", "vr1wt!th2b3c4d5npqrstvwxyxXyYyZzZzvwxyzzzzzzz")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "f1a2b3c4d5e6fz7g8h9i10jklm6nopqrTh!s", "f12b3c4d56fz7g8h910jklm6npqrTh!s")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "doeloIIIZdDL", "dlZdDL")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousarr!ous caps.AxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!srr!s cps.xZXyYzZcps.xXyYzZ")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "HHelww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEellwo world!", "HHlww!wtwhlxZXyYzZbrBBBCCCdddD!wnllw wrld!")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "AEIq", "q")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwx0yzzzazzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwx0yzzzzzzzqckBBBCCCdddD!")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "mFjX1wd!aAAAABBBCCCdddDEEEE!dJWPBmmta2b3cd4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!dJWPBmmt", "mFjX1wd!BBBCCCdddD!dJWPBmmt2b3cd4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!dJWPBmmt")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "ATh!s 1s @ straHello,!ng w!th nwumb3rs, punctuat!.on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nwmb3rs, pnctt!.n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "wdooelo", "wdl")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "worldThe!fEoxdddDaEEEEn", "wrldTh!fxdddDn")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, anhd vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nhd vvr!srxXyYZzZ!s cps.YxXyYzZ")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "efghijklmnopqrsaaaaAAAABBBCCCfEoxdddDaEEEE!tuvwxyzuickvcdarr!ous", "fghjklmnpqrsBBBCCCfxdddD!tvwxyzckvcdrr!s")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlompYworld!rownw!thHelloSq", "xZXyYzZbrBBBCCCdHlmpYwrld!rwnw!thHllSq")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "oHelww!wtwhloAxZXover1a2b3c4dt5anopqrstuvwxyxXyYZzZzvwxyzzzzzzzyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownEveelvlo", "Hlww!wtwhlxZXvr12b3c4dt5npqrstvwxyxXyYZzZzvwxyzzzzzzzyYzZbrBBBCCCdpt!n,ddD!wnvlvl")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "Hell", "Hll")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "abqabcd\n\n\n\nefghvijnklmnopqrstuvwxyzuickvcd", "bqbcd\n\n\n\nfghvjnklmnpqrstvwxyzckvcd")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "AEIOHlo", "Hl")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, "wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoDr", "wlxZXyYzZbrBBBCCCdddD!wnftSCkDr")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlo", "xZXyYzZbrBBBCCCdHl")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "theworllquitoday?ck!", "thwrllqtdy?ck!")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "wAxZXyYzAcaps.xXyYzZEZE!thHello wd!", "wxZXyYzcps.xXyYzZZ!thHll wd!")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "azy", "zy")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "dFymXw", "dFymXw")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "ATh!s 1s @ stsr!ng w!th numbcaps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE, ", "Th!s 1s @ stsr!ng w!th nmbcps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ, ")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqr1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!stuvwxyzzzzzzzaaaHello", "Hll12b3c4d56fz7g8h910jkldlZdDLmnpqr12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!stvwxyzzzzzzzHll")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "He!llxXyYZzZwo", "H!llxXyYZzZw")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "1a2b3c4d5zz", "12b3c4d5zz")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "braaaaAAAABBBCCCHello", "brBBBCCCHll")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "ww!wtwefghijklmnopqrstuvwxyzuickanzazylyouvcdsarr!oush", "ww!wtwfghjklmnpqrstvwxyzcknzzylyvcdsrr!sh")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "mFjX1a2b31a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuv8wxyzzzzzzzc4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wdw!aAAAABBBCCCdddDEEEE!dJWPBmmt", "mFjX12b312b3c4d56f7g8h910jklmnpHlww!wtwhlqrstv8wxyzzzzzzzc4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wdw!BBBCCCdddD!dJWPBmmt")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "ATh!s", "Th!s")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "w!aaaaAAAABBBCCCdddDaEEEE!hHello", "w!BBBCCCdddD!hHll")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "AxZXyYzZbraaaaHe!llwoAAAABBBCCCdAEIoOHlo woroiuqddDaEEEE!ownE", "xZXyYzZbrH!llwBBBCCCdHl wrqddD!wn")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "abquiccUVzMKnTvvar!ousar!ouscd", "bqccVzMKnTvvr!sr!scd")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "HelllAxZXo wHellwooexampletworlAcaps.xXyYzZEhe!!hhhe@example.colms.xXyYzZEhe!!", "HlllxZX wHllwxmpltwrlcps.xXyYzZh!!hhh@xmpl.clms.xXyYzZh!!")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "cpaps.", "cpps.")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "theworllqouitoday!", "thwrllqtdy!")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "quitoday?cworll1a2btheworllqouitoday!3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "qtdy?cwrll12bthwrllqtdy!3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "Th!s 1s @ str!ng w!th nuoveello worlAcaps.xXyYzZEhrxXyYZzZ!ousand caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nvll wrlcps.xXyYzZhrxXyYZzZ!snd cps.YxXyYzZ")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "AEIOUaeoHlabquickcdoioiuq", "Hlbqckcdq")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, "AAxcaps.AYxXyYzZEAxZZEZX", "xcps.YxXyYzZxZZZX")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "1a2b3cz4d5e6f7g8h910jklmnopqrstuvwxyzzzzzzz", "12b3cz4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "oveHelleHellolo worlAcaps.worlAcaps.xXyYzZEhXyYzZEhe!!", "vHllHlll wrlcps.wrlcps.xXyYzZhXyYzZh!!")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "doHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqr1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!stuvwxyzzzzzzzaaaHelloeCaaaaAAAABBBCCCdddDEEEE!lloo", "dHll12b3c4d56fz7g8h910jkldlZdDLmnpqr12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!stvwxyzzzzzzzHllCBBBCCCdddD!ll")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "vvar!ouar!ous", "vvr!r!s")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "1seuvwxyz", "1svwxyz")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "bHTh!s", "bHTh!s")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "Th!s 1s @ stsr!ng w!th numb3rs, punctuatThe!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pncttTh!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "Helww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCIZdDLCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCZdDLCCdddD!wn")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "aHlnd", "Hlnd")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "HelAxZXyYzZbrownElo wrorldThe!", "HlxZXyYzZbrwnl wrrldTh!")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "vopunctuwat!!oHellousar!ous", "vpnctwt!!Hllsr!s")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "w!wvar!xXyYZzZouswtwh", "w!wvr!xXyYZzZswtwh")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "worllquy?ck!", "wrllqy?ck!")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "numbcaps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE,", "nmbcps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ,")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "theworllquitodacaps.AzZEy?ck!L", "thwrllqtdcps.zZy?ck!L")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "vvar!ouarr!ous", "vvr!rr!s")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "f1a2b3c4d5e6fzrTh!s", "f12b3c4d56fzrTh!s")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "vvar!oAxHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABthheBBCCCdddDEEEE! worldThe!ZXyYzZDEuusarxXyYZzZ!ous", "vvr!xHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BthhBBCCCdddD! wrldTh!ZXyYzZDsrxXyYZzZ!s")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "aHlbHTh!s 1s @ str!ng w!world!, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!nd", "HlbHTh!s 1s @ str!ng w!wrld!, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!nd")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "dogg.", "dgg.")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, "@@", "@@")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "varos", "vrs")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "abqabcd", "bqbcd")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "qquick", "qqck")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "wworhow", "wwrhw")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "punctluwat!oHello worlld!jumposp,", "pnctlwt!Hll wrlld!jmpsp,")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "aefghistvuvwxyz", "fghstvvwxyz")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqBBBCCCddidDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqBBBCCCdddD!")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "ATh!s 1s @ straHello,!ng w!th numb3ros, punctuatThe!on,punctuat!.on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pncttTh!n,pnctt!.n, nd vr!s cps.xXyYzZ")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "AlftoSCkoDEIOlHlo wo", "lftSCkDlHl w")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "xx", "xx")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "mFjoemHello", "mFjmHll")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "Hlo wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEoveHelworlAcaps.xXyYzZEhe!!EE!ownEftoSCkoDr", "Hl wlxZXyYzZbrBBBCCCdddDvHlwrlcps.xXyYzZh!!!wnftSCkDr")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "Thn!s 1worlAcaps.xXyYzZEhrxXyYZzZ!ousands @ ouusavrxXZE", "Thn!s 1wrlcps.xXyYzZhrxXyYZzZ!snds @ svrxXZ")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "dog.Hellwor", "dg.Hllwr")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "xXCaaaaAEEEE!yYzdoeloIZdDLZvar!ous", "xXC!yYzdlZdDLZvr!s")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "theworllquitodacaps.AzZEy?ack!L", "thwrllqtdcps.zZy?ck!L")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "puzZE", "pzZ")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "fLDZzeBh", "fLDZzBh")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "fox", "fx")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, "apuncabqabcd", "pncbqbcd")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "efghijklmnopqtIZdDLoveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!!hvvayYZzZ!ouserstuvwxyz", "fghjklmnpqtZdDLvHll wrlcHll wrllqy?ck!ps.xXyYzZh!!hvvyYZzZ!srstvwxyz")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "worllquy?ck!aps.xXyYzZEhe!!hvvayYZzZ!ouserstuvwxyz", "wrllqy?ck!ps.xXyYzZh!!hvvyYZzZ!srstvwxyz")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "wt!thvvar!ousar!ABBBCCCdddDaEEEE!", "wt!thvvr!sr!BBBCCCdddD!")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "wdw!aAAAABBBCCCddDEEEE!dJWPBmmt", "wdw!BBBCCCddD!dJWPBmmt")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "AAxXyzZE", "xXyzZ")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "EjGkZwKvO", "jGkZwKv")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "anazylyounumb3rs,", "nzylynmb3rs,")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "oveello worlAcaps.xXyYzZEhhe!!lftoSCkoDl", "vll wrlcps.xXyYzZhh!!lftSCkDl")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "AEIOUaeiou", "")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, ".", ".")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "0123456789", "0123456789")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "AbCdeFGHiJklmnOPqRsTuVwXYz", "bCdFGHJklmnPqRsTVwXYz")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "AAaaBBbbCCccDDddEEeeFFff", "BBbbCCccDDddFFff")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "akdj nsoirewqabfj nal kjaks kdas", "kdj nsrwqbfj nl kjks kds")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "\n", "\n")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, "    ", "    ")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "\t", "\t")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "\r", "\r")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "Hello worldd!", "Hll wrldd!")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "AEIOUaeHello worldd!iouq", "Hll wrldd!q")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "The quick brown fox jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.", "Th qck brwn fx jBBBCCCdddD!vHll,dg.")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "AEIOUeiouq", "q")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "Th!s 1s @ str!ng w!th numb3rs, punctuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "examplle@example.com", "xmpll@xmpl.cm")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "Hello, how tare you today?", "Hll, hw tr y tdy?")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "example@example.comThe quick brown fox jumps over the lazy dog.", "xmpl@xmpl.cmTh qck brwn fx jmps vr th lzy dg.")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "aaaaAAdDEEEE!", "dD!")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "Hello, h tare you today?", "Hll, h tr y tdy?")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "str!ngand", "str!ngnd")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "The quick brown fox jumps over the lazy  dog.", "Th qck brwn fx jmps vr th lzy  dg.")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "punctuat!oHellolazyn,", "pnctt!Hlllzyn,")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "aaaaaAAdDEEEE!", "dD!")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "aaaaAAdDEEaaaaAAdDEEEE!EEE!", "dDdD!!")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "The quick brown foxy  dog.", "Th qck brwn fxy  dg.")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "examplle@example.copm", "xmpll@xmpl.cpm")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "The quick brown foxy g.", "Th qck brwn fxy g.")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "AEIOUeoiouq", "q")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "1a2b3c4d5e6f7g8h9i10Hello, h tare you today?jklmnoprstuvwxyzzzzzzz", "12b3c4d56f7g8h910Hll, h tr y tdy?jklmnprstvwxyzzzzzzz")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "worl", "wrl")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "str!!ng", "str!!ng")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "aaexample@example.comTheaaAAAABBBCCCdddDEEEE!", "xmpl@xmpl.cmThBBBCCCdddD!")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "The quick brown fox jumps over the lazyog.", "Th qck brwn fx jmps vr th lzyg.")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "str!ngandlazy", "str!ngndlzy")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "punctuat!oHellon,", "pnctt!Hlln,")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "tokday?jklmnoprstuvwxyzzzzzzzz", "tkdy?jklmnprstvwxyzzzzzzzz")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, "Hello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzday?", "Hll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzdy?")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "The quick brown fox jumps over the lazy dog.h", "Th qck brwn fx jmps vr th lzy dg.h")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "str!ngl", "str!ngl")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "The quiver the lazy dog.h", "Th qvr th lzy dg.h")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "today?jklmnoprstuvwxyzzzzzzz", "tdy?jklmnprstvwxyzzzzzzz")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "Hello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzThe quick brown fox jumps over the lazy dog.hday?", "Hll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzTh qck brwn fx jmps vr th lzy dg.hdy?")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "Hello, how tare youexample@example.comThe today?", "Hll, hw tr yxmpl@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "lazyog.", "lzyg.")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "eHello,", "Hll,")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "AEIOUaeHello worlaaaaAAdDEEEE!dd!iouq", "Hll wrldD!dd!q")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "jyJiBLGfRP", "jyJBLGfRP")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "The quick brown fox jumps odver the lazy dog.h", "Th qck brwn fx jmps dvr th lzy dg.h")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "efghijklmnopqrstuvwxyztare", "fghjklmnpqrstvwxyztr")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "The quick brown fox jumps ovner the lazy  dog.", "Th qck brwn fx jmps vnr th lzy  dg.")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "abcd\n\n\n\nefghijklmnopquickyz", "bcd\n\n\n\nfghjklmnpqckyz")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "efghijklmnopqrstuvwxyzytaredog.hday?", "fghjklmnpqrstvwxyzytrdg.hdy?")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "aaaaAAAABBBCCdDEEEE!", "BBBCCdD!")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "aaaaAAdEexample@example.comTheDEEaaaaAAdDEEEE!EEE!", "dxmpl@xmpl.cmThDdD!!")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "The qThe quick brown fox jumps over the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmps vr th lzy  dg.ck brwn fxy g.")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "foxy", "fxy")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "Hello,  h tare you today?", "Hll,  h tr y tdy?")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, "lazzyog.", "lzzyg.")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellon, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "Hellay?", "Hlly?")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "Th!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "Hellobrown world!", "Hllbrwn wrld!")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "Hello,  hh  tare you today?", "Hll,  hh  tr y tdy?")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, "g.", "g.")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "aaaAEIOUeiouqquiveraAAdDEEaaaaAAdDEEDEE!EEE!", "qqvrdDdDD!!")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "aaaaaAAAABBBCCdDEEEE!", "BBBCCdD!")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "woyourl", "wyrl")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "MBSXebBdc", "MBSXbBdc")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "efghijklmnogpqrstuvwxyztare", "fghjklmngpqrstvwxyztr")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "1a2b3c4d5e6f7g8h9i10Hello,", "12b3c4d56f7g8h910Hll,")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxkyzzzzzzz", "12b3c4d56f7g8h910jklmnpqrstvwxkyzzzzzzz")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "ayoubcd\n\n\n\nefghijklmnopqrstuvwxyz", "ybcd\n\n\n\nfghjklmnpqrstvwxyz")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "HelThe qThe quick brown fox jumps over the lazy  dog.howuick brown foxy g.lay?", "HlTh qTh qck brwn fx jmps vr th lzy  dg.hwck brwn fxy g.ly?")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "abcdHello, how tare youexample@example.comThe today?", "bcdHll, hw tr yxmpl@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "worlefghijklmnopqrstuvwxyztare", "wrlfghjklmnpqrstvwxyztr")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "dog.hday?", "dg.hdy?")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "lazzyaoog.", "lzzyg.")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "s1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzztr!ngl", "s12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzztr!ngl")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "1a2b34c4d5e6f7g8h9i10Hello,", "12b34c4d56f7g8h910Hll,")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "xkfHeZTld", "xkfHZTld")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "foy", "fy")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "str!gngnandlazy", "str!gngnndlzy")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "str!n", "str!n")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "g.lay?", "g.ly?")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "efghredog.hday?", "fghrdg.hdy?")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "jumps", "jmps")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "Helleo wtoday?jklmnoprstuvwxyzzzzzzzorld!", "Hll wtdy?jklmnprstvwxyzzzzzzzrld!")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!hoHellon, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!hHlln, nd vr!s cps.")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "Helleo", "Hll")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "andd", "ndd")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "anThe quick brown fox jumps over the lazyog.dd", "nTh qck brwn fx jmps vr th lzyg.dd")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "tare", "tr")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "xkfHeZTldAEIOUaeHello worldd!iouq", "xkfHZTldHll wrldd!q")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "str!ngandlaTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.zy", "str!ngndlTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.zy")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "ayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.", "ybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "w!!h", "w!!h")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "aaaaAAAABBBnumb3rs,CCCdddDEEEE!", "BBBnmb3rs,CCCdddD!")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "wayoubcdorl", "wybcdrl")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "abcd\n\n\nc\nefghijklmnopquickyz", "bcd\n\n\nc\nfghjklmnpqckyz")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "aaaaAAAABBBnumb3rs,CCCdddDEw!!hEEE!", "BBBnmb3rs,CCCdddDw!!h!")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "AEIOUThe quick brown fox jumps over the lazy  dog.", "Th qck brwn fx jmps vr th lzy  dg.")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "Hello wefghijklmnopqrstuvwxyztareorldd!", "Hll wfghjklmnpqrstvwxyztrrldd!")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "AEIcaps.zyOUaeiouq", "cps.zyq")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "lo,", "l,")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "ovner", "vnr")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "str!caps.zyngcand", "str!cps.zyngcnd")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.", "jBBBCCCdddD!vHll,dg.")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "worol", "wrl")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "xkfHeZTldAEIOUaeHello worpunctuat,!hoHellon,ldd!iouq", "xkfHZTldHll wrpnctt,!hHlln,ldd!q")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "The quick brown fox jaaaaAAAAeBBBCCCg.", "Th qck brwn fx jBBBCCCg.")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "strTh!s", "strTh!s")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "example@example.comThe", "xmpl@xmpl.cmTh")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "The qThe quick brown fox jumpsexample@example.comThe over the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmpsxmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s cps.")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, "wtoday?jklmnoprstuvwxyzzzzzzzorld!", "wtdy?jklmnprstvwxyzzzzzzzrld!")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "dHello,  hh  tare you today?og.h", "dHll,  hh  tr y tdy?g.h")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "abcd\np\n\nc\nefghijklmnopquickyz", "bcd\np\n\nc\nfghjklmnpqckyz")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "ayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.", "ybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "MBSXebnumb3rs,Bdc", "MBSXbnmb3rs,Bdc")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "oHello,  hh h tare you today?", "Hll,  hh h tr y tdy?")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "Th!s 1s @ str!ng  w!th numb3rs, punctuat!uoHellon, and var!ous caps.", "Th!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "wlo,!h", "wl,!h")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "AEIOUaeiojyJiBLRGfRP", "jyJBLRGfRP")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "hHello, how are you today?", "hHll, hw r y tdy?")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "The quick brown fox jaaaaAAAAeBBBCCtoday?og.hCg.", "Th qck brwn fx jBBBCCtdy?g.hCg.")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "abcd\np\n\nc\nefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz", "bcd\np\n\nc\nfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, "worldd!", "wrldd!")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, "aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEE!EEE!", "dDHll wfghjklmnpqrstvwxyztrrldd!dD!!")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "The qThe quick brown fox jumpseThe qThe quick brown fox jumpsexample@example.comThe over the lazy  dog.uick brown foxy g.xample@example.comThe over the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmpsTh qTh qck brwn fx jmpsxmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.xmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "AEEIOUaeHelHlo", "HlHl")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "abcd\n\n\njc\nefghijklmnopquickyz", "bcd\n\n\njc\nfghjklmnpqckyz")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "The quiTh!s 1s @ str!ng w!th numb3rs, punctuat,!hoHellon, and var!ous caps.ck brown fox jumps odverlazy dog.h", "Th qTh!s 1s @ str!ng w!th nmb3rs, pnctt,!hHlln, nd vr!s cps.ck brwn fx jmps dvrlzy dg.h")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, "Helle", "Hll")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "efghijklmnTh!s 1s @ str!ng  w!th numb3rs, punctuat!uoHellon, and var!ous caps.opqrstuvwxyztare", "fghjklmnTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.pqrstvwxyztr")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "gh.", "gh.")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "c", "c")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "xkfHeZld", "xkfHZld")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "jaaaaAAAAeBBBCCCg.", "jBBBCCCg.")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "1a2b3c4d5e6f7g8h9i10Hejcllocaps.ck,", "12b3c4d56f7g8h910Hjcllcps.ck,")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "xkfHld", "xkfHld")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "worlefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzzdd!", "wrlfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzzdd!")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "abcd\np\n\nc\nefghijlazzyog.klmnopquickyz", "bcd\np\n\nc\nfghjlzzyg.klmnpqckyz")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "caps.zy", "cps.zy")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "aaexamDEEEE!", "xmD!")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "punctuat!uoHellon,", "pnctt!Hlln,")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "Hexample@example.comello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzday?", "Hxmpl@xmpl.cmll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzdy?")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "lThe quick brown fox jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.", "lTh qck brwn fx jBBBCCCdddD!vHll,dg.")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "dog.hoday?", "dg.hdy?")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "examplle@example..copm", "xmpll@xmpl..cpm")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "The quick brown AEEIOUaeHelHlofox jumps over the lazyog.", "Th qck brwn HlHlfx jmps vr th lzyg.")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "lazyog.dd", "lzyg.dd")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "example@example.comThe quick brown fvawr!ousox jumps over the lazy dog.", "xmpl@xmpl.cmTh qck brwn fvwr!sx jmps vr th lzy dg.")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "dog.howuick", "dg.hwck")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "quiefghijklmnopquickyzck", "qfghjklmnpqckyzck")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "AEIcaps.zyOUpaeiouq", "cps.zypq")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "abcdHelloanThe, how tare youexample@example.comThe today?", "bcdHllnTh, hw tr yxmpl@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "1a2b3c4d5e6fTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.7g8h9i10jklmnopqrstuvwxyzzzzzzz", "12b3c4d56fTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.7g8h910jklmnpqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "Hello, hTh!sare you today?", "Hll, hTh!sr y tdy?")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "Hstr!caps.zyngcandllo, how are you today?", "Hstr!cps.zyngcndll, hw r y tdy?")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "The quick kbrown fox jumps overt the lazyog.", "Th qck kbrwn fx jmps vrt th lzyg.")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "punctuat!ocn,", "pnctt!cn,")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "efgxkfHeZTldAEIOUaeHellohijklmnopqrstuvwxyz", "fgxkfHZTldHllhjklmnpqrstvwxyz")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "aaaEaAAdDEEEEE!", "dD!")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "AEIOUe", "")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "The quick brown fosx jumps over the lazyog.", "Th qck brwn fsx jmps vr th lzyg.")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "eThe quickare brown fe", "Th qckr brwn f")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "examplxHello,le@example.com", "xmplxHll,l@xmpl.cm")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "xkfHeZTldAEIOUaeHello worpunctuat,!hoiHellon,ldd!iouq", "xkfHZTldHll wrpnctt,!hHlln,ldd!q")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "youexample@examcaps.ckple.comThe", "yxmpl@xmcps.ckpl.cmTh")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "xkfHeZTldAEIOUaeH worlddd!iouq", "xkfHZTldH wrlddd!q")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "1a2b3c4d5e6f7g8h9i1ja0jklmnopqrstuvwxyzzzzzzz", "12b3c4d56f7g8h91j0jklmnpqrstvwxyzzzzzzz")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "The qThe quick brown fox jumpsexample@example.comThe overfosx the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmpsxmpl@xmpl.cmTh vrfsx th lzy  dg.ck brwn fxy g.")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "MBSXaaaaAAAABBBnumb3rs,CCCdddDEEEE!ebBdc", "MBSXBBBnmb3rs,CCCdddD!bBdc")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "The quick brown fox jumps over the  lazy dog.h", "Th qck brwn fx jmps vr th  lzy dg.h")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "sexamplxHello,le@example.comtr!!ng", "sxmplxHll,l@xmpl.cmtr!!ng")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "lazzyaooog.", "lzzyg.")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "examplle@examle.com", "xmpll@xml.cm")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "Helllay?", "Hllly?")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "puncotuat!oHellon,", "pnctt!Hlln,")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "eample.com", "mpl.cm")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "worlaaaaAAdDEEEE!dd!iouq", "wrldD!dd!q")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "MBSXaaaaAAAABBdc", "MBSXBBdc")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "laovnerzyog.", "lvnrzyg.")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "fe", "f")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "The quick kbrown fox jumpThe quick brown fox jumqTheps over the lazyog.s overt the lazyog.", "Th qck kbrwn fx jmpTh qck brwn fx jmqThps vr th lzyg.s vrt th lzyg.")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "examplle@examexamplle@example.copm.com", "xmpll@xmxmpll@xmpl.cpm.cm")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "xkfHeZTldAEIOUaeHello worpunctua t,!hoiHellon,ldd!iouq", "xkfHZTldHll wrpnct t,!hHlln,ldd!q")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "He", "H")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "yoo", "y")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "The quick brown fox jumps odver the l azy dog.h", "Th qck brwn fx jmps dvr th l zy dg.h")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "caps.ck", "cps.ck")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "laovnerzyog.jyJiBLGfRP", "lvnrzyg.jyJBLGfRP")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "laovnerzhyoHelTheg.jyJiBLGfRP", "lvnrzhyHlThg.jyJBLGfRP")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "punctuaTh!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.t!on,", "pnctTh!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.t!n,")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "t,!hoiHellon,ldd!iouq", "t,!hHlln,ldd!q")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "aaexample@example.comTheaaAAAABabcd\np\n\nc\nefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!", "xmpl@xmpl.cmThBbcd\np\n\nc\nfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz!")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "worrol", "wrrl")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "xkfHeZTldAEIOUaeHello wdd!iouq", "xkfHZTldHll wdd!q")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "Th!s 1s @ str!ngctuat,!oHellon, and var!ous caps.", "Th!s 1s @ str!ngctt,!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "aaaaAAdEexample@example.comTheaDEEaaaaAAdDEEEaE!EEE!", "dxmpl@xmpl.cmThDdD!!")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "Hellodog. world!", "Hlldg. wrld!")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "The quick brown fox jumps over the lazy do.", "Th qck brwn fx jmps vr th lzy d.")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "aaexample@example.comTheaaAAAABabcd", "xmpl@xmpl.cmThBbcd")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!", "dDHxmpl@xmpl.cmll,D!!")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "ww!h", "ww!h")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "Hello, how tare youexamplefghijlazzyog.klmnopquickexample@example.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpqckxmpl@xmpl.cmThyz@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "strTh!hpunctuat!oHellon,s", "strTh!hpnctt!Hlln,s")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "The quick brown AEEIOUaeHdo.elHlofox jumps over the lazyog.", "Th qck brwn Hd.lHlfx jmps vr th lzyg.")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "aaaaAAdEexample@aexample.comTheaDEEaaaaAAdDEEEaE!EEE!", "dxmpl@xmpl.cmThDdD!!")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "totokday?jklmnoprstuvwxyzzzzzzzzThe", "ttkdy?jklmnprstvwxyzzzzzzzzTh")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "wtoday?jklmnoprstuvwxHstr!caps.zyngcandllo,yzzzzzzzorld!", "wtdy?jklmnprstvwxHstr!cps.zyngcndll,yzzzzzzzrld!")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "wefghijklmnogpqrstuvwxyztare", "wfghjklmngpqrstvwxyztr")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "HelThe qThe quick brown strTh!hpunctuat!oHellon,ss over the lazy  dog.howuick brown foxy g.?", "HlTh qTh qck brwn strTh!hpnctt!Hlln,ss vr th lzy  dg.hwck brwn fxy g.?")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "caps.t!on,", "cps.t!n,")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "!h", "!h")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "Th!s 1s @", "Th!s 1s @")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "XbFTQMiAwt", "XbFTQMwt")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "MBSXaaaaBAAAABBdc", "MBSXBBBdc")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "eThe quicykare blazzyaoog.rown fe", "Th qcykr blzzyg.rwn f")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "Hello,worldd!iouq   hh  tare you today?", "Hll,wrldd!q   hh  tr y tdy?")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "Hello, h tarAEIOUaeHello worlaaaaAAdDEEEE!dd!iouqe you today?", "Hll, h trHll wrldD!dd!q y tdy?")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "today?og.h", "tdy?g.h")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "aaaaaAAAABBBCCdDEEEE!Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, and var!ous caps.", "BBBCCdD!Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "laovnerzyog.jyJiBLGfRsngandP", "lvnrzyg.jyJBLGfRsngndP")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "The quick brown AEEIayoubcd\n\n\n\nefghijklmnopqrstuvwxyzOUaeHdo.elHlofox jumps over the lazyog.", "Th qck brwn ybcd\n\n\n\nfghjklmnpqrstvwxyzHd.lHlfx jmps vr th lzyg.")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "tokday?jklmnoprstuvwxyzzztzzzzz", "tkdy?jklmnprstvwxyzzztzzzzz")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "xkfHeZTldAHexample@example.comello,EIOUaepHello wdd!iouq", "xkfHZTldHxmpl@xmpl.cmll,pHll wdd!q")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "xkfHeZTldAEIOUaeH", "xkfHZTldH")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "punt!on,", "pnt!n,")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "MBSXadHello,  hh  tare you today?og.hEEEE!ebBdc", "MBSXdHll,  hh  tr y tdy?g.h!bBdc")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "eHellHellodog. world!o,", "HllHlldg. wrld!,")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "The quiHellobrownck brown AEEIOUaeHelHlofox jumps over the lazyog.", "Th qHllbrwnck brwn HlHlfx jmps vr th lzyg.")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "xkfHeZTldAHexample@examllo,EIOUaepHello wdd!iouq", "xkfHZTldHxmpl@xmll,pHll wdd!q")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "Hexample@example.comello, how efge you totokdayzzzzzday?", "Hxmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "CpCOvCPPy", "CpCvCPPy")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "wefghijklmnopqrstuvwxyztareorldd!", "wfghjklmnpqrstvwxyztrrldd!")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzczzz", "12b3c4d56f7g8h910jklmnpqrstvwxyzzzczzz")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "The quick brown fox juamps odver aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!the lazy dog.h", "Th qck brwn fx jmps dvr dDHxmpl@xmpl.cmll,D!!th lzy dg.h")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "tokday?jklumnoprstuvwxyzzztzzzzz", "tkdy?jklmnprstvwxyzzztzzzzz")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "abcdHelloanThe,", "bcdHllnTh,")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "AEEIOUaeHdo.elHlofox", "Hd.lHlfx")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "aaaaAAAABBBCCCdddDElazzyaoog.EE!", "BBBCCCdddDlzzyg.!")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngandlazyE!EEE!", "dDHll wfghjklmnpqrstvwxyztrrldd!dDstr!ngndlzy!!")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "str!!ngstr!!ng", "str!!ngstr!!ng")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "AThe quiver the lazy dog.heiou", "Th qvr th lzy dg.h")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "lago.", "lg.")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "worlefghijklmnopqrstuvwxyztareyoo", "wrlfghjklmnpqrstvwxyztry")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "watoday?jklmnoprstuvwxyzzzzzzzyoubcdorl", "wtdy?jklmnprstvwxyzzzzzzzybcdrl")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "Hello, how e you totokday?jklmnoprstuvwxyzzzzzzzzday?", "Hll, hw  y ttkdy?jklmnprstvwxyzzzzzzzzdy?")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "quiver", "qvr")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "t,!hoiHellon,ldd!liouq", "t,!hHlln,ldd!lq")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "txkfHeZTldAEIOUaeHare", "txkfHZTldHr")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "xXyjcYzZ", "xXyjcYzZ")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "taree", "tr")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "caayoubd", "cybd")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "Hello, how tare youexamplefghijlazzyog.klmnople.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpl.cmThyz@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "Th!s 1s @ str!ngl w!thg.? numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!thg.? nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and vaaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!r!ous caps.", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vdDHxmpl@xmpl.cmll,D!!r!s cps.")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "HelloanThe worldd!", "HllnTh wrldd!")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "aa@example.comTheaDEEaaaaAAdDEEEaE!EEE!", "@xmpl.cmThDdD!!")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "abcd\n\n\nc\novertfghijklmnopquickyz", "bcd\n\n\nc\nvrtfghjklmnpqckyz")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "watodayhow?jklmnoprstuvwxyzzzzzzzyoubcdorl", "wtdyhw?jklmnprstvwxyzzzzzzzybcdrl")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, "pun!t!on,", "pn!t!n,")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and vaaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!r!ous .", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vdDHxmpl@xmpl.cmll,D!!r!s .")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "AEIxkfHeZldOUThe quick brown fox jumps over the lazy  dog.", "xkfHZldTh qck brwn fx jmps vr th lzy  dg.")
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, "cpunctuaTh!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.t!on,aayoubd", "cpnctTh!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.t!n,ybd")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "The quick brown fox juamps odver a.comello,DEEEE!EEE!the lazy dog.h", "Th qck brwn fx jmps dvr .cmll,D!!th lzy dg.h")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "Heayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.xample@example.comello, how efge you totokdayzzzzzday?", "Hybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.xmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "The quick brown AEEIOUaeHdo.elHlofoxHelloanThe jumps over the lazyog.", "Th qck brwn Hd.lHlfxHllnTh jmps vr th lzyg.")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "abcd\np\n\nc\nefghijklmnopquickytoworld!day?jklmnoprstuvwxyzzzzzzzz", "bcd\np\n\nc\nfghjklmnpqckytwrld!dy?jklmnprstvwxyzzzzzzzz")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "efghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz", "fghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "tkokday?jklmnoprstuvwxyzzztzzzzz", "tkkdy?jklmnprstvwxyzzztzzzzz")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "worlefghijklmnopquickytoday?jklmnoprstuvwxzzzzdd!", "wrlfghjklmnpqckytdy?jklmnprstvwxzzzzdd!")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "jumqTheps", "jmqThps")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "worlaaaaAAd!dd!iouqe", "wrld!dd!q")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "Th!s 1s @ str!ngl w!.th numb3rs, punctuat!oHellon, aand var!ous caps.", "Th!s 1s @ str!ngl w!.th nmb3rs, pnctt!Hlln, nd vr!s cps.")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "punt!Hello wefghijklmnopqrstuvwxyztareorldd!,", "pnt!Hll wfghjklmnpqrstvwxyztrrldd!,")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "aand", "nd")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "The quick brocaayoubcdwn foxr jumps ovner the lazy  dog.", "Th qck brcybcdwn fxr jmps vnr th lzy  dg.")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "xkfHeZTldAHexample@XbFTQMiAwtexample.comello,EIOUaepHello", "xkfHZTldHxmpl@XbFTQMwtxmpl.cmll,pHll")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "lazzy", "lzzy")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "odverlazy", "dvrlzy")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "wMdE", "wMd")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "Hellobrowntare", "Hllbrwntr")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "Th!s 1s @ str!ngl w!.th numb3rs, punctuat!oHellon, aand var!ous caexample@example.comTheps.", "Th!s 1s @ str!ngl w!.th nmb3rs, pnctt!Hlln, nd vr!s cxmpl@xmpl.cmThps.")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "trstuvwxyzzztzzzzz", "trstvwxyzzztzzzzz")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, "examplle@Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.exameamplle@example.copm.com", "xmpll@Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.xmmpll@xmpl.cpm.cm")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "The quiHellobrownck brown AEEIOUaeHelHlofox jumps over the lazyAEIOUe", "Th qHllbrwnck brwn HlHlfx jmps vr th lzy")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "strTh!hpunctuat!oHel", "strTh!hpnctt!Hl")
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "eTheaaaaAAAABBBnumb3rs,CCCdddDEw!!hEEE! quicykare blazzyaoog.rown fe", "ThBBBnmb3rs,CCCdddDw!!h! qcykr blzzyg.rwn f")
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "Heayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand quivervar!ous caps.xample@example.comello, how efge you totokdayzzzzzday?", "Hybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd qvrvr!s cps.xmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "jyJJiBLGfRP", "jyJJBLGfRP")
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "The quick br ocaayoubcdwn foxr jumps ovner the lazy  dog.", "Th qck br cybcdwn fxr jmps vnr th lzy  dg.")
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "aa@example.comTheaaDEEaaaaAThe quick brown fox juamps odver a.comello,DEEEE!EEE!the lazy dog.hAdDEEEaE!EEE!", "@xmpl.cmThDTh qck brwn fx jmps dvr .cmll,D!!th lzy dg.hdD!!")
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, "Hellodog. worstr!nld!", "Hlldg. wrstr!nld!")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @Th!s 1s @ str!ng w!th numb3rs, punctuat!oHellon, and var!ous caps. str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @Th!s 1s @ str!ng w!th nmb3rs, pnctt!Hlln, nd vr!s cps. str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "dHello,", "dHll,")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "aa@exampwlo,!hle.comTheaDEEaaaaAAdDEEEaE!EEE!", "@xmpwl,!hl.cmThDdD!!")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, "jumpsexamplecaps.xample@example.comello,@example.comThe", "jmpsxmplcps.xmpl@xmpl.cmll,@xmpl.cmTh")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "p,unc,", "p,nc,")
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "AEIOUThefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!e quick brown hfox  jumps over the lazy  dog.", "Thfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz! qck brwn hfx  jmps vr th lzy  dg.")
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "lagoTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous caps.", "lgTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s cps.")
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "br", "br")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "Hellodog. worstr!nltoday?og.hd!", "Hlldg. wrstr!nltdy?g.hd!")
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "AEEIayoubc", "ybc")
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "caaydoubd", "cydbd")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "dog.howuoverfosxick", "dg.hwvrfsxck")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngstr!ngandlaTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.zyandlazyE!EEE!", "dDHll wfghjklmnpqrstvwxyztrrldd!dDstr!ngstr!ngndlTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.zyndlzy!!")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "AEIOUaThe quick brown fox juamps odver aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!the lazy dog.heiou", "Th qck brwn fx jmps dvr dDHxmpl@xmpl.cmll,D!!th lzy dg.h")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "!!anThehwayoubcdorl", "!!nThhwybcdrl")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxy!zTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxy!zTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "lazHellod1a2b3c4d5e6f7g8h9i10Hello,og.zcaexample@example.comTheps.", "lzHlld12b3c4d56f7g8h910Hll,g.zcxmpl@xmpl.cmThps.")
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellon, an d var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hlln, n d vr!s cps.")
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "wdThe quick brown fox jumps over the  lazy dog.hd!iouq", "wdTh qck brwn fx jmps vr th  lzy dg.hd!q")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, "thHello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzThe quick brown fox jumps over the lazy dog.hday?wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngstr!ngandlaTh!se", "thHll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzTh qck brwn fx jmps vr th lzy dg.hdy?wfghjklmnpqrstvwxyztrrldd!dDstr!ngstr!ngndlTh!s")
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "hHellodog.ow", "hHlldg.w")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "caps.exameamplle@example.copm.com", "cps.xmmpll@xmpl.cpm.cm")
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "AEIxkfHeZldOUThe quick bzy  dog.", "xkfHZldTh qck bzy  dg.")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "wlazzyayoubcdorl", "wlzzyybcdrl")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "The quick brown foHello, how tare you today?x jumps over txXyYzZhe lazy dog.h", "Th qck brwn fHll, hw tr y tdy?x jmps vr txXyYzZh lzy dg.h")
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "caps.zyandlazyE!EEE!", "cps.zyndlzy!!")
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "efgxkfHeZTldAEIOUaeHellohijklmnopqrustuvwxyz", "fgxkfHZTldHllhjklmnpqrstvwxyz")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "jyJHellobrown world!iBLGfRP", "jyJHllbrwn wrld!BLGfRP")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "Tver the  lazy dog.h", "Tvr th  lzy dg.h")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "AEIOUThefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!e", "Thfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz!")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "foxx", "fxx")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "The quick br ocaayoubcdwn foxr jukmps ovner the lazy  dog.", "Th qck br cybcdwn fxr jkmps vnr th lzy  dg.")
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "AThe", "Th")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, "AEIOUae", "")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "quiefghijklmnopquick", "qfghjklmnpqck")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "caps.exameamplAEIOUaele@example.copm.com", "cps.xmmpll@xmpl.cpm.cm")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "jumpseThe", "jmpsTh")
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "lagoTh!s 1s @ str!ngl w!th numb3rs,wdd!iouq", "lgTh!s 1s @ str!ngl w!th nmb3rs,wdd!q")
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "xkflazyog.ddHld", "xkflzyg.ddHld")
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "quiefghijkulmnopquick", "qfghjklmnpqck")
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "dHello,  hh  taare you today?og.h", "dHll,  hh  tr y tdy?g.h")
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "examplle@examexamplle@exampaa@exampwlo,!hle.comTheaDEEaaaaAAdDEEEaE!EEE!le.copm.com", "xmpll@xmxmpll@xmp@xmpwl,!hl.cmThDdD!!l.cpm.cm")
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "dog.hAdDEEEaE!EEE!", "dg.hdD!!")
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and var!ojyJHellobrown world!iBLGfRPus caps.", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vr!jyJHllbrwn wrld!BLGfRPs cps.")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "aaaaAAAxkfHeZTldAHexample@example.comello,EIOUaepHelloABBBCCdDEEEE!", "xkfHZTldHxmpl@xmpl.cmll,pHllBBBCCdD!")
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "HellTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous.o,", "HllTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s.,")
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "worlefghijklmnopqrstuvwxyzt", "wrlfghjklmnpqrstvwxyzt")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "jummps", "jmmps")
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "quiefghijkulmnAEIOUaeiojyJiBLRGfRPopqpuick", "qfghjklmnjyJBLRGfRPpqpck")
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxy!zTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aar!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxy!zTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, r!s cps.ps.")
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "pun!t!onworld!iBLGfRPus,", "pn!t!nwrld!BLGfRPs,")
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "youexamplefghijlazzyog.klmnopquickexample@example.comTheyze@example.comThe", "yxmplfghjlzzyg.klmnpqckxmpl@xmpl.cmThyz@xmpl.cmTh")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, "HHe", "HH")
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "caps.ps.", "cps.ps.")
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "aaexamDEEE!", "xmD!")
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "aaaaAAAABBBnumb3t,!hoiHellon,ldd!liouqrs,CCCdddDEEEE!", "BBBnmb3t,!hHlln,ldd!lqrs,CCCdddD!")
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "foHello,worlaaaaAAdDEEEE!dd!iouq", "fHll,wrldD!dd!q")
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, "Th!s 1s @ str!ngl w!thg.? numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.1a2b34c4d5e6f7g8h9i10Hello,", "Th!s 1s @ str!ngl w!thg.? nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.12b34c4d56f7g8h910Hll,")
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "lworldd!azzyog.", "lwrldd!zzyg.")
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "Hello, how tare youexamplefghijlazzyog.klmnopquickexamplle@example.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpqckxmpll@xmpl.cmThyz@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "!!anThcehwayoubcdorl", "!!nThchwybcdrl")
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "todTh!s 1s @ str!ng at,!jyJJiBLGfRPoHellon, and var!ous caps.ay?og.h", "tdTh!s 1s @ str!ng t,!jyJJBLGfRPHlln, nd vr!s cps.y?g.h")
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "Hello, how tare youexamplefghijlazzyog.klmnopayoubcd\n\n\n\nefghijklmnopqrstuvwxyzle.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpybcd\n\n\n\nfghjklmnpqrstvwxyzl.cmThyz@xmpl.cmTh tdy?")
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "1xkfHeZTldAEIOUaeHelloa2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzz", "1xkfHZTldHll2b3c4d56f7g8h910jklmnpqrstvwxyzzz")
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "w", "w")
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "aaaaAAdDEEaaaaHEexample@example.comello,DEEEE!EEE!", "dDHxmpl@xmpl.cmll,D!!")
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "cpunctuaTh!s", "cpnctTh!s")
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "strtokday?jklmnoprstuvwxyzzztzzzzz!ng", "strtkdy?jklmnprstvwxyzzztzzzzz!ng")
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous cappun!t!onworld!iBLGfRPus,s.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cppn!t!nwrld!BLGfRPs,s.")
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "caps.worlefghijklmnopqrstuvwxyztareyoot!on,", "cps.wrlfghjklmnpqrstvwxyztryt!n,")
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "The quick tbrown AEEIayoubcd\n\n\n\nefghijklmnopqrstuvwxyzOUaeHdo.elHlofox jumps over the lazyog.", "Th qck tbrwn ybcd\n\n\n\nfghjklmnpqrstvwxyzHd.lHlfx jmps vr th lzyg.")
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "hHello,", "hHll,")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "jaaaaAAAAeBBBCCtoday?og.hCg.", "jBBBCCtdy?g.hCg.")
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "Th!s 1s @ str!ng w!th numb3Hello, how e you totokday?jklmnoprstuvwxyzzzzzzzzday?rs, punctuat,!oHellnumb3rs,on, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3Hll, hw  y ttkdy?jklmnprstvwxyzzzzzzzzdy?rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.")
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "The quick brown ox jumps over the  lazy dog.h", "Th qck brwn x jmps vr th  lzy dg.h")
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "tokday?jkxkfHeZTldAEIOUaeHlmnoprstuvxwxyzzzzzzzz", "tkdy?jkxkfHZTldHlmnprstvxwxyzzzzzzzz")
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "gefghredog.hday?", "gfghrdg.hdy?")
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "aaaaAAAAABBBCCCdddDElazzyaoog.EE!", "BBBCCCdddDlzzyg.!")
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "Hello,  hh  tare you tod?", "Hll,  hh  tr y td?")
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "dog.hoAEIOUaeHello worlaaaaAAdDEEEE!dd!iouqwuick", "dg.hHll wrldD!dd!qwck")
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "str!ngctuat,!oHellon,", "str!ngctt,!Hlln,")
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "xXyjcYzZwntare", "xXyjcYzZwntr")
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "The qexamplle@example.comuick brown foxw!!hy g", "Th qxmpll@xmpl.cmck brwn fxw!!hy g")
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "eThe", "Th")
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "caps.efghijklmnTh!szy", "cps.fghjklmnTh!szy")
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "aaexamDEE!", "xmD!")
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "trstuvwxHello world!yzzztzzzzz", "trstvwxHll wrld!yzzztzzzzz")
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "w!hthAEEIOUaeHelHlo", "w!hthHlHl")
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "qexamplle@example.comuick", "qxmpll@xmpl.cmck")
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
}
