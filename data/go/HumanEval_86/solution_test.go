package solution

import (
	"math"
	"testing"
)

var _ = math.Copysign

func check(t *testing.T, c int, s string, expected string) {
	t.Helper()
	result := AntiShuffle(s)
	if result != expected {
		t.Fatalf("case %d: got %q, expected %q", c, result, expected)
	}
}

func TestChunk0000(t *testing.T) {
	check(t, 0, "Hi", "Hi")
	if !t.Failed() { println("ok 0 HEP_OK_TOKEN") }
	check(t, 1, "hello", "ehllo")
	if !t.Failed() { println("ok 1 HEP_OK_TOKEN") }
	check(t, 2, "number", "bemnru")
	if !t.Failed() { println("ok 2 HEP_OK_TOKEN") }
	check(t, 3, "abcd", "abcd")
	if !t.Failed() { println("ok 3 HEP_OK_TOKEN") }
	check(t, 4, "Hello World!!!", "Hello !!!Wdlor")
	if !t.Failed() { println("ok 4 HEP_OK_TOKEN") }
	check(t, 5, "", "")
	if !t.Failed() { println("ok 5 HEP_OK_TOKEN") }
	check(t, 6, "Hi. My name is Mister Robot. How are you?", ".Hi My aemn is Meirst .Rboot How aer ?ouy")
	if !t.Failed() { println("ok 6 HEP_OK_TOKEN") }
	check(t, 7, "12345", "12345")
	if !t.Failed() { println("ok 7 HEP_OK_TOKEN") }
	check(t, 8, "\n\n123 456\n789\n", "\n\n123 \n\n456789")
	if !t.Failed() { println("ok 8 HEP_OK_TOKEN") }
	check(t, 9, "Mary had a little lamb", "Mary adh a eilltt ablm")
	if !t.Failed() { println("ok 9 HEP_OK_TOKEN") }
	check(t, 10, "Racecar", "Raaccer")
	if !t.Failed() { println("ok 10 HEP_OK_TOKEN") }
	check(t, 11, "!!!", "!!!")
	if !t.Failed() { println("ok 11 HEP_OK_TOKEN") }
	check(t, 12, "The quick brown fox jumps over the lazy dog.", "Teh cikqu bnorw fox jmpsu eorv eht alyz .dgo")
	if !t.Failed() { println("ok 12 HEP_OK_TOKEN") }
	check(t, 13, "This is a test.", "This is a .estt")
	if !t.Failed() { println("ok 13 HEP_OK_TOKEN") }
	check(t, 14, "1, 2, 3, testing!", ",1 ,2 ,3 !eginstt")
	if !t.Failed() { println("ok 14 HEP_OK_TOKEN") }
	check(t, 15, "Quick brown fox", "Qciku bnorw fox")
	if !t.Failed() { println("ok 15 HEP_OK_TOKEN") }
	check(t, 16, "The quick brown fox jumps over the lazy dog", "Teh cikqu bnorw fox jmpsu eorv eht alyz dgo")
	if !t.Failed() { println("ok 16 HEP_OK_TOKEN") }
	check(t, 17, "The quick brown fox jumps over thhe lazy dog", "Teh cikqu bnorw fox jmpsu eorv ehht alyz dgo")
	if !t.Failed() { println("ok 17 HEP_OK_TOKEN") }
	check(t, 18, "r", "r")
	if !t.Failed() { println("ok 18 HEP_OK_TOKEN") }
	check(t, 19, "Raccecar", "Raacccer")
	if !t.Failed() { println("ok 19 HEP_OK_TOKEN") }
	check(t, 20, "56\n789\n", "\n\n56789")
	if !t.Failed() { println("ok 20 HEP_OK_TOKEN") }
	check(t, 21, "The quicmk brown fox jumps over the lazy dog.", "Teh cikmqu bnorw fox jmpsu eorv eht alyz .dgo")
	if !t.Failed() { println("ok 21 HEP_OK_TOKEN") }
	check(t, 22, "lDQH", "DHQl")
	if !t.Failed() { println("ok 22 HEP_OK_TOKEN") }
	check(t, 23, "The quick brown fox jumps over the lag.", "Teh cikqu bnorw fox jmpsu eorv eht .agl")
	if !t.Failed() { println("ok 23 HEP_OK_TOKEN") }
	check(t, 24, "This is a test.r", "This is a .erstt")
	if !t.Failed() { println("ok 24 HEP_OK_TOKEN") }
	check(t, 25, "lThe quick brown fox jumps over thhe lazy dogDQH", "Tehl cikqu bnorw fox jmpsu eorv ehht alyz DHQdgo")
	if !t.Failed() { println("ok 25 HEP_OK_TOKEN") }
	check(t, 26, "This is a t.", "This is a .t")
	if !t.Failed() { println("ok 26 HEP_OK_TOKEN") }
	check(t, 27, "1, 2,1 3, testing!", ",1 ,12 ,3 !eginstt")
	if !t.Failed() { println("ok 27 HEP_OK_TOKEN") }
	check(t, 28, "1, 2, 31, testing!", ",1 ,2 ,13 !eginstt")
	if !t.Failed() { println("ok 28 HEP_OK_TOKEN") }
	check(t, 29, "This is a testt.r", "This is a .ersttt")
	if !t.Failed() { println("ok 29 HEP_OK_TOKEN") }
	check(t, 30, "1, 2, 31, Racecartesting!", ",1 ,2 ,13 !Raacceeginrstt")
	if !t.Failed() { println("ok 30 HEP_OK_TOKEN") }
	check(t, 31, "Quick bfrown fox", "Qciku bfnorw fox")
	if !t.Failed() { println("ok 31 HEP_OK_TOKEN") }
	check(t, 32, "!!1, 2,1 3, testing!!", "!!,1 ,12 ,3 !!eginstt")
	if !t.Failed() { println("ok 32 HEP_OK_TOKEN") }
	check(t, 33, "\n\n1232 456\n789\n", "\n\n1223 \n\n456789")
	if !t.Failed() { println("ok 33 HEP_OK_TOKEN") }
	check(t, 34, "1, 2, 31,t Racecartesting!", ",1 ,2 ,13t !Raacceeginrstt")
	if !t.Failed() { println("ok 34 HEP_OK_TOKEN") }
	check(t, 35, "Raceca", "Raacce")
	if !t.Failed() { println("ok 35 HEP_OK_TOKEN") }
	check(t, 36, "!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!", "!!,1 ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!eginstt")
	if !t.Failed() { println("ok 36 HEP_OK_TOKEN") }
	check(t, 37, "Raceca!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!", "!!,1Raacce ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!eginstt")
	if !t.Failed() { println("ok 37 HEP_OK_TOKEN") }
	check(t, 38, "The quick brown fox ju1, 2, 31, testing!mps over thhe lazy dog", "Teh cikqu bnorw fox ,1ju ,2 ,13 !egimnpsstt eorv ehht alyz dgo")
	if !t.Failed() { println("ok 38 HEP_OK_TOKEN") }
	check(t, 39, "Racc!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!car", "!!,1Racc ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!aceginrstt")
	if !t.Failed() { println("ok 39 HEP_OK_TOKEN") }
	check(t, 40, "The quick brown foxg jumps over the lazy mdog", "Teh cikqu bnorw fgox jmpsu eorv eht alyz dgmo")
	if !t.Failed() { println("ok 40 HEP_OK_TOKEN") }
	check(t, 41, "Quick blThe quic jumps over thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu jmpsu eorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 41 HEP_OK_TOKEN") }
	check(t, 42, "rr", "rr")
	if !t.Failed() { println("ok 42 HEP_OK_TOKEN") }
	check(t, 43, ",!!1, 2,1 3, testi1, 2, 3, testing!ng!!", "!!,,1 ,12 ,3 ,1eistt ,2 ,3 !!!egginnstt")
	if !t.Failed() { println("ok 43 HEP_OK_TOKEN") }
	check(t, 44, "The quic k brown fox jumps o ver theg.", "Teh ciqu k bnorw fox jmpsu o erv .eght")
	if !t.Failed() { println("ok 44 HEP_OK_TOKEN") }
	check(t, 45, "The quick brown foxRaceca!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!mps over the lazy dog.", "Teh cikqu bnorw !!,1Raaccefox ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!egimnpsstt eorv eht alyz .dgo")
	if !t.Failed() { println("ok 45 HEP_OK_TOKEN") }
	check(t, 46, "Raaccecar", "Raaacccer")
	if !t.Failed() { println("ok 46 HEP_OK_TOKEN") }
	check(t, 47, "RacThe quicmk brown fox jumps over the lazy dog.eca", "RTaceh cikmqu bnorw fox jmpsu eorv eht alyz .acdego")
	if !t.Failed() { println("ok 47 HEP_OK_TOKEN") }
	check(t, 48, "1, 2,1 3, teseting", ",1 ,12 ,3 eeginstt")
	if !t.Failed() { println("ok 48 HEP_OK_TOKEN") }
	check(t, 49, "tKYJ", "JKYt")
	if !t.Failed() { println("ok 49 HEP_OK_TOKEN") }
}

func TestChunk0001(t *testing.T) {
	check(t, 50, "!!1,1, 2, 3, testing! 2,1 The quick brown fox jumps over theRacThe quicmk brown fox jumps over the lazy dog.eca lag.3, testing!!", "!!,,11 ,2 ,3 !eginstt ,12 Teh cikqu bnorw fox jmpsu eorv RTaceehht cikmqu bnorw fox jmpsu eorv eht alyz .acdego ,.3agl !!eginstt")
	if !t.Failed() { println("ok 50 HEP_OK_TOKEN") }
	check(t, 51, "1, 2, 3, testi!!", ",1 ,2 ,3 !!eistt")
	if !t.Failed() { println("ok 51 HEP_OK_TOKEN") }
	check(t, 52, "Quick blThe quic jumps oiver thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu jmpsu eiorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 52 HEP_OK_TOKEN") }
	check(t, 53, "RacRecar", "RRaaccer")
	if !t.Failed() { println("ok 53 HEP_OK_TOKEN") }
	check(t, 54, "ThicQuick blThe quic jumps over thhe lazy dogDQHrown foxs is a tes.t.", "QTcchiiku Tbehl ciqu jmpsu eorv ehht alyz DHQdgnoorw fosx is a ..estt")
	if !t.Failed() { println("ok 54 HEP_OK_TOKEN") }
	check(t, 55, "Quick blThe quic jThe quick brown fox ju1, 2, 31, testing!mps over thhe lazy dogumps over thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu Tehj cikqu bnorw fox ,1ju ,2 ,13 !egimnpsstt eorv ehht alyz dgmopsu eorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 55 HEP_OK_TOKEN") }
	check(t, 56, "ThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.", "QTTcchiiku Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..estt")
	if !t.Failed() { println("ok 56 HEP_OK_TOKEN") }
	check(t, 57, "rrr", "rrr")
	if !t.Failed() { println("ok 57 HEP_OK_TOKEN") }
	check(t, 58, "The quick brown fox jumps over theazy dog.", "Teh cikqu bnorw fox jmpsu eorv aehtyz .dgo")
	if !t.Failed() { println("ok 58 HEP_OK_TOKEN") }
	check(t, 59, "3, teseting", ",3 eeginstt")
	if !t.Failed() { println("ok 59 HEP_OK_TOKEN") }
	check(t, 60, "cRecar", "Raccer")
	if !t.Failed() { println("ok 60 HEP_OK_TOKEN") }
	check(t, 61, "1, 2,1 3, tesetingQuick blThe quic jumps oiver thhe lazy dogDQHrown fox", ",1 ,12 ,3 Qceegiiknsttu Tbehl ciqu jmpsu eiorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 61 HEP_OK_TOKEN") }
	check(t, 62, "1, 2This is a testt. resting!", ",1 2This is a .esttt !eginrst")
	if !t.Failed() { println("ok 62 HEP_OK_TOKEN") }
	check(t, 63, "Racc!!1, 2,1 The quick brown cfox jumps over the lag.3, testing!!car", "!!,1Racc ,12 Teh cikqu bnorw cfox jmpsu eorv eht ,.3agl !!aceginrstt")
	if !t.Failed() { println("ok 63 HEP_OK_TOKEN") }
	check(t, 64, "Quick blThe quic cRecarjumps over thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu Raccejmprsu eorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 64 HEP_OK_TOKEN") }
	check(t, 65, "The quicmk brown foxRaccecar jRacecarumps over the lazy dog.", "Teh cikmqu bnorw Raaccceforx Raaccejmprsu eorv eht alyz .dgo")
	if !t.Failed() { println("ok 65 HEP_OK_TOKEN") }
	check(t, 66, "\n\n5123 456\n789\n", "\n\n1235 \n\n456789")
	if !t.Failed() { println("ok 66 HEP_OK_TOKEN") }
	check(t, 67, "ThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.cRecar", "QTTcchiiku Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..Racceerstt")
	if !t.Failed() { println("ok 67 HEP_OK_TOKEN") }
	check(t, 68, "The quick brown fox1, 2,1 he lazy dog.", "Teh cikqu bnorw ,1fox ,12 eh alyz .dgo")
	if !t.Failed() { println("ok 68 HEP_OK_TOKEN") }
	check(t, 69, "rrrThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.", "QTTcchiikrrru Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..estt")
	if !t.Failed() { println("ok 69 HEP_OK_TOKEN") }
	check(t, 70, "Racercar", "Raaccerr")
	if !t.Failed() { println("ok 70 HEP_OK_TOKEN") }
	check(t, 71, "Quick broThe quick brown fox jumps over thhe lazy dogwn fox", "Qciku Tbehor cikqu bnorw fox jmpsu eorv ehht alyz dgnow fox")
	if !t.Failed() { println("ok 71 HEP_OK_TOKEN") }
	check(t, 72, "1, 2,1 3r, testing!", ",1 ,12 ,3r !eginstt")
	if !t.Failed() { println("ok 72 HEP_OK_TOKEN") }
	check(t, 73, "Quick blTheRaaccecar quic cRecarjumps over thhe lazy dogDQHro1, 2, 31,t Racecartesting!wn fox", "Qciku RTaaabccceehlr ciqu Raccejmprsu eorv ehht alyz ,1DHQdgoor ,2 ,13t !Raacceeginnrsttw fox")
	if !t.Failed() { println("ok 73 HEP_OK_TOKEN") }
	check(t, 74, "!!Raceca1, 2,1 3, testing!!", "!!,1Raacce ,12 ,3 !!eginstt")
	if !t.Failed() { println("ok 74 HEP_OK_TOKEN") }
	check(t, 75, "!!1, g2,1 3,n testi ng!!", "!!,1 ,12g ,3n eistt !!gn")
	if !t.Failed() { println("ok 75 HEP_OK_TOKEN") }
	check(t, 76, "1, 2,1 3, tesetingQuick blThe quQuick blThe quic cRecarjumps over thhe lazy dogDQHrown foxic jumps oiver thhe lazy dogDQHrown fox", ",1 ,12 ,3 Qceegiiknsttu Tbehl Qcikquu Tbehl ciqu Raccejmprsu eorv ehht alyz DHQdgnoorw cfiox jmpsu eiorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 76 HEP_OK_TOKEN") }
	check(t, 77, "1, 2,1 3r, testingThe quick brown fox1, 2,1 he lazy !", ",1 ,12 ,3r Teeghinstt cikqu bnorw ,1fox ,12 eh alyz !")
	if !t.Failed() { println("ok 77 HEP_OK_TOKEN") }
	check(t, 78, "rrQuick bfrown fox", "Qcikrru bfnorw fox")
	if !t.Failed() { println("ok 78 HEP_OK_TOKEN") }
	check(t, 79, "!!1,1, 2, 3, testing! 2,1 The quick brownR fox jumps over theRacThe quicmk brown fox jumps over the lazy dog.eca lag.3, testing!!", "!!,,11 ,2 ,3 !eginstt ,12 Teh cikqu Rbnorw fox jmpsu eorv RTaceehht cikmqu bnorw fox jmpsu eorv eht alyz .acdego ,.3agl !!eginstt")
	if !t.Failed() { println("ok 79 HEP_OK_TOKEN") }
	check(t, 80, "Raceca!!1, 2,1 The quick brown fox jumps over the lag.c3, testing!!", "!!,1Raacce ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3acgl !!eginstt")
	if !t.Failed() { println("ok 80 HEP_OK_TOKEN") }
	check(t, 81, "lDQHH", "DHHQl")
	if !t.Failed() { println("ok 81 HEP_OK_TOKEN") }
	check(t, 82, "1, 2,1 3, tesetingQuick blThe quic jumpsrrQuick bfrown fox oiver thhe lazy dtKYJogDQHrown fox", ",1 ,12 ,3 Qceegiiknsttu Tbehl ciqu Qcijkmprrsuu bfnorw fox eiorv ehht alyz DHJKQYdgnoortw fox")
	if !t.Failed() { println("ok 82 HEP_OK_TOKEN") }
	check(t, 83, "3455", "3455")
	if !t.Failed() { println("ok 83 HEP_OK_TOKEN") }
	check(t, 84, "Quiick blThe quic jRacecarumps oiver thhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmprsu eiorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 84 HEP_OK_TOKEN") }
	check(t, 85, ",!!1, 2,11, 2,1 3r, testingThe quick brown fox1, 2,1 he lazy ! 3, testi1, 2, 3, testing!ng!!", "!!,,1 ,,112 ,12 ,3r Teeghinstt cikqu bnorw ,1fox ,12 eh alyz ! ,3 ,1eistt ,2 ,3 !!!egginnstt")
	if !t.Failed() { println("ok 85 HEP_OK_TOKEN") }
	check(t, 86, "Quiick blThe quic jRacecarumps oive1, 2,1 3r, testing!r thhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmprsu ,1eiov ,12 ,3r !eginrstt ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 86 HEP_OK_TOKEN") }
	check(t, 87, "QuRacecaick blThe quic jumps oiver thhe lazy dogDQHfox", "QRaaccceiku Tbehl ciqu jmpsu eiorv ehht alyz DHQdfgoox")
	if !t.Failed() { println("ok 87 HEP_OK_TOKEN") }
	check(t, 88, "Quiick blThe quic jRacecarumpos oiver thhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmoprsu eiorv ehht alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 88 HEP_OK_TOKEN") }
	check(t, 89, "The quick brown f1, 2,1 3, tesetingox jumps oveer theazy dog.", "Teh cikqu bnorw ,1f ,12 ,3 eeginosttx jmpsu eeorv aehtyz .dgo")
	if !t.Failed() { println("ok 89 HEP_OK_TOKEN") }
	check(t, 90, "The quic k brown fox jurrrThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.mps o pver theg.", "Teh ciqu k bnorw fox QTTcchiijkrrruu Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..empsstt o eprv .eght")
	if !t.Failed() { println("ok 90 HEP_OK_TOKEN") }
	check(t, 91, "Quick bro wn fox", "Qciku bor nw fox")
	if !t.Failed() { println("ok 91 HEP_OK_TOKEN") }
	check(t, 92, "1, 12RacThe quicmk brown fox jumps over the lazy dog.eca,1 3, ntes1eting", ",1 12RTaceh cikmqu bnorw fox jmpsu eorv eht alyz ,.1acdego ,3 1eeginnstt")
	if !t.Failed() { println("ok 92 HEP_OK_TOKEN") }
	check(t, 93, "Quiick blThe quic jRacecarumpos oiver othhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmoprsu eiorv ehhot alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 93 HEP_OK_TOKEN") }
	check(t, 94, "The quic k brown fox sjumps o ver theg.", "Teh ciqu k bnorw fox jmpssu o erv .eght")
	if !t.Failed() { println("ok 94 HEP_OK_TOKEN") }
	check(t, 95, "ThiTcQuick blThe quic jumps over thhe laczuy dogDQHrown foxs is a tes.t.cRecar", "QTTcchiiku Tbehl ciqu jmpsu eorv ehht acluyz DHQdgnoorw fosx is a ..Racceerstt")
	if !t.Failed() { println("ok 95 HEP_OK_TOKEN") }
	check(t, 96, "The quick brown fox jumps overRaceca!!1, 2,1 The quick brown fox jumps over the lag.c3, testing!! thhe lazy dog", "Teh cikqu bnorw fox jmpsu !!,1Raacceeorv ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3acgl !!eginstt ehht alyz dgo")
	if !t.Failed() { println("ok 96 HEP_OK_TOKEN") }
	check(t, 97, "Quiick blThe quic jRacecarumpoothhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raacceehhjmooprtu alyz DHQdgnoorw fox")
	if !t.Failed() { println("ok 97 HEP_OK_TOKEN") }
	check(t, 98, "1, 2,1 thhe l56\n789\n dogDQHrown fox", ",1 ,12 ehht \n\n56789l DHQdgnoorw fox")
	if !t.Failed() { println("ok 98 HEP_OK_TOKEN") }
	check(t, 99, "1, 2, 31,t Rac!!1,1, 2, 3, testing! 2,1 The quick brown fox jumps over theRacThe quicmk brown fox jumps over the lazy dog.eca lag.3, testing!!ecartesting!", ",1 ,2 ,13t !!,,11Rac ,2 ,3 !eginstt ,12 Teh cikqu bnorw fox jmpsu eorv RTaceehht cikmqu bnorw fox jmpsu eorv eht alyz .acdego ,.3agl !!!aceeeggiinnrsstttt")
	if !t.Failed() { println("ok 99 HEP_OK_TOKEN") }
}

func TestChunk0002(t *testing.T) {
	check(t, 100, "The quick brown fox jlag.", "Teh cikqu bnorw fox .agjl")
	if !t.Failed() { println("ok 100 HEP_OK_TOKEN") }
	check(t, 101, "QuRacecaiThe quicmk brown foxRaccecar jRacecarumps over the lazy dog.ckl blThe quic j!!1, 2,1 3, testing!!umps oiver thhe lazy dog DQHfox", "QRTaacceehiu cikmqu bnorw Raaccceforx Raaccejmprsu eorv eht alyz .cdgklo Tbehl ciqu !!,1j ,12 ,3 !!egimnpssttu eiorv ehht alyz dgo DHQfox")
	if !t.Failed() { println("ok 101 HEP_OK_TOKEN") }
	check(t, 102, "rrQuick bfrown QuRacecaick blThe quic jumps oiver thhe lazy dogDQHfoxfox", "Qcikrru bfnorw QRaaccceiku Tbehl ciqu jmpsu eiorv ehht alyz DHQdffgoooxx")
	if !t.Failed() { println("ok 102 HEP_OK_TOKEN") }
	check(t, 103, "1, 2, 31, RacecartestinrrrThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.g!", ",1 ,2 ,13 QRTTaacccceehiiiknrrrrsttu Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a !..egstt")
	if !t.Failed() { println("ok 103 HEP_OK_TOKEN") }
	check(t, 104, "Quick broThe quick brown fox jumps rover thhe lazy dogwn fox", "Qciku Tbehor cikqu bnorw fox jmpsu eorrv ehht alyz dgnow fox")
	if !t.Failed() { println("ok 104 HEP_OK_TOKEN") }
	check(t, 105, "Raccecacr", "Raaccccer")
	if !t.Failed() { println("ok 105 HEP_OK_TOKEN") }
	check(t, 106, "RaRacc!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!carc", "!!,1RRaacc ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!acceginrstt")
	if !t.Failed() { println("ok 106 HEP_OK_TOKEN") }
	check(t, 107, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 107 HEP_OK_TOKEN") }
	check(t, 108, "abbcccddddeeeeeffffff", "abbcccddddeeeeeffffff")
	if !t.Failed() { println("ok 108 HEP_OK_TOKEN") }
	check(t, 109, " \t\n\f\r\vA B C   D E F     G H I      ", " \t\n\v\f\rA B C   D E F     G H I      ")
	if !t.Failed() { println("ok 109 HEP_OK_TOKEN") }
	check(t, 110, "I love python programming. It is so cool!", "I elov hnopty .aggimmnoprr It is os !cloo")
	if !t.Failed() { println("ok 110 HEP_OK_TOKEN") }
	check(t, 111, "My password is a secret. Please do not tell anyone.", "My adoprssw is a .ceerst Paeels do not ellt .aennoy")
	if !t.Failed() { println("ok 111 HEP_OK_TOKEN") }
	check(t, 112, "The quick brown fox, jumps over the lazy dog.", "Teh cikqu bnorw ,fox jmpsu eorv eht alyz .dgo")
	if !t.Failed() { println("ok 112 HEP_OK_TOKEN") }
	check(t, 113, "Python is an interpreted, high-level, general-purpose programming language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 113 HEP_OK_TOKEN") }
	check(t, 114, "In computer science, garbage collection is a form of automatic memory management.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 114 HEP_OK_TOKEN") }
	check(t, 115, "aabbcceeddffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz", "aabbccddeeffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz")
	if !t.Failed() { println("ok 115 HEP_OK_TOKEN") }
	check(t, 116, "AbCdEfGhIjKlMnOpQrStUvWxYz", "ACEGIKMOQSUWYbdfhjlnprtvxz")
	if !t.Failed() { println("ok 116 HEP_OK_TOKEN") }
	check(t, 117, "over", "eorv")
	if !t.Failed() { println("ok 117 HEP_OK_TOKEN") }
	check(t, 118, "o", "o")
	if !t.Failed() { println("ok 118 HEP_OK_TOKEN") }
	check(t, 119, "abcbcccdddcollectiondeeeeeffffff", "abbccccccddddeeeeeeffffffillnoot")
	if !t.Failed() { println("ok 119 HEP_OK_TOKEN") }
	check(t, 120, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKA", "abcdefghijklmnopqrstuvwxyz AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 120 HEP_OK_TOKEN") }
	check(t, 121, "The  quick brown fox, jumps over th", "Teh  cikqu bnorw ,fox jmpsu eorv ht")
	if !t.Failed() { println("ok 121 HEP_OK_TOKEN") }
	check(t, 122, "It", "It")
	if !t.Failed() { println("ok 122 HEP_OK_TOKEN") }
	check(t, 123, "tell", "ellt")
	if !t.Failed() { println("ok 123 HEP_OK_TOKEN") }
	check(t, 124, "A", "A")
	if !t.Failed() { println("ok 124 HEP_OK_TOKEN") }
	check(t, 125, "theabcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "abcdeefghhijklmnopqrsttuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 125 HEP_OK_TOKEN") }
	check(t, 126, "C", "C")
	if !t.Failed() { println("ok 126 HEP_OK_TOKEN") }
	check(t, 127, "In computer sciequicknce, garbage collection is a form of automatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 127 HEP_OK_TOKEN") }
	check(t, 128, "noont", "nnoot")
	if !t.Failed() { println("ok 128 HEP_OK_TOKEN") }
	check(t, 129, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPOMNMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 129 HEP_OK_TOKEN") }
	check(t, 130, "AbCdEfGhIjKlMnKOpQrStUvWxYz", "ACEGIKKMOQSUWYbdfhjlnprtvxz")
	if !t.Failed() { println("ok 130 HEP_OK_TOKEN") }
	check(t, 131, "high-level,", ",-eeghhillv")
	if !t.Failed() { println("ok 131 HEP_OK_TOKEN") }
	check(t, 132, "sciequicknce,", ",ccceeiiknqsu")
	if !t.Failed() { println("ok 132 HEP_OK_TOKEN") }
	check(t, 133, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIKMOQSSTUUVWWXYYZbdfhjlnprtvxz")
	if !t.Failed() { println("ok 133 HEP_OK_TOKEN") }
	check(t, 134, "passsword", "adoprsssw")
	if !t.Failed() { println("ok 134 HEP_OK_TOKEN") }
	check(t, 135, "noontt", "nnoott")
	if !t.Failed() { println("ok 135 HEP_OK_TOKEN") }
	check(t, 136, "BcBlR", "BBRcl")
	if !t.Failed() { println("ok 136 HEP_OK_TOKEN") }
	check(t, 137, "TheG", "GTeh")
	if !t.Failed() { println("ok 137 HEP_OK_TOKEN") }
	check(t, 138, "sciequoficknce,", ",ccceefiiknoqsu")
	if !t.Failed() { println("ok 138 HEP_OK_TOKEN") }
	check(t, 139, "abbcccddddeeBcBlReeeffffff", "BBRabbccccddddeeeeeffffffl")
	if !t.Failed() { println("ok 139 HEP_OK_TOKEN") }
	check(t, 140, "In computer science, garbage coquickmanagement.", "In cemoprtu ,cceeins aabeggr .aacceegikmmnnoqtu")
	if !t.Failed() { println("ok 140 HEP_OK_TOKEN") }
	check(t, 141, "Cjumps", "Cjmpsu")
	if !t.Failed() { println("ok 141 HEP_OK_TOKEN") }
	check(t, 142, "AbCdEfGhIjKlMnKOpQrStUTheGvWxYz", "ACEGGIKKMOQSTUWYbdefhhjlnprtvxz")
	if !t.Failed() { println("ok 142 HEP_OK_TOKEN") }
	check(t, 143, "ThejumpsG", "GTehjmpsu")
	if !t.Failed() { println("ok 143 HEP_OK_TOKEN") }
	check(t, 144, "so", "os")
	if !t.Failed() { println("ok 144 HEP_OK_TOKEN") }
	check(t, 145, "CjumpsC", "CCjmpsu")
	if !t.Failed() { println("ok 145 HEP_OK_TOKEN") }
	check(t, 146, "is", "is")
	if !t.Failed() { println("ok 146 HEP_OK_TOKEN") }
	check(t, 147, "th", "ht")
	if !t.Failed() { println("ok 147 HEP_OK_TOKEN") }
	check(t, 148, "coquickmanagement.", ".aacceegikmmnnoqtu")
	if !t.Failed() { println("ok 148 HEP_OK_TOKEN") }
	check(t, 149, "language.", ".aaegglnu")
	if !t.Failed() { println("ok 149 HEP_OK_TOKEN") }
}

func TestChunk0003(t *testing.T) {
	check(t, 150, "noonntt", "nnnoott")
	if !t.Failed() { println("ok 150 HEP_OK_TOKEN") }
	check(t, 151, "noontIt", "Innoott")
	if !t.Failed() { println("ok 151 HEP_OK_TOKEN") }
	check(t, 152, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSAbCdEfGhIjKlMIn computer science, garbage collection is a form of automatic memory management.nOpQrStUvWxYzIHGFEsciequoficknce,DCBA", "abcdefghijklmnopqrstuvwxyz ACEGIIKMSTUVWXYZbdfhjln cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory ,.ABCDEFGHIOQSUWYaaccceeeefgiikmmnnnnopqrsttuvxz")
	if !t.Failed() { println("ok 152 HEP_OK_TOKEN") }
	check(t, 153, "In computer science, garbthage collection is a form of autoHmatic memorIy management.", "In cemoprtu ,cceeins aabegghrt cceillnoot is a fmor fo Haacimottu Iemmory .aaeegmmnnt")
	if !t.Failed() { println("ok 153 HEP_OK_TOKEN") }
	check(t, 154, " \t\nG H I      ", " \t\nG H I      ")
	if !t.Failed() { println("ok 154 HEP_OK_TOKEN") }
	check(t, 155, "abcdefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKA", "abcdefghijklmnopqrstuvwxyz AKLMNOPQRSTUVWXYZan")
	if !t.Failed() { println("ok 155 HEP_OK_TOKEN") }
	check(t, 156, "noonPython is an integramming language.ntt", "Phnnnoooty is an aeggiimmnnrt .aaegglnnttu")
	if !t.Failed() { println("ok 156 HEP_OK_TOKEN") }
	check(t, 157, "sciequicthknce,", ",ccceehiiknqstu")
	if !t.Failed() { println("ok 157 HEP_OK_TOKEN") }
	check(t, 158, "I", "I")
	if !t.Failed() { println("ok 158 HEP_OK_TOKEN") }
	check(t, 159, "garbage", "aabeggr")
	if !t.Failed() { println("ok 159 HEP_OK_TOKEN") }
	check(t, 160, "h", "h")
	if !t.Failed() { println("ok 160 HEP_OK_TOKEN") }
	check(t, 161, "In c omputer sciequicknce, garbage collection is a form of automatic memory management.", "In c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 161 HEP_OK_TOKEN") }
	check(t, 162, "abcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnprtvxz")
	if !t.Failed() { println("ok 162 HEP_OK_TOKEN") }
	check(t, 163, "ZYXWVUTSRQPONMLKA", "AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 163 HEP_OK_TOKEN") }
	check(t, 164, "CjumpsCC", "CCCjmpsu")
	if !t.Failed() { println("ok 164 HEP_OK_TOKEN") }
	check(t, 165, "sciequicthknce,abbcccddddeeBcBlReeeffffff", ",BBRabbcccccccddddeeeeeeeffffffhiiklnqstu")
	if !t.Failed() { println("ok 165 HEP_OK_TOKEN") }
	check(t, 166, "oo", "oo")
	if !t.Failed() { println("ok 166 HEP_OK_TOKEN") }
	check(t, 167, "My password is a secret. Please do not atell anyone.", "My adoprssw is a .ceerst Paeels do not aellt .aennoy")
	if !t.Failed() { println("ok 167 HEP_OK_TOKEN") }
	check(t, 168, "ThhejumpsG", "GTehhjmpsu")
	if !t.Failed() { println("ok 168 HEP_OK_TOKEN") }
	check(t, 169, "X", "X")
	if !t.Failed() { println("ok 169 HEP_OK_TOKEN") }
	check(t, 170, "AbCdEfGhIjKlrMnKOpQrStUvWxYz", "ACEGIKKMOQSUWYbdfhjlnprrtvxz")
	if !t.Failed() { println("ok 170 HEP_OK_TOKEN") }
	check(t, 171, "passswPythonord", "Padhnooprssstwy")
	if !t.Failed() { println("ok 171 HEP_OK_TOKEN") }
	check(t, 172, " \t\nG TheH I      ", " \t\nG HTeh I      ")
	if !t.Failed() { println("ok 172 HEP_OK_TOKEN") }
	check(t, 173, "abcdefghijklmnopqrstuvwxyz isAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnprstvxz")
	if !t.Failed() { println("ok 173 HEP_OK_TOKEN") }
	check(t, 174, "XIn c omputer sciequicknce, garbage collction is a form .of automatic memory management.", "IXn c emoprtu ,ccceeiiknqsu aabeggr ccillnoot is a fmor .fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 174 HEP_OK_TOKEN") }
	check(t, 175, "CjDs", "CDjs")
	if !t.Failed() { println("ok 175 HEP_OK_TOKEN") }
	check(t, 176, "passs \t\n\f\r\vA B C   D E F     G H I      ythonord", "apsss \t\n\v\f\rA B C   D E F     G H I      dhnoorty")
	if !t.Failed() { println("ok 176 HEP_OK_TOKEN") }
	check(t, 177, "garbhage", "aabegghr")
	if !t.Failed() { println("ok 177 HEP_OK_TOKEN") }
	check(t, 178, "passs \t\n\fZYXWVUTSRQPONMLKA\r\vA B C   D E F     G H I      ythonord", "apsss \t\n\v\f\rAAKLMNOPQRSTUVWXYZ B C   D E F     G H I      dhnoorty")
	if !t.Failed() { println("ok 178 HEP_OK_TOKEN") }
	check(t, 179, "abcdefghijklmnopqrstvwxyz ZYXaabcdefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKAnWVUTSRQPONMLKA", "abcdefghijklmnopqrstvwxyz XYZaabcdefghijklmnopqrstuvwxyz AAKKLLMMNNOOPPQQRRSSTTUUVVWWXYZann")
	if !t.Failed() { println("ok 179 HEP_OK_TOKEN") }
	check(t, 180, "AbCdEfGhIjKlMKnOpQrStUvWxYz", "ACEGIKKMOQSUWYbdfhjlnprtvxz")
	if !t.Failed() { println("ok 180 HEP_OK_TOKEN") }
	check(t, 181, "The quick brown fox, jumps over the lazy do.", "Teh cikqu bnorw ,fox jmpsu eorv eht alyz .do")
	if !t.Failed() { println("ok 181 HEP_OK_TOKEN") }
	check(t, 182, "abcdefghijklmnopqrstvwxyz", "abcdefghijklmnopqrstvwxyz")
	if !t.Failed() { println("ok 182 HEP_OK_TOKEN") }
	check(t, 183, "Python", "Phnoty")
	if !t.Failed() { println("ok 183 HEP_OK_TOKEN") }
	check(t, 184, "In", "In")
	if !t.Failed() { println("ok 184 HEP_OK_TOKEN") }
	check(t, 185, "dog.", ".dgo")
	if !t.Failed() { println("ok 185 HEP_OK_TOKEN") }
	check(t, 186, "CjumpsCsciequicthknce,abbcccddddeeBcBlReeeffffffC", ",BBCCCRabbcccccccddddeeeeeeeffffffhiijklmnpqsstuu")
	if !t.Failed() { println("ok 186 HEP_OK_TOKEN") }
	check(t, 187, "sciequicknce,science,", ",,ccccceeeeiiiknnqssu")
	if !t.Failed() { println("ok 187 HEP_OK_TOKEN") }
	check(t, 188, "ZYXWVUTSRQPOMNMLKJIHGFEDCBA", "ABCDEFGHIJKLMMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 188 HEP_OK_TOKEN") }
	check(t, 189, "computer", "cemoprtu")
	if !t.Failed() { println("ok 189 HEP_OK_TOKEN") }
	check(t, 190, "a", "a")
	if !t.Failed() { println("ok 190 HEP_OK_TOKEN") }
	check(t, 191, "general-purpose", "-aeeeglnopprrsu")
	if !t.Failed() { println("ok 191 HEP_OK_TOKEN") }
	check(t, 192, "BcfoBrmBlR", "BBBRcflmor")
	if !t.Failed() { println("ok 192 HEP_OK_TOKEN") }
	check(t, 193, "Please", "Paeels")
	if !t.Failed() { println("ok 193 HEP_OK_TOKEN") }
	check(t, 194, "abcdTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "AABCCDEEFGGHIIKMOQSSTUWYabbcddfhjlnprtvxz")
	if !t.Failed() { println("ok 194 HEP_OK_TOKEN") }
	check(t, 195, "garbhainterpreted,ge", ",aabdeeeegghinprrrtt")
	if !t.Failed() { println("ok 195 HEP_OK_TOKEN") }
	check(t, 196, "hythonord", "dhhnoorty")
	if !t.Failed() { println("ok 196 HEP_OK_TOKEN") }
	check(t, 197, "abcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 197 HEP_OK_TOKEN") }
	check(t, 198, "abbacccddddeeBcBlReeeffffff", "BBRaabbccccddddeeeeeffffffl")
	if !t.Failed() { println("ok 198 HEP_OK_TOKEN") }
	check(t, 199, "garbhag", "aabgghr")
	if !t.Failed() { println("ok 199 HEP_OK_TOKEN") }
}

func TestChunk0004(t *testing.T) {
	check(t, 200, "CjjD", "CDjj")
	if !t.Failed() { println("ok 200 HEP_OK_TOKEN") }
	check(t, 201, "noonPython", "Phnnnoooty")
	if !t.Failed() { println("ok 201 HEP_OK_TOKEN") }
	check(t, 202, "sciequicthsknce,", ",ccceehiiknqsstu")
	if !t.Failed() { println("ok 202 HEP_OK_TOKEN") }
	check(t, 203, "In computer sciequicknce, garbage collection is a form of aThe  quick brown fox, jumps over thutomatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo Taeh  cikqu bnorw ,fox jmpsu eorv achimotttu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 203 HEP_OK_TOKEN") }
	check(t, 204, "TheGabcdTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "AABCCDEEFGGGHIIKMOQSSTTUWYabbcddefhhjlnprtvxz")
	if !t.Failed() { println("ok 204 HEP_OK_TOKEN") }
	check(t, 205, "In computer sciequicknce, garbage collectin is a form oThef automatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 205 HEP_OK_TOKEN") }
	check(t, 206, "ZYXWVUTSRQPODCBA", "ABCDOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 206 HEP_OK_TOKEN") }
	check(t, 207, "In computer science, garbage collection is a forma of automatic memory management.", "In cemoprtu ,cceeins aabeggr cceillnoot is a afmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 207 HEP_OK_TOKEN") }
	check(t, 208, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnpprstvxz")
	if !t.Failed() { println("ok 208 HEP_OK_TOKEN") }
	check(t, 209, "passs \t\n\f\r\vA B C   D E F     G H I      y", "apsss \t\n\v\f\rA B C   D E F     G H I      y")
	if !t.Failed() { println("ok 209 HEP_OK_TOKEN") }
	check(t, 210, "generpurpose", "eeegnopprrsu")
	if !t.Failed() { println("ok 210 HEP_OK_TOKEN") }
	check(t, 211, "jumps", "jmpsu")
	if !t.Failed() { println("ok 211 HEP_OK_TOKEN") }
	check(t, 212, "noonPython  is an integramming language.ntt", "Phnnnoooty  is an aeggiimmnnrt .aaegglnnttu")
	if !t.Failed() { println("ok 212 HEP_OK_TOKEN") }
	check(t, 213, "ZYXWVUTSRCjumpsCQPODCBA", "ABCCCDOPQRSTUVWXYZjmpsu")
	if !t.Failed() { println("ok 213 HEP_OK_TOKEN") }
	check(t, 214, "AbCdEfGhIjKlMnKOpQrStUThehGvWxsoYz", "ACEGGIKKMOQSTUWYbdefhhhjlnoprstvxz")
	if !t.Failed() { println("ok 214 HEP_OK_TOKEN") }
	check(t, 215, "abbbcccddddeeBcBlReeeffffff", "BBRabbbccccddddeeeeeffffffl")
	if !t.Failed() { println("ok 215 HEP_OK_TOKEN") }
	check(t, 216, "D", "D")
	if !t.Failed() { println("ok 216 HEP_OK_TOKEN") }
	check(t, 217, "c", "c")
	if !t.Failed() { println("ok 217 HEP_OK_TOKEN") }
	check(t, 218, " \tH\nG H I      ", " \t\nGH H I      ")
	if !t.Failed() { println("ok 218 HEP_OK_TOKEN") }
	check(t, 219, "AbCdEfGhIjKlMnOpQrSofxYz", "ACEGIKMOQSYbdffhjlnoprxz")
	if !t.Failed() { println("ok 219 HEP_OK_TOKEN") }
	check(t, 220, ".of", ".fo")
	if !t.Failed() { println("ok 220 HEP_OK_TOKEN") }
	check(t, 221, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 221 HEP_OK_TOKEN") }
	check(t, 222, "ZYXInXWVURTSRQPONMLKA", "AIKLMNOPQRRSTUVWXXYZn")
	if !t.Failed() { println("ok 222 HEP_OK_TOKEN") }
	check(t, 223, "The  quick brown fox, jumpsZYXWVUTSRQPONMLKJIHGFEDCBA over th", "Teh  cikqu bnorw ,fox ABCDEFGHIJKLMNOPQRSTUVWXYZjmpsu eorv ht")
	if !t.Failed() { println("ok 223 HEP_OK_TOKEN") }
	check(t, 224, "ttt", "ttt")
	if !t.Failed() { println("ok 224 HEP_OK_TOKEN") }
	check(t, 225, " \tH\nG   ", " \t\nGH   ")
	if !t.Failed() { println("ok 225 HEP_OK_TOKEN") }
	check(t, 226, "Cjum.ofps", ".Cfjmopsu")
	if !t.Failed() { println("ok 226 HEP_OK_TOKEN") }
	check(t, 227, "integramming", "aeggiimmnnrt")
	if !t.Failed() { println("ok 227 HEP_OK_TOKEN") }
	check(t, 228, "science,", ",cceeins")
	if !t.Failed() { println("ok 228 HEP_OK_TOKEN") }
	check(t, 229, "quicknoont", "ciknnooqtu")
	if !t.Failed() { println("ok 229 HEP_OK_TOKEN") }
	check(t, 230, "management.", ".aaeegmmnnt")
	if !t.Failed() { println("ok 230 HEP_OK_TOKEN") }
	check(t, 231, "noonPython  is an integramming language.theabcdefgklmnopqrstuvwxyzt", "Phnnnoooty  is an aeggiimmnnrt .aaabcdeeefggghkllmnnopqrstttuuvwxyz")
	if !t.Failed() { println("ok 231 HEP_OK_TOKEN") }
	check(t, 232, "garbhainterpreted,geD", ",Daabdeeeegghinprrrtt")
	if !t.Failed() { println("ok 232 HEP_OK_TOKEN") }
	check(t, 233, "collectin", "cceillnot")
	if !t.Failed() { println("ok 233 HEP_OK_TOKEN") }
	check(t, 234, "ythDonord", "Ddhnoorty")
	if !t.Failed() { println("ok 234 HEP_OK_TOKEN") }
	check(t, 235, "I love python programming. It is so cootheabcdefghijklmnopqrstuvwxyzl!", "I elov hnopty .aggimmnoprr It is os !abccdeefghhijkllmnooopqrsttuvwxyz")
	if !t.Failed() { println("ok 235 HEP_OK_TOKEN") }
	check(t, 236, "garmanagement.bage", ".aaaabeeegggmmnnrt")
	if !t.Failed() { println("ok 236 HEP_OK_TOKEN") }
	check(t, 237, "ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 237 HEP_OK_TOKEN") }
	check(t, 238, "EDjxcgDxv", "DDEcgjvxx")
	if !t.Failed() { println("ok 238 HEP_OK_TOKEN") }
	check(t, 239, "lKpksrfI", "IKfklprs")
	if !t.Failed() { println("ok 239 HEP_OK_TOKEN") }
	check(t, 240, "garbhoThefainterpreted,ge", ",Taabdeeeeefgghhinoprrrtt")
	if !t.Failed() { println("ok 240 HEP_OK_TOKEN") }
	check(t, 241, "BBcBlR", "BBBRcl")
	if !t.Failed() { println("ok 241 HEP_OK_TOKEN") }
	check(t, 242, "pas ss \t\n\f\r\vA B C   D E F     G H I      y", "aps ss \t\n\v\f\rA B C   D E F     G H I      y")
	if !t.Failed() { println("ok 242 HEP_OK_TOKEN") }
	check(t, 243, "omputer", "emoprtu")
	if !t.Failed() { println("ok 243 HEP_OK_TOKEN") }
	check(t, 244, "not", "not")
	if !t.Failed() { println("ok 244 HEP_OK_TOKEN") }
	check(t, 245, "oThoef", "Tefhoo")
	if !t.Failed() { println("ok 245 HEP_OK_TOKEN") }
	check(t, 246, "In coomputer science, garbage coquickmanagement.", "In cemooprtu ,cceeins aabeggr .aacceegikmmnnoqtu")
	if !t.Failed() { println("ok 246 HEP_OK_TOKEN") }
	check(t, 247, "noocoomputernPython", "Pcehmnnnoooooprttuy")
	if !t.Failed() { println("ok 247 HEP_OK_TOKEN") }
	check(t, 248, "passswPythonordMy password is a secret. Please do not tell anyone.", "MPadhnooprssstwyy adoprssw is a .ceerst Paeels do not ellt .aennoy")
	if !t.Failed() { println("ok 248 HEP_OK_TOKEN") }
	check(t, 249, "passswordlanguage.", ".aaadegglnoprsssuw")
	if !t.Failed() { println("ok 249 HEP_OK_TOKEN") }
}

func TestChunk0005(t *testing.T) {
	check(t, 250, "passs \t\n\f\r\vA B C   D \vE F     G H I       ythonord", "apsss \t\n\v\f\rA B C   D \vE F     G H I       dhnoorty")
	if !t.Failed() { println("ok 250 HEP_OK_TOKEN") }
	check(t, 251, "In computer science, garbage col,lection is a forma of automatic memory management.", "In cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 251 HEP_OK_TOKEN") }
	check(t, 252, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 252 HEP_OK_TOKEN") }
	check(t, 253, "CjjjD", "CDjjj")
	if !t.Failed() { println("ok 253 HEP_OK_TOKEN") }
	check(t, 254, "The quick brown fdo.", "Teh cikqu bnorw .dfo")
	if !t.Failed() { println("ok 254 HEP_OK_TOKEN") }
	check(t, 255, ".language.", "..aaegglnu")
	if !t.Failed() { println("ok 255 HEP_OK_TOKEN") }
	check(t, 256, "F", "F")
	if !t.Failed() { println("ok 256 HEP_OK_TOKEN") }
	check(t, 257, "garbhCjjDainterpreted,ge", ",CDaabdeeeegghijjnprrrtt")
	if !t.Failed() { println("ok 257 HEP_OK_TOKEN") }
	check(t, 258, "The quick brown", "Teh cikqu bnorw")
	if !t.Failed() { println("ok 258 HEP_OK_TOKEN") }
	check(t, 259, "col,lectionnot", ",cceillnnooott")
	if !t.Failed() { println("ok 259 HEP_OK_TOKEN") }
	check(t, 260, "In computer scieaabbcceeddffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz collection is a forma of automatic meemory management.", "In cemoprtu aabbcccddeeeffggghhhiiijjkklmmnnooppqqrrsssttuuvvwwxxyyzz cceillnoot is a afmor fo aacimottu eemmory .aaeegmmnnt")
	if !t.Failed() { println("ok 260 HEP_OK_TOKEN") }
	check(t, 261, "passs \t\n\f\r\vA B C   D E F     G H I      yintegramming", "apsss \t\n\v\f\rA B C   D E F     G H I      aeggiimmnnrty")
	if !t.Failed() { println("ok 261 HEP_OK_TOKEN") }
	check(t, 262, "My passwo rd is a secret. Please do not tell anyone.", "My aopssw dr is a .ceerst Paeels do not ellt .aennoy")
	if !t.Failed() { println("ok 262 HEP_OK_TOKEN") }
	check(t, 263, "f", "f")
	if !t.Failed() { println("ok 263 HEP_OK_TOKEN") }
	check(t, 264, "ov", "ov")
	if !t.Failed() { println("ok 264 HEP_OK_TOKEN") }
	check(t, 265, "In computCjum.ofpsage collection is a form of aThe  quick brown fox, jumps over thutomatic memory management.", "In .Cacefgjmmooppstuu cceillnoot is a fmor fo Taeh  cikqu bnorw ,fox jmpsu eorv achimotttu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 265 HEP_OK_TOKEN") }
	check(t, 266, "Cjum.ofsops", ".Cfjmoopssu")
	if !t.Failed() { println("ok 266 HEP_OK_TOKEN") }
	check(t, 267, "abcdOTSAbCdEfGhIjKlMnOpQrStIHGFEDCBA", "AABCCDEEFGGHIIKMOOQSSTabbcddfhjlnprt")
	if !t.Failed() { println("ok 267 HEP_OK_TOKEN") }
	check(t, 268, "abcdefghijklmgarbhainterpreted,genopqrstuvwxyz ZYXWVUTSRQPONMLKA", ",aaabbcddeeeeefggghhiijklmnnoppqrrrrstttuvwxyz AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 268 HEP_OK_TOKEN") }
	check(t, 269, "Cjum.ofsopsMy password is a secret. Please do not atell anyone.", ".CMfjmoopssuy adoprssw is a .ceerst Paeels do not aellt .aennoy")
	if !t.Failed() { println("ok 269 HEP_OK_TOKEN") }
	check(t, 270, "garbageabcdefghijklmnopqrstvwxyz", "aaabbcdeefggghijklmnopqrrstvwxyz")
	if !t.Failed() { println("ok 270 HEP_OK_TOKEN") }
	check(t, 271, "Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAonps", ".Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnnopprstvxz")
	if !t.Failed() { println("ok 271 HEP_OK_TOKEN") }
	check(t, 272, "pas", "aps")
	if !t.Failed() { println("ok 272 HEP_OK_TOKEN") }
	check(t, 273, "sciencZYXWVUTSRCjumpsCQPODCBAe,", ",ABCCCDOPQRSTUVWXYZcceeijmnpssu")
	if !t.Failed() { println("ok 273 HEP_OK_TOKEN") }
	check(t, 274, "oThef", "Tefho")
	if !t.Failed() { println("ok 274 HEP_OK_TOKEN") }
	check(t, 275, "pass", "apss")
	if !t.Failed() { println("ok 275 HEP_OK_TOKEN") }
	check(t, 276, "Python is an interpreted, high-level,cool! general-purpose programming language.", "Phnoty is an ,deeeinprrtt !,-ceeghhillloov -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 276 HEP_OK_TOKEN") }
	check(t, 277, "Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYnps", ".Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKKMOQSUWYYZbdfhjlnnpprstvxz")
	if !t.Failed() { println("ok 277 HEP_OK_TOKEN") }
	check(t, 278, "forma", "afmor")
	if !t.Failed() { println("ok 278 HEP_OK_TOKEN") }
	check(t, 279, "abcdefghijklmnopqrstuvwxyz ipsAbCdlazyEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZabddfhijllnpprstvxyzz")
	if !t.Failed() { println("ok 279 HEP_OK_TOKEN") }
	check(t, 280, "Pyton", "Pnoty")
	if !t.Failed() { println("ok 280 HEP_OK_TOKEN") }
	check(t, 281, "passswPythonordMy", "MPadhnooprssstwyy")
	if !t.Failed() { println("ok 281 HEP_OK_TOKEN") }
	check(t, 282, "sciequicknce,sciencee,", ",,ccccceeeeeiiiknnqssu")
	if !t.Failed() { println("ok 282 HEP_OK_TOKEN") }
	check(t, 283, "jumpsZYXWVUTSRQPOMy password is a secret. Please do not tell anyone.NMLKJIHGFEDCBA", "MOPQRSTUVWXYZjmpsuy adoprssw is a .ceerst Paeels do not ellt .ABCDEFGHIJKLMNaennoy")
	if !t.Failed() { println("ok 283 HEP_OK_TOKEN") }
	check(t, 284, "theabcdefghijklmnopqrstuvwxyz", "abcdeefghhijklmnopqrsttuvwxyz")
	if !t.Failed() { println("ok 284 HEP_OK_TOKEN") }
	check(t, 285, "computerPython", "Pcehmnooprttuy")
	if !t.Failed() { println("ok 285 HEP_OK_TOKEN") }
	check(t, 286, "In c omputer sciequicknce, garbage collection is a form of aoutomatic memory management.", "In c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimoottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 286 HEP_OK_TOKEN") }
	check(t, 287, "In computer sciequicknce, garbage collection is a form of automatic memorIn computer science, garbthage collection is a form of autoHmatic memorIy Imanagement.y management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu Iemmnor cemoprtu ,cceeins aabegghrt cceillnoot is a fmor fo Haacimottu Iemmory .Iaaeegmmnnty .aaeegmmnnt")
	if !t.Failed() { println("ok 287 HEP_OK_TOKEN") }
	check(t, 288, "oThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaccceeeeeffghiikmmnnnnoopqrsttuvxz")
	if !t.Failed() { println("ok 288 HEP_OK_TOKEN") }
	check(t, 289, "BlR", "BRl")
	if !t.Failed() { println("ok 289 HEP_OK_TOKEN") }
	check(t, 290, "In coomputer science, garbage coquickmanagemen", "In cemooprtu ,cceeins aabeggr aacceegikmmnnoqu")
	if !t.Failed() { println("ok 290 HEP_OK_TOKEN") }
	check(t, 291, "ZYXIWVCjjjDURTSRQPONMLKA", "ACDIKLMNOPQRRSTUVWXYZjjj")
	if !t.Failed() { println("ok 291 HEP_OK_TOKEN") }
	check(t, 292, "yintegramming", "aeggiimmnnrty")
	if !t.Failed() { println("ok 292 HEP_OK_TOKEN") }
	check(t, 293, "The quick broe lazy dog.", "Teh cikqu beor alyz .dgo")
	if !t.Failed() { println("ok 293 HEP_OK_TOKEN") }
	check(t, 294, "ZYXIWVCjjjDURTnoonPythonA", "ACDIPRTUVWXYZhjjjnnnoooty")
	if !t.Failed() { println("ok 294 HEP_OK_TOKEN") }
	check(t, 295, "CmjumpsC", "CCjmmpsu")
	if !t.Failed() { println("ok 295 HEP_OK_TOKEN") }
	check(t, 296, "nanot", "annot")
	if !t.Failed() { println("ok 296 HEP_OK_TOKEN") }
	check(t, 297, "atell", "aellt")
	if !t.Failed() { println("ok 297 HEP_OK_TOKEN") }
	check(t, 298, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", ",.ABCDEFGHIOQSTUWYaaabccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 298 HEP_OK_TOKEN") }
	check(t, 299, "generpuAbCdEfGhIjKlMnOpQrStUvWxYze", "ACEGIKMOQSUWYbdeeefghjlnnpprrtuvxz")
	if !t.Failed() { println("ok 299 HEP_OK_TOKEN") }
}

func TestChunk0006(t *testing.T) {
	check(t, 300, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZdfhjlnprtvxz")
	if !t.Failed() { println("ok 300 HEP_OK_TOKEN") }
	check(t, 301, " \t\n\f\r\vA BX C   D E F     G H I      ", " \t\n\v\f\rA BX C   D E F     G H I      ")
	if !t.Failed() { println("ok 301 HEP_OK_TOKEN") }
	check(t, 302, "anyone.NMLKJIHGFEDCBA", ".ABCDEFGHIJKLMNaennoy")
	if !t.Failed() { println("ok 302 HEP_OK_TOKEN") }
	check(t, 303, "In computer sciequicknce, sciequoficknce,garbage collectin is a form oThef automatic memory management.", "In cemoprtu ,ccceeiiknqsu ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 303 HEP_OK_TOKEN") }
	check(t, 304, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBA", ",.ABCDEFGHIOQSTUWYaaabccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjkklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 304 HEP_OK_TOKEN") }
	check(t, 305, "sciencZYXWVUTSRCgarbhainterpreted,gAeDjumpsCQPODCBAe,", ",,AABCCCDDOPQRSTUVWXYZaabccdeeeeeegghiijmnnpprrrssttu")
	if !t.Failed() { println("ok 305 HEP_OK_TOKEN") }
	check(t, 306, "do.", ".do")
	if !t.Failed() { println("ok 306 HEP_OK_TOKEN") }
	check(t, 307, "noonPyth.on is an integramming language.ntt", ".Phnnnoooty is an aeggiimmnnrt .aaegglnnttu")
	if !t.Failed() { println("ok 307 HEP_OK_TOKEN") }
	check(t, 308, "coquickmmanagement.", ".aacceegikmmmnnoqtu")
	if !t.Failed() { println("ok 308 HEP_OK_TOKEN") }
	check(t, 309, "ZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcddefghhhijjklmnnooopqrrssttuvwxyyz")
	if !t.Failed() { println("ok 309 HEP_OK_TOKEN") }
	check(t, 310, "ythDornord", "Ddhnoorrty")
	if !t.Failed() { println("ok 310 HEP_OK_TOKEN") }
	check(t, 311, "language.ntt", ".aaegglnnttu")
	if !t.Failed() { println("ok 311 HEP_OK_TOKEN") }
	check(t, 312, "sciequicthknece,abbcccddddeeBcBlReeeffffff", ",BBRabbcccccccddddeeeeeeeeffffffhiiklnqstu")
	if !t.Failed() { println("ok 312 HEP_OK_TOKEN") }
	check(t, 313, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffggghhijjkllmnnoppqrrrsttvvwxxyyzz")
	if !t.Failed() { println("ok 313 HEP_OK_TOKEN") }
	check(t, 314, "integeramming", "aeeggiimmnnrt")
	if !t.Failed() { println("ok 314 HEP_OK_TOKEN") }
	check(t, 315, "automatic", "aacimottu")
	if !t.Failed() { println("ok 315 HEP_OK_TOKEN") }
	check(t, 316, "ImemorIy", "IIemmory")
	if !t.Failed() { println("ok 316 HEP_OK_TOKEN") }
	check(t, 317, "abcythDonorddefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKA", "Dabcddefghhijklmnnooopqrrsttuvwxyyz AKLMNOPQRSTUVWXYZan")
	if !t.Failed() { println("ok 317 HEP_OK_TOKEN") }
	check(t, 318, "automCjumpsCtic", "CCacijmmopsttuu")
	if !t.Failed() { println("ok 318 HEP_OK_TOKEN") }
	check(t, 319, "yintegrammin", "aegiimmnnrty")
	if !t.Failed() { println("ok 319 HEP_OK_TOKEN") }
	check(t, 320, "passs", "apsss")
	if !t.Failed() { println("ok 320 HEP_OK_TOKEN") }
	check(t, 321, "abcdOTSAbCdEfGhIjKlIMnOpQrStIHGFEDCBA", "AABCCDEEFGGHIIIKMOOQSSTabbcddfhjlnprt")
	if !t.Failed() { println("ok 321 HEP_OK_TOKEN") }
	check(t, 322, "CD", "CD")
	if !t.Failed() { println("ok 322 HEP_OK_TOKEN") }
	check(t, 323, "aThe", "Taeh")
	if !t.Failed() { println("ok 323 HEP_OK_TOKEN") }
	check(t, 324, "abcdefghijkklmnopqrstuvwzxyz ZYXWVUTSRQPONMLKA", "abcdefghijkklmnopqrstuvwxyzz AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 324 HEP_OK_TOKEN") }
	check(t, 325, "of", "fo")
	if !t.Failed() { println("ok 325 HEP_OK_TOKEN") }
	check(t, 326, "noonPython isThe quick broe lazy dog. an integramming language.ntt", "Phnnnoooty Tehis cikqu beor alyz .dgo an aeggiimmnnrt .aaegglnnttu")
	if !t.Failed() { println("ok 326 HEP_OK_TOKEN") }
	check(t, 327, "isAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnprstvxz")
	if !t.Failed() { println("ok 327 HEP_OK_TOKEN") }
	check(t, 328, "aoThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaaccceeeeeffghiikmmnnnnoopqrsttuvxz")
	if !t.Failed() { println("ok 328 HEP_OK_TOKEN") }
	check(t, 329, "abcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGhIjKlMnOMpQrStIHGFEDCBA", "Iabcn cemooprtu ,cceeins aabeggr AABCCDEEFGGHIIKMMOOQSSTaabccddeefghijklmmnnnopqrtu")
	if !t.Failed() { println("ok 329 HEP_OK_TOKEN") }
	check(t, 330, "theabcdefghijklmnopqrstuvwxZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBnoonPyth.onAyz", ".ABCCDDEFGGHIJKLMNOPPQRSTUVWXXYYZZaaabbccddeeeffgghhhhiijjjkkllmmnnnnnoooooppqqrrsssttttuuvvwwxxyyyzz")
	if !t.Failed() { println("ok 330 HEP_OK_TOKEN") }
	check(t, 331, "abcdefghijkl \tH\nG   mnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijkl \t\nGH   mnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnpprstvxz")
	if !t.Failed() { println("ok 331 HEP_OK_TOKEN") }
	check(t, 332, "the", "eht")
	if !t.Failed() { println("ok 332 HEP_OK_TOKEN") }
	check(t, 333, "The quick brown fox, jumps over theZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBA lazy do.", "Teh cikqu bnorw ,fox jmpsu eorv ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcddeefghhhhijjklmnnooopqrrsstttuvwxyyz alyz .do")
	if !t.Failed() { println("ok 333 HEP_OK_TOKEN") }
	check(t, 334, "TheG \t\nG H I      ", "GTeh \t\nG H I      ")
	if !t.Failed() { println("ok 334 HEP_OK_TOKEN") }
	check(t, 335, "anyone.NMLKIn computer science, garbage col,lection is a forma of automatic memory management.JIHGFEDCBA", ".IKLMNaennnoy cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .ABCDEFGHIJaaeegmmnnt")
	if !t.Failed() { println("ok 335 HEP_OK_TOKEN") }
	check(t, 336, "interpreted,ythDornord", ",Dddeeehinnooprrrrttty")
	if !t.Failed() { println("ok 336 HEP_OK_TOKEN") }
	check(t, 337, "garbhageX", "Xaabegghr")
	if !t.Failed() { println("ok 337 HEP_OK_TOKEN") }
	check(t, 338, "ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjkklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 338 HEP_OK_TOKEN") }
	check(t, 339, "aoThefmanagement.nOpQrStUvWixYzIHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaaccceeeeeffghiiikmmnnnnoopqrsttuvxz")
	if !t.Failed() { println("ok 339 HEP_OK_TOKEN") }
	check(t, 340, "ZYXWVUTSRQLPOMNMLKJIHGFEDCBA", "ABCDEFGHIJKLLMMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 340 HEP_OK_TOKEN") }
	check(t, 341, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWpasswoxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZadfhjlnopprsstvwxz")
	if !t.Failed() { println("ok 341 HEP_OK_TOKEN") }
	check(t, 342, "col,lection", ",cceillnoot")
	if !t.Failed() { println("ok 342 HEP_OK_TOKEN") }
	check(t, 343, "isThe", "Tehis")
	if !t.Failed() { println("ok 343 HEP_OK_TOKEN") }
	check(t, 344, "In coomputer science, garbage coquickmanag", "In cemooprtu ,cceeins aabeggr aaccgikmnoqu")
	if !t.Failed() { println("ok 344 HEP_OK_TOKEN") }
	check(t, 345, "poHT", "HTop")
	if !t.Failed() { println("ok 345 HEP_OK_TOKEN") }
	check(t, 346, "ImeorIy", "IIemory")
	if !t.Failed() { println("ok 346 HEP_OK_TOKEN") }
	check(t, 347, "AbCdEfGhIjKlrMnKOpQYrStUvWxYz", "ACEGIKKMOQSUWYYbdfhjlnprrtvxz")
	if !t.Failed() { println("ok 347 HEP_OK_TOKEN") }
	check(t, 348, "passswPyIn computer sciequicknpasss \t\n\f\r\vA B C   D E F     G H I      yintegrammingce, sciequoficknce,garbage collectin is a form oThef automatic memory manageabcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu acceiiknpqssssu \t\n\v\f\rA B C   D E F     G H I      ,aceeggiimmnnrty ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu emmory Iaaabcegmnn cemooprtu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy")
	if !t.Failed() { println("ok 348 HEP_OK_TOKEN") }
	check(t, 349, "cootheabcdefghijklmnopqrstuvwxyzl!", "!abccdeefghhijkllmnooopqrsttuvwxyz")
	if !t.Failed() { println("ok 349 HEP_OK_TOKEN") }
}

func TestChunk0007(t *testing.T) {
	check(t, 350, "dodg.", ".ddgo")
	if !t.Failed() { println("ok 350 HEP_OK_TOKEN") }
	check(t, 351, "passs \t\n\f\r\vA B C   D \vE F     G    ythonord", "apsss \t\n\v\f\rA B C   D \vE F     G    dhnoorty")
	if !t.Failed() { println("ok 351 HEP_OK_TOKEN") }
	check(t, 352, "CjumpmsCC", "CCCjmmpsu")
	if !t.Failed() { println("ok 352 HEP_OK_TOKEN") }
	check(t, 353, "Thess", "Tehss")
	if !t.Failed() { println("ok 353 HEP_OK_TOKEN") }
	check(t, 354, "AbCdEfGhIjKlMnKOpQrStUThehGvWxsbroe", "ACEGGIKKMOQSTUWbbdeefhhhjlnoprrstvx")
	if !t.Failed() { println("ok 354 HEP_OK_TOKEN") }
	check(t, 355, "atepassswPythonordll", "Paadehllnooprsssttwy")
	if !t.Failed() { println("ok 355 HEP_OK_TOKEN") }
	check(t, 356, "garbhCjjDa,ge", ",CDaabegghjjr")
	if !t.Failed() { println("ok 356 HEP_OK_TOKEN") }
	check(t, 357, "Th", "Th")
	if !t.Failed() { println("ok 357 HEP_OK_TOKEN") }
	check(t, 358, "doE.", ".Edo")
	if !t.Failed() { println("ok 358 HEP_OK_TOKEN") }
	check(t, 359, "In computer sciequicknce, garbage collectin is a form oThef automatic memory managemipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAent.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZaabddeefghijlmmnnnpprsttvxz")
	if !t.Failed() { println("ok 359 HEP_OK_TOKEN") }
	check(t, 360, "ZYXWVUTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "AABCCDEEFGGHIIKMOQSSTUUVWWXYYZbdfhjlnprtvxz")
	if !t.Failed() { println("ok 360 HEP_OK_TOKEN") }
	check(t, 361, "abbbcccddddeeBcBlReeleffffff", "BBRabbbccccddddeeeeeffffffll")
	if !t.Failed() { println("ok 361 HEP_OK_TOKEN") }
	check(t, 362, "ZYXWVUTSRQRPONMLKA", "AKLMNOPQRRSTUVWXYZ")
	if !t.Failed() { println("ok 362 HEP_OK_TOKEN") }
	check(t, 363, "The", "Teh")
	if !t.Failed() { println("ok 363 HEP_OK_TOKEN") }
	check(t, 364, "paps", "apps")
	if !t.Failed() { println("ok 364 HEP_OK_TOKEN") }
	check(t, 365, "abcdZYXIWVCjjjDURTSRQPONMLKAefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWpasswoxYzIHGFanyone.NMLKIn computer science, garbage col,lection is a forma of automatic memory management.JIHGFEDCBAEDCBA", "ACDIKLMNOPQRRSTUVWXYZabcdefghijjjjklmnopqrstuvwxyz .DEFGGHIIIKKLMMNOQSUWXYYZaadefhjlnnnnoopprsstvwxyz cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .AABBCCDDEEFGHIJaaeegmmnnt")
	if !t.Failed() { println("ok 365 HEP_OK_TOKEN") }
	check(t, 366, "Imeomanagement.rIy", ".IIaaeeegmmmnnorty")
	if !t.Failed() { println("ok 366 HEP_OK_TOKEN") }
	check(t, 367, "In c omputer sciequicknce, garbage collection is a form of aoutomatic memBBcBlRory management.", "In c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimoottu BBBRcelmmory .aaeegmmnnt")
	if !t.Failed() { println("ok 367 HEP_OK_TOKEN") }
	check(t, 368, "anyone.NMLpasswordGFEDCBA", ".ABCDEFGLMNaadennooprsswy")
	if !t.Failed() { println("ok 368 HEP_OK_TOKEN") }
	check(t, 369, "In computer sciequicknce, garbage collection is a form of aThe  quick brown fox, jumps over thutomatic memory abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPOMNMLKJIHGFEDCBAmanagement.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo Taeh  cikqu bnorw ,fox jmpsu eorv achimotttu emmory abcdefghijklmnopqrstuvwxyz .ABCDEFGHIJKLMMNOPQRSTUVWXYZaaeegmmnnt")
	if !t.Failed() { println("ok 369 HEP_OK_TOKEN") }
	check(t, 370, "passswPyIn computer sciequicknpass science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu acceiiknpqsssu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy")
	if !t.Failed() { println("ok 370 HEP_OK_TOKEN") }
	check(t, 371, "scietqumanagement.JIHGFEDCBAEDCBA", ".AABBCCDDEEFGHIJaaceeegimmnnqsttu")
	if !t.Failed() { println("ok 371 HEP_OK_TOKEN") }
	check(t, 372, "pas ss \t\n\f\r\vA B C   D E F     G H I      yabbcccddddeeeeeffffff", "aps ss \t\n\v\f\rA B C   D E F     G H I      abbcccddddeeeeeffffffy")
	if !t.Failed() { println("ok 372 HEP_OK_TOKEN") }
	check(t, 373, "garbhformaage", "aaabefgghmorr")
	if !t.Failed() { println("ok 373 HEP_OK_TOKEN") }
	check(t, 374, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRGQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", ",.ABCDEFGHIOQSTUWYaaabccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 374 HEP_OK_TOKEN") }
	check(t, 375, "ZYXWVUTSRQP", "PQRSTUVWXYZ")
	if !t.Failed() { println("ok 375 HEP_OK_TOKEN") }
	check(t, 376, "In coomputer science, garbage coquiagemen", "In cemooprtu ,cceeins aabeggr aceegimnoqu")
	if !t.Failed() { println("ok 376 HEP_OK_TOKEN") }
	check(t, 377, "AbCdEfGMnKOpQrStCUvWx", "ACCEGKMOQSUWbdfnprtvx")
	if !t.Failed() { println("ok 377 HEP_OK_TOKEN") }
	check(t, 378, "theanbcdefghijklmnopqrstuvwxyz", "abcdeefghhijklmnnopqrsttuvwxyz")
	if !t.Failed() { println("ok 378 HEP_OK_TOKEN") }
	check(t, 379, "Iun coomputer science, garbage coquiagemen", "Inu cemooprtu ,cceeins aabeggr aceegimnoqu")
	if !t.Failed() { println("ok 379 HEP_OK_TOKEN") }
	check(t, 380, "Python is an interpreted, high-level, general-purpg language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru .aaegglnu")
	if !t.Failed() { println("ok 380 HEP_OK_TOKEN") }
	check(t, 381, "mnopqrstuvwxyz", "mnopqrstuvwxyz")
	if !t.Failed() { println("ok 381 HEP_OK_TOKEN") }
	check(t, 382, "TheH", "HTeh")
	if !t.Failed() { println("ok 382 HEP_OK_TOKEN") }
	check(t, 383, "The qukick broe lazy dog.", "Teh cikkqu beor alyz .dgo")
	if !t.Failed() { println("ok 383 HEP_OK_TOKEN") }
	check(t, 384, "Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz", ".Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz")
	if !t.Failed() { println("ok 384 HEP_OK_TOKEN") }
	check(t, 385, "garmanagement.age", ".aaaaeeegggmmnnrt")
	if !t.Failed() { println("ok 385 HEP_OK_TOKEN") }
	check(t, 386, "My passwo rd is a secret. Pleas e do not tell anyone.", "My aopssw dr is a .ceerst Paels e do not ellt .aennoy")
	if !t.Failed() { println("ok 386 HEP_OK_TOKEN") }
	check(t, 387, "AbCdEfGhIjKlMQrStUvWxYz", "ACEGIKMQSUWYbdfhjlrtvxz")
	if !t.Failed() { println("ok 387 HEP_OK_TOKEN") }
	check(t, 388, "H", "H")
	if !t.Failed() { println("ok 388 HEP_OK_TOKEN") }
	check(t, 389, "fo", "fo")
	if !t.Failed() { println("ok 389 HEP_OK_TOKEN") }
	check(t, 390, "CjjjjD", "CDjjjj")
	if !t.Failed() { println("ok 390 HEP_OK_TOKEN") }
	check(t, 391, "ODXorVMol", "DMOVXloor")
	if !t.Failed() { println("ok 391 HEP_OK_TOKEN") }
	check(t, 392, "pap", "app")
	if !t.Failed() { println("ok 392 HEP_OK_TOKEN") }
	check(t, 393, "The  quick brown fZYXanWVUTSRQPONMLKAox, jumps over th", "Teh  cikqu bnorw ,AKLMNOPQRSTUVWXYZafnox jmpsu eorv ht")
	if !t.Failed() { println("ok 393 HEP_OK_TOKEN") }
	check(t, 394, "cgarbthage", "aabcegghrt")
	if !t.Failed() { println("ok 394 HEP_OK_TOKEN") }
	check(t, 395, "abcIn", "Iabcn")
	if !t.Failed() { println("ok 395 HEP_OK_TOKEN") }
	check(t, 396, "In computer science, garbage collecmtion is a form of automatic memory management.", "In cemoprtu ,cceeins aabeggr cceillmnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 396 HEP_OK_TOKEN") }
	check(t, 397, "abcdOTSAbXIn c omputer sciequicknce, garbage collction is a form .of automatic memory management.CdEfGhIjKlIMnOpQrStIHGFEDCBA", "AIOSTXabbcdn c emoprtu ,ccceeiiknqsu aabeggr ccillnoot is a fmor .fo aacimottu emmory .ABCCDEEFGGHIIIKMOQSaadeefghjlmmnnnprtt")
	if !t.Failed() { println("ok 397 HEP_OK_TOKEN") }
	check(t, 398, "In computer sciequicknce, sciequoficknce,garbage collectin is a form oThef automatic maemory management.", "In cemoprtu ,ccceeiiknqsu ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu aemmory .aaeegmmnnt")
	if !t.Failed() { println("ok 398 HEP_OK_TOKEN") }
	check(t, 399, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEscieqabcdefghijklmnopqrstvwxyz ZYXaabcdefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKAnWVUTSRQPONMLKAuoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", ".EFGHIOQSTUWYaaaabbcccddeeeeeefffggghhhiiijklmmmnnnnooppqqrrsstttvvwxxyzz XYZaabcdefghijklmnopqrstuvwxyz ,AAABCDKKLLMMNNOOPPQQRRSSTTUUVVWWXYZaccefijkklmnnnnoopqrstuuvwxyz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 399 HEP_OK_TOKEN") }
}

func TestChunk0008(t *testing.T) {
	check(t, 400, "CjCumpmsCC", "CCCCjmmpsu")
	if !t.Failed() { println("ok 400 HEP_OK_TOKEN") }
	check(t, 401, "The qukick broe lazy dokg.", "Teh cikkqu beor alyz .dgko")
	if !t.Failed() { println("ok 401 HEP_OK_TOKEN") }
	check(t, 402, "fThe  quick brown fox, jumpsZYXWVUTSRQPONMLKJIHGFE over th", "Tefh  cikqu bnorw ,fox EFGHIJKLMNOPQRSTUVWXYZjmpsu eorv ht")
	if !t.Failed() { println("ok 402 HEP_OK_TOKEN") }
	check(t, 403, "Ababcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYz", "Aabbcdefghijklmnopqrstuvwxyz AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZbdddffhhjjllnnpprrttvvxxzz")
	if !t.Failed() { println("ok 403 HEP_OK_TOKEN") }
	check(t, 404, "abckdefghijklmnopqatellrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "aabcdeefghijkklllmnopqrsttuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZdfhjlnprtvxz")
	if !t.Failed() { println("ok 404 HEP_OK_TOKEN") }
	check(t, 405, "The  quick brown fox, jumpsZYXWVUTSRQPONMLKJIHGEDjxcgDxvFEDCBA over th", "Teh  cikqu bnorw ,fox ABCDDDEEFGHIJKLMNOPQRSTUVWXYZcgjjmpsuvxx eorv ht")
	if !t.Failed() { println("ok 405 HEP_OK_TOKEN") }
	check(t, 406, "PytonsciequofickHnce,", ",HPccceefiiknnooqstuy")
	if !t.Failed() { println("ok 406 HEP_OK_TOKEN") }
	check(t, 407, "Python is an interpreted, high-level,cool! general-puCmjumpsCrpose programming language.", "Phnoty is an ,deeeinprrtt !,-ceeghhillloov -CCaeeegjlmmnoppprrssuu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 407 HEP_OK_TOKEN") }
	check(t, 408, "PpassswPyIn computer sciequicknpasss \t\n\f\r\vA B C   D E F     G H I      yintegrammingce, sciequoficknce,garbage collectin is a form oThef automatic memory manageabcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMyyton", "IPPanpssswy cemoprtu acceiiknpqssssu \t\n\v\f\rA B C   D E F     G H I      ,aceeggiimmnnrty ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu emmory Iaaabcegmnn cemooprtu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnnoooopqrrttttuuyy")
	if !t.Failed() { println("ok 408 HEP_OK_TOKEN") }
	check(t, 409, "ggarbhage", "aabeggghr")
	if !t.Failed() { println("ok 409 HEP_OK_TOKEN") }
	check(t, 410, "oThefmanagement.nOpQrStUvWxYzIHGFEsciequofce,DCBA", ",.ABCDEFGHIOQSTUWYaacceeeeeffghimmnnnoopqrsttuvxz")
	if !t.Failed() { println("ok 410 HEP_OK_TOKEN") }
	check(t, 411, "abcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGhIjKlMEDCBA", "Iabcn cemooprtu ,cceeins aabeggr AABCCDEEGIKMOSTaabccddeefghijklmmnnoqu")
	if !t.Failed() { println("ok 411 HEP_OK_TOKEN") }
	check(t, 412, "T he qruick brown fox, jumps over the lazy do.", "T eh cikqru bnorw ,fox jmpsu eorv eht alyz .do")
	if !t.Failed() { println("ok 412 HEP_OK_TOKEN") }
	check(t, 413, "aabbcceeddffggghhhiijfjkklmmnnooppqqrrssttuuvvwwxxyyzz", "aabbccddeefffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz")
	if !t.Failed() { println("ok 413 HEP_OK_TOKEN") }
	check(t, 414, "abcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmyz ABCDDEEFGGHIIKMOQSUWXYYZdfhjlnprtvxz")
	if !t.Failed() { println("ok 414 HEP_OK_TOKEN") }
	check(t, 415, "ODXoBrVMol", "BDMOVXloor")
	if !t.Failed() { println("ok 415 HEP_OK_TOKEN") }
	check(t, 416, "e", "e")
	if !t.Failed() { println("ok 416 HEP_OK_TOKEN") }
	check(t, 417, "oThefmanagement.nOpQrStUvWxYzIHGFEscformaiequofce,DCBA", ",.ABCDEFGHIOQSTUWYaaacceeeeefffghimmmnnnooopqrrsttuvxz")
	if !t.Failed() { println("ok 417 HEP_OK_TOKEN") }
	check(t, 418, "In computer science, garbage col,lection is a forma of automatic memory managemaentcomputerPython.", "In cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .Paaaceeeghmmmnnnooprtttuy")
	if !t.Failed() { println("ok 418 HEP_OK_TOKEN") }
	check(t, 419, "Thquicknoont", "Tchiknnooqtu")
	if !t.Failed() { println("ok 419 HEP_OK_TOKEN") }
	check(t, 420, "Cjabcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAjjD", "Cabcdefghijjklmyz ABCDDDEEFGGHIIKMOQSUWXYYZdfhjjjlnprtvxz")
	if !t.Failed() { println("ok 420 HEP_OK_TOKEN") }
	check(t, 421, "garbhinqukickmingCjjDa,ge", ",CDaabceggghiiijjkkmnnqru")
	if !t.Failed() { println("ok 421 HEP_OK_TOKEN") }
	check(t, 422, "lagnguage.", ".aaeggglnu")
	if !t.Failed() { println("ok 422 HEP_OK_TOKEN") }
	check(t, 423, "T he yqruick brown fox, jumps over the lazy do.", "T eh cikqruy bnorw ,fox jmpsu eorv eht alyz .do")
	if !t.Failed() { println("ok 423 HEP_OK_TOKEN") }
	check(t, 424, "cagarbthage", "aaabcegghrt")
	if !t.Failed() { println("ok 424 HEP_OK_TOKEN") }
	check(t, 425, "passswordlaIn computer science, gaAbabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYzrbage col,lection is a forma of automatic memory management..", "Iaadlnoprsssw cemoprtu ,cceeins Aaabbcdefgghijklmnopqrstuvwxyz AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZabbdddeffghhjjllnnpprrrttvvxxzz ,cceillnoot is a afmor fo aacimottu emmory ..aaeegmmnnt")
	if !t.Failed() { println("ok 425 HEP_OK_TOKEN") }
	check(t, 426, "garbhfge", "abefgghr")
	if !t.Failed() { println("ok 426 HEP_OK_TOKEN") }
	check(t, 427, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWT he qruick brown fox, jumps over the lazy do.xYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ACEGIKKMOQSTUWbdfhijlnpprstv eh cikqru bnorw ,fox jmpsu eorv eht alyz .ABCDEFGHIJKLMNOPQRSTUVWXYYZddoxz")
	if !t.Failed() { println("ok 427 HEP_OK_TOKEN") }
	check(t, 428, "management.JIHGFEDCBAEDCBA", ".AABBCCDDEEFGHIJaaeegmmnnt")
	if !t.Failed() { println("ok 428 HEP_OK_TOKEN") }
	check(t, 429, "I love python programming. It is so cool!over", "I elov hnopty .aggimmnoprr It is os !celooorv")
	if !t.Failed() { println("ok 429 HEP_OK_TOKEN") }
	check(t, 430, "abcdefghijklmyz ZYXdEfDGhIjKlMnOpQrYzIHGFEDCBA", "abcdefghijklmyz ABCDDEEFGGHIIKMOQXYYZdfhjlnprz")
	if !t.Failed() { println("ok 430 HEP_OK_TOKEN") }
	check(t, 431, "abcIn coomputer sciencepassswPyIn computer sciequicknpass science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy, garbage coquickmanagemendOTSAbCdEfGhIjKlMEDCBA", "Iabcn cemooprtu IPacceeinnpsssswy cemoprtu acceiiknpqsssu ,cceeins aabeggr ,.AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy aabeggr AABCCDEEGIKMOSTaabccddeefghijklmmnnoqu")
	if !t.Failed() { println("ok 431 HEP_OK_TOKEN") }
	check(t, 432, "aoutomatic", "aacimoottu")
	if !t.Failed() { println("ok 432 HEP_OK_TOKEN") }
	check(t, 433, "aRbbbcccddddeeBcBlReeleffffff", "BBRRabbbccccddddeeeeeffffffll")
	if !t.Failed() { println("ok 433 HEP_OK_TOKEN") }
	check(t, 434, "oCjabcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvfWxYzIHGFEDzCBAjjDf", "Cabcdefghijjklmoyz ABCDDDEEFGGHIIKMOQSUWXYYZdfffhjjjlnprtvxzz")
	if !t.Failed() { println("ok 434 HEP_OK_TOKEN") }
	check(t, 435, "AbCdEfGhIjKlMnYz", "ACEGIKMYbdfhjlnz")
	if !t.Failed() { println("ok 435 HEP_OK_TOKEN") }
	check(t, 436, "theabcdefghijklmnopqrstuvwxZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopq.ofrstuvwxyzGGFEDCBnoonPyth.onAyz", "..ABCCDDEFGGHIJKLMNOPPQRSTUVWXXYYZZaaabbccddeeefffgghhhhiijjjkkllmmnnnnnooooooppqqrrsssttttuuvvwwxxyyyzz")
	if !t.Failed() { println("ok 436 HEP_OK_TOKEN") }
	check(t, 437, "sciZYXWVUTSAbCdEfGhIjKlMInequic", "ACEGIIKMSTUVWXYZbccdefhiijlnqsu")
	if !t.Failed() { println("ok 437 HEP_OK_TOKEN") }
	check(t, 438, "passsworanyone.NMLKIn computer science, garbage col,lection is a forma of automatic memory management.JIHGFEDCBA", ".IKLMNaaennnooprssswy cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .ABCDEFGHIJaaeegmmnnt")
	if !t.Failed() { println("ok 438 HEP_OK_TOKEN") }
	check(t, 439, "aoThefmanagement.nOpQrStUvWxYzIpassHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaaaccceeeeeffghiikmmnnnnooppqrsssttuvxz")
	if !t.Failed() { println("ok 439 HEP_OK_TOKEN") }
	check(t, 440, "scieaabbcceeddffggghhhiijjkklmmnntuuvvwwxxyyzz", "aabbcccddeeeffggghhhiiijjkklmmnnstuuvvwwxxyyzz")
	if !t.Failed() { println("ok 440 HEP_OK_TOKEN") }
	check(t, 441, "ssso", "osss")
	if !t.Failed() { println("ok 441 HEP_OK_TOKEN") }
	check(t, 442, "The quickbrown", "Teh bciknoqruw")
	if !t.Failed() { println("ok 442 HEP_OK_TOKEN") }
	check(t, 443, " \t\n G H I      ", " \t\n G H I      ")
	if !t.Failed() { println("ok 443 HEP_OK_TOKEN") }
	check(t, 444, "ZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBACDH", "ABCCCDDDEFGGHHIJKLMNOPQRSTUVWXXYYZZaabcddefghhhijjklmnnooopqrrssttuvwxyyz")
	if !t.Failed() { println("ok 444 HEP_OK_TOKEN") }
	check(t, 445, "Python is an interpreted, high-level, general-purpose nprogramming language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnnoprr .aaegglnu")
	if !t.Failed() { println("ok 445 HEP_OK_TOKEN") }
	check(t, 446, "In c omputer sciequicknccoquiagemenage collection is a form of automatic memory management.", "In c emoprtu aacccceeeeggiiikmnnoqqsuu cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 446 HEP_OK_TOKEN") }
	check(t, 447, "l \tH\nG H I      anguauge.ntt", "l \t\nGH H I      .aaeggnnttuu")
	if !t.Failed() { println("ok 447 HEP_OK_TOKEN") }
	check(t, 448, "puteer", "eeprtu")
	if !t.Failed() { println("ok 448 HEP_OK_TOKEN") }
	check(t, 449, "theabjklmnopqrstuvwxyz", "abehjklmnopqrsttuvwxyz")
	if !t.Failed() { println("ok 449 HEP_OK_TOKEN") }
}

func TestChunk0009(t *testing.T) {
	check(t, 450, "XIn", "IXn")
	if !t.Failed() { println("ok 450 HEP_OK_TOKEN") }
	check(t, 451, "noonPyython", "Phnnnoootyy")
	if !t.Failed() { println("ok 451 HEP_OK_TOKEN") }
	check(t, 452, "jumpsZYXWVUTSRQPONMLKJIHGEDjxcgDxvFEDCBA", "ABCDDDEEFGHIJKLMNOPQRSTUVWXYZcgjjmpsuvxx")
	if !t.Failed() { println("ok 452 HEP_OK_TOKEN") }
	check(t, 453, "EDjxcv", "DEcjvx")
	if !t.Failed() { println("ok 453 HEP_OK_TOKEN") }
	check(t, 454, "IipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAn", "AABCCDEEFGGHIIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnnpprstvxz")
	if !t.Failed() { println("ok 454 HEP_OK_TOKEN") }
	check(t, 455, "In computer science, garbage col,lection is a forma of automatic mZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBACDHemory management.", "In cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu ABCCCDDDEFGGHHIJKLMNOPQRSTUVWXXYYZZaabcddeefghhhijjklmmmnnoooopqrrrssttuvwxyyyz .aaeegmmnnt")
	if !t.Failed() { println("ok 455 HEP_OK_TOKEN") }
	check(t, 456, "AbCdEfGhIjKlMnKOpQrStUTheGvWxYzyintegrammin", "ACEGGIKKMOQSTUWYabdeefghhiijlmmnnnprrttvxyz")
	if !t.Failed() { println("ok 456 HEP_OK_TOKEN") }
	check(t, 457, "memCjum.ofsopsMy password is a secret. Please do not atell anyone.ory", ".CMefjmmmoopssuy adoprssw is a .ceerst Paeels do not aellt .aennooryy")
	if !t.Failed() { println("ok 457 HEP_OK_TOKEN") }
	check(t, 458, "agarbhinqukickmingCjjDa,gebcdefghijklmgarbhainterpreted,genopqrstuvwxyz ZYXWVUTSRQPONMLKA", ",,CDaaaaabbbccddeeeeeefgggggghhhiiiiijjjkkklmmnnnnoppqqrrrrrstttuuvwxyz AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 458 HEP_OK_TOKEN") }
	check(t, 459, "formaAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAonps", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZabddffhjlmnnoopprrstvxz")
	if !t.Failed() { println("ok 459 HEP_OK_TOKEN") }
	check(t, 460, "abbacccddddeeBcBlReeefffffH", "BBHRaabbccccddddeeeeefffffl")
	if !t.Failed() { println("ok 460 HEP_OK_TOKEN") }
	check(t, 461, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAonps   ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnnopprstvxz   ")
	if !t.Failed() { println("ok 461 HEP_OK_TOKEN") }
	check(t, 462, "tMy passwo rd is a secret. Pleas e do not tell anyone.", "Mty aopssw dr is a .ceerst Paels e do not ellt .aennoy")
	if !t.Failed() { println("ok 462 HEP_OK_TOKEN") }
	check(t, 463, "ODXjumpsZYXWVUTSRQPOMyranyone.VMol", ".DMMOOPQRSTUVVWXXYZaejlmnnooprsuyy")
	if !t.Failed() { println("ok 463 HEP_OK_TOKEN") }
	check(t, 464, "abbcccddddIn c omputer sciequicknce, garbage collection is a form of automatic memory management.eeBcBlReeeffffff", "Iabbcccddddn c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu emmory .BBRaaceeeeeeeffffffglmmnnt")
	if !t.Failed() { println("ok 464 HEP_OK_TOKEN") }
	check(t, 465, "sciencZYumpsCQPODCBAe,", ",ABCCDOPQYZcceeimnpssu")
	if !t.Failed() { println("ok 465 HEP_OK_TOKEN") }
	check(t, 466, "theabjklmnopqrstuvwx", "abehjklmnopqrsttuvwx")
	if !t.Failed() { println("ok 466 HEP_OK_TOKEN") }
	check(t, 467, "ee", "ee")
	if !t.Failed() { println("ok 467 HEP_OK_TOKEN") }
	check(t, 468, "pp", "pp")
	if !t.Failed() { println("ok 468 HEP_OK_TOKEN") }
	check(t, 469, "abcdefghijknoonPython isThe quick broe lazy dog. an integramming language.nttlmnopqrstuvwxyz ZYXWVUTSRQPONMLKA", "Pabcdefghhijknnnoooty Tehis cikqu beor alyz .dgo an aeggiimmnnrt .aaeggllmnnnopqrstttuuvwxyz AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 469 HEP_OK_TOKEN") }
	check(t, 470, "abckdefghijklmnogenerpurposepqatellrstuvwxyz", "aabcdeeeeefgghijkklllmnnoopppqrrrssttuuvwxyz")
	if !t.Failed() { println("ok 470 HEP_OK_TOKEN") }
	check(t, 471, "IipsAbCdEfGhIjqruickKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKXJIHGFEDCBAn", "AABCCDEEFGGHIIIJKKKLMMNOOPQQRSSTUUVWWXXYYZbcddfhiijklnnppqrrstuvxz")
	if !t.Failed() { println("ok 471 HEP_OK_TOKEN") }
	check(t, 472, "passswPyIn computer sCciequicknpass science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu Cacceiiknpqsssu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy")
	if !t.Failed() { println("ok 472 HEP_OK_TOKEN") }
	check(t, 473, "autoHmatic", "Haacimottu")
	if !t.Failed() { println("ok 473 HEP_OK_TOKEN") }
	check(t, 474, "ss", "ss")
	if !t.Failed() { println("ok 474 HEP_OK_TOKEN") }
	check(t, 475, "I love python programming. It issciequicknce,science,!", "I elov hnopty .aggimmnoprr It !,,ccccceeeeiiiiknnqsssu")
	if !t.Failed() { println("ok 475 HEP_OK_TOKEN") }
	check(t, 476, "maemory", "aemmory")
	if !t.Failed() { println("ok 476 HEP_OK_TOKEN") }
	check(t, 477, "mIanagement.CdEfGhIjKlIMnQOpQrStIHGFEDCBAover", ".ABCCDEEFGGHIIIIKMOQQSaadeeefghjlmmnnnoprrttv")
	if !t.Failed() { println("ok 477 HEP_OK_TOKEN") }
	check(t, 478, "HH", "HH")
	if !t.Failed() { println("ok 478 HEP_OK_TOKEN") }
	check(t, 479, "automCjumpsCtBcBlRic", "BBCCRaccijlmmopsttuu")
	if !t.Failed() { println("ok 479 HEP_OK_TOKEN") }
	check(t, 480, "sciCjumpsCCequicthsknce,", ",CCCccceehiijkmnpqssstuu")
	if !t.Failed() { println("ok 480 HEP_OK_TOKEN") }
	check(t, 481, "abcdefghijklmnopqrstuivwxyz ZYXdEfDGhIjKlMnOpQrStUvWpasswoxYzIHGFEDCBA", "abcdefghiijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZadfhjlnopprsstvwxz")
	if !t.Failed() { println("ok 481 HEP_OK_TOKEN") }
	check(t, 482, "garmmanagement.bage", ".aaaabeeegggmmmnnrt")
	if !t.Failed() { println("ok 482 HEP_OK_TOKEN") }
	check(t, 483, "AbCdEfODXjumpsZYXWVUTSRQPOMyranyone.VMolInGhIjKMlMnOpQrStUvWxYz", ".ACDEGIIKMMMMOOOPQQRSSTUUVVWWXXYYZabdefhjjllmnnnnoopprrstuvxyyz")
	if !t.Failed() { println("ok 483 HEP_OK_TOKEN") }
	check(t, 484, "oCjabcdefgYhijklmyz ZYXdEfDGhIjKlMnOpQrStUvfWxYzIHGFEDzCBAjjDf", "CYabcdefghijjklmoyz ABCDDDEEFGGHIIKMOQSUWXYYZdfffhjjjlnprtvxzz")
	if !t.Failed() { println("ok 484 HEP_OK_TOKEN") }
	check(t, 485, "Cjmjumps", "Cjjmmpsu")
	if !t.Failed() { println("ok 485 HEP_OK_TOKEN") }
	check(t, 486, "abcdefghijklmnopqrstuvwxyabckdefghijklmnopqatellrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAHGFEDCBA", "aaabbccddeeeffgghhiijjkkkllllmmnnooppqqrrsstttuuvvwwxxyyz AABBCCDDDEEEFFGGGHHIIKMOQSUWXYYZdfhjlnprtvxz")
	if !t.Failed() { println("ok 486 HEP_OK_TOKEN") }
	check(t, 487, "col,lecAbCdEfGhIjKlMQrStUvWxYztion", ",ACEGIKMQSUWYbccdefhijlllnoorttvxz")
	if !t.Failed() { println("ok 487 HEP_OK_TOKEN") }
	check(t, 488, "ThquicODXoBrVMolknoont", "BDMOTVXchiklnnooooqrtu")
	if !t.Failed() { println("ok 488 HEP_OK_TOKEN") }
	check(t, 489, "jumpsZYXWVUTSRQPOMy", "MOPQRSTUVWXYZjmpsuy")
	if !t.Failed() { println("ok 489 HEP_OK_TOKEN") }
	check(t, 490, "sciencZYumpsCQ,PODCBAe,", ",,ABCCDOPQYZcceeimnpssu")
	if !t.Failed() { println("ok 490 HEP_OK_TOKEN") }
	check(t, 491, "oThohef", "Tefhhoo")
	if !t.Failed() { println("ok 491 HEP_OK_TOKEN") }
	check(t, 492, "passhe", "aehpss")
	if !t.Failed() { println("ok 492 HEP_OK_TOKEN") }
	check(t, 493, "ipsAbCdlazyEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZabddfhijllnpprstvxyzz")
	if !t.Failed() { println("ok 493 HEP_OK_TOKEN") }
	check(t, 494, "abcdefghijknoonPython", "Pabcdefghhijknnnoooty")
	if !t.Failed() { println("ok 494 HEP_OK_TOKEN") }
	check(t, 495, "p F     G H I      ythonord", "p F     G H I      dhnoorty")
	if !t.Failed() { println("ok 495 HEP_OK_TOKEN") }
	check(t, 496, "memBBcBlRory", "BBBRcelmmory")
	if !t.Failed() { println("ok 496 HEP_OK_TOKEN") }
	check(t, 497, "mIanagemanagemipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAent.ment.CdEfGhIjKlIMnQOpQrStIHGFEDCBAover", "..AAABBCCCCDDEEEEFFGGGGHHIIIIIIJKKKKLMMMNOOOPQQQQRSSSTUUVWWXYYZaaaabdddeeeeeffgghhijjllmmmmnnnnnnoppprrrsttttvvxz")
	if !t.Failed() { println("ok 497 HEP_OK_TOKEN") }
	check(t, 498, "My passwo rd is a secret. Pleas e do n", "My aopssw dr is a .ceerst Paels e do n")
	if !t.Failed() { println("ok 498 HEP_OK_TOKEN") }
	check(t, 499, "AbCdEfGhIjKlrMnKAbCdEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYz", "AACCEEGGGIIKKKKMMOOQQSSTUUWWYYYabbddeeffghhhiijjllmmnnnnpprrrrtttvvxxyzz")
	if !t.Failed() { println("ok 499 HEP_OK_TOKEN") }
}

func TestChunk0010(t *testing.T) {
	check(t, 500, "naAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYznot", "AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZabdddffhhjjllnnnnopprrtttvvxxzz")
	if !t.Failed() { println("ok 500 HEP_OK_TOKEN") }
	check(t, 501, "CjuC", "CCju")
	if !t.Failed() { println("ok 501 HEP_OK_TOKEN") }
	check(t, 502, "AbCdEfGhIjKlMpnYz", "ACEGIKMYbdfhjlnpz")
	if !t.Failed() { println("ok 502 HEP_OK_TOKEN") }
	check(t, 503, "ababcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBAckdefghijklmnogenerpurposepqatellrstuvwxyz", ",.ABCDEFGHIOQSTUWYaaaabbccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaaabccddeeeeeeffggghhiijjjkkkkllllmmnnnoooppppqqrrrrsssstttuuuvvwwxxyyzz")
	if !t.Failed() { println("ok 503 HEP_OK_TOKEN") }
	check(t, 504, "ojumpsZYXWVUTSRQPONMLKJIHGFE", "EFGHIJKLMNOPQRSTUVWXYZjmopsu")
	if !t.Failed() { println("ok 504 HEP_OK_TOKEN") }
	check(t, 505, "ZYXdEfDGhIjKlMnOpQrYzIHGFEDCBA", "ABCDDEEFGGHIIKMOQXYYZdfhjlnprz")
	if !t.Failed() { println("ok 505 HEP_OK_TOKEN") }
	check(t, 506, "     ", "     ")
	if !t.Failed() { println("ok 506 HEP_OK_TOKEN") }
	check(t, 507, "aatell", "aaellt")
	if !t.Failed() { println("ok 507 HEP_OK_TOKEN") }
	check(t, 508, "noonPython isThe quick broe laze.ntt", "Phnnnoooty Tehis cikqu beor .aelnttz")
	if !t.Failed() { println("ok 508 HEP_OK_TOKEN") }
	check(t, 509, "AbCdEfODXjumpsZYXWVUTSRQPOMVMolInGhIjKMlMnOpQrStUvWxYz", "ACDEGIIKMMMMOOOPQQRSSTUUVVWWXXYYZbdfhjjllmnnopprstuvxz")
	if !t.Failed() { println("ok 509 HEP_OK_TOKEN") }
	check(t, 510, "ZYXWVUTSRQPOMdokg.NMLKJIHGFEDCBAmanagement.", "..ABCDEFGHIJKLMMNOPQRSTUVWXYZaadeeggkmmnnot")
	if !t.Failed() { println("ok 510 HEP_OK_TOKEN") }
	check(t, 511, "T he qruick brown fox, jyumps over the lazy do.", "T eh cikqru bnorw ,fox jmpsuy eorv eht alyz .do")
	if !t.Failed() { println("ok 511 HEP_OK_TOKEN") }
	check(t, 512, "col,lecAbCMQrStUvWxYztion", ",ACMQSUWYbcceillnoorttvxz")
	if !t.Failed() { println("ok 512 HEP_OK_TOKEN") }
	check(t, 513, "abcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByAz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", "aabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffggghhijjkllmnnoppqrrrsttvvwxxyyzzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
	if !t.Failed() { println("ok 513 HEP_OK_TOKEN") }
	check(t, 514, "AbCdEfGhIjKcoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMylrMnKAbCI love python programmmanagemaentcomputerPython.ing. It issciequicknce,science,!dEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYz", ".AAAABCCCCDEEEFGGGHIIIIKKKMMMMOOQSSTaabbbccddddeeeffghhhijjkllmmmnnnnnnooopqrrrtttuuy elov hnopty ..Paaaaceeeggghimmmmmnnnnooopprrrtttuy It !,,EGGIKKMOOQQSSTUUWWYYYacccccdeeeeeefghhiiiiiijklmmnnnnnppqrrrssstttuvvxxyzz")
	if !t.Failed() { println("ok 514 HEP_OK_TOKEN") }
	check(t, 515, "abcdOTSAbCdEfGhIjKlMnOpQrStIHGFEDtttCBA", "AABCCDEEFGGHIIKMOOQSSTabbcddfhjlnprtttt")
	if !t.Failed() { println("ok 515 HEP_OK_TOKEN") }
	check(t, 516, "oCjabcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvfWxYzIHGFEDzCBAcoquickmanagemenjDf", "Cabcdefghijjklmoyz ABCDDDEEFGGHIIKMOQSUWXYYZaaccdeefffghijjklmmnnnopqrtuvxzz")
	if !t.Failed() { println("ok 516 HEP_OK_TOKEN") }
	check(t, 517, "love", "elov")
	if !t.Failed() { println("ok 517 HEP_OK_TOKEN") }
	check(t, 518, "passs \t\n\fZYXWVUTSRQPONMLKA\r\vA By C   D E F     G H I      ythono rd", "apsss \t\n\v\f\rAAKLMNOPQRSTUVWXYZ By C   D E F     G H I      hnooty dr")
	if !t.Failed() { println("ok 518 HEP_OK_TOKEN") }
	check(t, 519, "noonnt", "nnnoot")
	if !t.Failed() { println("ok 519 HEP_OK_TOKEN") }
	check(t, 520, "Inc c omputer sciequicknce, garbage collection is a form of aoutomatic memory management.", "Icn c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimoottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 520 HEP_OK_TOKEN") }
	check(t, 521, "AbCdEfGhIjKlrMnKOpQYrStUvWxYzpassordlanguage.", ".ACEGIKKMOQSUWYYaaabddefgghjllnnopprrrsstuvxz")
	if !t.Failed() { println("ok 521 HEP_OK_TOKEN") }
	check(t, 522, "qwkTzPZd", "PTZdkqwz")
	if !t.Failed() { println("ok 522 HEP_OK_TOKEN") }
	check(t, 523, "programming.", ".aggimmnoprr")
	if !t.Failed() { println("ok 523 HEP_OK_TOKEN") }
	check(t, 524, "collecmtion", "cceillmnoot")
	if !t.Failed() { println("ok 524 HEP_OK_TOKEN") }
	check(t, 525, "The  quick brown fZYXanWVUTSRQPONMLKAoxzjumps over th", "Teh  cikqu bnorw AKLMNOPQRSTUVWXYZafjmnopsuxz eorv ht")
	if !t.Failed() { println("ok 525 HEP_OK_TOKEN") }
	check(t, 526, "AbCdEfGhIjKlMZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAHGFEDCBApnYz", "AAABBCCCDDDEEEEFFGGGGHHIIIKKMMOQSUWXYYYZbddffhhjjllnnpprtvxzz")
	if !t.Failed() { println("ok 526 HEP_OK_TOKEN") }
	check(t, 527, "I love python programming. Itpasshe is so cool!", "I elov hnopty .aggimmnoprr Iaehpsst is os !cloo")
	if !t.Failed() { println("ok 527 HEP_OK_TOKEN") }
	check(t, 528, "CjumpsCIn computer sciequicknce, garbage collectin is a form oThef automatic memory managemipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAent.", "CCIjmnpsu cemoprtu ,ccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZaabddeefghijlmmnnnpprsttvxz")
	if !t.Failed() { println("ok 528 HEP_OK_TOKEN") }
	check(t, 529, "theanbcdefghijklemnopqrstuvwxyz", "abcdeeefghhijklmnnopqrsttuvwxyz")
	if !t.Failed() { println("ok 529 HEP_OK_TOKEN") }
	check(t, 530, "ppIipsAbCdEfGhIjqruickKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKXJIHGFEDCBAn", "AABCCDEEFGGHIIIJKKKLMMNOOPQQRSSTUUVWWXXYYZbcddfhiijklnnppppqrrstuvxz")
	if !t.Failed() { println("ok 530 HEP_OK_TOKEN") }
	check(t, 531, "coIn coomputer science, garbage coquickmanagemenu", "Icno cemooprtu ,cceeins aabeggr aacceegikmmnnoquu")
	if !t.Failed() { println("ok 531 HEP_OK_TOKEN") }
	check(t, 532, "coquickmanagemen", "aacceegikmmnnoqu")
	if !t.Failed() { println("ok 532 HEP_OK_TOKEN") }
	check(t, 533, "ZMLKJIHGFEDCBA", "ABCDEFGHIJKLMZ")
	if !t.Failed() { println("ok 533 HEP_OK_TOKEN") }
	check(t, 534, "coquickmmanagementThe qukick broe lazy dog..", "Taacceeeghikmmmnnoqtu cikkqu beor alyz ..dgo")
	if !t.Failed() { println("ok 534 HEP_OK_TOKEN") }
	check(t, 535, "In computer scieqIuicknce, garbage collectin is a form oThef automatic memory management.", "In cemoprtu ,Iccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 535 HEP_OK_TOKEN") }
	check(t, 536, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWT he qruick brown fox, jumps over the lazy do.xYzZYXWVUTSRQPnONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ACEGIKKMOQSTUWbdfhijlnpprstv eh cikqru bnorw ,fox jmpsu eorv eht alyz .ABCDEFGHIJKLMNOPQRSTUVWXYYZddnoxz")
	if !t.Failed() { println("ok 536 HEP_OK_TOKEN") }
	check(t, 537, "gabcdefghijklarmanagement.age", ".aaaaabcdeeeefgggghijklmmnnrt")
	if !t.Failed() { println("ok 537 HEP_OK_TOKEN") }
	check(t, 538, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghgijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffgggghhijjkllmnnoppqrrrsttvvwxxyyzz")
	if !t.Failed() { println("ok 538 HEP_OK_TOKEN") }
	check(t, 539, ".langguage.", "..aaeggglnu")
	if !t.Failed() { println("ok 539 HEP_OK_TOKEN") }
	check(t, 540, "general-purpg", "-aeegglnpprru")
	if !t.Failed() { println("ok 540 HEP_OK_TOKEN") }
	check(t, 541, "B", "B")
	if !t.Failed() { println("ok 541 HEP_OK_TOKEN") }
	check(t, 542, "ThsciZYXWVUTSAbCdEfGhIjKlMInequic", "ACEGIIKMSTTUVWXYZbccdefhhiijlnqsu")
	if !t.Failed() { println("ok 542 HEP_OK_TOKEN") }
	check(t, 543, "garbhoThefainterI love python programming. It issciequicknce,science,!ed,ge", "ITaabeefghhinorrt elov hnopty .aggimmnoprr It !,,,cccccdeeeeeegiiiiknnqsssu")
	if !t.Failed() { println("ok 543 HEP_OK_TOKEN") }
	check(t, 544, "memory", "emmory")
	if !t.Failed() { println("ok 544 HEP_OK_TOKEN") }
	check(t, 545, "passs \t\n\fZYXWVUTSRQPONMLKA\rabcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByAz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA\vA B C   D E F     G H I      ythonord", "apsss \t\n\f\rAKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffggghhijjkllmnnoppqrrrsttvvwxxyyzzz \vAABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz B C   D E F     G H I      dhnoorty")
	if !t.Failed() { println("ok 545 HEP_OK_TOKEN") }
	check(t, 546, "ababcdefghioThefmanagement.nOpQrStUvWxYzIHGFEscieqeuoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBAckdefghijklmnogenerpurposepqatellrstuvwxyz", ",.ABCDEFGHIOQSTUWYaaaabbccccdeeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaaabccddeeeeeeffggghhiijjjkkkkllllmmnnnoooppppqqrrrrsssstttuuuvvwwxxyyzz")
	if !t.Failed() { println("ok 546 HEP_OK_TOKEN") }
	check(t, 547, "CjumpmsCCC", "CCCCjmmpsu")
	if !t.Failed() { println("ok 547 HEP_OK_TOKEN") }
	check(t, 548, "Cjabcdefghijklmyz ZYXdEfGDGhIjKlnoonPython isThe quick broe laze.nttMnOpQrStUvWxYzIHGFEDCBAjjD", "Cabcdefghijjklmyz DEGGIKPXYZdfhhjlnnnoooty Tehis cikqu beor .ABCDDEFGHIMOQSUWYaejjlnnprtttvxzz")
	if !t.Failed() { println("ok 548 HEP_OK_TOKEN") }
	check(t, 549, "abcdOTSAbCdEfGhIjKlissciequicknce,science,!dEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYzEfGhIjKlMnKOpQrStUThehGvWxsbroeIHGFEDCBA", "!,,AABCCDEEEEFGGGGGGHIIIIKKKKKMMOOOOQQQSSSSTTTUUUWWWYYYaabbbccccccdddeeeeeeeefffghhhhhhiiiiiijjjklllmmnnnnnnopppqrrrrrssssttttuvvvxxxyzz")
	if !t.Failed() { println("ok 549 HEP_OK_TOKEN") }
}

func TestChunk0011(t *testing.T) {
	check(t, 550, "lov", "lov")
	if !t.Failed() { println("ok 550 HEP_OK_TOKEN") }
	check(t, 551, "XX", "XX")
	if !t.Failed() { println("ok 551 HEP_OK_TOKEN") }
	check(t, 552, "ZYXWVUTSRQPOMNMLKJIHGFEDOCBA", "ABCDEFGHIJKLMMNOOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 552 HEP_OK_TOKEN") }
	check(t, 553, "CjjjjjD", "CDjjjjj")
	if !t.Failed() { println("ok 553 HEP_OK_TOKEN") }
	check(t, 554, "abcdOTSAbCdEfGhIjKlissciequicknce,science,!dEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYzEfGhIjKlMnKOpQrStUThehGvWxsbroeIHGpassswordlaInFEDCBA", "!,,AABCCDEEEEFGGGGGGHIIIIIKKKKKMMOOOOQQQSSSSTTTUUUWWWYYYaaaabbbccccccddddeeeeeeeefffghhhhhhiiiiiijjjkllllmmnnnnnnnooppppqrrrrrrsssssssttttuvvvwxxxyzz")
	if !t.Failed() { println("ok 554 HEP_OK_TOKEN") }
	check(t, 555, "aabckdefghijklmnogenerpurposepqatellrstuvwxyznyone.NMLKIn computer science,  garbage col,lection is a forma of automatic memory management.JIHGFEDCBA", ".IKLMNaaabcdeeeeeefgghijkklllmnnnnnooopppqrrrssttuuvwxyyz cemoprtu ,cceeins  aabeggr ,cceillnoot is a afmor fo aacimottu emmory .ABCDEFGHIJaaeegmmnnt")
	if !t.Failed() { println("ok 555 HEP_OK_TOKEN") }
	check(t, 556, "fZYXanWVUTSRQPONMLKAox,", ",AKLMNOPQRSTUVWXYZafnox")
	if !t.Failed() { println("ok 556 HEP_OK_TOKEN") }
	check(t, 557, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbazgeabcdefghgijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffgggghhijjkllmnnoppqrrrsttvvwxxyyzzz")
	if !t.Failed() { println("ok 557 HEP_OK_TOKEN") }
	check(t, 558, "d", "d")
	if !t.Failed() { println("ok 558 HEP_OK_TOKEN") }
	check(t, 559, "thte", "ehtt")
	if !t.Failed() { println("ok 559 HEP_OK_TOKEN") }
	check(t, 560, "anyoGne.NMLKJIHGFEDCBA", ".ABCDEFGGHIJKLMNaennoy")
	if !t.Failed() { println("ok 560 HEP_OK_TOKEN") }
	check(t, 561, "Python is an interpreted, high-level, general-purpg langusciequoficknce,age.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru ,.aaccceeefggiiklnnoqsuu")
	if !t.Failed() { println("ok 561 HEP_OK_TOKEN") }
	check(t, 562, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzPython is an interpreted, high-level, general-purpg language.ZYXWVUTSRQPONdMLKJIHGFEDCBAonps    ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKKMOPQSUWYbdfhhjlnnoprttvxyz is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru .ABCDEFGHIJKLMNOPQRSTUVWXYZaadegglnnopsu    ")
	if !t.Failed() { println("ok 562 HEP_OK_TOKEN") }
	check(t, 563, "noonnPython", "Phnnnnoooty")
	if !t.Failed() { println("ok 563 HEP_OK_TOKEN") }
	check(t, 564, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWT he qruick brown fox, jumps over the lazy do.xYYzZYXWVUTSRQPnONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ACEGIKKMOQSTUWbdfhijlnpprstv eh cikqru bnorw ,fox jmpsu eorv eht alyz .ABCDEFGHIJKLMNOPQRSTUVWXYYYZddnoxz")
	if !t.Failed() { println("ok 564 HEP_OK_TOKEN") }
	check(t, 565, "BR", "BR")
	if !t.Failed() { println("ok 565 HEP_OK_TOKEN") }
	check(t, 566, "AbCdEfGhIjKlMnKOpQrStUvWxYzabcdefghijklmgarbhainterpreted,genopqrstuvwxyz ZYXWVUTSRQPONMLKA", ",ACEGIKKMOQSUWYaaabbbcdddeeeeeffggghhhiijjkllmnnnopppqrrrrrsttttuvvwxxyzz AKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 566 HEP_OK_TOKEN") }
	check(t, 567, "sciZYMXWVUTSAbCdEfGhIjKlMInequic", "ACEGIIKMMSTUVWXYZbccdefhiijlnqsu")
	if !t.Failed() { println("ok 567 HEP_OK_TOKEN") }
	check(t, 568, "In computer sciequicknce, garbage collection is a form of aThe  quick brown foxm, jumps over thutomatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo Taeh  cikqu bnorw ,fmox jmpsu eorv achimotttu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 568 HEP_OK_TOKEN") }
	check(t, 569, "Cjabcdefghijklmyz ZYqwkTzPZdUvWxYzIHGFEDCBAjjD", "Cabcdefghijjklmyz ABCDDEFGHIPTUWYYZZdjjkqvwxzz")
	if !t.Failed() { println("ok 569 HEP_OK_TOKEN") }
	check(t, 570, "passswPyIn computer sCciequicknpass science, garbage cabcdefghijkklmnopqrstuvwzxyz ZYXWVUTSRQPONMLKAoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu Cacceiiknpqsssu ,cceeins aabeggr abccdefghijkklmnopqrstuvwxyzz .AAABCCDEEFGGHIIKKLMMMMNOOOPQQRSSSTTUVWXYZaabcdddeeefghhijklmmmnnnnnooopqrrtttuuy")
	if !t.Failed() { println("ok 570 HEP_OK_TOKEN") }
	check(t, 571, "gabcdefghijklarmanagemtheentege", "aaaabcdeeeeeefgggghhijklmmnnrtt")
	if !t.Failed() { println("ok 571 HEP_OK_TOKEN") }
	check(t, 572, "noth", "hnot")
	if !t.Failed() { println("ok 572 HEP_OK_TOKEN") }
	check(t, 573, "ODXoBrVMo", "BDMOVXoor")
	if !t.Failed() { println("ok 573 HEP_OK_TOKEN") }
	check(t, 574, "cc", "cc")
	if !t.Failed() { println("ok 574 HEP_OK_TOKEN") }
	check(t, 575, "putueer", "eeprtuu")
	if !t.Failed() { println("ok 575 HEP_OK_TOKEN") }
	check(t, 576, "Inc c omputer sciequicknce, garbage collection is a form of aoutomatcgarbthageic memory management.", "Icn c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aaaabccegghimoortttu emmory .aaeegmmnnt")
	if !t.Failed() { println("ok 576 HEP_OK_TOKEN") }
	check(t, 577, "cchc", "ccch")
	if !t.Failed() { println("ok 577 HEP_OK_TOKEN") }
	check(t, 578, "abcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYgarmanagement.bageXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz .AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZaaaabbddeeefggghjlmmnnnprrttvxz")
	if !t.Failed() { println("ok 578 HEP_OK_TOKEN") }
	check(t, 579, "CCjuC", "CCCju")
	if !t.Failed() { println("ok 579 HEP_OK_TOKEN") }
	check(t, 580, "Iip \tH\nG H I      sAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAn", "Iip \t\nGH H I      AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnnprstvxz")
	if !t.Failed() { println("ok 580 HEP_OK_TOKEN") }
	check(t, 581, "ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstlazyuvwxykzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaaabcdefghijjkkllmnopqrsstuvwxyyzz")
	if !t.Failed() { println("ok 581 HEP_OK_TOKEN") }
	check(t, 582, "AbrownbCdmanagement..EfGhIjKlMQrStUvWxYz", "..ACEGIKMQSUWYaabbdeefghjlmmnnnorrttvwxz")
	if !t.Failed() { println("ok 582 HEP_OK_TOKEN") }
	check(t, 583, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzPython is an interpreted, high-level, general-purpg language.ZYXWVUTTSRQPONdMLKJIHGFEDCBAonps    ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKKMOPQSUWYbdfhhjlnnoprttvxyz is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru .ABCDEFGHIJKLMNOPQRSTTUVWXYZaadegglnnopsu    ")
	if !t.Failed() { println("ok 583 HEP_OK_TOKEN") }
	check(t, 584, "an", "an")
	if !t.Failed() { println("ok 584 HEP_OK_TOKEN") }
	check(t, 585, "I lovZYXWVUTSRQPONMLKAoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMye python programming. It issciequicknce,sci", "I .AAABCCDEEFGGHIIKKLMMMMNOOOPQQRSSSTTUVWXYZaabcdddeeeefghhijkllmmmnnnnnoooopqrrtttuuvy hnopty .aggimmnoprr It ,cccceeiiiiknqsssu")
	if !t.Failed() { println("ok 585 HEP_OK_TOKEN") }
	check(t, 586, "In computer sciZYXIWVCjjjDURTSRQPONMLKAeqlknce, garbage collectintMy passwo rd is a secret. Pleas e do not tell anyone.s a form oThef automatic memory managememanagement.JIHGFEDCBAEDCBAnt.", "In cemoprtu ,ACDIKLMNOPQRRSTUVWXYZcceeijjjklnqs aabeggr Mcceillnotty aopssw dr is a .ceerst Paels e do not ellt .aennosy a fmor Tefho aacimottu emmory ..AABBCCDDEEFGHIJaaaaeeeeggmmmmnnnntt")
	if !t.Failed() { println("ok 586 HEP_OK_TOKEN") }
	check(t, 587, "socoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMyyton", ".AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnnooooopqrrsttttuuyy")
	if !t.Failed() { println("ok 587 HEP_OK_TOKEN") }
	check(t, 588, "Fe", "Fe")
	if !t.Failed() { println("ok 588 HEP_OK_TOKEN") }
	check(t, 589, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhImemorIyIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIIIKMOQSUWXYYZdefhjlmmnoprrtvxyz")
	if !t.Failed() { println("ok 589 HEP_OK_TOKEN") }
	check(t, 590, "Ababcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPAbCdEfGhIjKlMZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAHGFEDCBApnYzONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYz", "Aabbcdefghijklmnopqrstuvwxyz AAAAABBBCCCCCCDDDDEEEEEEEFFFGGGGGGGHHHIIIIIIJKKKKKKLMMMMMNOOOOPQQQQRSSSSTUUUUVWWWWXXYYYYYYZZbbdddddffffhhhhjjjjllllnnnnpppprrrtttvvvxxxzzzz")
	if !t.Failed() { println("ok 590 HEP_OK_TOKEN") }
	check(t, 591, "agarbhinqukickmingCjjDa,gebcdefghijklmgarbhainteirpreted,genopqrstuvwxyz ZYlagnguage.VUTSRQPONMLKA", ",,CDaaaaabbbccddeeeeeefgggggghhhiiiiiijjjkkklmmnnnnoppqqrrrrrstttuuvwxyz .AKLMNOPQRSTUVYZaaeggglnu")
	if !t.Failed() { println("ok 591 HEP_OK_TOKEN") }
	check(t, 592, "ZYXWVUTSAbCdEfGhIjKlMI", "ACEGIIKMSTUVWXYZbdfhjl")
	if !t.Failed() { println("ok 592 HEP_OK_TOKEN") }
	check(t, 593, "garbhCjjDai,ge", ",CDaabegghijjr")
	if !t.Failed() { println("ok 593 HEP_OK_TOKEN") }
	check(t, 594, "l", "l")
	if !t.Failed() { println("ok 594 HEP_OK_TOKEN") }
	check(t, 595, "collction", "ccillnoot")
	if !t.Failed() { println("ok 595 HEP_OK_TOKEN") }
	check(t, 596, "gaAbabcdefghijklmnopqrstuvwxyz", "Aaabbcdefgghijklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 596 HEP_OK_TOKEN") }
	check(t, 597, "language.ZYXWVUTSRQPONdMLKJIHGFEDCBAonps", ".ABCDEFGHIJKLMNOPQRSTUVWXYZaadegglnnopsu")
	if !t.Failed() { println("ok 597 HEP_OK_TOKEN") }
	check(t, 598, "IipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLDCBAn", "AABCCDEGIIKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnnpprstvxz")
	if !t.Failed() { println("ok 598 HEP_OK_TOKEN") }
	check(t, 599, "nooonPython isThe quick broe laze.ntt", "Phnnnooooty Tehis cikqu beor .aelnttz")
	if !t.Failed() { println("ok 599 HEP_OK_TOKEN") }
}

func TestChunk0012(t *testing.T) {
	check(t, 600, "formaAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTmnopqrstuvwxyzRQPONdMLKJIHGFEDCBAonps", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSTUUVWWXYYZabddffhjlmmnnnooopppqrrrssttuvvwxxyzz")
	if !t.Failed() { println("ok 600 HEP_OK_TOKEN") }
	check(t, 601, "FZYXWVUTSRQPOMdokg.NMLKJIHGFEDCBAmanagement.", "..ABCDEFFGHIJKLMMNOPQRSTUVWXYZaadeeggkmmnnot")
	if !t.Failed() { println("ok 601 HEP_OK_TOKEN") }
	check(t, 602, "In ssc omputer sciequimemory management.", "In css emoprtu ceeiimmoqrsuy .aaeegmmnnt")
	if !t.Failed() { println("ok 602 HEP_OK_TOKEN") }
	check(t, 603, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKs    ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKbdfhjs    ")
	if !t.Failed() { println("ok 603 HEP_OK_TOKEN") }
	check(t, 604, "coquCjmjumpsickmanagemenu", "Caacceegijjkmmmmnnopqsuuu")
	if !t.Failed() { println("ok 604 HEP_OK_TOKEN") }
	check(t, 605, "quickbrown", "bciknoqruw")
	if !t.Failed() { println("ok 605 HEP_OK_TOKEN") }
	check(t, 606, "managememanagement.JIHGFEDCBAEDCBAnt.", "..AABBCCDDEEFGHIJaaaaeeeeggmmmmnnnntt")
	if !t.Failed() { println("ok 606 HEP_OK_TOKEN") }
	check(t, 607, "ihigh-level,", ",-eeghhiillv")
	if !t.Failed() { println("ok 607 HEP_OK_TOKEN") }
	check(t, 608, "noonPyoython", "Phnnnooootyy")
	if !t.Failed() { println("ok 608 HEP_OK_TOKEN") }
	check(t, 609, "ababcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz", ",.ABCDEFGHIOQSTUWYaaaabbccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz")
	if !t.Failed() { println("ok 609 HEP_OK_TOKEN") }
	check(t, 610, "By", "By")
	if !t.Failed() { println("ok 610 HEP_OK_TOKEN") }
	check(t, 611, "I love pythorn progrEamming. It is so cool!", "I elov hnoprty .Eaggimmnoprr It is os !cloo")
	if !t.Failed() { println("ok 611 HEP_OK_TOKEN") }
	check(t, 612, "gV", "Vg")
	if !t.Failed() { println("ok 612 HEP_OK_TOKEN") }
	check(t, 613, "nooonPython isThe quick broe t", "Phnnnooooty Tehis cikqu beor t")
	if !t.Failed() { println("ok 613 HEP_OK_TOKEN") }
	check(t, 614, "I love pythor so cool!", "I elov hoprty os !cloo")
	if !t.Failed() { println("ok 614 HEP_OK_TOKEN") }
	check(t, 615, "PythAbabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYzon is an interpreted, high-level, general-purpose nprogramming language.", "APabbcdefghhijklmnopqrsttuvwxyyz AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZbdddffhhjjllnnnopprrttvvxxzz is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnnoprr .aaegglnu")
	if !t.Failed() { println("ok 615 HEP_OK_TOKEN") }
	check(t, 616, "  ", "  ")
	if !t.Failed() { println("ok 616 HEP_OK_TOKEN") }
	check(t, 617, "1", "1")
	if !t.Failed() { println("ok 617 HEP_OK_TOKEN") }
	check(t, 618, "1 2", "1 2")
	if !t.Failed() { println("ok 618 HEP_OK_TOKEN") }
	check(t, 619, " ", " ")
	if !t.Failed() { println("ok 619 HEP_OK_TOKEN") }
	check(t, 620, "\n", "\n")
	if !t.Failed() { println("ok 620 HEP_OK_TOKEN") }
	check(t, 621, "\t", "\t")
	if !t.Failed() { println("ok 621 HEP_OK_TOKEN") }
	check(t, 622, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
	if !t.Failed() { println("ok 622 HEP_OK_TOKEN") }
	check(t, 623, "ABCDEFGHIJKLMNOPQRSTUWXYZ", "ABCDEFGHIJKLMNOPQRSTUWXYZ")
	if !t.Failed() { println("ok 623 HEP_OK_TOKEN") }
	check(t, 624, "1234567890", "0123456789")
	if !t.Failed() { println("ok 624 HEP_OK_TOKEN") }
	check(t, 625, "aaaaa bbbbb ccccc", "aaaaa bbbbb ccccc")
	if !t.Failed() { println("ok 625 HEP_OK_TOKEN") }
	check(t, 626, "quick", "cikqu")
	if !t.Failed() { println("ok 626 HEP_OK_TOKEN") }
	check(t, 627, "password", "adoprssw")
	if !t.Failed() { println("ok 627 HEP_OK_TOKEN") }
	check(t, 628, "AbCdEfGhIjKlMofnOpQrStUvWxYz", "ACEGIKMOQSUWYbdffhjlnoprtvxz")
	if !t.Failed() { println("ok 628 HEP_OK_TOKEN") }
	check(t, 629, "In computer science, garbage collection is a form of automatic memory managmement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 629 HEP_OK_TOKEN") }
	check(t, 630, "abcdofFEDCBA", "ABCDEFabcdfo")
	if !t.Failed() { println("ok 630 HEP_OK_TOKEN") }
	check(t, 631, "AbCdEfGhIjKlMofnOjpQrStUvWxYz", "ACEGIKMOQSUWYbdffhjjlnoprtvxz")
	if !t.Failed() { println("ok 631 HEP_OK_TOKEN") }
	check(t, 632, "programming", "aggimmnoprr")
	if !t.Failed() { println("ok 632 HEP_OK_TOKEN") }
	check(t, 633, "Imn computer science, garbage collection is a form of automatic memory managmement.", "Imn cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 633 HEP_OK_TOKEN") }
	check(t, 634, "ThTe", "TTeh")
	if !t.Failed() { println("ok 634 HEP_OK_TOKEN") }
	check(t, 635, "In computer scquickent.", "In cemoprtu .cceiknqstu")
	if !t.Failed() { println("ok 635 HEP_OK_TOKEN") }
	check(t, 636, "AbCdEfGhIjinterpreted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjlnnopprrrtttvxz")
	if !t.Failed() { println("ok 636 HEP_OK_TOKEN") }
	check(t, 637, "Pyothon is an interpreted, high-level, general-purpose programming language.", "Phnooty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 637 HEP_OK_TOKEN") }
	check(t, 638, "quic", "ciqu")
	if !t.Failed() { println("ok 638 HEP_OK_TOKEN") }
	check(t, 639, "The quick brown fox, jumps ovzer the lazy dog.", "Teh cikqu bnorw ,fox jmpsu eorvz eht alyz .dgo")
	if !t.Failed() { println("ok 639 HEP_OK_TOKEN") }
	check(t, 640, "I love pythonform programming. It is so cool!", "I elov fhmnooprty .aggimmnoprr It is os !cloo")
	if !t.Failed() { println("ok 640 HEP_OK_TOKEN") }
	check(t, 641, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFECDCBA", "abcdefghijklmnopqrstuvwxyz ABCCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 641 HEP_OK_TOKEN") }
	check(t, 642, "pythonm", "hmnopty")
	if !t.Failed() { println("ok 642 HEP_OK_TOKEN") }
	check(t, 643, "programmin", "agimmnoprr")
	if !t.Failed() { println("ok 643 HEP_OK_TOKEN") }
	check(t, 644, "ovzer", "eorvz")
	if !t.Failed() { println("ok 644 HEP_OK_TOKEN") }
	check(t, 645, "abcdefghijklmnopqrstuvwIxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "Iabcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 645 HEP_OK_TOKEN") }
	check(t, 646, "abcdopythonfFEDCBA", "ABCDEFabcdfhnoopty")
	if !t.Failed() { println("ok 646 HEP_OK_TOKEN") }
	check(t, 647, "oveorr", "eoorrv")
	if !t.Failed() { println("ok 647 HEP_OK_TOKEN") }
	check(t, 648, "AbCdEnfGhIjinterpreted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjlnnnopprrrtttvxz")
	if !t.Failed() { println("ok 648 HEP_OK_TOKEN") }
	check(t, 649, "cool!", "!cloo")
	if !t.Failed() { println("ok 649 HEP_OK_TOKEN") }
}

func TestChunk0013(t *testing.T) {
	check(t, 650, " \t\n\f\r\v A B C   D E F     G H I      ", " \t\n\v\f\r A B C   D E F     G H I      ")
	if !t.Failed() { println("ok 650 HEP_OK_TOKEN") }
	check(t, 651, "AtbCdEfGhIIjKlMofnOjpQrStUvWxYz", "ACEGIIKMOQSUWYbdffhjjlnoprttvxz")
	if !t.Failed() { println("ok 651 HEP_OK_TOKEN") }
	check(t, 652, "do", "do")
	if !t.Failed() { println("ok 652 HEP_OK_TOKEN") }
	check(t, 653, "cooZYXWVUTSRQPONMLKJIHGFECDCBA", "ABCCDEFGHIJKLMNOPQRSTUVWXYZcoo")
	if !t.Failed() { println("ok 653 HEP_OK_TOKEN") }
	check(t, 654, "I love python programming. mIt is so cool!", "I elov hnopty .aggimmnoprr Imt is os !cloo")
	if !t.Failed() { println("ok 654 HEP_OK_TOKEN") }
	check(t, 655, "qui \t\n\f\r\vA B C   D E F     G H I      k", "iqu \t\n\v\f\rA B C   D E F     G H I      k")
	if !t.Failed() { println("ok 655 HEP_OK_TOKEN") }
	check(t, 656, "G", "G")
	if !t.Failed() { println("ok 656 HEP_OK_TOKEN") }
	check(t, 657, "rammin", "aimmnr")
	if !t.Failed() { println("ok 657 HEP_OK_TOKEN") }
	check(t, 658, "AtbStUvWxYz", "ASUWYbttvxz")
	if !t.Failed() { println("ok 658 HEP_OK_TOKEN") }
	check(t, 659, "In computer science, garbage collection is a form of managmmanagmeprogrammingment.ement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo ..aaaaaeeeeggggimmmmmmmmnnnnnoprrtt")
	if !t.Failed() { println("ok 659 HEP_OK_TOKEN") }
	check(t, 660, "The quick bmrown fox, jumps ovzer the lazy dog.", "Teh cikqu bmnorw ,fox jmpsu eorvz eht alyz .dgo")
	if !t.Failed() { println("ok 660 HEP_OK_TOKEN") }
	check(t, 661, "TThTe", "TTTeh")
	if !t.Failed() { println("ok 661 HEP_OK_TOKEN") }
	check(t, 662, "Imn computer science,l garbage collection is a form of automatic memory managmement.", "Imn cemoprtu ,cceeilns aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 662 HEP_OK_TOKEN") }
	check(t, 663, "qui", "iqu")
	if !t.Failed() { println("ok 663 HEP_OK_TOKEN") }
	check(t, 664, "Pytprogramminhon", "Paghimmnnooprrty")
	if !t.Failed() { println("ok 664 HEP_OK_TOKEN") }
	check(t, 665, "TThe", "TTeh")
	if !t.Failed() { println("ok 665 HEP_OK_TOKEN") }
	check(t, 666, "qui \t\n\f\r\vA B C   D E F     G H I      Fk", "iqu \t\n\v\f\rA B C   D E F     G H I      Fk")
	if !t.Failed() { println("ok 666 HEP_OK_TOKEN") }
	check(t, 667, "GG", "GG")
	if !t.Failed() { println("ok 667 HEP_OK_TOKEN") }
	check(t, 668, "In computer science, garbage collection is a form of automatic memoray managmement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu aemmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 668 HEP_OK_TOKEN") }
	check(t, 669, "I love python!", "I elov !hnopty")
	if !t.Failed() { println("ok 669 HEP_OK_TOKEN") }
	check(t, 670, "Pyothon", "Phnooty")
	if !t.Failed() { println("ok 670 HEP_OK_TOKEN") }
	check(t, 671, " \t\n\f\r\v A B C   D E F   ", " \t\n\v\f\r A B C   D E F   ")
	if !t.Failed() { println("ok 671 HEP_OK_TOKEN") }
	check(t, 672, ",KlMofnOjpQrStU", ",KMOQSUfjlnoprt")
	if !t.Failed() { println("ok 672 HEP_OK_TOKEN") }
	check(t, 673, "The kfox, jumps over the lazy dog.", "Teh ,fkox jmpsu eorv eht alyz .dgo")
	if !t.Failed() { println("ok 673 HEP_OK_TOKEN") }
	check(t, 674, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      Fk")
	if !t.Failed() { println("ok 674 HEP_OK_TOKEN") }
	check(t, 675, "I love pythonform prognramming. formIt is so cool!", "I elov fhmnooprty .aggimmnnoprr Ifmort is os !cloo")
	if !t.Failed() { println("ok 675 HEP_OK_TOKEN") }
	check(t, 676, "interpretede,", ",deeeeinprrtt")
	if !t.Failed() { println("ok 676 HEP_OK_TOKEN") }
	check(t, 677, " \t\n\f\r\v A B C   D E F   I love pythonform prognramming. InformIt is so cool!", " \t\n\v\f\r A B C   D E F   I elov fhmnooprty .aggimmnnoprr IIfmnort is os !cloo")
	if !t.Failed() { println("ok 677 HEP_OK_TOKEN") }
	check(t, 678, "abcdefghijklmnopqrstuvwIxyz ZYXWVUTSRQPONMLKJIHGFEDC", "Iabcdefghijklmnopqrstuvwxyz CDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 678 HEP_OK_TOKEN") }
	check(t, 679, "oveovrr", "eoorrvv")
	if !t.Failed() { println("ok 679 HEP_OK_TOKEN") }
	check(t, 680, "In compIuter scquickent.", "In Icemoprtu .cceiknqstu")
	if !t.Failed() { println("ok 680 HEP_OK_TOKEN") }
	check(t, 681, "ddo", "ddo")
	if !t.Failed() { println("ok 681 HEP_OK_TOKEN") }
	check(t, 682, "taqU", "Uaqt")
	if !t.Failed() { println("ok 682 HEP_OK_TOKEN") }
	check(t, 683, "tqU", "Uqt")
	if !t.Failed() { println("ok 683 HEP_OK_TOKEN") }
	check(t, 684, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      k", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      k")
	if !t.Failed() { println("ok 684 HEP_OK_TOKEN") }
	check(t, 685, "I love python programmpythonforming. mIt ool!", "I elov hnopty .afgghimmmnnooopprrrty Imt !loo")
	if !t.Failed() { println("ok 685 HEP_OK_TOKEN") }
	check(t, 686, "Imn", "Imn")
	if !t.Failed() { println("ok 686 HEP_OK_TOKEN") }
	check(t, 687, "dog", "dgo")
	if !t.Failed() { println("ok 687 HEP_OK_TOKEN") }
	check(t, 688, "n", "n")
	if !t.Failed() { println("ok 688 HEP_OK_TOKEN") }
	check(t, 689, "nist", "inst")
	if !t.Failed() { println("ok 689 HEP_OK_TOKEN") }
	check(t, 690, "programmpythonforming.", ".afgghimmmnnooopprrrty")
	if !t.Failed() { println("ok 690 HEP_OK_TOKEN") }
	check(t, 691, "IIn", "IIn")
	if !t.Failed() { println("ok 691 HEP_OK_TOKEN") }
	check(t, 692, "ZYXWVUTSRQPONMLKJIHGFEDC", "CDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 692 HEP_OK_TOKEN") }
	check(t, 693, "My password is a secret. Please do not tell anyonIn computer scquickent.e.", "My adoprssw is a .ceerst Paeels do not ellt Iannnoy cemoprtu ..cceeiknqstu")
	if !t.Failed() { println("ok 693 HEP_OK_TOKEN") }
	check(t, 694, "AbCdEfGhIjKlMofnOpQrStUvqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      FkWxYz", "ACEGIKMOQSUbdffhijlnopqrtuv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      FWYkxz")
	if !t.Failed() { println("ok 694 HEP_OK_TOKEN") }
	check(t, 695, "kfox,", ",fkox")
	if !t.Failed() { println("ok 695 HEP_OK_TOKEN") }
	check(t, 696, "form", "fmor")
	if !t.Failed() { println("ok 696 HEP_OK_TOKEN") }
	check(t, 697, "python", "hnopty")
	if !t.Failed() { println("ok 697 HEP_OK_TOKEN") }
	check(t, 698, "pynm", "mnpy")
	if !t.Failed() { println("ok 698 HEP_OK_TOKEN") }
	check(t, 699, "pythonform", "fhmnooprty")
	if !t.Failed() { println("ok 699 HEP_OK_TOKEN") }
}

func TestChunk0014(t *testing.T) {
	check(t, 700, "pytthonm", "hmnoptty")
	if !t.Failed() { println("ok 700 HEP_OK_TOKEN") }
	check(t, 701, "abcdefghijklmnopqrstuvwxyz ZLKJIHGFECDCBA", "abcdefghijklmnopqrstuvwxyz ABCCDEFGHIJKLZ")
	if !t.Failed() { println("ok 701 HEP_OK_TOKEN") }
	check(t, 702, "ZUYXWVUTSRQPONMLKJIHGFEDC", "CDEFGHIJKLMNOPQRSTUUVWXYZ")
	if !t.Failed() { println("ok 702 HEP_OK_TOKEN") }
	check(t, 703, "BI love pythonform prognramming.r formIt is so cool!", "BI elov fhmnooprty .aggimmnnoprrr Ifmort is os !cloo")
	if !t.Failed() { println("ok 703 HEP_OK_TOKEN") }
	check(t, 704, "DyuqFG", "DFGquy")
	if !t.Failed() { println("ok 704 HEP_OK_TOKEN") }
	check(t, 705, "dogkfox,", ",dfgkoox")
	if !t.Failed() { println("ok 705 HEP_OK_TOKEN") }
	check(t, 706, "EE", "EE")
	if !t.Failed() { println("ok 706 HEP_OK_TOKEN") }
	check(t, 707, "pythonmm", "hmmnopty")
	if !t.Failed() { println("ok 707 HEP_OK_TOKEN") }
	check(t, 708, "prognramming.", ".aggimmnnoprr")
	if !t.Failed() { println("ok 708 HEP_OK_TOKEN") }
	check(t, 709, "Pyothon is an interpreted, high-leovervel, general-purpose programming language.", "Phnooty is an ,deeeinprrtt ,-eeeghhillorvv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 709 HEP_OK_TOKEN") }
	check(t, 710, "BhAPVKZstO", "ABKOPVZhst")
	if !t.Failed() { println("ok 710 HEP_OK_TOKEN") }
	check(t, 711, "ddddo", "ddddo")
	if !t.Failed() { println("ok 711 HEP_OK_TOKEN") }
	check(t, 712, "fox,", ",fox")
	if !t.Failed() { println("ok 712 HEP_OK_TOKEN") }
	check(t, 713, "programmning", "aggimmnnoprr")
	if !t.Failed() { println("ok 713 HEP_OK_TOKEN") }
	check(t, 714, "The quick brown fox, jumps ovzer thdoge lazy dog.", "Teh cikqu bnorw ,fox jmpsu eorvz deghot alyz .dgo")
	if !t.Failed() { println("ok 714 HEP_OK_TOKEN") }
	check(t, 715, "programmnpytthonming", "agghimmmnnnoopprrtty")
	if !t.Failed() { println("ok 715 HEP_OK_TOKEN") }
	check(t, 716, "abbcccdddI love pythonform prognramming. formIt is so cool!deeeeeffffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifmort is os !cdeeeeeffffffloo")
	if !t.Failed() { println("ok 716 HEP_OK_TOKEN") }
	check(t, 717, "manaagt.", ".aaagmnt")
	if !t.Failed() { println("ok 717 HEP_OK_TOKEN") }
	check(t, 718, "Myyy", "Myyy")
	if !t.Failed() { println("ok 718 HEP_OK_TOKEN") }
	check(t, 719, "isD", "Dis")
	if !t.Failed() { println("ok 719 HEP_OK_TOKEN") }
	check(t, 720, "I love py \t\n\f\r\v A B C   D E F     G H I      thon programmpythonforming. mIt ool!", "I elov py \t\n\v\f\r A B C   D E F     G H I      hnot .afgghimmmnnooopprrrty Imt !loo")
	if !t.Failed() { println("ok 720 HEP_OK_TOKEN") }
	check(t, 721, "ttqU", "Uqtt")
	if !t.Failed() { println("ok 721 HEP_OK_TOKEN") }
	check(t, 722, "The quick brown fox, jumps ovzer thdoge lazy dog", "Teh cikqu bnorw ,fox jmpsu eorvz deghot alyz dgo")
	if !t.Failed() { println("ok 722 HEP_OK_TOKEN") }
	check(t, 723, "AbCdEnfGhIjinterpreted,KlMofnOjpQrStUGGvWxYz", ",ACEGGGIKMOQSUWYbddeeeffhijjlnnnopprrrtttvxz")
	if !t.Failed() { println("ok 723 HEP_OK_TOKEN") }
	check(t, 724, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefghijklmnopqrstuvwxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyzz")
	if !t.Failed() { println("ok 724 HEP_OK_TOKEN") }
	check(t, 725, "qui \t\n \t\n\f\r\vA B C   D E F      I      \f\r\vA B C   D E F     G H I      k", "iqu \t\n \t\n\v\f\rA B C   D E F      I      \v\f\rA B C   D E F     G H I      k")
	if !t.Failed() { println("ok 725 HEP_OK_TOKEN") }
	check(t, 726, "pbrownrogranammin", "aabgimmnnnooprrrw")
	if !t.Failed() { println("ok 726 HEP_OK_TOKEN") }
	check(t, 727, "ZYXWVMy password is a secret. Please do not tell anyone.UTSRQPONMLKJIHGFEDC", "MVWXYZy adoprssw is a .ceerst Paeels do not ellt .CDEFGHIJKLMNOPQRSTUaennoy")
	if !t.Failed() { println("ok 727 HEP_OK_TOKEN") }
	check(t, 728, "AbCdEfGhIjinterpreted,KlMofnOjpQrStUv", ",ACEGIKMOQSUbddeeeffhijjlnnopprrrtttv")
	if !t.Failed() { println("ok 728 HEP_OK_TOKEN") }
	check(t, 729, " \t\n\f\r\vA B C   D E F     G H I      G", " \t\n\v\f\rA B C   D E F     G H I      G")
	if !t.Failed() { println("ok 729 HEP_OK_TOKEN") }
	check(t, 730, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
	if !t.Failed() { println("ok 730 HEP_OK_TOKEN") }
	check(t, 731, "I love p \t\n\f\r\v A B C   D E F     G H I      ython!", "I elov p \t\n\v\f\r A B C   D E F     G H I      !hnoty")
	if !t.Failed() { println("ok 731 HEP_OK_TOKEN") }
	check(t, 732, "I love p \t\n\f\r\v A B C   D E F      G H I      ython!", "I elov p \t\n\v\f\r A B C   D E F      G H I      !hnoty")
	if !t.Failed() { println("ok 732 HEP_OK_TOKEN") }
	check(t, 733, "BI lovAbCdEfGhIjinterpreted,KlMofnOjpQrStUvWxYze pythonform prognramming.r formIt is so cool!", "BI ,ACEGIKMOQSUWYbddeeeeffhijjllnnoopprrrtttvvxz fhmnooprty .aggimmnnoprrr Ifmort is os !cloo")
	if !t.Failed() { println("ok 733 HEP_OK_TOKEN") }
	check(t, 734, "I love pythabbcccddddeeeeeffffffon programm", "I elov abbcccddddeeeeeffffffhnopty agmmoprr")
	if !t.Failed() { println("ok 734 HEP_OK_TOKEN") }
	check(t, 735, "FI love python programming. It is so cool!", "FI elov hnopty .aggimmnoprr It is os !cloo")
	if !t.Failed() { println("ok 735 HEP_OK_TOKEN") }
	check(t, 736, "IIZYXWVUTSRQPONMLKJIHGFEDCn", "CDEFGHIIIJKLMNOPQRSTUVWXYZn")
	if !t.Failed() { println("ok 736 HEP_OK_TOKEN") }
	check(t, 737, "Thie quick brown fox, jumps ovzer thdoge lazy dog.", "Tehi cikqu bnorw ,fox jmpsu eorvz deghot alyz .dgo")
	if !t.Failed() { println("ok 737 HEP_OK_TOKEN") }
	check(t, 738, "Imn computer science, garbage collection is a form of automatic memory managmequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      Fkment.", "Imn cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory aaegimmnqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      .Fekmnt")
	if !t.Failed() { println("ok 738 HEP_OK_TOKEN") }
	check(t, 739, "E", "E")
	if !t.Failed() { println("ok 739 HEP_OK_TOKEN") }
	check(t, 740, "In computer science, garbage collection is a form of automatic memory managmement.own", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnnotw")
	if !t.Failed() { println("ok 740 HEP_OK_TOKEN") }
	check(t, 741, ",KlMofnOjp \t\n\f\r\v A B C   D E F   I love pythonform prognramming. InformIt is so cool!QrStU", ",KMOfjlnop \t\n\v\f\r A B C   D E F   I elov fhmnooprty .aggimmnnoprr IIfmnort is os !QSUcloort")
	if !t.Failed() { println("ok 741 HEP_OK_TOKEN") }
	check(t, 742, ",KlMofnOjpQrSt,U", ",,KMOQSUfjlnoprt")
	if !t.Failed() { println("ok 742 HEP_OK_TOKEN") }
	check(t, 743, "abbcccdddI lodeeeeeffffff", "Iabbcccddd deeeeefffffflo")
	if !t.Failed() { println("ok 743 HEP_OK_TOKEN") }
	check(t, 744, "py", "py")
	if !t.Failed() { println("ok 744 HEP_OK_TOKEN") }
	check(t, 745, "qui \t\n\f\r\vA B C    D E F     G H I      Fk", "iqu \t\n\v\f\rA B C    D E F     G H I      Fk")
	if !t.Failed() { println("ok 745 HEP_OK_TOKEN") }
	check(t, 746, "abcdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBA", "ABCCDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhnnoopty")
	if !t.Failed() { println("ok 746 HEP_OK_TOKEN") }
	check(t, 747, " \t\n\f\r\v A B C   D E F   I love pythonform prognraabbcccdddI love pythonform prognramming. formIt is so cool!deeeeepffffffmming. InformIt is so cool!", " \t\n\v\f\r A B C   D E F   I elov fhmnooprty Iaabbcccdddgnoprr elov fhmnooprty .aggimmnnoprr Ifmort is os !.cdeeeeeffffffgilmmnoop IIfmnort is os !cloo")
	if !t.Failed() { println("ok 747 HEP_OK_TOKEN") }
	check(t, 748, "Jcr", "Jcr")
	if !t.Failed() { println("ok 748 HEP_OK_TOKEN") }
	check(t, 749, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D EZYXWVUTSRQPONMLKJIHGFEDCBA F     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D ABCDEEFGHIJKLMNOPQRSTUVWXYZ F     G H I      Fk")
	if !t.Failed() { println("ok 749 HEP_OK_TOKEN") }
}

func TestChunk0015(t *testing.T) {
	check(t, 750, "In computer science, garbage collecti on is a form of automatic memoray managmement.", "In cemoprtu ,cceeins aabeggr cceillot no is a fmor fo aacimottu aemmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 750 HEP_OK_TOKEN") }
	check(t, 751, "anyone.UTSRQPONMLKJIHGFEDC", ".CDEFGHIJKLMNOPQRSTUaennoy")
	if !t.Failed() { println("ok 751 HEP_OK_TOKEN") }
	check(t, 752, "qu", "qu")
	if !t.Failed() { println("ok 752 HEP_OK_TOKEN") }
	check(t, 753, "scquickent.", ".cceiknqstu")
	if !t.Failed() { println("ok 753 HEP_OK_TOKEN") }
	check(t, 754, "IIEZYXWVUTSRQPONMLKJIHGFEDCn", "CDEEFGHIIIJKLMNOPQRSTUVWXYZn")
	if !t.Failed() { println("ok 754 HEP_OK_TOKEN") }
	check(t, 755, "dddo", "dddo")
	if !t.Failed() { println("ok 755 HEP_OK_TOKEN") }
	check(t, 756, "abcdefghijklmnopqrstuvGwIxyz ZYXWVUTSRQPONMLKJIHGFEDC", "GIabcdefghijklmnopqrstuvwxyz CDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 756 HEP_OK_TOKEN") }
	check(t, 757, "abjcdefghijklmnopqrstuvGwIxyz", "GIabcdefghijjklmnopqrstuvwxyz")
	if !t.Failed() { println("ok 757 HEP_OK_TOKEN") }
	check(t, 758, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefghijklmanopqrstuvwxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaaabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyzz")
	if !t.Failed() { println("ok 758 HEP_OK_TOKEN") }
	check(t, 759, "abctdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBA", "ABCCDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhnnooptty")
	if !t.Failed() { println("ok 759 HEP_OK_TOKEN") }
	check(t, 760, "managmequi", "aaegimmnqu")
	if !t.Failed() { println("ok 760 HEP_OK_TOKEN") }
	check(t, 761, "pytthonming", "ghimnnoptty")
	if !t.Failed() { println("ok 761 HEP_OK_TOKEN") }
	check(t, 762, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vpbrownrogranamminA B C   D E Fkfox,     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rAaabgimmnnnooprrrw B C   D E ,Ffkox     G H I      Fk")
	if !t.Failed() { println("ok 762 HEP_OK_TOKEN") }
	check(t, 763, "BI love pythonform prognramming.r formItquis so cool!", "BI elov fhmnooprty .aggimmnnoprrr Ifimoqrstu os !cloo")
	if !t.Failed() { println("ok 763 HEP_OK_TOKEN") }
	check(t, 764, "MMy", "MMy")
	if !t.Failed() { println("ok 764 HEP_OK_TOKEN") }
	check(t, 765, "TTisDe", "DTTeis")
	if !t.Failed() { println("ok 765 HEP_OK_TOKEN") }
	check(t, 766, "aabbcceeddbffggghhhiijjkklmmnnoThieuuvvwwxxyyzz", "Taabbbccddeeeffggghhhhiiijjkklmmnnouuvvwwxxyyzz")
	if !t.Failed() { println("ok 766 HEP_OK_TOKEN") }
	check(t, 767, "My password is a secool!cret. Please do not teGll anyone.", "My adoprssw is a !.cceeloorst Paeels do not Gellt .aennoy")
	if !t.Failed() { println("ok 767 HEP_OK_TOKEN") }
	check(t, 768, "pyqui \t\n \t\n\f\r\vA B C   D E F      I      \f\r\vA B C   D E F     G H I      kthoynm", "ipquy \t\n \t\n\v\f\rA B C   D E F      I      \v\f\rA B C   D E F     G H I      hkmnoty")
	if !t.Failed() { println("ok 768 HEP_OK_TOKEN") }
	check(t, 769, "BI love pythonform prognramfox,ming.r formIt is so cool!", "BI elov fhmnooprty ,.afggimmnnooprrrx Ifmort is os !cloo")
	if !t.Failed() { println("ok 769 HEP_OK_TOKEN") }
	check(t, 770, "Ipythonmmmn", "Ihmmmnnopty")
	if !t.Failed() { println("ok 770 HEP_OK_TOKEN") }
	check(t, 771, "pyttnisthonm", "himnnopsttty")
	if !t.Failed() { println("ok 771 HEP_OK_TOKEN") }
	check(t, 772, "science,l", ",cceeilns")
	if !t.Failed() { println("ok 772 HEP_OK_TOKEN") }
	check(t, 773, "progrprognramming.rng", ".aggggimmnnnoopprrrrr")
	if !t.Failed() { println("ok 773 HEP_OK_TOKEN") }
	check(t, 774, "ovzeformItquisr", "Iefimooqrrstuvz")
	if !t.Failed() { println("ok 774 HEP_OK_TOKEN") }
	check(t, 775, "secret.", ".ceerst")
	if !t.Failed() { println("ok 775 HEP_OK_TOKEN") }
	check(t, 776, "scquicke.", ".cceikqsu")
	if !t.Failed() { println("ok 776 HEP_OK_TOKEN") }
	check(t, 777, "prognramming.r", ".aggimmnnoprrr")
	if !t.Failed() { println("ok 777 HEP_OK_TOKEN") }
	check(t, 778, "In computer science, garbage collection is a form of automaabctdopythoInIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAtic memory managmement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo ABCCDDEEFFGHIIIIJKLMNOPQRSTUVWXYZaaabccdfhimnnooopttttuy emmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 778 HEP_OK_TOKEN") }
	check(t, 779, "Pyothon is an interpreted,p high-level, general-purpose programming language.", "Phnooty is an ,deeeinpprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 779 HEP_OK_TOKEN") }
	check(t, 780, "abbcccdddI love pythonform prognramming. formIt fis so cool!deeeeeffffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifmort fis os !cdeeeeeffffffloo")
	if !t.Failed() { println("ok 780 HEP_OK_TOKEN") }
	check(t, 781, "manaagtm.", ".aaagmmnt")
	if !t.Failed() { println("ok 781 HEP_OK_TOKEN") }
	check(t, 782, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQZYXWVUTSRQPONMLKJIHGFECDCBAPBI love pythonform prognramming.r formItquis so cool!ONMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABBCCDEFGHIIJKLMNOPPQQRRSSTTUUVVWWXXYYZZ elov fhmnooprty .aggimmnnoprrr Ifimoqrstu os !ABCDEFGHIJKLMNOcloo")
	if !t.Failed() { println("ok 782 HEP_OK_TOKEN") }
	check(t, 783, "I love pythonform proI love python programmpythonforming. mIt ool!gramming. It is so cool!", "I elov fhmnooprty Iopr elov hnopty .afgghimmmnnooopprrrty Imt !.aggilmmnoor It is os !cloo")
	if !t.Failed() { println("ok 783 HEP_OK_TOKEN") }
	check(t, 784, "PytprogrPamminhon", "PPaghimmnnooprrty")
	if !t.Failed() { println("ok 784 HEP_OK_TOKEN") }
	check(t, 785, "FF", "FF")
	if !t.Failed() { println("ok 785 HEP_OK_TOKEN") }
	check(t, 786, "lazy", "alyz")
	if !t.Failed() { println("ok 786 HEP_OK_TOKEN") }
	check(t, 787, "pyformnm", "fmmnopry")
	if !t.Failed() { println("ok 787 HEP_OK_TOKEN") }
	check(t, 788, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HGFEDC", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C   D E F     G H I      CDEFGH")
	if !t.Failed() { println("ok 788 HEP_OK_TOKEN") }
	check(t, 789, "prognrabbcccdddI love pythonform prognramming. formIt fis so cool!deeeeeffffffamming.", "Iabbcccdddgnoprr elov fhmnooprty .aggimmnnoprr Ifmort fis os !.acdeeeeeffffffgilmmnoo")
	if !t.Failed() { println("ok 789 HEP_OK_TOKEN") }
	check(t, 790, "prkogrammin", "agikmmnoprr")
	if !t.Failed() { println("ok 790 HEP_OK_TOKEN") }
	check(t, 791, "prognraIInmming.r", ".IIaggimmnnnoprrr")
	if !t.Failed() { println("ok 791 HEP_OK_TOKEN") }
	check(t, 792, "PytprogrammiPnhon", "PPaghimmnnooprrty")
	if !t.Failed() { println("ok 792 HEP_OK_TOKEN") }
	check(t, 793, "Ainterpreted,pbCdEfGhIjKlMnOpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeefhijlnnppprrrtttvxz")
	if !t.Failed() { println("ok 793 HEP_OK_TOKEN") }
	check(t, 794, "anyone.", ".aennoy")
	if !t.Failed() { println("ok 794 HEP_OK_TOKEN") }
	check(t, 795, "prognraIInmmi \t\n\f\r\v A B C   D E F   ng.r", "IIagimmnnoprr \t\n\v\f\r A B C   D E F   .gnr")
	if !t.Failed() { println("ok 795 HEP_OK_TOKEN") }
	check(t, 796, "GGqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
	if !t.Failed() { println("ok 796 HEP_OK_TOKEN") }
	check(t, 797, "bmrown", "bmnorw")
	if !t.Failed() { println("ok 797 HEP_OK_TOKEN") }
	check(t, 798, "kfofx,", ",ffkox")
	if !t.Failed() { println("ok 798 HEP_OK_TOKEN") }
	check(t, 799, "p \t\n\f\r\vA B C   D E F     G H I      Gytthonm", "p \t\n\v\f\rA B C   D E F     G H I      Ghmnotty")
	if !t.Failed() { println("ok 799 HEP_OK_TOKEN") }
}

func TestChunk0016(t *testing.T) {
	check(t, 800, "Pyothon is an interprete d, high-levenl, general-purpose programming language.", "Phnooty is an eeeinprrtt ,d ,-eeghhillnv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 800 HEP_OK_TOKEN") }
	check(t, 801, "abbcccdddI love pythonform prognramming. formIt fis so cool!deeeeefsfffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifmort fis os !cdeeeeeffffffloos")
	if !t.Failed() { println("ok 801 HEP_OK_TOKEN") }
	check(t, 802, "The quick brown fo x, jumps over programminthe lazy dog.", "Teh cikqu bnorw fo ,x jmpsu eorv aeghimmnoprrt alyz .dgo")
	if !t.Failed() { println("ok 802 HEP_OK_TOKEN") }
	check(t, 803, "BhabctdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAKZstO", "ABBCCDDEEFFGHIIIJKKLMNOOPQRSTUVWXYZZabcdfhhnnoopsttty")
	if !t.Failed() { println("ok 803 HEP_OK_TOKEN") }
	check(t, 804, "scieanyone.UTSRQPONMLKJIHGFEDCnce,", ",.CDEFGHIJKLMNOPQRSTUacceeeinnnosy")
	if !t.Failed() { println("ok 804 HEP_OK_TOKEN") }
	check(t, 805, "In computer scquicmkent.", "In cemoprtu .cceikmnqstu")
	if !t.Failed() { println("ok 805 HEP_OK_TOKEN") }
	check(t, 806, "abcdoDpythonfFEDCBA", "ABCDDEFabcdfhnoopty")
	if !t.Failed() { println("ok 806 HEP_OK_TOKEN") }
	check(t, 807, "bmrn", "bmnr")
	if !t.Failed() { println("ok 807 HEP_OK_TOKEN") }
	check(t, 808, "EZYXWVUTSRQPONMLKJIHGFEDCBA", "ABCDEEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 808 HEP_OK_TOKEN") }
	check(t, 809, "qui \t\n \t\n\f\r\vA B Cqui \t\n\f\r\vA B C   D E F     G H IprognraIInmming.r      k   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H Ik", "iqu \t\n \t\n\v\f\rA B Ciqu \t\n\v\f\rA B C   D E F     G H .IIIaggimmnnnoprrr      k   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H Ik")
	if !t.Failed() { println("ok 809 HEP_OK_TOKEN") }
	check(t, 810, "scqucomputericke.", ".ccceeikmopqrstuu")
	if !t.Failed() { println("ok 810 HEP_OK_TOKEN") }
	check(t, 811, "Python is an interpreted, high-level, gcomputereneral-purpose programming language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aceeeeglmnooppprrrstuu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 811 HEP_OK_TOKEN") }
	check(t, 812, "W", "W")
	if !t.Failed() { println("ok 812 HEP_OK_TOKEN") }
	check(t, 813, "AbCdEfGhIjinterpretted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjlnnopprrrttttvxz")
	if !t.Failed() { println("ok 813 HEP_OK_TOKEN") }
	check(t, 814, "taabbcccdddI", "Iaabbcccdddt")
	if !t.Failed() { println("ok 814 HEP_OK_TOKEN") }
	check(t, 815, "managmepythonformt.own", ".aaefghmmmnnnoooprttwy")
	if !t.Failed() { println("ok 815 HEP_OK_TOKEN") }
	check(t, 816, "prognrabbcoccdddI love pythonform prognramming. formIt fis so cool!deeeeeffffffamming.", "Iabbcccdddgnooprr elov fhmnooprty .aggimmnnoprr Ifmort fis os !.acdeeeeeffffffgilmmnoo")
	if !t.Failed() { println("ok 816 HEP_OK_TOKEN") }
	check(t, 817, "TTThe", "TTTeh")
	if !t.Failed() { println("ok 817 HEP_OK_TOKEN") }
	check(t, 818, "InformIt", "IIfmnort")
	if !t.Failed() { println("ok 818 HEP_OK_TOKEN") }
	check(t, 819, "Thie quick brownp \t\n\f\r\vA B C   D E F     G H I      Gytthonm fox, jumps ovzer thdoge lazy dog.", "Tehi cikqu bnoprw \t\n\v\f\rA B C   D E F     G H I      Ghmnotty ,fox jmpsu eorvz deghot alyz .dgo")
	if !t.Failed() { println("ok 819 HEP_OK_TOKEN") }
	check(t, 820, "C   D E F     G H I     Fkfox, k", "C   D E F     G H I     ,Ffkox k")
	if !t.Failed() { println("ok 820 HEP_OK_TOKEN") }
	check(t, 821, "fox,managmmanagmeprogrammingment.ement.", ",..aaaaaeeeefggggimmmmmmmmnnnnnooprrttx")
	if !t.Failed() { println("ok 821 HEP_OK_TOKEN") }
	check(t, 822, "autotmatic", "aacimotttu")
	if !t.Failed() { println("ok 822 HEP_OK_TOKEN") }
	check(t, 823, "auttotmatic", "aacimottttu")
	if !t.Failed() { println("ok 823 HEP_OK_TOKEN") }
	check(t, 824, "abcdefghijklmnopqrstuvwanyonInxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "Iaabcdefghijklmnnnnoopqrstuvwxyyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 824 HEP_OK_TOKEN") }
	check(t, 825, "Cquui", "Ciquu")
	if !t.Failed() { println("ok 825 HEP_OK_TOKEN") }
	check(t, 826, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HGFEDCInformIt", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C   D E F     G H I      CDEFGHIIfmnort")
	if !t.Failed() { println("ok 826 HEP_OK_TOKEN") }
	check(t, 827, "abbcccdddI", "Iabbcccddd")
	if !t.Failed() { println("ok 827 HEP_OK_TOKEN") }
	check(t, 828, "GGqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E Fkfox ,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E Ffkox ,     G H I      Fk")
	if !t.Failed() { println("ok 828 HEP_OK_TOKEN") }
	check(t, 829, "Pyothon is an interpreted, high-level, general-purpose pythonmprogramming language.", "Phnooty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu agghimmmnnoopprrty .aaegglnu")
	if !t.Failed() { println("ok 829 HEP_OK_TOKEN") }
	check(t, 830, "IprognraIInmming.r", ".IIIaggimmnnnoprrr")
	if !t.Failed() { println("ok 830 HEP_OK_TOKEN") }
	check(t, 831, "npn", "nnp")
	if !t.Failed() { println("ok 831 HEP_OK_TOKEN") }
	check(t, 832, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefgqhijklmnopqrstuvwxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqqrrssttuuvvwwxxyyzz")
	if !t.Failed() { println("ok 832 HEP_OK_TOKEN") }
	check(t, 833, "ool!", "!loo")
	if !t.Failed() { println("ok 833 HEP_OK_TOKEN") }
	check(t, 834, "Pyothon is an interpmrete d, high-levenl, general-purpose programming language.", "Phnooty is an eeeimnprrtt ,d ,-eeghhillnv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 834 HEP_OK_TOKEN") }
	check(t, 835, "Thie quick brown fox, jue lazy dog.", "Tehi cikqu bnorw ,fox eju alyz .dgo")
	if !t.Failed() { println("ok 835 HEP_OK_TOKEN") }
	check(t, 836, "I love pythonform programmingAbCdEfGhIjinterpreted,KlMofnOjpQrStUv. It is so cool!", "I elov fhmnooprty ,.ACEGIKMOQSUabddeeeffgghiijjlmmnnnooppprrrrrtttv It is os !cloo")
	if !t.Failed() { println("ok 836 HEP_OK_TOKEN") }
	check(t, 837, "onm", "mno")
	if !t.Failed() { println("ok 837 HEP_OK_TOKEN") }
	check(t, 838, "I love pythonform prognramming. formIt is so coolInformIt!", "I elov fhmnooprty .aggimmnnoprr Ifmort is os !IIcflmnooort")
	if !t.Failed() { println("ok 838 HEP_OK_TOKEN") }
	check(t, 839, "cool!A", "!Acloo")
	if !t.Failed() { println("ok 839 HEP_OK_TOKEN") }
	check(t, 840, "interpmrete", "eeeimnprrtt")
	if !t.Failed() { println("ok 840 HEP_OK_TOKEN") }
	check(t, 841, "rproI", "Ioprr")
	if !t.Failed() { println("ok 841 HEP_OK_TOKEN") }
	check(t, 842, "Myyycool!deeeeeffffffamming.yy", "!.Macdeeeeeffffffgilmmnooyyyyy")
	if !t.Failed() { println("ok 842 HEP_OK_TOKEN") }
	check(t, 843, "itnterpmrete", "eeeimnprrttt")
	if !t.Failed() { println("ok 843 HEP_OK_TOKEN") }
	check(t, 844, "The quick brown fo x, jumZLKJIHGFECDCBAps over progrPyothon is an interpreted, high-levequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vpbrownrogranamminA B C   D E Fkfox,     G H I      Fkl, general-purpose pythonmprogramming language.amminthe lazy dog.", "Teh cikqu bnorw fo ,x ABCCDEFGHIJKLZjmpsu eorv Pghnoooprrty is an ,deeeinprrtt -eeghhiilquv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rAaabgimmnnnooprrrw B C   D E ,Ffkox     G H I      ,Fkl -aeeeglnopprrsu agghimmmnnoopprrty .aaaeegghilmmnntu alyz .dgo")
	if !t.Failed() { println("ok 844 HEP_OK_TOKEN") }
	check(t, 845, "PyAbCdEfGhIjKlMofnOpQrStUvquiothon", "ACEGIKMOPQSUbdffhhijlnnooopqrttuvy")
	if !t.Failed() { println("ok 845 HEP_OK_TOKEN") }
	check(t, 846, "proprognraIInmming.rgrammning", ".IIaaggggiimmmmnnnnnoopprrrrr")
	if !t.Failed() { println("ok 846 HEP_OK_TOKEN") }
	check(t, 847, "ZYXWVUTSRQPONMLKJIHGFECDCBA", "ABCCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 847 HEP_OK_TOKEN") }
	check(t, 848, "Thie", "Tehi")
	if !t.Failed() { println("ok 848 HEP_OK_TOKEN") }
	check(t, 849, "sso", "oss")
	if !t.Failed() { println("ok 849 HEP_OK_TOKEN") }
}

func TestChunk0017(t *testing.T) {
	check(t, 850, "Thabcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefghijklmanopqrstuvwxyzHGFEDCBAe lazy Ndog", "Tabcdefghhijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaaabbccddeeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyzz alyz Ndgo")
	if !t.Failed() { println("ok 850 HEP_OK_TOKEN") }
	check(t, 851, "GGqui \t\n \t\n\f\r\vA B AC   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B AC   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
	if !t.Failed() { println("ok 851 HEP_OK_TOKEN") }
	check(t, 852, "automaabctdopythoInIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAtic", "ABCCDDEEFFGHIIIIJKLMNOPQRSTUVWXYZaaabccdfhimnnooopttttuy")
	if !t.Failed() { println("ok 852 HEP_OK_TOKEN") }
	check(t, 853, "gFkfox,arbage", ",Faabefggkorx")
	if !t.Failed() { println("ok 853 HEP_OK_TOKEN") }
	check(t, 854, "auttotatc", "aacottttu")
	if !t.Failed() { println("ok 854 HEP_OK_TOKEN") }
	check(t, 855, "abcdoDpythonfpyttnisthonmFEDCBA", "ABCDDEFabcdfhhimnnnoooppsttttyy")
	if !t.Failed() { println("ok 855 HEP_OK_TOKEN") }
	check(t, 856, "My passwored is a secret. Please do not tell anyoneHGFEDC.", "My adeoprssw is a .ceerst Paeels do not ellt .CDEFGHaennoy")
	if !t.Failed() { println("ok 856 HEP_OK_TOKEN") }
	check(t, 857, "abcdopythonIIZYXWVUTSRQPONMLKJIHGFEkDthoynmDCnfFEDCBA", "ABCCDDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhhkmnnnooopttyy")
	if !t.Failed() { println("ok 857 HEP_OK_TOKEN") }
	check(t, 858, "pyttI love pythonform prognramming. formIt is so cool!honm", "Iptty elov fhmnooprty .aggimmnnoprr Ifmort is os !chlmnooo")
	if !t.Failed() { println("ok 858 HEP_OK_TOKEN") }
	check(t, 859, "abctdopythonIIZYXWVUTSNRQPONMLKJIHGFEDCnfFEDCBA", "ABCCDDEEFFGHIIIJKLMNNOPQRSTUVWXYZabcdfhnnooptty")
	if !t.Failed() { println("ok 859 HEP_OK_TOKEN") }
	check(t, 860, "TTThhe", "TTTehh")
	if !t.Failed() { println("ok 860 HEP_OK_TOKEN") }
	check(t, 861, "interpreted,", ",deeeinprrtt")
	if !t.Failed() { println("ok 861 HEP_OK_TOKEN") }
	check(t, 862, "dZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HGFEDCddo", "IJKLMNOPQRSTUUVWXYZd \t\n\v\f\r A B C   D E F     G H I      CDEFGHddo")
	if !t.Failed() { println("ok 862 HEP_OK_TOKEN") }
	check(t, 863, "rgarbage", "aabeggrr")
	if !t.Failed() { println("ok 863 HEP_OK_TOKEN") }
	check(t, 864, "The quick bmrown fox, jumps o lazy dog.", "Teh cikqu bmnorw ,fox jmpsu o alyz .dgo")
	if !t.Failed() { println("ok 864 HEP_OK_TOKEN") }
	check(t, 865, "abctdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAA", "AABCCDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhnnooptty")
	if !t.Failed() { println("ok 865 HEP_OK_TOKEN") }
	check(t, 866, "TThhe", "TTehh")
	if !t.Failed() { println("ok 866 HEP_OK_TOKEN") }
	check(t, 867, "aut", "atu")
	if !t.Failed() { println("ok 867 HEP_OK_TOKEN") }
	check(t, 868, "HGFEDCddo", "CDEFGHddo")
	if !t.Failed() { println("ok 868 HEP_OK_TOKEN") }
	check(t, 869, "pprognramming.r", ".aggimmnnopprrr")
	if !t.Failed() { println("ok 869 HEP_OK_TOKEN") }
	check(t, 870, "Pyothon is an interpreted, higgh-level, general-purpose pythonmprogramming language.", "Phnooty is an ,deeeinprrtt ,-eegghhillv -aeeeglnopprrsu agghimmmnnoopprrty .aaegglnu")
	if !t.Failed() { println("ok 870 HEP_OK_TOKEN") }
	check(t, 871, "AbCdEfGhIjinterpreted,KlMofnnpnOjpQrStEUv", ",ACEEGIKMOQSUbddeeeffhijjlnnnnoppprrrtttv")
	if !t.Failed() { println("ok 871 HEP_OK_TOKEN") }
	check(t, 872, "Imn computer science, garbage coll is a form of automatic memory managmequi \t\n \t\n\f\r\vA B C   D E F  programmnpytthonming   G H I      \f\r\vA B C   D E F     G H I      Fkment.", "Imn cemoprtu ,cceeins aabeggr cllo is a fmor fo aacimottu emmory aaegimmnqu \t\n \t\n\v\f\rA B C   D E F  agghimmmnnnoopprrtty   G H I      \v\f\rA B C   D E F     G H I      .Fekmnt")
	if !t.Failed() { println("ok 872 HEP_OK_TOKEN") }
	check(t, 873, "abcdefghijklmnopqrsPythol-purpose programming languagne.tuvwxnyz", "-Pabcdeefghhijkllmnooopppqrrsstuy aggimmnoprr .aaegglnnntuuvwxyz")
	if !t.Failed() { println("ok 873 HEP_OK_TOKEN") }
	check(t, 874, "abcdefghijklmnopqrstuvwxLKJIHGFECDBA", "ABCDEFGHIJKLabcdefghijklmnopqrstuvwx")
	if !t.Failed() { println("ok 874 HEP_OK_TOKEN") }
	check(t, 875, "C   D E F     G H I     FkCquifox, k", "C   D E F     G H I     ,CFfikoqux k")
	if !t.Failed() { println("ok 875 HEP_OK_TOKEN") }
	check(t, 876, "rN", "Nr")
	if !t.Failed() { println("ok 876 HEP_OK_TOKEN") }
	check(t, 877, "coolc!honm", "!cchlmnooo")
	if !t.Failed() { println("ok 877 HEP_OK_TOKEN") }
	check(t, 878, "The quick bmrown  o lazyg.", "Teh cikqu bmnorw  o .aglyz")
	if !t.Failed() { println("ok 878 HEP_OK_TOKEN") }
	check(t, 879, "AbCdEfGhIjinterprejtted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjjlnnopprrrttttvxz")
	if !t.Failed() { println("ok 879 HEP_OK_TOKEN") }
	check(t, 880, "taqqU", "Uaqqt")
	if !t.Failed() { println("ok 880 HEP_OK_TOKEN") }
	check(t, 881, ",KlMofnOjp \t\n\f\r\v A B C   D E F   I love pythonform  prognramming. InformIt is so cool!QrStU", ",KMOfjlnop \t\n\v\f\r A B C   D E F   I elov fhmnooprty  .aggimmnnoprr IIfmnort is os !QSUcloort")
	if !t.Failed() { println("ok 881 HEP_OK_TOKEN") }
	check(t, 882, "Pyothon ins an interpmrete d, high-levenl, general-purpose programming language.", "Phnooty ins an eeeimnprrtt ,d ,-eeghhillnv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
	if !t.Failed() { println("ok 882 HEP_OK_TOKEN") }
	check(t, 883, "GGqui   G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "GGiqu   G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
	if !t.Failed() { println("ok 883 HEP_OK_TOKEN") }
	check(t, 884, " \t\n\f\r\v\f A B C   D E F     G H MMyI      ", " \t\n\v\f\f\r A B C   D E F     G H IMMy      ")
	if !t.Failed() { println("ok 884 HEP_OK_TOKEN") }
	check(t, 885, "AbCdEfGhIjKlMofnOjpQrStUvWxYzW", "ACEGIKMOQSUWWYbdffhjjlnoprtvxz")
	if !t.Failed() { println("ok 885 HEP_OK_TOKEN") }
	check(t, 886, "fFkfox,o", ",Fffkoox")
	if !t.Failed() { println("ok 886 HEP_OK_TOKEN") }
	check(t, 887, "pyqui", "ipquy")
	if !t.Failed() { println("ok 887 HEP_OK_TOKEN") }
	check(t, 888, "ptyttI", "Ipttty")
	if !t.Failed() { println("ok 888 HEP_OK_TOKEN") }
	check(t, 889, "AbCdEnfGhIjinteYrpreted,KlMofnOjpQrStUfGGvWxYz", ",ACEGGGIKMOQSUWYYbddeeefffhijjlnnnopprrrtttvxz")
	if !t.Failed() { println("ok 889 HEP_OK_TOKEN") }
	check(t, 890, "lzy", "lyz")
	if !t.Failed() { println("ok 890 HEP_OK_TOKEN") }
	check(t, 891, "ZUYXWVUTSRQPONC   D E F     G H I      HGFEDC", "CNOPQRSTUUVWXYZ   D E F     G H I      CDEFGH")
	if !t.Failed() { println("ok 891 HEP_OK_TOKEN") }
	check(t, 892, "coolInformIt!", "!IIcflmnooort")
	if !t.Failed() { println("ok 892 HEP_OK_TOKEN") }
	check(t, 893, "pythonfornhm", "fhhmnnooprty")
	if !t.Failed() { println("ok 893 HEP_OK_TOKEN") }
	check(t, 894, "AbCdEfGhIjinterpreted,KlMtEUv", ",ACEEGIKMUbddeeefhijlnprrtttv")
	if !t.Failed() { println("ok 894 HEP_OK_TOKEN") }
	check(t, 895, "prognroamming.", ".aggimmnnooprr")
	if !t.Failed() { println("ok 895 HEP_OK_TOKEN") }
	check(t, 896, "abbcccdddI love pythonform prognramming. formIth isH so cool!deeeeeffffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifhmort His os !cdeeeeeffffffloo")
	if !t.Failed() { println("ok 896 HEP_OK_TOKEN") }
	check(t, 897, "I love p \t!", "I elov p \t!")
	if !t.Failed() { println("ok 897 HEP_OK_TOKEN") }
	check(t, 898, "ttqUUscquickent.e.", "..UUcceeiknqqstttu")
	if !t.Failed() { println("ok 898 HEP_OK_TOKEN") }
	check(t, 899, "Pyothon is an interpreted, high-level, general-purpose The quick brown fo x, jumZLKJIHGFECDCBAps over progrPyothon is an interpreted, high-levequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vpbrownrogranamminA B C   D E Fkfox,     G H I      Fkl, general-purpose pythonmprogramming language.amminthe lazy dog.anguage.", "Phnooty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu Teh cikqu bnorw fo ,x ABCCDEFGHIJKLZjmpsu eorv Pghnoooprrty is an ,deeeinprrtt -eeghhiilquv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rAaabgimmnnnooprrrw B C   D E ,Ffkox     G H I      ,Fkl -aeeeglnopprrsu agghimmmnnoopprrty .aaaeegghilmmnntu alyz ..aadegggnou")
	if !t.Failed() { println("ok 899 HEP_OK_TOKEN") }
}

func TestChunk0018(t *testing.T) {
	check(t, 900, "I love pscquickent.e.ython programming. It is so cool!", "I elov ..cceehiknnopqsttuy .aggimmnoprr It is os !cloo")
	if !t.Failed() { println("ok 900 HEP_OK_TOKEN") }
	check(t, 901, "GGqui \t\n \t\n\f\r\vA B AC   D E F     G H I      \f\r\vA B  C   D E Fkfox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B AC   D E F     G H I      \v\f\rA B  C   D E ,Ffkox     G H I      Fk")
	if !t.Failed() { println("ok 901 HEP_OK_TOKEN") }
	check(t, 902, "dog.anguage.", "..aadegggnou")
	if !t.Failed() { println("ok 902 HEP_OK_TOKEN") }
	check(t, 903, "abcdefghijklmnopqrstuvwanyonInxyz", "Iaabcdefghijklmnnnnoopqrstuvwxyyz")
	if !t.Failed() { println("ok 903 HEP_OK_TOKEN") }
	check(t, 904, "prognAbCdEfGhIjKlMofnOjpQrStUvWxYzWram", "ACEGIKMOQSUWWYabdffghjjlmnnoopprrrtvxz")
	if !t.Failed() { println("ok 904 HEP_OK_TOKEN") }
	check(t, 905, ",KlMofn   D E F   I love pythonform prognrammiauttotmatictU", ",KMflno   D E F   I elov fhmnooprty Uaaacgiimmmnooprrtttttu")
	if !t.Failed() { println("ok 905 HEP_OK_TOKEN") }
	check(t, 906, "cooscieanyone.UTSRQPONMLKJIHGFEDCnce,l!A", "!,.ACDEFGHIJKLMNOPQRSTUaccceeeilnnnooosy")
	if !t.Failed() { println("ok 906 HEP_OK_TOKEN") }
	check(t, 907, "gprkogramminarbagcoompIutere", "Iaaabceegggikmmmnooopprrrrtu")
	if !t.Failed() { println("ok 907 HEP_OK_TOKEN") }
	check(t, 908, "ZUYXWVUTSRQPOGFEDC", "CDEFGOPQRSTUUVWXYZ")
	if !t.Failed() { println("ok 908 HEP_OK_TOKEN") }
	check(t, 909, "ovzeformfItquisr", "Ieffimooqrrstuvz")
	if !t.Failed() { println("ok 909 HEP_OK_TOKEN") }
	check(t, 910, "TPytheon is an interpreted, high-level, gcomputereneral-purpose programming language.h", "PTehnoty is an ,deeeinprrtt ,-eeghhillv -aceeeeglmnooppprrrstuu aggimmnoprr .aaegghlnu")
	if !t.Failed() { println("ok 910 HEP_OK_TOKEN") }
	check(t, 911, "progIrammpythonforming.", ".Iafgghimmmnnooopprrrty")
	if !t.Failed() { println("ok 911 HEP_OK_TOKEN") }
	check(t, 912, "Mayyy", "Mayyy")
	if !t.Failed() { println("ok 912 HEP_OK_TOKEN") }
	check(t, 913, ",KlInformItMofn", ",IIKMfflmnnoort")
	if !t.Failed() { println("ok 913 HEP_OK_TOKEN") }
	check(t, 914, "managmement.own", ".aaeegmmmnnnotw")
	if !t.Failed() { println("ok 914 HEP_OK_TOKEN") }
	check(t, 915, "pg.r", ".gpr")
	if !t.Failed() { println("ok 915 HEP_OK_TOKEN") }
	check(t, 916, "high-levequi", "-eeghhiilquv")
	if !t.Failed() { println("ok 916 HEP_OK_TOKEN") }
	check(t, 917, " \t\n\f\r\vA B C   D E F     G H  I      G", " \t\n\v\f\rA B C   D E F     G H  I      G")
	if !t.Failed() { println("ok 917 HEP_OK_TOKEN") }
	check(t, 918, "rprroI", "Ioprrr")
	if !t.Failed() { println("ok 918 HEP_OK_TOKEN") }
	check(t, 919, "x,", ",x")
	if !t.Failed() { println("ok 919 HEP_OK_TOKEN") }
	check(t, 920, "dogHGFEDCddo.", ".CDEFGHdddgoo")
	if !t.Failed() { println("ok 920 HEP_OK_TOKEN") }
	check(t, 921, "In computer science, garbage collection is a form of automatic memory manag mement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory aagmn .eemmnt")
	if !t.Failed() { println("ok 921 HEP_OK_TOKEN") }
	check(t, 922, "bmqui \t\n \t\n\f\r\vA B Cqui \t\n\f\r\vA B C   D E F     G H IprognraIInmming.r      k   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H Ik", "bimqu \t\n \t\n\v\f\rA B Ciqu \t\n\v\f\rA B C   D E F     G H .IIIaggimmnnnoprrr      k   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H Ik")
	if !t.Failed() { println("ok 922 HEP_OK_TOKEN") }
	check(t, 923, "In computer science, garabbcccdddI love pythonform prognramming. formIt is so cool!deeeeeffffffbage collection is a form of automatic memoray managmement.", "In cemoprtu ,cceeins Iaabbcccdddgr elov fhmnooprty .aggimmnnoprr Ifmort is os !abcdeeeeeeffffffgloo cceillnoot is a fmor fo aacimottu aemmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 923 HEP_OK_TOKEN") }
	check(t, 924, "ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefgqhijklmnopqrstuvwxyzHGFEDCBA", "ABCDEFGHIIJKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqqrrssttuuvvwwxxyyzz")
	if !t.Failed() { println("ok 924 HEP_OK_TOKEN") }
	check(t, 925, "thon", "hnot")
	if !t.Failed() { println("ok 925 HEP_OK_TOKEN") }
	check(t, 926, "I lovIe p \t!", "I Ielov p \t!")
	if !t.Failed() { println("ok 926 HEP_OK_TOKEN") }
	check(t, 927, "qui \t\n\f\r\vA B C    DAbCdEfGhIjinterpreted,KlMtEUv E F     G H I      Fk", "iqu \t\n\v\f\rA B C    ,ACDEEGIKMUbddeeefhijlnprrtttv E F     G H I      Fk")
	if !t.Failed() { println("ok 927 HEP_OK_TOKEN") }
	check(t, 928, "teGll", "Gellt")
	if !t.Failed() { println("ok 928 HEP_OK_TOKEN") }
	check(t, 929, "HGFEDCInformIt", "CDEFGHIIfmnort")
	if !t.Failed() { println("ok 929 HEP_OK_TOKEN") }
	check(t, 930, "manag", "aagmn")
	if !t.Failed() { println("ok 930 HEP_OK_TOKEN") }
	check(t, 931, "prognrabbbcoccdddI", "Iabbbcccdddgnooprr")
	if !t.Failed() { println("ok 931 HEP_OK_TOKEN") }
	check(t, 932, "Thie quick brofox, jue lazy dog.", "Tehi cikqu ,bfoorx eju alyz .dgo")
	if !t.Failed() { println("ok 932 HEP_OK_TOKEN") }
	check(t, 933, ",KlMoIt is so cool!QrStU", ",IKMlot is os !QSUcloort")
	if !t.Failed() { println("ok 933 HEP_OK_TOKEN") }
	check(t, 934, "qcuick", "ccikqu")
	if !t.Failed() { println("ok 934 HEP_OK_TOKEN") }
	check(t, 935, "abcdefghijklmVUTSRQPONMLKJIHGFEDC", "CDEFGHIJKLMNOPQRSTUVabcdefghijklm")
	if !t.Failed() { println("ok 935 HEP_OK_TOKEN") }
	check(t, 936, "In computer science, garbage collection is a form of automatmement.iry manag mement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo .aaeeimmmnortttuy aagmn .eemmnt")
	if !t.Failed() { println("ok 936 HEP_OK_TOKEN") }
	check(t, 937, "programm", "agmmoprr")
	if !t.Failed() { println("ok 937 HEP_OK_TOKEN") }
	check(t, 938, "abcdefghijmnopqrstuvwIxyz", "Iabcdefghijmnopqrstuvwxyz")
	if !t.Failed() { println("ok 938 HEP_OK_TOKEN") }
	check(t, 939, "ZYXWVUTSRQPONMLKKJIHGFEDC", "CDEFGHIJKKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 939 HEP_OK_TOKEN") }
	check(t, 940, "ovefox,managmmanagmeprogrammingment.ement.orr", ",..aaaaaeeeeefggggimmmmmmmmnnnnnooooprrrrttvx")
	if !t.Failed() { println("ok 940 HEP_OK_TOKEN") }
	check(t, 941, "progIrammpythonformin", "Iafghimmmnnooopprrrty")
	if !t.Failed() { println("ok 941 HEP_OK_TOKEN") }
	check(t, 942, "pythhonm", "hhmnopty")
	if !t.Failed() { println("ok 942 HEP_OK_TOKEN") }
	check(t, 943, "memorayPyothon is an interpreted, high-level, general-purpose progng language.", "Paehmmnooortyy is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu ggnopr .aaegglnu")
	if !t.Failed() { println("ok 943 HEP_OK_TOKEN") }
	check(t, 944, "TTThea", "TTTaeh")
	if !t.Failed() { println("ok 944 HEP_OK_TOKEN") }
	check(t, 945, "uIn computer science, garbage collection is a form of automatic memory managmement.own", "Inu cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnnotw")
	if !t.Failed() { println("ok 945 HEP_OK_TOKEN") }
	check(t, 946, "nmGZSyZMp", "GMSZZmnpy")
	if !t.Failed() { println("ok 946 HEP_OK_TOKEN") }
	check(t, 947, " l\t\n\f\r\v A B C   D E F   I love pythonform prognramming. InformIt is so cool!", " \t\n\v\f\rl A B C   D E F   I elov fhmnooprty .aggimmnnoprr IIfmnort is os !cloo")
	if !t.Failed() { println("ok 947 HEP_OK_TOKEN") }
	check(t, 948, "ZYXIn computer science, garbage collecti on is a form of automatic memoray managmement.WVUTSRQPONMLKJIHGFEDCmemorayPyothon", "IXYZn cemoprtu ,cceeins aabeggr cceillot no is a fmor fo aacimottu aemmory .CDEFGHIJKLMNOPPQRSTUVWaaaeeeghmmmmmnnnooorttyy")
	if !t.Failed() { println("ok 948 HEP_OK_TOKEN") }
	check(t, 949, "dZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HFkfox", "IJKLMNOPQRSTUUVWXYZd \t\n\v\f\r A B C   D E F     G H I      FHfkox")
	if !t.Failed() { println("ok 949 HEP_OK_TOKEN") }
}

func TestChunk0019(t *testing.T) {
	check(t, 950, "qui \t\n \t\n\f\r \vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      k", "iqu \t\n \t\n\f\r \vA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      k")
	if !t.Failed() { println("ok 950 HEP_OK_TOKEN") }
	check(t, 951, "prognrabbbcoccddodI", "Iabbbcccdddgnoooprr")
	if !t.Failed() { println("ok 951 HEP_OK_TOKEN") }
	check(t, 952, "GGqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E FkAbCdEfGhIjKlMofnOpQrStUvqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      FkWxYzox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E ACEFGIKMOQSUbdffhijklnopqrtuv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      ,FWYkoxxz     G H I      Fk")
	if !t.Failed() { println("ok 952 HEP_OK_TOKEN") }
	check(t, 953, "meamorprognrabbcccdddIay", "Iaaabbcccdddegmmnooprrry")
	if !t.Failed() { println("ok 953 HEP_OK_TOKEN") }
	check(t, 954, "ddog", "ddgo")
	if !t.Failed() { println("ok 954 HEP_OK_TOKEN") }
	check(t, 955, "abbcccddddeeeeefffffff", "abbcccddddeeeeefffffff")
	if !t.Failed() { println("ok 955 HEP_OK_TOKEN") }
	check(t, 956, "scqucompputericke.", ".ccceeikmoppqrstuu")
	if !t.Failed() { println("ok 956 HEP_OK_TOKEN") }
	check(t, 957, "doo", "doo")
	if !t.Failed() { println("ok 957 HEP_OK_TOKEN") }
	check(t, 958, "Pytprogramminhyon", "Paghimmnnooprrtyy")
	if !t.Failed() { println("ok 958 HEP_OK_TOKEN") }
	check(t, 959, "prognraacbbcccdddI", "Iaabbccccdddgnoprr")
	if !t.Failed() { println("ok 959 HEP_OK_TOKEN") }
	check(t, 960, "My", "My")
	if !t.Failed() { println("ok 960 HEP_OK_TOKEN") }
	check(t, 961, "PytpPyothonrogramminhon", "PPaghhimmnnnooooprrttyy")
	if !t.Failed() { println("ok 961 HEP_OK_TOKEN") }
	check(t, 962, "nm", "mn")
	if !t.Failed() { println("ok 962 HEP_OK_TOKEN") }
	check(t, 963, "jpdfn", "dfjnp")
	if !t.Failed() { println("ok 963 HEP_OK_TOKEN") }
	check(t, 964, "prognrabbbcoccddodIabcdoDpythonfpyttnisthonmFEDCBA", "ABCDDEFIaabbbbccccddddfghhimnnnnooooooppprrsttttyy")
	if !t.Failed() { println("ok 964 HEP_OK_TOKEN") }
	check(t, 965, "abcdopytFkfoxhonfFEDCBA", "ABCDEFFabcdffhknoooptxy")
	if !t.Failed() { println("ok 965 HEP_OK_TOKEN") }
	check(t, 966, ",KlMofn", ",KMflno")
	if !t.Failed() { println("ok 966 HEP_OK_TOKEN") }
	check(t, 967, "I love p \t\ngarabbcccdddI\f\r\v A B C   D E F     G H I      ython!", "I elov p \t\n\v\f\rIaabbcccdddgr A B C   D E F     G H I      !hnoty")
	if !t.Failed() { println("ok 967 HEP_OK_TOKEN") }
	check(t, 968, "prognraIInmmi", "IIagimmnnoprr")
	if !t.Failed() { println("ok 968 HEP_OK_TOKEN") }
	check(t, 969, "fFkffox,o", ",Ffffkoox")
	if !t.Failed() { println("ok 969 HEP_OK_TOKEN") }
	check(t, 970, "Inion is a form of automatic memoray managmement.", "Iinno is a fmor fo aacimottu aemmory .aaeegmmmnnt")
	if !t.Failed() { println("ok 970 HEP_OK_TOKEN") }
	check(t, 971, ",", ",")
	if !t.Failed() { println("ok 971 HEP_OK_TOKEN") }
	check(t, 972, "p.r", ".pr")
	if !t.Failed() { println("ok 972 HEP_OK_TOKEN") }
	check(t, 973, "abcdopythonIIZYXWVUTSRQPONMLKJIHGFEkDthopbrownrogranamminAynmDCnfFEDCBA", "AABCCDDDEEFFGHIIIJKLMNOPQRSTUVWXYZaaabbcdfghhikmmmnnnnnnooooopprrrttwyy")
	if !t.Failed() { println("ok 973 HEP_OK_TOKEN") }
	check(t, 974, "Thabcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFECDCBA", "Tabcdefghhijklmnopqrstuvwxyz ABCCDEFGHIJKLMNOPQRSTUVWXYZ")
	if !t.Failed() { println("ok 974 HEP_OK_TOKEN") }
	check(t, 975, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   TD E F     G H I   E   HGFEDCInformIt", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C   DT E F     G H I   E   CDEFGHIIfmnort")
	if !t.Failed() { println("ok 975 HEP_OK_TOKEN") }
	check(t, 976, "prognrammig", "aggimmnoprr")
	if !t.Failed() { println("ok 976 HEP_OK_TOKEN") }
	check(t, 977, "managmeqMy password is a secool!cret. Please do not teGll anyone.ui", "Maaegmmnqy adoprssw is a !.cceeloorst Paeels do not Gellt .aeinnouy")
	if !t.Failed() { println("ok 977 HEP_OK_TOKEN") }
	check(t, 978, "bmr", "bmr")
	if !t.Failed() { println("ok 978 HEP_OK_TOKEN") }
	check(t, 979, "auat", "aatu")
	if !t.Failed() { println("ok 979 HEP_OK_TOKEN") }
	check(t, 980, "maabcdefghijklmnopqrstuvwIxyjumpsz.", ".Iaabcdefghijjklmmmnoppqrsstuuvwxyz")
	if !t.Failed() { println("ok 980 HEP_OK_TOKEN") }
	check(t, 981, "The kfox, jumps over thme lazy dog.", "Teh ,fkox jmpsu eorv ehmt alyz .dgo")
	if !t.Failed() { println("ok 981 HEP_OK_TOKEN") }
	check(t, 982, "tqpythonmprogrammingU", "Uagghimmmnnooppqrrtty")
	if !t.Failed() { println("ok 982 HEP_OK_TOKEN") }
	check(t, 983, "In computer scqui ckent.", "In cemoprtu ciqsu .ceknt")
	if !t.Failed() { println("ok 983 HEP_OK_TOKEN") }
	check(t, 984, "qui \t\n\f\r\vA B C    DAbCdEfGhIjinterpreted,KlMtEUv E F     G H I     , Fk", "iqu \t\n\v\f\rA B C    ,ACDEEGIKMUbddeeefhijlnprrtttv E F     G H I     , Fk")
	if !t.Failed() { println("ok 984 HEP_OK_TOKEN") }
	check(t, 985, "k", "k")
	if !t.Failed() { println("ok 985 HEP_OK_TOKEN") }
	check(t, 986, "yDyuFGqFG", "DFFGGquyy")
	if !t.Failed() { println("ok 986 HEP_OK_TOKEN") }
	check(t, 987, "AbCdEfGhIjKlMofnOpQrStUvqui", "ACEGIKMOQSUbdffhijlnopqrtuv")
	if !t.Failed() { println("ok 987 HEP_OK_TOKEN") }
	check(t, 988, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdeqrstuvwIxyzQPONMLKJIabcdefghijklmanopqrstuv wxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz IIJKLMNOPQRSTUVWXYZaaabbccddeefghijklmnopqqrrssttuuvvwxyz ABCDEFGHwxyz")
	if !t.Failed() { println("ok 988 HEP_OK_TOKEN") }
	check(t, 989, "abbcccdddI love anpythonform prognramming. formIth isH so cool!deeeeeffffff", "Iabbcccddd elov afhmnnooprty .aggimmnnoprr Ifhmort His os !cdeeeeeffffffloo")
	if !t.Failed() { println("ok 989 HEP_OK_TOKEN") }
	check(t, 990, "In computer science, garbacollecti on is a form of autobrownpay managmement.", "In cemoprtu ,cceeins aabccegillort no is a fmor fo aabnooprtuwy .aaeegmmmnnt")
	if !t.Failed() { println("ok 990 HEP_OK_TOKEN") }
	check(t, 991, "coolco!honm", "!cchlmnoooo")
	if !t.Failed() { println("ok 991 HEP_OK_TOKEN") }
	check(t, 992, "qpyttnisthonm", "himnnopqsttty")
	if !t.Failed() { println("ok 992 HEP_OK_TOKEN") }
	check(t, 993, "managmement.WVUTSRQPONMLKJIHGFEDCmemorayPyothon", ".CDEFGHIJKLMNOPPQRSTUVWaaaeeeghmmmmmnnnooorttyy")
	if !t.Failed() { println("ok 993 HEP_OK_TOKEN") }
	check(t, 994, "Imn computer science, garbage cojuellection is a form of automatic memory managmequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      Fkment.", "Imn cemoprtu ,cceeins aabeggr cceeijllnootu is a fmor fo aacimottu emmory aaegimmnqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      .Fekmnt")
	if !t.Failed() { println("ok 994 HEP_OK_TOKEN") }
	check(t, 995, "aabbcceeddffggghhhiiprogrammnpytthonmingyzz", "aaabbccddeeffggggghhhhiiimmmnnnoopprrttyyzz")
	if !t.Failed() { println("ok 995 HEP_OK_TOKEN") }
	check(t, 996, "oveoovrr", "eooorrvv")
	if !t.Failed() { println("ok 996 HEP_OK_TOKEN") }
	check(t, 997, "Cqui", "Ciqu")
	if !t.Failed() { println("ok 997 HEP_OK_TOKEN") }
	check(t, 998, "interrpmrete", "eeeimnprrrtt")
	if !t.Failed() { println("ok 998 HEP_OK_TOKEN") }
	check(t, 999, "ddAbCdEfGhIjKlMofnOjpQrStUvWxYzog", "ACEGIKMOQSUWYbdddffghjjlnooprtvxz")
	if !t.Failed() { println("ok 999 HEP_OK_TOKEN") }
}

func TestChunk0020(t *testing.T) {
	check(t, 1000, "abctdopythonIIAbCdEnfGhIjinterpreted,KlMofnOjpQrStUvWxYzZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAA", ",AAABCCCDDEEEFFGGHIIIIJKKLMMNOOPQQRSSTUUVWWXYYZabbcdddeeefffhhijjlnnnnnoooppprrrtttttvxyz")
	if !t.Failed() { println("ok 1000 HEP_OK_TOKEN") }
	check(t, 1001, "In computer science, garbage collection isI love pythabbcccddddeeeeeffffffon programmmingment.ement.", "In cemoprtu ,cceeins aabeggr cceillnoot Iis elov abbcccddddeeeeeffffffhnopty ..aeeeggimmmmmnnnoprrtt")
	if !t.Failed() { println("ok 1001 HEP_OK_TOKEN") }
	check(t, 1002, "FGII", "FGII")
	if !t.Failed() { println("ok 1002 HEP_OK_TOKEN") }
	check(t, 1003, "secr", "cers")
	if !t.Failed() { println("ok 1003 HEP_OK_TOKEN") }
	check(t, 1004, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C  ckent.CInformIt", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C  .CIIcefkmnnortt")
	if !t.Failed() { println("ok 1004 HEP_OK_TOKEN") }
	check(t, 1005, "ppy", "ppy")
	if !t.Failed() { println("ok 1005 HEP_OK_TOKEN") }
}
