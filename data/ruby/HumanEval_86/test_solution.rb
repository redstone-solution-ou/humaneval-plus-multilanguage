require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, expected)
    got = anti_shuffle(s)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "Hi", "Hi")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "hello", "ehllo")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "number", "bemnru")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "abcd", "abcd")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "Hello World!!!", "Hello !!!Wdlor")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "", "")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "Hi. My name is Mister Robot. How are you?", ".Hi My aemn is Meirst .Rboot How aer ?ouy")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "12345", "12345")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "\n\n123 456\n789\n", "\n\n123 \n\n456789")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "Mary had a little lamb", "Mary adh a eilltt ablm")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "Racecar", "Raaccer")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "!!!", "!!!")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "The quick brown fox jumps over the lazy dog.", "Teh cikqu bnorw fox jmpsu eorv eht alyz .dgo")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "This is a test.", "This is a .estt")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "1, 2, 3, testing!", ",1 ,2 ,3 !eginstt")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "Quick brown fox", "Qciku bnorw fox")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "The quick brown fox jumps over the lazy dog", "Teh cikqu bnorw fox jmpsu eorv eht alyz dgo")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "The quick brown fox jumps over thhe lazy dog", "Teh cikqu bnorw fox jmpsu eorv ehht alyz dgo")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "r", "r")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "Raccecar", "Raacccer")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "56\n789\n", "\n\n56789")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "The quicmk brown fox jumps over the lazy dog.", "Teh cikmqu bnorw fox jmpsu eorv eht alyz .dgo")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "lDQH", "DHQl")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "The quick brown fox jumps over the lag.", "Teh cikqu bnorw fox jmpsu eorv eht .agl")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "This is a test.r", "This is a .erstt")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "lThe quick brown fox jumps over thhe lazy dogDQH", "Tehl cikqu bnorw fox jmpsu eorv ehht alyz DHQdgo")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "This is a t.", "This is a .t")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "1, 2,1 3, testing!", ",1 ,12 ,3 !eginstt")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "1, 2, 31, testing!", ",1 ,2 ,13 !eginstt")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "This is a testt.r", "This is a .ersttt")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "1, 2, 31, Racecartesting!", ",1 ,2 ,13 !Raacceeginrstt")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "Quick bfrown fox", "Qciku bfnorw fox")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "!!1, 2,1 3, testing!!", "!!,1 ,12 ,3 !!eginstt")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "\n\n1232 456\n789\n", "\n\n1223 \n\n456789")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "1, 2, 31,t Racecartesting!", ",1 ,2 ,13t !Raacceeginrstt")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "Raceca", "Raacce")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!", "!!,1 ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!eginstt")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "Raceca!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!", "!!,1Raacce ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!eginstt")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "The quick brown fox ju1, 2, 31, testing!mps over thhe lazy dog", "Teh cikqu bnorw fox ,1ju ,2 ,13 !egimnpsstt eorv ehht alyz dgo")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "Racc!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!car", "!!,1Racc ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!aceginrstt")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "The quick brown foxg jumps over the lazy mdog", "Teh cikqu bnorw fgox jmpsu eorv eht alyz dgmo")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "Quick blThe quic jumps over thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu jmpsu eorv ehht alyz DHQdgnoorw fox")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "rr", "rr")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, ",!!1, 2,1 3, testi1, 2, 3, testing!ng!!", "!!,,1 ,12 ,3 ,1eistt ,2 ,3 !!!egginnstt")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "The quic k brown fox jumps o ver theg.", "Teh ciqu k bnorw fox jmpsu o erv .eght")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "The quick brown foxRaceca!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!mps over the lazy dog.", "Teh cikqu bnorw !!,1Raaccefox ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!egimnpsstt eorv eht alyz .dgo")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "Raaccecar", "Raaacccer")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "RacThe quicmk brown fox jumps over the lazy dog.eca", "RTaceh cikmqu bnorw fox jmpsu eorv eht alyz .acdego")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "1, 2,1 3, teseting", ",1 ,12 ,3 eeginstt")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "tKYJ", "JKYt")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "!!1,1, 2, 3, testing! 2,1 The quick brown fox jumps over theRacThe quicmk brown fox jumps over the lazy dog.eca lag.3, testing!!", "!!,,11 ,2 ,3 !eginstt ,12 Teh cikqu bnorw fox jmpsu eorv RTaceehht cikmqu bnorw fox jmpsu eorv eht alyz .acdego ,.3agl !!eginstt")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "1, 2, 3, testi!!", ",1 ,2 ,3 !!eistt")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "Quick blThe quic jumps oiver thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu jmpsu eiorv ehht alyz DHQdgnoorw fox")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "RacRecar", "RRaaccer")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "ThicQuick blThe quic jumps over thhe lazy dogDQHrown foxs is a tes.t.", "QTcchiiku Tbehl ciqu jmpsu eorv ehht alyz DHQdgnoorw fosx is a ..estt")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "Quick blThe quic jThe quick brown fox ju1, 2, 31, testing!mps over thhe lazy dogumps over thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu Tehj cikqu bnorw fox ,1ju ,2 ,13 !egimnpsstt eorv ehht alyz dgmopsu eorv ehht alyz DHQdgnoorw fox")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "ThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.", "QTTcchiiku Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..estt")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "rrr", "rrr")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "The quick brown fox jumps over theazy dog.", "Teh cikqu bnorw fox jmpsu eorv aehtyz .dgo")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "3, teseting", ",3 eeginstt")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "cRecar", "Raccer")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "1, 2,1 3, tesetingQuick blThe quic jumps oiver thhe lazy dogDQHrown fox", ",1 ,12 ,3 Qceegiiknsttu Tbehl ciqu jmpsu eiorv ehht alyz DHQdgnoorw fox")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "1, 2This is a testt. resting!", ",1 2This is a .esttt !eginrst")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "Racc!!1, 2,1 The quick brown cfox jumps over the lag.3, testing!!car", "!!,1Racc ,12 Teh cikqu bnorw cfox jmpsu eorv eht ,.3agl !!aceginrstt")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "Quick blThe quic cRecarjumps over thhe lazy dogDQHrown fox", "Qciku Tbehl ciqu Raccejmprsu eorv ehht alyz DHQdgnoorw fox")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "The quicmk brown foxRaccecar jRacecarumps over the lazy dog.", "Teh cikmqu bnorw Raaccceforx Raaccejmprsu eorv eht alyz .dgo")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "\n\n5123 456\n789\n", "\n\n1235 \n\n456789")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "ThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.cRecar", "QTTcchiiku Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..Racceerstt")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "The quick brown fox1, 2,1 he lazy dog.", "Teh cikqu bnorw ,1fox ,12 eh alyz .dgo")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "rrrThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.", "QTTcchiikrrru Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..estt")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "Racercar", "Raaccerr")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "Quick broThe quick brown fox jumps over thhe lazy dogwn fox", "Qciku Tbehor cikqu bnorw fox jmpsu eorv ehht alyz dgnow fox")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "1, 2,1 3r, testing!", ",1 ,12 ,3r !eginstt")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "Quick blTheRaaccecar quic cRecarjumps over thhe lazy dogDQHro1, 2, 31,t Racecartesting!wn fox", "Qciku RTaaabccceehlr ciqu Raccejmprsu eorv ehht alyz ,1DHQdgoor ,2 ,13t !Raacceeginnrsttw fox")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "!!Raceca1, 2,1 3, testing!!", "!!,1Raacce ,12 ,3 !!eginstt")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "!!1, g2,1 3,n testi ng!!", "!!,1 ,12g ,3n eistt !!gn")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "1, 2,1 3, tesetingQuick blThe quQuick blThe quic cRecarjumps over thhe lazy dogDQHrown foxic jumps oiver thhe lazy dogDQHrown fox", ",1 ,12 ,3 Qceegiiknsttu Tbehl Qcikquu Tbehl ciqu Raccejmprsu eorv ehht alyz DHQdgnoorw cfiox jmpsu eiorv ehht alyz DHQdgnoorw fox")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "1, 2,1 3r, testingThe quick brown fox1, 2,1 he lazy !", ",1 ,12 ,3r Teeghinstt cikqu bnorw ,1fox ,12 eh alyz !")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "rrQuick bfrown fox", "Qcikrru bfnorw fox")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "!!1,1, 2, 3, testing! 2,1 The quick brownR fox jumps over theRacThe quicmk brown fox jumps over the lazy dog.eca lag.3, testing!!", "!!,,11 ,2 ,3 !eginstt ,12 Teh cikqu Rbnorw fox jmpsu eorv RTaceehht cikmqu bnorw fox jmpsu eorv eht alyz .acdego ,.3agl !!eginstt")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "Raceca!!1, 2,1 The quick brown fox jumps over the lag.c3, testing!!", "!!,1Raacce ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3acgl !!eginstt")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "lDQHH", "DHHQl")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "1, 2,1 3, tesetingQuick blThe quic jumpsrrQuick bfrown fox oiver thhe lazy dtKYJogDQHrown fox", ",1 ,12 ,3 Qceegiiknsttu Tbehl ciqu Qcijkmprrsuu bfnorw fox eiorv ehht alyz DHJKQYdgnoortw fox")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "3455", "3455")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "Quiick blThe quic jRacecarumps oiver thhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmprsu eiorv ehht alyz DHQdgnoorw fox")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, ",!!1, 2,11, 2,1 3r, testingThe quick brown fox1, 2,1 he lazy ! 3, testi1, 2, 3, testing!ng!!", "!!,,1 ,,112 ,12 ,3r Teeghinstt cikqu bnorw ,1fox ,12 eh alyz ! ,3 ,1eistt ,2 ,3 !!!egginnstt")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "Quiick blThe quic jRacecarumps oive1, 2,1 3r, testing!r thhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmprsu ,1eiov ,12 ,3r !eginrstt ehht alyz DHQdgnoorw fox")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "QuRacecaick blThe quic jumps oiver thhe lazy dogDQHfox", "QRaaccceiku Tbehl ciqu jmpsu eiorv ehht alyz DHQdfgoox")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "Quiick blThe quic jRacecarumpos oiver thhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmoprsu eiorv ehht alyz DHQdgnoorw fox")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "The quick brown f1, 2,1 3, tesetingox jumps oveer theazy dog.", "Teh cikqu bnorw ,1f ,12 ,3 eeginosttx jmpsu eeorv aehtyz .dgo")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "The quic k brown fox jurrrThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.mps o pver theg.", "Teh ciqu k bnorw fox QTTcchiijkrrruu Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a ..empsstt o eprv .eght")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "Quick bro wn fox", "Qciku bor nw fox")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "1, 12RacThe quicmk brown fox jumps over the lazy dog.eca,1 3, ntes1eting", ",1 12RTaceh cikmqu bnorw fox jmpsu eorv eht alyz ,.1acdego ,3 1eeginnstt")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "Quiick blThe quic jRacecarumpos oiver othhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raaccejmoprsu eiorv ehhot alyz DHQdgnoorw fox")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "The quic k brown fox sjumps o ver theg.", "Teh ciqu k bnorw fox jmpssu o erv .eght")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "ThiTcQuick blThe quic jumps over thhe laczuy dogDQHrown foxs is a tes.t.cRecar", "QTTcchiiku Tbehl ciqu jmpsu eorv ehht acluyz DHQdgnoorw fosx is a ..Racceerstt")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "The quick brown fox jumps overRaceca!!1, 2,1 The quick brown fox jumps over the lag.c3, testing!! thhe lazy dog", "Teh cikqu bnorw fox jmpsu !!,1Raacceeorv ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3acgl !!eginstt ehht alyz dgo")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "Quiick blThe quic jRacecarumpoothhe lazy dogDQHrown fox", "Qciiku Tbehl ciqu Raacceehhjmooprtu alyz DHQdgnoorw fox")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "1, 2,1 thhe l56\n789\n dogDQHrown fox", ",1 ,12 ehht \n\n56789l DHQdgnoorw fox")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "1, 2, 31,t Rac!!1,1, 2, 3, testing! 2,1 The quick brown fox jumps over theRacThe quicmk brown fox jumps over the lazy dog.eca lag.3, testing!!ecartesting!", ",1 ,2 ,13t !!,,11Rac ,2 ,3 !eginstt ,12 Teh cikqu bnorw fox jmpsu eorv RTaceehht cikmqu bnorw fox jmpsu eorv eht alyz .acdego ,.3agl !!!aceeeggiinnrsstttt")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "The quick brown fox jlag.", "Teh cikqu bnorw fox .agjl")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "QuRacecaiThe quicmk brown foxRaccecar jRacecarumps over the lazy dog.ckl blThe quic j!!1, 2,1 3, testing!!umps oiver thhe lazy dog DQHfox", "QRTaacceehiu cikmqu bnorw Raaccceforx Raaccejmprsu eorv eht alyz .cdgklo Tbehl ciqu !!,1j ,12 ,3 !!egimnpssttu eiorv ehht alyz dgo DHQfox")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "rrQuick bfrown QuRacecaick blThe quic jumps oiver thhe lazy dogDQHfoxfox", "Qcikrru bfnorw QRaaccceiku Tbehl ciqu jmpsu eiorv ehht alyz DHQdffgoooxx")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "1, 2, 31, RacecartestinrrrThiTcQuick blThe quic jumps over thhe laczy dogDQHrown foxs is a tes.t.g!", ",1 ,2 ,13 QRTTaacccceehiiiknrrrrsttu Tbehl ciqu jmpsu eorv ehht aclyz DHQdgnoorw fosx is a !..egstt")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "Quick broThe quick brown fox jumps rover thhe lazy dogwn fox", "Qciku Tbehor cikqu bnorw fox jmpsu eorrv ehht alyz dgnow fox")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "Raccecacr", "Raaccccer")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "RaRacc!!1, 2,1 The quick brown fox jumps over the lag.3, testing!!carc", "!!,1RRaacc ,12 Teh cikqu bnorw fox jmpsu eorv eht ,.3agl !!acceginrstt")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "abbcccddddeeeeeffffff", "abbcccddddeeeeeffffff")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, " \t\n\f\r\vA B C   D E F     G H I      ", " \t\n\v\f\rA B C   D E F     G H I      ")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "I love python programming. It is so cool!", "I elov hnopty .aggimmnoprr It is os !cloo")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "My password is a secret. Please do not tell anyone.", "My adoprssw is a .ceerst Paeels do not ellt .aennoy")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "The quick brown fox, jumps over the lazy dog.", "Teh cikqu bnorw ,fox jmpsu eorv eht alyz .dgo")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "Python is an interpreted, high-level, general-purpose programming language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "In computer science, garbage collection is a form of automatic memory management.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "aabbcceeddffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz", "aabbccddeeffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "AbCdEfGhIjKlMnOpQrStUvWxYz", "ACEGIKMOQSUWYbdfhjlnprtvxz")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "over", "eorv")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "o", "o")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "abcbcccdddcollectiondeeeeeffffff", "abbccccccddddeeeeeeffffffillnoot")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKA", "abcdefghijklmnopqrstuvwxyz AKLMNOPQRSTUVWXYZ")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "The  quick brown fox, jumps over th", "Teh  cikqu bnorw ,fox jmpsu eorv ht")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "It", "It")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "tell", "ellt")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "A", "A")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "theabcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "abcdeefghhijklmnopqrsttuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "C", "C")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "In computer sciequicknce, garbage collection is a form of automatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "noont", "nnoot")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPOMNMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMMNOPQRSTUVWXYZ")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "AbCdEfGhIjKlMnKOpQrStUvWxYz", "ACEGIKKMOQSUWYbdfhjlnprtvxz")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "high-level,", ",-eeghhillv")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "sciequicknce,", ",ccceeiiknqsu")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIKMOQSSTUUVWWXYYZbdfhjlnprtvxz")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "passsword", "adoprsssw")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "noontt", "nnoott")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "BcBlR", "BBRcl")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "TheG", "GTeh")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "sciequoficknce,", ",ccceefiiknoqsu")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "abbcccddddeeBcBlReeeffffff", "BBRabbccccddddeeeeeffffffl")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "In computer science, garbage coquickmanagement.", "In cemoprtu ,cceeins aabeggr .aacceegikmmnnoqtu")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "Cjumps", "Cjmpsu")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "AbCdEfGhIjKlMnKOpQrStUTheGvWxYz", "ACEGGIKKMOQSTUWYbdefhhjlnprtvxz")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "ThejumpsG", "GTehjmpsu")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "so", "os")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "CjumpsC", "CCjmpsu")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "is", "is")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "th", "ht")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "coquickmanagement.", ".aacceegikmmnnoqtu")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "language.", ".aaegglnu")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "noonntt", "nnnoott")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "noontIt", "Innoott")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSAbCdEfGhIjKlMIn computer science, garbage collection is a form of automatic memory management.nOpQrStUvWxYzIHGFEsciequoficknce,DCBA", "abcdefghijklmnopqrstuvwxyz ACEGIIKMSTUVWXYZbdfhjln cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory ,.ABCDEFGHIOQSUWYaaccceeeefgiikmmnnnnopqrsttuvxz")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "In computer science, garbthage collection is a form of autoHmatic memorIy management.", "In cemoprtu ,cceeins aabegghrt cceillnoot is a fmor fo Haacimottu Iemmory .aaeegmmnnt")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, " \t\nG H I      ", " \t\nG H I      ")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "abcdefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKA", "abcdefghijklmnopqrstuvwxyz AKLMNOPQRSTUVWXYZan")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "noonPython is an integramming language.ntt", "Phnnnoooty is an aeggiimmnnrt .aaegglnnttu")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "sciequicthknce,", ",ccceehiiknqstu")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "I", "I")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "garbage", "aabeggr")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "h", "h")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "In c omputer sciequicknce, garbage collection is a form of automatic memory management.", "In c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "abcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnprtvxz")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "ZYXWVUTSRQPONMLKA", "AKLMNOPQRSTUVWXYZ")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "CjumpsCC", "CCCjmpsu")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "sciequicthknce,abbcccddddeeBcBlReeeffffff", ",BBRabbcccccccddddeeeeeeeffffffhiiklnqstu")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "oo", "oo")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "My password is a secret. Please do not atell anyone.", "My adoprssw is a .ceerst Paeels do not aellt .aennoy")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "ThhejumpsG", "GTehhjmpsu")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "X", "X")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "AbCdEfGhIjKlrMnKOpQrStUvWxYz", "ACEGIKKMOQSUWYbdfhjlnprrtvxz")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "passswPythonord", "Padhnooprssstwy")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, " \t\nG TheH I      ", " \t\nG HTeh I      ")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "abcdefghijklmnopqrstuvwxyz isAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnprstvxz")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "XIn c omputer sciequicknce, garbage collction is a form .of automatic memory management.", "IXn c emoprtu ,ccceeiiknqsu aabeggr ccillnoot is a fmor .fo aacimottu emmory .aaeegmmnnt")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "CjDs", "CDjs")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "passs \t\n\f\r\vA B C   D E F     G H I      ythonord", "apsss \t\n\v\f\rA B C   D E F     G H I      dhnoorty")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "garbhage", "aabegghr")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "passs \t\n\fZYXWVUTSRQPONMLKA\r\vA B C   D E F     G H I      ythonord", "apsss \t\n\v\f\rAAKLMNOPQRSTUVWXYZ B C   D E F     G H I      dhnoorty")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "abcdefghijklmnopqrstvwxyz ZYXaabcdefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKAnWVUTSRQPONMLKA", "abcdefghijklmnopqrstvwxyz XYZaabcdefghijklmnopqrstuvwxyz AAKKLLMMNNOOPPQQRRSSTTUUVVWWXYZann")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "AbCdEfGhIjKlMKnOpQrStUvWxYz", "ACEGIKKMOQSUWYbdfhjlnprtvxz")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "The quick brown fox, jumps over the lazy do.", "Teh cikqu bnorw ,fox jmpsu eorv eht alyz .do")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "abcdefghijklmnopqrstvwxyz", "abcdefghijklmnopqrstvwxyz")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "Python", "Phnoty")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "In", "In")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "dog.", ".dgo")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "CjumpsCsciequicthknce,abbcccddddeeBcBlReeeffffffC", ",BBCCCRabbcccccccddddeeeeeeeffffffhiijklmnpqsstuu")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "sciequicknce,science,", ",,ccccceeeeiiiknnqssu")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "ZYXWVUTSRQPOMNMLKJIHGFEDCBA", "ABCDEFGHIJKLMMNOPQRSTUVWXYZ")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "computer", "cemoprtu")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "a", "a")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "general-purpose", "-aeeeglnopprrsu")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "BcfoBrmBlR", "BBBRcflmor")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "Please", "Paeels")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "abcdTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "AABCCDEEFGGHIIKMOQSSTUWYabbcddfhjlnprtvxz")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "garbhainterpreted,ge", ",aabdeeeegghinprrrtt")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "hythonord", "dhhnoorty")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "abcdefghijklmnopqrstuvwxyz", "abcdefghijklmnopqrstuvwxyz")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "abbacccddddeeBcBlReeeffffff", "BBRaabbccccddddeeeeeffffffl")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "garbhag", "aabgghr")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "CjjD", "CDjj")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "noonPython", "Phnnnoooty")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "sciequicthsknce,", ",ccceehiiknqsstu")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "In computer sciequicknce, garbage collection is a form of aThe  quick brown fox, jumps over thutomatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo Taeh  cikqu bnorw ,fox jmpsu eorv achimotttu emmory .aaeegmmnnt")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "TheGabcdTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "AABCCDEEFGGGHIIKMOQSSTTUWYabbcddefhhjlnprtvxz")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "In computer sciequicknce, garbage collectin is a form oThef automatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .aaeegmmnnt")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "ZYXWVUTSRQPODCBA", "ABCDOPQRSTUVWXYZ")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "In computer science, garbage collection is a forma of automatic memory management.", "In cemoprtu ,cceeins aabeggr cceillnoot is a afmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnpprstvxz")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "passs \t\n\f\r\vA B C   D E F     G H I      y", "apsss \t\n\v\f\rA B C   D E F     G H I      y")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "generpurpose", "eeegnopprrsu")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "jumps", "jmpsu")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "noonPython  is an integramming language.ntt", "Phnnnoooty  is an aeggiimmnnrt .aaegglnnttu")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "ZYXWVUTSRCjumpsCQPODCBA", "ABCCCDOPQRSTUVWXYZjmpsu")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "AbCdEfGhIjKlMnKOpQrStUThehGvWxsoYz", "ACEGGIKKMOQSTUWYbdefhhhjlnoprstvxz")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "abbbcccddddeeBcBlReeeffffff", "BBRabbbccccddddeeeeeffffffl")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "D", "D")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "c", "c")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, " \tH\nG H I      ", " \t\nGH H I      ")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "AbCdEfGhIjKlMnOpQrSofxYz", "ACEGIKMOQSYbdffhjlnoprxz")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, ".of", ".fo")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "ZYXInXWVURTSRQPONMLKA", "AIKLMNOPQRRSTUVWXXYZn")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "The  quick brown fox, jumpsZYXWVUTSRQPONMLKJIHGFEDCBA over th", "Teh  cikqu bnorw ,fox ABCDEFGHIJKLMNOPQRSTUVWXYZjmpsu eorv ht")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "ttt", "ttt")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, " \tH\nG   ", " \t\nGH   ")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "Cjum.ofps", ".Cfjmopsu")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "integramming", "aeggiimmnnrt")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "science,", ",cceeins")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "quicknoont", "ciknnooqtu")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "management.", ".aaeegmmnnt")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "noonPython  is an integramming language.theabcdefgklmnopqrstuvwxyzt", "Phnnnoooty  is an aeggiimmnnrt .aaabcdeeefggghkllmnnopqrstttuuvwxyz")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "garbhainterpreted,geD", ",Daabdeeeegghinprrrtt")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "collectin", "cceillnot")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "ythDonord", "Ddhnoorty")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "I love python programming. It is so cootheabcdefghijklmnopqrstuvwxyzl!", "I elov hnopty .aggimmnoprr It is os !abccdeefghhijkllmnooopqrsttuvwxyz")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "garmanagement.bage", ".aaaabeeegggmmnnrt")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "EDjxcgDxv", "DDEcgjvxx")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "lKpksrfI", "IKfklprs")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "garbhoThefainterpreted,ge", ",Taabdeeeeefgghhinoprrrtt")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "BBcBlR", "BBBRcl")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "pas ss \t\n\f\r\vA B C   D E F     G H I      y", "aps ss \t\n\v\f\rA B C   D E F     G H I      y")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "omputer", "emoprtu")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "not", "not")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "oThoef", "Tefhoo")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "In coomputer science, garbage coquickmanagement.", "In cemooprtu ,cceeins aabeggr .aacceegikmmnnoqtu")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "noocoomputernPython", "Pcehmnnnoooooprttuy")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "passswPythonordMy password is a secret. Please do not tell anyone.", "MPadhnooprssstwyy adoprssw is a .ceerst Paeels do not ellt .aennoy")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "passswordlanguage.", ".aaadegglnoprsssuw")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "passs \t\n\f\r\vA B C   D \vE F     G H I       ythonord", "apsss \t\n\v\f\rA B C   D \vE F     G H I       dhnoorty")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "In computer science, garbage col,lection is a forma of automatic memory management.", "In cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "ZYXWVUTSRQPONMLKJIHGFEDCBA", "ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "CjjjD", "CDjjj")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "The quick brown fdo.", "Teh cikqu bnorw .dfo")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, ".language.", "..aaegglnu")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "F", "F")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "garbhCjjDainterpreted,ge", ",CDaabdeeeegghijjnprrrtt")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "The quick brown", "Teh cikqu bnorw")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "col,lectionnot", ",cceillnnooott")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "In computer scieaabbcceeddffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz collection is a forma of automatic meemory management.", "In cemoprtu aabbcccddeeeffggghhhiiijjkklmmnnooppqqrrsssttuuvvwwxxyyzz cceillnoot is a afmor fo aacimottu eemmory .aaeegmmnnt")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "passs \t\n\f\r\vA B C   D E F     G H I      yintegramming", "apsss \t\n\v\f\rA B C   D E F     G H I      aeggiimmnnrty")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "My passwo rd is a secret. Please do not tell anyone.", "My aopssw dr is a .ceerst Paeels do not ellt .aennoy")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "f", "f")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "ov", "ov")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "In computCjum.ofpsage collection is a form of aThe  quick brown fox, jumps over thutomatic memory management.", "In .Cacefgjmmooppstuu cceillnoot is a fmor fo Taeh  cikqu bnorw ,fox jmpsu eorv achimotttu emmory .aaeegmmnnt")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "Cjum.ofsops", ".Cfjmoopssu")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "abcdOTSAbCdEfGhIjKlMnOpQrStIHGFEDCBA", "AABCCDEEFGGHIIKMOOQSSTabbcddfhjlnprt")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "abcdefghijklmgarbhainterpreted,genopqrstuvwxyz ZYXWVUTSRQPONMLKA", ",aaabbcddeeeeefggghhiijklmnnoppqrrrrstttuvwxyz AKLMNOPQRSTUVWXYZ")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "Cjum.ofsopsMy password is a secret. Please do not atell anyone.", ".CMfjmoopssuy adoprssw is a .ceerst Paeels do not aellt .aennoy")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "garbageabcdefghijklmnopqrstvwxyz", "aaabbcdeefggghijklmnopqrrstvwxyz")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAonps", ".Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnnopprstvxz")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "pas", "aps")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "sciencZYXWVUTSRCjumpsCQPODCBAe,", ",ABCCCDOPQRSTUVWXYZcceeijmnpssu")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "oThef", "Tefho")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "pass", "apss")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "Python is an interpreted, high-level,cool! general-purpose programming language.", "Phnoty is an ,deeeinprrtt !,-ceeghhillloov -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYnps", ".Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKKMOQSUWYYZbdfhjlnnpprstvxz")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "forma", "afmor")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "abcdefghijklmnopqrstuvwxyz ipsAbCdlazyEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZabddfhijllnpprstvxyzz")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "Pyton", "Pnoty")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "passswPythonordMy", "MPadhnooprssstwyy")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "sciequicknce,sciencee,", ",,ccccceeeeeiiiknnqssu")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "jumpsZYXWVUTSRQPOMy password is a secret. Please do not tell anyone.NMLKJIHGFEDCBA", "MOPQRSTUVWXYZjmpsuy adoprssw is a .ceerst Paeels do not ellt .ABCDEFGHIJKLMNaennoy")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "theabcdefghijklmnopqrstuvwxyz", "abcdeefghhijklmnopqrsttuvwxyz")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "computerPython", "Pcehmnooprttuy")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "In c omputer sciequicknce, garbage collection is a form of aoutomatic memory management.", "In c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimoottu emmory .aaeegmmnnt")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "In computer sciequicknce, garbage collection is a form of automatic memorIn computer science, garbthage collection is a form of autoHmatic memorIy Imanagement.y management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu Iemmnor cemoprtu ,cceeins aabegghrt cceillnoot is a fmor fo Haacimottu Iemmory .Iaaeegmmnnty .aaeegmmnnt")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "oThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaccceeeeeffghiikmmnnnnoopqrsttuvxz")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "BlR", "BRl")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "In coomputer science, garbage coquickmanagemen", "In cemooprtu ,cceeins aabeggr aacceegikmmnnoqu")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "ZYXIWVCjjjDURTSRQPONMLKA", "ACDIKLMNOPQRRSTUVWXYZjjj")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "yintegramming", "aeggiimmnnrty")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "The quick broe lazy dog.", "Teh cikqu beor alyz .dgo")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "ZYXIWVCjjjDURTnoonPythonA", "ACDIPRTUVWXYZhjjjnnnoooty")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "CmjumpsC", "CCjmmpsu")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "nanot", "annot")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "atell", "aellt")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", ",.ABCDEFGHIOQSTUWYaaabccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "generpuAbCdEfGhIjKlMnOpQrStUvWxYze", "ACEGIKMOQSUWYbdeeefghjlnnpprrtuvxz")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZdfhjlnprtvxz")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, " \t\n\f\r\vA BX C   D E F     G H I      ", " \t\n\v\f\rA BX C   D E F     G H I      ")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "anyone.NMLKJIHGFEDCBA", ".ABCDEFGHIJKLMNaennoy")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "In computer sciequicknce, sciequoficknce,garbage collectin is a form oThef automatic memory management.", "In cemoprtu ,ccceeiiknqsu ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu emmory .aaeegmmnnt")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBA", ",.ABCDEFGHIOQSTUWYaaabccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjkklmnopqrsstuvwxyz")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "sciencZYXWVUTSRCgarbhainterpreted,gAeDjumpsCQPODCBAe,", ",,AABCCCDDOPQRSTUVWXYZaabccdeeeeeegghiijmnnpprrrssttu")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "do.", ".do")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "noonPyth.on is an integramming language.ntt", ".Phnnnoooty is an aeggiimmnnrt .aaegglnnttu")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "coquickmmanagement.", ".aacceegikmmmnnoqtu")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "ZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcddefghhhijjklmnnooopqrrssttuvwxyyz")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "ythDornord", "Ddhnoorrty")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "language.ntt", ".aaegglnnttu")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "sciequicthknece,abbcccddddeeBcBlReeeffffff", ",BBRabbcccccccddddeeeeeeeeffffffhiiklnqstu")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffggghhijjkllmnnoppqrrrsttvvwxxyyzz")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "integeramming", "aeeggiimmnnrt")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "automatic", "aacimottu")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "ImemorIy", "IIemmory")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "abcythDonorddefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKA", "Dabcddefghhijklmnnooopqrrsttuvwxyyz AKLMNOPQRSTUVWXYZan")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "automCjumpsCtic", "CCacijmmopsttuu")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "yintegrammin", "aegiimmnnrty")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "passs", "apsss")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "abcdOTSAbCdEfGhIjKlIMnOpQrStIHGFEDCBA", "AABCCDEEFGGHIIIKMOOQSSTabbcddfhjlnprt")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "CD", "CD")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "aThe", "Taeh")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "abcdefghijkklmnopqrstuvwzxyz ZYXWVUTSRQPONMLKA", "abcdefghijkklmnopqrstuvwxyzz AKLMNOPQRSTUVWXYZ")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "of", "fo")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "noonPython isThe quick broe lazy dog. an integramming language.ntt", "Phnnnoooty Tehis cikqu beor alyz .dgo an aeggiimmnnrt .aaegglnnttu")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "isAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnprstvxz")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "aoThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaaccceeeeeffghiikmmnnnnoopqrsttuvxz")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "abcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGhIjKlMnOMpQrStIHGFEDCBA", "Iabcn cemooprtu ,cceeins aabeggr AABCCDEEFGGHIIKMMOOQSSTaabccddeefghijklmmnnnopqrtu")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "theabcdefghijklmnopqrstuvwxZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBnoonPyth.onAyz", ".ABCCDDEFGGHIJKLMNOPPQRSTUVWXXYYZZaaabbccddeeeffgghhhhiijjjkkllmmnnnnnoooooppqqrrsssttttuuvvwwxxyyyzz")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "abcdefghijkl \tH\nG   mnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijkl \t\nGH   mnopqrstuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnpprstvxz")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "the", "eht")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "The quick brown fox, jumps over theZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBA lazy do.", "Teh cikqu bnorw ,fox jmpsu eorv ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcddeefghhhhijjklmnnooopqrrsstttuvwxyyz alyz .do")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "TheG \t\nG H I      ", "GTeh \t\nG H I      ")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "anyone.NMLKIn computer science, garbage col,lection is a forma of automatic memory management.JIHGFEDCBA", ".IKLMNaennnoy cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .ABCDEFGHIJaaeegmmnnt")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "interpreted,ythDornord", ",Dddeeehinnooprrrrttty")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "garbhageX", "Xaabegghr")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjkklmnopqrsstuvwxyz")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "aoThefmanagement.nOpQrStUvWixYzIHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaaccceeeeeffghiiikmmnnnnoopqrsttuvxz")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "ZYXWVUTSRQLPOMNMLKJIHGFEDCBA", "ABCDEFGHIJKLLMMNOPQRSTUVWXYZ")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWpasswoxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZadfhjlnopprsstvwxz")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "col,lection", ",cceillnoot")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "isThe", "Tehis")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "In coomputer science, garbage coquickmanag", "In cemooprtu ,cceeins aabeggr aaccgikmnoqu")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "poHT", "HTop")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "ImeorIy", "IIemory")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "AbCdEfGhIjKlrMnKOpQYrStUvWxYz", "ACEGIKKMOQSUWYYbdfhjlnprrtvxz")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "passswPyIn computer sciequicknpasss \t\n\f\r\vA B C   D E F     G H I      yintegrammingce, sciequoficknce,garbage collectin is a form oThef automatic memory manageabcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu acceiiknpqssssu \t\n\v\f\rA B C   D E F     G H I      ,aceeggiimmnnrty ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu emmory Iaaabcegmnn cemooprtu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "cootheabcdefghijklmnopqrstuvwxyzl!", "!abccdeefghhijkllmnooopqrsttuvwxyz")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "dodg.", ".ddgo")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "passs \t\n\f\r\vA B C   D \vE F     G    ythonord", "apsss \t\n\v\f\rA B C   D \vE F     G    dhnoorty")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "CjumpmsCC", "CCCjmmpsu")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "Thess", "Tehss")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "AbCdEfGhIjKlMnKOpQrStUThehGvWxsbroe", "ACEGGIKKMOQSTUWbbdeefhhhjlnoprrstvx")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "atepassswPythonordll", "Paadehllnooprsssttwy")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "garbhCjjDa,ge", ",CDaabegghjjr")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "Th", "Th")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "doE.", ".Edo")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "In computer sciequicknce, garbage collectin is a form oThef automatic memory managemipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAent.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZaabddeefghijlmmnnnpprsttvxz")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "ZYXWVUTSAbCdEfGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "AABCCDEEFGGHIIKMOQSSTUUVWWXYYZbdfhjlnprtvxz")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "abbbcccddddeeBcBlReeleffffff", "BBRabbbccccddddeeeeeffffffll")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "ZYXWVUTSRQRPONMLKA", "AKLMNOPQRRSTUVWXYZ")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "The", "Teh")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "paps", "apps")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "abcdZYXIWVCjjjDURTSRQPONMLKAefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWpasswoxYzIHGFanyone.NMLKIn computer science, garbage col,lection is a forma of automatic memory management.JIHGFEDCBAEDCBA", "ACDIKLMNOPQRRSTUVWXYZabcdefghijjjjklmnopqrstuvwxyz .DEFGGHIIIKKLMMNOQSUWXYYZaadefhjlnnnnoopprsstvwxyz cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .AABBCCDDEEFGHIJaaeegmmnnt")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "Imeomanagement.rIy", ".IIaaeeegmmmnnorty")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "In c omputer sciequicknce, garbage collection is a form of aoutomatic memBBcBlRory management.", "In c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimoottu BBBRcelmmory .aaeegmmnnt")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "anyone.NMLpasswordGFEDCBA", ".ABCDEFGLMNaadennooprsswy")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "In computer sciequicknce, garbage collection is a form of aThe  quick brown fox, jumps over thutomatic memory abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPOMNMLKJIHGFEDCBAmanagement.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo Taeh  cikqu bnorw ,fox jmpsu eorv achimotttu emmory abcdefghijklmnopqrstuvwxyz .ABCDEFGHIJKLMMNOPQRSTUVWXYZaaeegmmnnt")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "passswPyIn computer sciequicknpass science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu acceiiknpqsssu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "scietqumanagement.JIHGFEDCBAEDCBA", ".AABBCCDDEEFGHIJaaceeegimmnnqsttu")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "pas ss \t\n\f\r\vA B C   D E F     G H I      yabbcccddddeeeeeffffff", "aps ss \t\n\v\f\rA B C   D E F     G H I      abbcccddddeeeeeffffffy")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "garbhformaage", "aaabefgghmorr")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRGQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", ",.ABCDEFGHIOQSTUWYaaabccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "ZYXWVUTSRQP", "PQRSTUVWXYZ")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "In coomputer science, garbage coquiagemen", "In cemooprtu ,cceeins aabeggr aceegimnoqu")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "AbCdEfGMnKOpQrStCUvWx", "ACCEGKMOQSUWbdfnprtvx")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "theanbcdefghijklmnopqrstuvwxyz", "abcdeefghhijklmnnopqrsttuvwxyz")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "Iun coomputer science, garbage coquiagemen", "Inu cemooprtu ,cceeins aabeggr aceegimnoqu")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "Python is an interpreted, high-level, general-purpg language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru .aaegglnu")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "mnopqrstuvwxyz", "mnopqrstuvwxyz")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "TheH", "HTeh")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "The qukick broe lazy dog.", "Teh cikkqu beor alyz .dgo")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz", ".Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "garmanagement.age", ".aaaaeeegggmmnnrt")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "My passwo rd is a secret. Pleas e do not tell anyone.", "My aopssw dr is a .ceerst Paels e do not ellt .aennoy")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "AbCdEfGhIjKlMQrStUvWxYz", "ACEGIKMQSUWYbdfhjlrtvxz")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "H", "H")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "fo", "fo")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "CjjjjD", "CDjjjj")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "ODXorVMol", "DMOVXloor")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "pap", "app")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "The  quick brown fZYXanWVUTSRQPONMLKAox, jumps over th", "Teh  cikqu bnorw ,AKLMNOPQRSTUVWXYZafnox jmpsu eorv ht")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "cgarbthage", "aabcegghrt")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "abcIn", "Iabcn")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "In computer science, garbage collecmtion is a form of automatic memory management.", "In cemoprtu ,cceeins aabeggr cceillmnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "abcdOTSAbXIn c omputer sciequicknce, garbage collction is a form .of automatic memory management.CdEfGhIjKlIMnOpQrStIHGFEDCBA", "AIOSTXabbcdn c emoprtu ,ccceeiiknqsu aabeggr ccillnoot is a fmor .fo aacimottu emmory .ABCCDEEFGGHIIIKMOQSaadeefghjlmmnnnprtt")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "In computer sciequicknce, sciequoficknce,garbage collectin is a form oThef automatic maemory management.", "In cemoprtu ,ccceeiiknqsu ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu aemmory .aaeegmmnnt")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "abcdefghioThefmanagement.nOpQrStUvWxYzIHGFEscieqabcdefghijklmnopqrstvwxyz ZYXaabcdefghijklmnopqrstuvwxyz ZYXanWVUTSRQPONMLKAnWVUTSRQPONMLKAuoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", ".EFGHIOQSTUWYaaaabbcccddeeeeeefffggghhhiiijklmmmnnnnooppqqrrsstttvvwxxyzz XYZaabcdefghijklmnopqrstuvwxyz ,AAABCDKKLLMMNNOOPPQQRRSSTTUUVVWWXYZaccefijkklmnnnnoopqrstuuvwxyz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "CjCumpmsCC", "CCCCjmmpsu")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "The qukick broe lazy dokg.", "Teh cikkqu beor alyz .dgko")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "fThe  quick brown fox, jumpsZYXWVUTSRQPONMLKJIHGFE over th", "Tefh  cikqu bnorw ,fox EFGHIJKLMNOPQRSTUVWXYZjmpsu eorv ht")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "Ababcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYz", "Aabbcdefghijklmnopqrstuvwxyz AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZbdddffhhjjllnnpprrttvvxxzz")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "abckdefghijklmnopqatellrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "aabcdeefghijkklllmnopqrsttuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZdfhjlnprtvxz")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "The  quick brown fox, jumpsZYXWVUTSRQPONMLKJIHGEDjxcgDxvFEDCBA over th", "Teh  cikqu bnorw ,fox ABCDDDEEFGHIJKLMNOPQRSTUVWXYZcgjjmpsuvxx eorv ht")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "PytonsciequofickHnce,", ",HPccceefiiknnooqstuy")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "Python is an interpreted, high-level,cool! general-puCmjumpsCrpose programming language.", "Phnoty is an ,deeeinprrtt !,-ceeghhillloov -CCaeeegjlmmnoppprrssuu aggimmnoprr .aaegglnu")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "PpassswPyIn computer sciequicknpasss \t\n\f\r\vA B C   D E F     G H I      yintegrammingce, sciequoficknce,garbage collectin is a form oThef automatic memory manageabcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMyyton", "IPPanpssswy cemoprtu acceiiknpqssssu \t\n\v\f\rA B C   D E F     G H I      ,aceeggiimmnnrty ,aabccceeefggiiknoqrsu cceillnot is a fmor Tefho aacimottu emmory Iaaabcegmnn cemooprtu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnnoooopqrrttttuuyy")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "ggarbhage", "aabeggghr")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "oThefmanagement.nOpQrStUvWxYzIHGFEsciequofce,DCBA", ",.ABCDEFGHIOQSTUWYaacceeeeeffghimmnnnoopqrsttuvxz")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "abcIn coomputer science, garbage coquickmanagemendOTSAbCdEfGhIjKlMEDCBA", "Iabcn cemooprtu ,cceeins aabeggr AABCCDEEGIKMOSTaabccddeefghijklmmnnoqu")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "T he qruick brown fox, jumps over the lazy do.", "T eh cikqru bnorw ,fox jmpsu eorv eht alyz .do")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "aabbcceeddffggghhhiijfjkklmmnnooppqqrrssttuuvvwwxxyyzz", "aabbccddeefffggghhhiijjkklmmnnooppqqrrssttuuvvwwxxyyzz")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "abcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmyz ABCDDEEFGGHIIKMOQSUWXYYZdfhjlnprtvxz")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "ODXoBrVMol", "BDMOVXloor")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "e", "e")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "oThefmanagement.nOpQrStUvWxYzIHGFEscformaiequofce,DCBA", ",.ABCDEFGHIOQSTUWYaaacceeeeefffghimmmnnnooopqrrsttuvxz")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "In computer science, garbage col,lection is a forma of automatic memory managemaentcomputerPython.", "In cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .Paaaceeeghmmmnnnooprtttuy")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "Thquicknoont", "Tchiknnooqtu")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "Cjabcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAjjD", "Cabcdefghijjklmyz ABCDDDEEFGGHIIKMOQSUWXYYZdfhjjjlnprtvxz")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "garbhinqukickmingCjjDa,ge", ",CDaabceggghiiijjkkmnnqru")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "lagnguage.", ".aaeggglnu")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "T he yqruick brown fox, jumps over the lazy do.", "T eh cikqruy bnorw ,fox jmpsu eorv eht alyz .do")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "cagarbthage", "aaabcegghrt")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "passswordlaIn computer science, gaAbabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYzrbage col,lection is a forma of automatic memory management..", "Iaadlnoprsssw cemoprtu ,cceeins Aaabbcdefgghijklmnopqrstuvwxyz AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZabbdddeffghhjjllnnpprrrttvvxxzz ,cceillnoot is a afmor fo aacimottu emmory ..aaeegmmnnt")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "garbhfge", "abefgghr")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWT he qruick brown fox, jumps over the lazy do.xYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ACEGIKKMOQSTUWbdfhijlnpprstv eh cikqru bnorw ,fox jmpsu eorv eht alyz .ABCDEFGHIJKLMNOPQRSTUVWXYYZddoxz")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "management.JIHGFEDCBAEDCBA", ".AABBCCDDEEFGHIJaaeegmmnnt")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "I love python programming. It is so cool!over", "I elov hnopty .aggimmnoprr It is os !celooorv")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "abcdefghijklmyz ZYXdEfDGhIjKlMnOpQrYzIHGFEDCBA", "abcdefghijklmyz ABCDDEEFGGHIIKMOQXYYZdfhjlnprz")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "abcIn coomputer sciencepassswPyIn computer sciequicknpass science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy, garbage coquickmanagemendOTSAbCdEfGhIjKlMEDCBA", "Iabcn cemooprtu IPacceeinnpsssswy cemoprtu acceiiknpqsssu ,cceeins aabeggr ,.AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy aabeggr AABCCDEEGIKMOSTaabccddeefghijklmmnnoqu")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "aoutomatic", "aacimoottu")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "aRbbbcccddddeeBcBlReeleffffff", "BBRRabbbccccddddeeeeeffffffll")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "oCjabcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvfWxYzIHGFEDzCBAjjDf", "Cabcdefghijjklmoyz ABCDDDEEFGGHIIKMOQSUWXYYZdfffhjjjlnprtvxzz")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "AbCdEfGhIjKlMnYz", "ACEGIKMYbdfhjlnz")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "theabcdefghijklmnopqrstuvwxZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopq.ofrstuvwxyzGGFEDCBnoonPyth.onAyz", "..ABCCDDEFGGHIJKLMNOPPQRSTUVWXXYYZZaaabbccddeeefffgghhhhiijjjkkllmmnnnnnooooooppqqrrsssttttuuvvwwxxyyyzz")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "sciZYXWVUTSAbCdEfGhIjKlMInequic", "ACEGIIKMSTUVWXYZbccdefhiijlnqsu")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "passsworanyone.NMLKIn computer science, garbage col,lection is a forma of automatic memory management.JIHGFEDCBA", ".IKLMNaaennnooprssswy cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu emmory .ABCDEFGHIJaaeegmmnnt")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "aoThefmanagement.nOpQrStUvWxYzIpassHGFEsciequoficknce,DCBA", ",.ABCDEFGHIOQSTUWYaaaaccceeeeeffghiikmmnnnnooppqrsssttuvxz")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "scieaabbcceeddffggghhhiijjkklmmnntuuvvwwxxyyzz", "aabbcccddeeeffggghhhiiijjkklmmnnstuuvvwwxxyyzz")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "ssso", "osss")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "The quickbrown", "Teh bciknoqruw")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, " \t\n G H I      ", " \t\n G H I      ")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "ZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBACDH", "ABCCCDDDEFGGHHIJKLMNOPQRSTUVWXXYYZZaabcddefghhhijjklmnnooopqrrssttuvwxyyz")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "Python is an interpreted, high-level, general-purpose nprogramming language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnnoprr .aaegglnu")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "In c omputer sciequicknccoquiagemenage collection is a form of automatic memory management.", "In c emoprtu aacccceeeeggiiikmnnoqqsuu cceillnoot is a fmor fo aacimottu emmory .aaeegmmnnt")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "l \tH\nG H I      anguauge.ntt", "l \t\nGH H I      .aaeggnnttuu")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "puteer", "eeprtu")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "theabjklmnopqrstuvwxyz", "abehjklmnopqrsttuvwxyz")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "XIn", "IXn")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "noonPyython", "Phnnnoootyy")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "jumpsZYXWVUTSRQPONMLKJIHGEDjxcgDxvFEDCBA", "ABCDDDEEFGHIJKLMNOPQRSTUVWXYZcgjjmpsuvxx")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "EDjxcv", "DEcjvx")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "IipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAn", "AABCCDEEFGGHIIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnnpprstvxz")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "In computer science, garbage col,lection is a forma of automatic mZYXWVUTSRQPONMLKJIHZYXaabcdefhythonordghijkCjDslmnopqrstuvwxyzGGFEDCBACDHemory management.", "In cemoprtu ,cceeins aabeggr ,cceillnoot is a afmor fo aacimottu ABCCCDDDEFGGHHIJKLMNOPQRSTUVWXXYYZZaabcddeefghhhijjklmmmnnoooopqrrrssttuvwxyyyz .aaeegmmnnt")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "AbCdEfGhIjKlMnKOpQrStUTheGvWxYzyintegrammin", "ACEGGIKKMOQSTUWYabdeefghhiijlmmnnnprrttvxyz")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "memCjum.ofsopsMy password is a secret. Please do not atell anyone.ory", ".CMefjmmmoopssuy adoprssw is a .ceerst Paeels do not aellt .aennooryy")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "agarbhinqukickmingCjjDa,gebcdefghijklmgarbhainterpreted,genopqrstuvwxyz ZYXWVUTSRQPONMLKA", ",,CDaaaaabbbccddeeeeeefgggggghhhiiiiijjjkkklmmnnnnoppqqrrrrrstttuuvwxyz AKLMNOPQRSTUVWXYZ")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "formaAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAonps", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZabddffhjlmnnoopprrstvxz")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "abbacccddddeeBcBlReeefffffH", "BBHRaabbccccddddeeeeefffffl")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAonps   ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnnopprstvxz   ")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "tMy passwo rd is a secret. Pleas e do not tell anyone.", "Mty aopssw dr is a .ceerst Paels e do not ellt .aennoy")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "ODXjumpsZYXWVUTSRQPOMyranyone.VMol", ".DMMOOPQRSTUVVWXXYZaejlmnnooprsuyy")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "abbcccddddIn c omputer sciequicknce, garbage collection is a form of automatic memory management.eeBcBlReeeffffff", "Iabbcccddddn c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimottu emmory .BBRaaceeeeeeeffffffglmmnnt")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "sciencZYumpsCQPODCBAe,", ",ABCCDOPQYZcceeimnpssu")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "theabjklmnopqrstuvwx", "abehjklmnopqrsttuvwx")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "ee", "ee")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "pp", "pp")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "abcdefghijknoonPython isThe quick broe lazy dog. an integramming language.nttlmnopqrstuvwxyz ZYXWVUTSRQPONMLKA", "Pabcdefghhijknnnoooty Tehis cikqu beor alyz .dgo an aeggiimmnnrt .aaeggllmnnnopqrstttuuvwxyz AKLMNOPQRSTUVWXYZ")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "abckdefghijklmnogenerpurposepqatellrstuvwxyz", "aabcdeeeeefgghijkklllmnnoopppqrrrssttuuvwxyz")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "IipsAbCdEfGhIjqruickKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKXJIHGFEDCBAn", "AABCCDEEFGGHIIIJKKKLMMNOOPQQRSSTUUVWWXXYYZbcddfhiijklnnppqrrstuvxz")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "passswPyIn computer sCciequicknpass science, garbage coquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu Cacceiiknpqsssu ,cceeins aabeggr .AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnooopqrrtttuuy")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "autoHmatic", "Haacimottu")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "ss", "ss")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "I love python programming. It issciequicknce,science,!", "I elov hnopty .aggimmnoprr It !,,ccccceeeeiiiiknnqsssu")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "maemory", "aemmory")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "mIanagement.CdEfGhIjKlIMnQOpQrStIHGFEDCBAover", ".ABCCDEEFGGHIIIIKMOQQSaadeeefghjlmmnnnoprrttv")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "HH", "HH")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "automCjumpsCtBcBlRic", "BBCCRaccijlmmopsttuu")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "sciCjumpsCCequicthsknce,", ",CCCccceehiijkmnpqssstuu")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "abcdefghijklmnopqrstuivwxyz ZYXdEfDGhIjKlMnOpQrStUvWpasswoxYzIHGFEDCBA", "abcdefghiijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZadfhjlnopprsstvwxz")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "garmmanagement.bage", ".aaaabeeegggmmmnnrt")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "AbCdEfODXjumpsZYXWVUTSRQPOMyranyone.VMolInGhIjKMlMnOpQrStUvWxYz", ".ACDEGIIKMMMMOOOPQQRSSTUUVVWWXXYYZabdefhjjllmnnnnoopprrstuvxyyz")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "oCjabcdefgYhijklmyz ZYXdEfDGhIjKlMnOpQrStUvfWxYzIHGFEDzCBAjjDf", "CYabcdefghijjklmoyz ABCDDDEEFGGHIIKMOQSUWXYYZdfffhjjjlnprtvxzz")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "Cjmjumps", "Cjjmmpsu")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "abcdefghijklmnopqrstuvwxyabckdefghijklmnopqatellrstuvwxyz ZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAHGFEDCBA", "aaabbccddeeeffgghhiijjkkkllllmmnnooppqqrrsstttuuvvwwxxyyz AABBCCDDDEEEFFGGGHHIIKMOQSUWXYYZdfhjlnprtvxz")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "col,lecAbCdEfGhIjKlMQrStUvWxYztion", ",ACEGIKMQSUWYbccdefhijlllnoorttvxz")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "ThquicODXoBrVMolknoont", "BDMOTVXchiklnnooooqrtu")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "jumpsZYXWVUTSRQPOMy", "MOPQRSTUVWXYZjmpsuy")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "sciencZYumpsCQ,PODCBAe,", ",,ABCCDOPQYZcceeimnpssu")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "oThohef", "Tefhhoo")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "passhe", "aehpss")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "ipsAbCdlazyEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBA", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZabddfhijllnpprstvxyzz")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "abcdefghijknoonPython", "Pabcdefghhijknnnoooty")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "p F     G H I      ythonord", "p F     G H I      dhnoorty")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "memBBcBlRory", "BBBRcelmmory")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "mIanagemanagemipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAent.ment.CdEfGhIjKlIMnQOpQrStIHGFEDCBAover", "..AAABBCCCCDDEEEEFFGGGGHHIIIIIIJKKKKLMMMNOOOPQQQQRSSSTUUVWWXYYZaaaabdddeeeeeffgghhijjllmmmmnnnnnnoppprrrsttttvvxz")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "My passwo rd is a secret. Pleas e do n", "My aopssw dr is a .ceerst Paels e do n")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "AbCdEfGhIjKlrMnKAbCdEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYz", "AACCEEGGGIIKKKKMMOOQQSSTUUWWYYYabbddeeffghhhiijjllmmnnnnpprrrrtttvvxxyzz")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "naAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYznot", "AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZabdddffhhjjllnnnnopprrtttvvxxzz")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "CjuC", "CCju")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "AbCdEfGhIjKlMpnYz", "ACEGIKMYbdfhjlnpz")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "ababcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBAckdefghijklmnogenerpurposepqatellrstuvwxyz", ",.ABCDEFGHIOQSTUWYaaaabbccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaaabccddeeeeeeffggghhiijjjkkkkllllmmnnnoooppppqqrrrrsssstttuuuvvwwxxyyzz")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "ojumpsZYXWVUTSRQPONMLKJIHGFE", "EFGHIJKLMNOPQRSTUVWXYZjmopsu")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "ZYXdEfDGhIjKlMnOpQrYzIHGFEDCBA", "ABCDDEEFGGHIIKMOQXYYZdfhjlnprz")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "     ", "     ")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "aatell", "aaellt")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "noonPython isThe quick broe laze.ntt", "Phnnnoooty Tehis cikqu beor .aelnttz")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "AbCdEfODXjumpsZYXWVUTSRQPOMVMolInGhIjKMlMnOpQrStUvWxYz", "ACDEGIIKMMMMOOOPQQRSSTUUVVWWXXYYZbdfhjjllmnnopprstuvxz")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "ZYXWVUTSRQPOMdokg.NMLKJIHGFEDCBAmanagement.", "..ABCDEFGHIJKLMMNOPQRSTUVWXYZaadeeggkmmnnot")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "T he qruick brown fox, jyumps over the lazy do.", "T eh cikqru bnorw ,fox jmpsuy eorv eht alyz .do")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "col,lecAbCMQrStUvWxYztion", ",ACMQSUWYbcceillnoorttvxz")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "abcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByAz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA", "aabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffggghhijjkllmnnoppqrrrsttvvwxxyyzzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "AbCdEfGhIjKcoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMylrMnKAbCI love python programmmanagemaentcomputerPython.ing. It issciequicknce,science,!dEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYz", ".AAAABCCCCDEEEFGGGHIIIIKKKMMMMOOQSSTaabbbccddddeeeffghhhijjkllmmmnnnnnnooopqrrrtttuuy elov hnopty ..Paaaaceeeggghimmmmmnnnnooopprrrtttuy It !,,EGGIKKMOOQQSSTUUWWYYYacccccdeeeeeefghhiiiiiijklmmnnnnnppqrrrssstttuvvxxyzz")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "abcdOTSAbCdEfGhIjKlMnOpQrStIHGFEDtttCBA", "AABCCDEEFGGHIIKMOOQSSTabbcddfhjlnprtttt")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "oCjabcdefghijklmyz ZYXdEfDGhIjKlMnOpQrStUvfWxYzIHGFEDzCBAcoquickmanagemenjDf", "Cabcdefghijjklmoyz ABCDDDEEFGGHIIKMOQSUWXYYZaaccdeefffghijjklmmnnnopqrtuvxzz")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "love", "elov")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "passs \t\n\fZYXWVUTSRQPONMLKA\r\vA By C   D E F     G H I      ythono rd", "apsss \t\n\v\f\rAAKLMNOPQRSTUVWXYZ By C   D E F     G H I      hnooty dr")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "noonnt", "nnnoot")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "Inc c omputer sciequicknce, garbage collection is a form of aoutomatic memory management.", "Icn c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aacimoottu emmory .aaeegmmnnt")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "AbCdEfGhIjKlrMnKOpQYrStUvWxYzpassordlanguage.", ".ACEGIKKMOQSUWYYaaabddefgghjllnnopprrrsstuvxz")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "qwkTzPZd", "PTZdkqwz")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "programming.", ".aggimmnoprr")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "collecmtion", "cceillmnoot")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "The  quick brown fZYXanWVUTSRQPONMLKAoxzjumps over th", "Teh  cikqu bnorw AKLMNOPQRSTUVWXYZafjmnopsuxz eorv ht")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "AbCdEfGhIjKlMZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAHGFEDCBApnYz", "AAABBCCCDDDEEEEFFGGGGHHIIIKKMMOQSUWXYYYZbddffhhjjllnnpprtvxzz")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "I love python programming. Itpasshe is so cool!", "I elov hnopty .aggimmnoprr Iaehpsst is os !cloo")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "CjumpsCIn computer sciequicknce, garbage collectin is a form oThef automatic memory managemipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAent.", "CCIjmnpsu cemoprtu ,ccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZaabddeefghijlmmnnnpprsttvxz")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "theanbcdefghijklemnopqrstuvwxyz", "abcdeeefghhijklmnnopqrsttuvwxyz")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "ppIipsAbCdEfGhIjqruickKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKXJIHGFEDCBAn", "AABCCDEEFGGHIIIJKKKLMMNOOPQQRSSTUUVWWXXYYZbcddfhiijklnnppppqrrstuvxz")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "coIn coomputer science, garbage coquickmanagemenu", "Icno cemooprtu ,cceeins aabeggr aacceegikmmnnoquu")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "coquickmanagemen", "aacceegikmmnnoqu")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "ZMLKJIHGFEDCBA", "ABCDEFGHIJKLMZ")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "coquickmmanagementThe qukick broe lazy dog..", "Taacceeeghikmmmnnoqtu cikkqu beor alyz ..dgo")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "In computer scieqIuicknce, garbage collectin is a form oThef automatic memory management.", "In cemoprtu ,Iccceeiiknqsu aabeggr cceillnot is a fmor Tefho aacimottu emmory .aaeegmmnnt")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWT he qruick brown fox, jumps over the lazy do.xYzZYXWVUTSRQPnONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ACEGIKKMOQSTUWbdfhijlnpprstv eh cikqru bnorw ,fox jmpsu eorv eht alyz .ABCDEFGHIJKLMNOPQRSTUVWXYYZddnoxz")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "gabcdefghijklarmanagement.age", ".aaaaabcdeeeefgggghijklmmnnrt")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghgijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffgggghhijjkllmnnoppqrrrsttvvwxxyyzz")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, ".langguage.", "..aaeggglnu")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "general-purpg", "-aeegglnpprru")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "B", "B")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "ThsciZYXWVUTSAbCdEfGhIjKlMInequic", "ACEGIIKMSTTUVWXYZbccdefhhiijlnqsu")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "garbhoThefainterI love python programming. It issciequicknce,science,!ed,ge", "ITaabeefghhinorrt elov hnopty .aggimmnoprr It !,,,cccccdeeeeeegiiiiknnqsssu")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "memory", "emmory")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "passs \t\n\fZYXWVUTSRQPONMLKA\rabcdefghijklmnopqrstuvwxyabcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbageabcdefghijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByAz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxyzGGFEDCBA\vA B C   D E F     G H I      ythonord", "apsss \t\n\f\rAKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffggghhijjkllmnnoppqrrrsttvvwxxyyzzz \vAABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaabcdefghijjklmnopqrsstuvwxyz B C   D E F     G H I      dhnoorty")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "ababcdefghioThefmanagement.nOpQrStUvWxYzIHGFEscieqeuoficknce,DCBAjklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstuvwxykzGGFEDCBAckdefghijklmnogenerpurposepqatellrstuvwxyz", ",.ABCDEFGHIOQSTUWYaaaabbccccdeeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaaabccddeeeeeeffggghhiijjjkkkkllllmmnnnoooppppqqrrrrsssstttuuuvvwwxxyyzz")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "CjumpmsCCC", "CCCCjmmpsu")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "Cjabcdefghijklmyz ZYXdEfGDGhIjKlnoonPython isThe quick broe laze.nttMnOpQrStUvWxYzIHGFEDCBAjjD", "Cabcdefghijjklmyz DEGGIKPXYZdfhhjlnnnoooty Tehis cikqu beor .ABCDDEFGHIMOQSUWYaejjlnnprtttvxzz")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "abcdOTSAbCdEfGhIjKlissciequicknce,science,!dEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYzEfGhIjKlMnKOpQrStUThehGvWxsbroeIHGFEDCBA", "!,,AABCCDEEEEFGGGGGGHIIIIKKKKKMMOOOOQQQSSSSTTTUUUWWWYYYaabbbccccccdddeeeeeeeefffghhhhhhiiiiiijjjklllmmnnnnnnopppqrrrrrssssttttuvvvxxxyzz")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "lov", "lov")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "XX", "XX")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "ZYXWVUTSRQPOMNMLKJIHGFEDOCBA", "ABCDEFGHIJKLMMNOOPQRSTUVWXYZ")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "CjjjjjD", "CDjjjjj")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "abcdOTSAbCdEfGhIjKlissciequicknce,science,!dEfGhIjKlMnKOpQrStUTheGvWxYzyintegramminOpQYrStUvWxYzEfGhIjKlMnKOpQrStUThehGvWxsbroeIHGpassswordlaInFEDCBA", "!,,AABCCDEEEEFGGGGGGHIIIIIKKKKKMMOOOOQQQSSSSTTTUUUWWWYYYaaaabbbccccccddddeeeeeeeefffghhhhhhiiiiiijjjkllllmmnnnnnnnooppppqrrrrrrsssssssttttuvvvwxxxyzz")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "aabckdefghijklmnogenerpurposepqatellrstuvwxyznyone.NMLKIn computer science,  garbage col,lection is a forma of automatic memory management.JIHGFEDCBA", ".IKLMNaaabcdeeeeeefgghijkklllmnnnnnooopppqrrrssttuuvwxyyz cemoprtu ,cceeins  aabeggr ,cceillnoot is a afmor fo aacimottu emmory .ABCDEFGHIJaaeegmmnnt")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "fZYXanWVUTSRQPONMLKAox,", ",AKLMNOPQRSTUVWXYZafnox")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhIjKlgarbazgeabcdefghgijklmnopqrstvwxyzMnOpQrStUvWxYzIHGFEDCByA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIKMOQSUWXYYZaaabbcddeeffgggghhijjkllmnnoppqrrrsttvvwxxyyzzz")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "d", "d")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "thte", "ehtt")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "anyoGne.NMLKJIHGFEDCBA", ".ABCDEFGGHIJKLMNaennoy")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "Python is an interpreted, high-level, general-purpg langusciequoficknce,age.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru ,.aaccceeefggiiklnnoqsuu")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzPython is an interpreted, high-level, general-purpg language.ZYXWVUTSRQPONdMLKJIHGFEDCBAonps    ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKKMOPQSUWYbdfhhjlnnoprttvxyz is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru .ABCDEFGHIJKLMNOPQRSTUVWXYZaadegglnnopsu    ")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "noonnPython", "Phnnnnoooty")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "abcdefghijklmnopqrstuvwxyz ipsAbCdEfGhIjKlMnKOpQrStUvWT he qruick brown fox, jumps over the lazy do.xYYzZYXWVUTSRQPnONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ACEGIKKMOQSTUWbdfhijlnpprstv eh cikqru bnorw ,fox jmpsu eorv eht alyz .ABCDEFGHIJKLMNOPQRSTUVWXYYYZddnoxz")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "BR", "BR")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "AbCdEfGhIjKlMnKOpQrStUvWxYzabcdefghijklmgarbhainterpreted,genopqrstuvwxyz ZYXWVUTSRQPONMLKA", ",ACEGIKKMOQSUWYaaabbbcdddeeeeeffggghhhiijjkllmnnnopppqrrrrrsttttuvvwxxyzz AKLMNOPQRSTUVWXYZ")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "sciZYMXWVUTSAbCdEfGhIjKlMInequic", "ACEGIIKMMSTUVWXYZbccdefhiijlnqsu")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "In computer sciequicknce, garbage collection is a form of aThe  quick brown foxm, jumps over thutomatic memory management.", "In cemoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo Taeh  cikqu bnorw ,fmox jmpsu eorv achimotttu emmory .aaeegmmnnt")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "Cjabcdefghijklmyz ZYqwkTzPZdUvWxYzIHGFEDCBAjjD", "Cabcdefghijjklmyz ABCDDEFGHIPTUWYYZZdjjkqvwxzz")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "passswPyIn computer sCciequicknpass science, garbage cabcdefghijkklmnopqrstuvwzxyz ZYXWVUTSRQPONMLKAoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMy", "IPanpssswy cemoprtu Cacceiiknpqsssu ,cceeins aabeggr abccdefghijkklmnopqrstuvwxyzz .AAABCCDEEFGGHIIKKLMMMMNOOOPQQRSSSTTUVWXYZaabcdddeeefghhijklmmmnnnnnooopqrrtttuuy")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "gabcdefghijklarmanagemtheentege", "aaaabcdeeeeeefgggghhijklmmnnrtt")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "noth", "hnot")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "ODXoBrVMo", "BDMOVXoor")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "cc", "cc")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "putueer", "eeprtuu")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "Inc c omputer sciequicknce, garbage collection is a form of aoutomatcgarbthageic memory management.", "Icn c emoprtu ,ccceeiiknqsu aabeggr cceillnoot is a fmor fo aaaabccegghimoortttu emmory .aaeegmmnnt")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "cchc", "ccch")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "abcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYgarmanagement.bageXWVUTSRQPONdMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz .AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZaaaabbddeeefggghjlmmnnnprrttvxz")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "CCjuC", "CCCju")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "Iip \tH\nG H I      sAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBAn", "Iip \t\nGH H I      AABCCDEEFGGHIIJKKKLMMNOOPQQRSSTUUVWWXYYZbddfhjlnnprstvxz")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "ZYXWVUTSRQPONMLKJIHZYXaabcdefghijkCjDslmnopqrstlazyuvwxykzGGFEDCBA", "ABCCDDEFGGHIJKLMNOPQRSTUVWXXYYZZaaabcdefghijjkkllmnopqrsstuvwxyyzz")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "AbrownbCdmanagement..EfGhIjKlMQrStUvWxYz", "..ACEGIKMQSUWYaabbdeefghjlmmnnnorrttvwxz")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzPython is an interpreted, high-level, general-purpg language.ZYXWVUTTSRQPONdMLKJIHGFEDCBAonps    ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKKMOPQSUWYbdfhhjlnnoprttvxyz is an ,deeeinprrtt ,-eeghhillv -aeegglnpprru .ABCDEFGHIJKLMNOPQRSTTUVWXYZaadegglnnopsu    ")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "an", "an")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "I lovZYXWVUTSRQPONMLKAoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMye python programming. It issciequicknce,sci", "I .AAABCCDEEFGGHIIKKLMMMMNOOOPQQRSSSTTUVWXYZaabcdddeeeefghhijkllmmmnnnnnoooopqrrtttuuvy hnopty .aggimmnoprr It ,cccceeiiiiknqsssu")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "In computer sciZYXIWVCjjjDURTSRQPONMLKAeqlknce, garbage collectintMy passwo rd is a secret. Pleas e do not tell anyone.s a form oThef automatic memory managememanagement.JIHGFEDCBAEDCBAnt.", "In cemoprtu ,ACDIKLMNOPQRRSTUVWXYZcceeijjjklnqs aabeggr Mcceillnotty aopssw dr is a .ceerst Paels e do not ellt .aennosy a fmor Tefho aacimottu emmory ..AABBCCDDEEFGHIJaaaaeeeeggmmmmnnnntt")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "socoquickmanagemendOTSAbCdEfGuhIjKlMnOMpQrStIHGFEDCBAment.thonordMyyton", ".AABCCDEEFGGHIIKMMMOOQSSTaabccdddeeefghhijklmmmnnnnnnooooopqrrsttttuuyy")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "Fe", "Fe")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "abcdefghijklmnopqrstuvwxyz ZYXdEfDGhImemorIyIjKlMnOpQrStUvWxYzIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDDEEFGGHIIIIKMOQSUWXYYZdefhjlmmnoprrtvxyz")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "Ababcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPAbCdEfGhIjKlMZYXdEfDGhIjKlMnOpQrStUvWxYzIHGFEDCBAHGFEDCBApnYzONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYz", "Aabbcdefghijklmnopqrstuvwxyz AAAAABBBCCCCCCDDDDEEEEEEEFFFGGGGGGGHHHIIIIIIJKKKKKKLMMMMMNOOOOPQQQQRSSSSTUUUUVWWWWXXYYYYYYZZbbdddddffffhhhhjjjjllllnnnnpppprrrtttvvvxxxzzzz")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "agarbhinqukickmingCjjDa,gebcdefghijklmgarbhainteirpreted,genopqrstuvwxyz ZYlagnguage.VUTSRQPONMLKA", ",,CDaaaaabbbccddeeeeeefgggggghhhiiiiiijjjkkklmmnnnnoppqqrrrrrstttuuvwxyz .AKLMNOPQRSTUVYZaaeggglnu")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "ZYXWVUTSAbCdEfGhIjKlMI", "ACEGIIKMSTUVWXYZbdfhjl")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "garbhCjjDai,ge", ",CDaabegghijjr")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "l", "l")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "collction", "ccillnoot")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "gaAbabcdefghijklmnopqrstuvwxyz", "Aaabbcdefgghijklmnopqrstuvwxyz")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "language.ZYXWVUTSRQPONdMLKJIHGFEDCBAonps", ".ABCDEFGHIJKLMNOPQRSTUVWXYZaadegglnnopsu")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "IipsAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLDCBAn", "AABCCDEGIIKKLMMNOOPQQRSSTUUVWWXYYZbddfhijlnnpprstvxz")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "nooonPython isThe quick broe laze.ntt", "Phnnnooooty Tehis cikqu beor .aelnttz")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "formaAbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTmnopqrstuvwxyzRQPONdMLKJIHGFEDCBAonps", "AABCCDEEFGGHIIJKKKLMMNOOPQQRSTUUVWWXYYZabddffhjlmmnnnooopppqrrrssttuvvwxxyzz")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "FZYXWVUTSRQPOMdokg.NMLKJIHGFEDCBAmanagement.", "..ABCDEFFGHIJKLMMNOPQRSTUVWXYZaadeeggkmmnnot")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "In ssc omputer sciequimemory management.", "In css emoprtu ceeiimmoqrsuy .aaeegmmnnt")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, " \tH\nG H I lagnguage. Cjum.ofcollectiabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKs    ", " \t\nGH H I .aaeggglnu .Cabcccdeeffghiijjklllmmnooopqrsttuuvwxyz ACEGIKbdfhjs    ")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "coquCjmjumpsickmanagemenu", "Caacceegijjkmmmmnnopqsuuu")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "quickbrown", "bciknoqruw")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "managememanagement.JIHGFEDCBAEDCBAnt.", "..AABBCCDDEEFGHIJaaaaeeeeggmmmmnnnntt")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "ihigh-level,", ",-eeghhiillv")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "noonPyoython", "Phnnnooootyy")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "ababcdefghioThefmanagement.nOpQrStUvWxYzIHGFEsciequoficknce,DCBAjklmnopqrstuvwxyz", ",.ABCDEFGHIOQSTUWYaaaabbccccdeeeeeefffgghhiiijkklmmmnnnnnoooppqqrrsstttuuvvwxxyzz")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "By", "By")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "I love pythorn progrEamming. It is so cool!", "I elov hnoprty .Eaggimmnoprr It is os !cloo")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "gV", "Vg")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "nooonPython isThe quick broe t", "Phnnnooooty Tehis cikqu beor t")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "I love pythor so cool!", "I elov hoprty os !cloo")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "PythAbabcdefghijklmnopqrstuvwxyz AbCdEfGhIjKlMnKOpQrStUvWxYzZYXWVUTSRQPONdMLKJIHGFEDCBACdEfGhIjKlMnOpQrStUvWxYzon is an interpreted, high-level, general-purpose nprogramming language.", "APabbcdefghhijklmnopqrsttuvwxyyz AABCCCDEEEFGGGHIIIJKKKKLMMMNOOOPQQQRSSSTUUUVWWWXYYYZbdddffhhjjllnnnopprrttvvxxzz is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnnoprr .aaegglnu")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "  ", "  ")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "1", "1")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "1 2", "1 2")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, " ", " ")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "\n", "\n")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "\t", "\t")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "ABCDEFGHIJKLMNOPQRSTUWXYZ", "ABCDEFGHIJKLMNOPQRSTUWXYZ")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "1234567890", "0123456789")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "aaaaa bbbbb ccccc", "aaaaa bbbbb ccccc")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "quick", "cikqu")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "password", "adoprssw")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "AbCdEfGhIjKlMofnOpQrStUvWxYz", "ACEGIKMOQSUWYbdffhjlnoprtvxz")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "In computer science, garbage collection is a form of automatic memory managmement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnt")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "abcdofFEDCBA", "ABCDEFabcdfo")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "AbCdEfGhIjKlMofnOjpQrStUvWxYz", "ACEGIKMOQSUWYbdffhjjlnoprtvxz")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "programming", "aggimmnoprr")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "Imn computer science, garbage collection is a form of automatic memory managmement.", "Imn cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnt")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "ThTe", "TTeh")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "In computer scquickent.", "In cemoprtu .cceiknqstu")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "AbCdEfGhIjinterpreted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjlnnopprrrtttvxz")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "Pyothon is an interpreted, high-level, general-purpose programming language.", "Phnooty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "quic", "ciqu")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "The quick brown fox, jumps ovzer the lazy dog.", "Teh cikqu bnorw ,fox jmpsu eorvz eht alyz .dgo")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "I love pythonform programming. It is so cool!", "I elov fhmnooprty .aggimmnoprr It is os !cloo")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFECDCBA", "abcdefghijklmnopqrstuvwxyz ABCCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "pythonm", "hmnopty")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "programmin", "agimmnoprr")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "ovzer", "eorvz")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "abcdefghijklmnopqrstuvwIxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "Iabcdefghijklmnopqrstuvwxyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "abcdopythonfFEDCBA", "ABCDEFabcdfhnoopty")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "oveorr", "eoorrv")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "AbCdEnfGhIjinterpreted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjlnnnopprrrtttvxz")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "cool!", "!cloo")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, " \t\n\f\r\v A B C   D E F     G H I      ", " \t\n\v\f\r A B C   D E F     G H I      ")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "AtbCdEfGhIIjKlMofnOjpQrStUvWxYz", "ACEGIIKMOQSUWYbdffhjjlnoprttvxz")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "do", "do")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "cooZYXWVUTSRQPONMLKJIHGFECDCBA", "ABCCDEFGHIJKLMNOPQRSTUVWXYZcoo")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "I love python programming. mIt is so cool!", "I elov hnopty .aggimmnoprr Imt is os !cloo")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "qui \t\n\f\r\vA B C   D E F     G H I      k", "iqu \t\n\v\f\rA B C   D E F     G H I      k")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "G", "G")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "rammin", "aimmnr")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "AtbStUvWxYz", "ASUWYbttvxz")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "In computer science, garbage collection is a form of managmmanagmeprogrammingment.ement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo ..aaaaaeeeeggggimmmmmmmmnnnnnoprrtt")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "The quick bmrown fox, jumps ovzer the lazy dog.", "Teh cikqu bmnorw ,fox jmpsu eorvz eht alyz .dgo")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "TThTe", "TTTeh")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "Imn computer science,l garbage collection is a form of automatic memory managmement.", "Imn cemoprtu ,cceeilns aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnt")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "qui", "iqu")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "Pytprogramminhon", "Paghimmnnooprrty")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "TThe", "TTeh")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "qui \t\n\f\r\vA B C   D E F     G H I      Fk", "iqu \t\n\v\f\rA B C   D E F     G H I      Fk")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "GG", "GG")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "In computer science, garbage collection is a form of automatic memoray managmement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu aemmory .aaeegmmmnnt")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "I love python!", "I elov !hnopty")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "Pyothon", "Phnooty")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, " \t\n\f\r\v A B C   D E F   ", " \t\n\v\f\r A B C   D E F   ")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, ",KlMofnOjpQrStU", ",KMOQSUfjlnoprt")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "The kfox, jumps over the lazy dog.", "Teh ,fkox jmpsu eorv eht alyz .dgo")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      Fk")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "I love pythonform prognramming. formIt is so cool!", "I elov fhmnooprty .aggimmnnoprr Ifmort is os !cloo")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "interpretede,", ",deeeeinprrtt")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, " \t\n\f\r\v A B C   D E F   I love pythonform prognramming. InformIt is so cool!", " \t\n\v\f\r A B C   D E F   I elov fhmnooprty .aggimmnnoprr IIfmnort is os !cloo")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "abcdefghijklmnopqrstuvwIxyz ZYXWVUTSRQPONMLKJIHGFEDC", "Iabcdefghijklmnopqrstuvwxyz CDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "oveovrr", "eoorrvv")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "In compIuter scquickent.", "In Icemoprtu .cceiknqstu")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "ddo", "ddo")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "taqU", "Uaqt")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "tqU", "Uqt")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      k", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      k")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "I love python programmpythonforming. mIt ool!", "I elov hnopty .afgghimmmnnooopprrrty Imt !loo")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "Imn", "Imn")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "dog", "dgo")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "n", "n")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "nist", "inst")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "programmpythonforming.", ".afgghimmmnnooopprrrty")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "IIn", "IIn")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "ZYXWVUTSRQPONMLKJIHGFEDC", "CDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "My password is a secret. Please do not tell anyonIn computer scquickent.e.", "My adoprssw is a .ceerst Paeels do not ellt Iannnoy cemoprtu ..cceeiknqstu")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "AbCdEfGhIjKlMofnOpQrStUvqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      FkWxYz", "ACEGIKMOQSUbdffhijlnopqrtuv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      FWYkxz")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "kfox,", ",fkox")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "form", "fmor")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "python", "hnopty")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "pynm", "mnpy")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "pythonform", "fhmnooprty")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "pytthonm", "hmnoptty")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "abcdefghijklmnopqrstuvwxyz ZLKJIHGFECDCBA", "abcdefghijklmnopqrstuvwxyz ABCCDEFGHIJKLZ")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "ZUYXWVUTSRQPONMLKJIHGFEDC", "CDEFGHIJKLMNOPQRSTUUVWXYZ")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "BI love pythonform prognramming.r formIt is so cool!", "BI elov fhmnooprty .aggimmnnoprrr Ifmort is os !cloo")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "DyuqFG", "DFGquy")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "dogkfox,", ",dfgkoox")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "EE", "EE")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "pythonmm", "hmmnopty")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "prognramming.", ".aggimmnnoprr")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "Pyothon is an interpreted, high-leovervel, general-purpose programming language.", "Phnooty is an ,deeeinprrtt ,-eeeghhillorvv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "BhAPVKZstO", "ABKOPVZhst")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "ddddo", "ddddo")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "fox,", ",fox")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "programmning", "aggimmnnoprr")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "The quick brown fox, jumps ovzer thdoge lazy dog.", "Teh cikqu bnorw ,fox jmpsu eorvz deghot alyz .dgo")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "programmnpytthonming", "agghimmmnnnoopprrtty")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "abbcccdddI love pythonform prognramming. formIt is so cool!deeeeeffffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifmort is os !cdeeeeeffffffloo")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "manaagt.", ".aaagmnt")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "Myyy", "Myyy")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "isD", "Dis")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "I love py \t\n\f\r\v A B C   D E F     G H I      thon programmpythonforming. mIt ool!", "I elov py \t\n\v\f\r A B C   D E F     G H I      hnot .afgghimmmnnooopprrrty Imt !loo")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "ttqU", "Uqtt")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "The quick brown fox, jumps ovzer thdoge lazy dog", "Teh cikqu bnorw ,fox jmpsu eorvz deghot alyz dgo")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "AbCdEnfGhIjinterpreted,KlMofnOjpQrStUGGvWxYz", ",ACEGGGIKMOQSUWYbddeeeffhijjlnnnopprrrtttvxz")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefghijklmnopqrstuvwxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyzz")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "qui \t\n \t\n\f\r\vA B C   D E F      I      \f\r\vA B C   D E F     G H I      k", "iqu \t\n \t\n\v\f\rA B C   D E F      I      \v\f\rA B C   D E F     G H I      k")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "pbrownrogranammin", "aabgimmnnnooprrrw")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "ZYXWVMy password is a secret. Please do not tell anyone.UTSRQPONMLKJIHGFEDC", "MVWXYZy adoprssw is a .ceerst Paeels do not ellt .CDEFGHIJKLMNOPQRSTUaennoy")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "AbCdEfGhIjinterpreted,KlMofnOjpQrStUv", ",ACEGIKMOQSUbddeeeffhijjlnnopprrrtttv")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, " \t\n\f\r\vA B C   D E F     G H I      G", " \t\n\v\f\rA B C   D E F     G H I      G")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "I love p \t\n\f\r\v A B C   D E F     G H I      ython!", "I elov p \t\n\v\f\r A B C   D E F     G H I      !hnoty")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "I love p \t\n\f\r\v A B C   D E F      G H I      ython!", "I elov p \t\n\v\f\r A B C   D E F      G H I      !hnoty")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "BI lovAbCdEfGhIjinterpreted,KlMofnOjpQrStUvWxYze pythonform prognramming.r formIt is so cool!", "BI ,ACEGIKMOQSUWYbddeeeeffhijjllnnoopprrrtttvvxz fhmnooprty .aggimmnnoprrr Ifmort is os !cloo")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "I love pythabbcccddddeeeeeffffffon programm", "I elov abbcccddddeeeeeffffffhnopty agmmoprr")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "FI love python programming. It is so cool!", "FI elov hnopty .aggimmnoprr It is os !cloo")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "IIZYXWVUTSRQPONMLKJIHGFEDCn", "CDEFGHIIIJKLMNOPQRSTUVWXYZn")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "Thie quick brown fox, jumps ovzer thdoge lazy dog.", "Tehi cikqu bnorw ,fox jmpsu eorvz deghot alyz .dgo")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "Imn computer science, garbage collection is a form of automatic memory managmequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      Fkment.", "Imn cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory aaegimmnqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      .Fekmnt")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "E", "E")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "In computer science, garbage collection is a form of automatic memory managmement.own", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnnotw")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, ",KlMofnOjp \t\n\f\r\v A B C   D E F   I love pythonform prognramming. InformIt is so cool!QrStU", ",KMOfjlnop \t\n\v\f\r A B C   D E F   I elov fhmnooprty .aggimmnnoprr IIfmnort is os !QSUcloort")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, ",KlMofnOjpQrSt,U", ",,KMOQSUfjlnoprt")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "abbcccdddI lodeeeeeffffff", "Iabbcccddd deeeeefffffflo")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "py", "py")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "qui \t\n\f\r\vA B C    D E F     G H I      Fk", "iqu \t\n\v\f\rA B C    D E F     G H I      Fk")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "abcdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBA", "ABCCDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhnnoopty")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, " \t\n\f\r\v A B C   D E F   I love pythonform prognraabbcccdddI love pythonform prognramming. formIt is so cool!deeeeepffffffmming. InformIt is so cool!", " \t\n\v\f\r A B C   D E F   I elov fhmnooprty Iaabbcccdddgnoprr elov fhmnooprty .aggimmnnoprr Ifmort is os !.cdeeeeeffffffgilmmnoop IIfmnort is os !cloo")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "Jcr", "Jcr")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D EZYXWVUTSRQPONMLKJIHGFEDCBA F     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D ABCDEEFGHIJKLMNOPQRSTUVWXYZ F     G H I      Fk")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "In computer science, garbage collecti on is a form of automatic memoray managmement.", "In cemoprtu ,cceeins aabeggr cceillot no is a fmor fo aacimottu aemmory .aaeegmmmnnt")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "anyone.UTSRQPONMLKJIHGFEDC", ".CDEFGHIJKLMNOPQRSTUaennoy")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "qu", "qu")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "scquickent.", ".cceiknqstu")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "IIEZYXWVUTSRQPONMLKJIHGFEDCn", "CDEEFGHIIIJKLMNOPQRSTUVWXYZn")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "dddo", "dddo")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "abcdefghijklmnopqrstuvGwIxyz ZYXWVUTSRQPONMLKJIHGFEDC", "GIabcdefghijklmnopqrstuvwxyz CDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "abjcdefghijklmnopqrstuvGwIxyz", "GIabcdefghijjklmnopqrstuvwxyz")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefghijklmanopqrstuvwxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaaabbccddeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyzz")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "abctdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBA", "ABCCDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhnnooptty")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "managmequi", "aaegimmnqu")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "pytthonming", "ghimnnoptty")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "qui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vpbrownrogranamminA B C   D E Fkfox,     G H I      Fk", "iqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rAaabgimmnnnooprrrw B C   D E ,Ffkox     G H I      Fk")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "BI love pythonform prognramming.r formItquis so cool!", "BI elov fhmnooprty .aggimmnnoprrr Ifimoqrstu os !cloo")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "MMy", "MMy")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "TTisDe", "DTTeis")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "aabbcceeddbffggghhhiijjkklmmnnoThieuuvvwwxxyyzz", "Taabbbccddeeeffggghhhhiiijjkklmmnnouuvvwwxxyyzz")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "My password is a secool!cret. Please do not teGll anyone.", "My adoprssw is a !.cceeloorst Paeels do not Gellt .aennoy")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "pyqui \t\n \t\n\f\r\vA B C   D E F      I      \f\r\vA B C   D E F     G H I      kthoynm", "ipquy \t\n \t\n\v\f\rA B C   D E F      I      \v\f\rA B C   D E F     G H I      hkmnoty")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "BI love pythonform prognramfox,ming.r formIt is so cool!", "BI elov fhmnooprty ,.afggimmnnooprrrx Ifmort is os !cloo")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "Ipythonmmmn", "Ihmmmnnopty")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "pyttnisthonm", "himnnopsttty")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "science,l", ",cceeilns")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "progrprognramming.rng", ".aggggimmnnnoopprrrrr")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "ovzeformItquisr", "Iefimooqrrstuvz")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "secret.", ".ceerst")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "scquicke.", ".cceikqsu")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "prognramming.r", ".aggimmnnoprrr")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "In computer science, garbage collection is a form of automaabctdopythoInIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAtic memory managmement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo ABCCDDEEFFGHIIIIJKLMNOPQRSTUVWXYZaaabccdfhimnnooopttttuy emmory .aaeegmmmnnt")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "Pyothon is an interpreted,p high-level, general-purpose programming language.", "Phnooty is an ,deeeinpprrtt ,-eeghhillv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "abbcccdddI love pythonform prognramming. formIt fis so cool!deeeeeffffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifmort fis os !cdeeeeeffffffloo")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "manaagtm.", ".aaagmmnt")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRQZYXWVUTSRQPONMLKJIHGFECDCBAPBI love pythonform prognramming.r formItquis so cool!ONMLKJIHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABBCCDEFGHIIJKLMNOPPQQRRSSTTUUVVWWXXYYZZ elov fhmnooprty .aggimmnnoprrr Ifimoqrstu os !ABCDEFGHIJKLMNOcloo")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "I love pythonform proI love python programmpythonforming. mIt ool!gramming. It is so cool!", "I elov fhmnooprty Iopr elov hnopty .afgghimmmnnooopprrrty Imt !.aggilmmnoor It is os !cloo")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "PytprogrPamminhon", "PPaghimmnnooprrty")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "FF", "FF")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "lazy", "alyz")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "pyformnm", "fmmnopry")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HGFEDC", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C   D E F     G H I      CDEFGH")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "prognrabbcccdddI love pythonform prognramming. formIt fis so cool!deeeeeffffffamming.", "Iabbcccdddgnoprr elov fhmnooprty .aggimmnnoprr Ifmort fis os !.acdeeeeeffffffgilmmnoo")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "prkogrammin", "agikmmnoprr")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "prognraIInmming.r", ".IIaggimmnnnoprrr")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "PytprogrammiPnhon", "PPaghimmnnooprrty")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "Ainterpreted,pbCdEfGhIjKlMnOpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeefhijlnnppprrrtttvxz")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "anyone.", ".aennoy")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "prognraIInmmi \t\n\f\r\v A B C   D E F   ng.r", "IIagimmnnoprr \t\n\v\f\r A B C   D E F   .gnr")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "GGqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "bmrown", "bmnorw")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "kfofx,", ",ffkox")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "p \t\n\f\r\vA B C   D E F     G H I      Gytthonm", "p \t\n\v\f\rA B C   D E F     G H I      Ghmnotty")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "Pyothon is an interprete d, high-levenl, general-purpose programming language.", "Phnooty is an eeeinprrtt ,d ,-eeghhillnv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "abbcccdddI love pythonform prognramming. formIt fis so cool!deeeeefsfffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifmort fis os !cdeeeeeffffffloos")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "The quick brown fo x, jumps over programminthe lazy dog.", "Teh cikqu bnorw fo ,x jmpsu eorv aeghimmnoprrt alyz .dgo")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "BhabctdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAKZstO", "ABBCCDDEEFFGHIIIJKKLMNOOPQRSTUVWXYZZabcdfhhnnoopsttty")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "scieanyone.UTSRQPONMLKJIHGFEDCnce,", ",.CDEFGHIJKLMNOPQRSTUacceeeinnnosy")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "In computer scquicmkent.", "In cemoprtu .cceikmnqstu")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "abcdoDpythonfFEDCBA", "ABCDDEFabcdfhnoopty")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "bmrn", "bmnr")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "EZYXWVUTSRQPONMLKJIHGFEDCBA", "ABCDEEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "qui \t\n \t\n\f\r\vA B Cqui \t\n\f\r\vA B C   D E F     G H IprognraIInmming.r      k   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H Ik", "iqu \t\n \t\n\v\f\rA B Ciqu \t\n\v\f\rA B C   D E F     G H .IIIaggimmnnnoprrr      k   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H Ik")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "scqucomputericke.", ".ccceeikmopqrstuu")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "Python is an interpreted, high-level, gcomputereneral-purpose programming language.", "Phnoty is an ,deeeinprrtt ,-eeghhillv -aceeeeglmnooppprrrstuu aggimmnoprr .aaegglnu")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "W", "W")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "AbCdEfGhIjinterpretted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjlnnopprrrttttvxz")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "taabbcccdddI", "Iaabbcccdddt")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "managmepythonformt.own", ".aaefghmmmnnnoooprttwy")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "prognrabbcoccdddI love pythonform prognramming. formIt fis so cool!deeeeeffffffamming.", "Iabbcccdddgnooprr elov fhmnooprty .aggimmnnoprr Ifmort fis os !.acdeeeeeffffffgilmmnoo")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "TTThe", "TTTeh")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "InformIt", "IIfmnort")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "Thie quick brownp \t\n\f\r\vA B C   D E F     G H I      Gytthonm fox, jumps ovzer thdoge lazy dog.", "Tehi cikqu bnoprw \t\n\v\f\rA B C   D E F     G H I      Ghmnotty ,fox jmpsu eorvz deghot alyz .dgo")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "C   D E F     G H I     Fkfox, k", "C   D E F     G H I     ,Ffkox k")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "fox,managmmanagmeprogrammingment.ement.", ",..aaaaaeeeefggggimmmmmmmmnnnnnooprrttx")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "autotmatic", "aacimotttu")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "auttotmatic", "aacimottttu")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "abcdefghijklmnopqrstuvwanyonInxyz ZYXWVUTSRQPONMLKJIHGFEDCBA", "Iaabcdefghijklmnnnnoopqrstuvwxyyz ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "Cquui", "Ciquu")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HGFEDCInformIt", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C   D E F     G H I      CDEFGHIIfmnort")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "abbcccdddI", "Iabbcccddd")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "GGqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E Fkfox ,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E Ffkox ,     G H I      Fk")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "Pyothon is an interpreted, high-level, general-purpose pythonmprogramming language.", "Phnooty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu agghimmmnnoopprrty .aaegglnu")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "IprognraIInmming.r", ".IIIaggimmnnnoprrr")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "npn", "nnp")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefgqhijklmnopqrstuvwxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqqrrssttuuvvwwxxyyzz")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "ool!", "!loo")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "Pyothon is an interpmrete d, high-levenl, general-purpose programming language.", "Phnooty is an eeeimnprrtt ,d ,-eeghhillnv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "Thie quick brown fox, jue lazy dog.", "Tehi cikqu bnorw ,fox eju alyz .dgo")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "I love pythonform programmingAbCdEfGhIjinterpreted,KlMofnOjpQrStUv. It is so cool!", "I elov fhmnooprty ,.ACEGIKMOQSUabddeeeffgghiijjlmmnnnooppprrrrrtttv It is os !cloo")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "onm", "mno")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "I love pythonform prognramming. formIt is so coolInformIt!", "I elov fhmnooprty .aggimmnnoprr Ifmort is os !IIcflmnooort")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "cool!A", "!Acloo")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "interpmrete", "eeeimnprrtt")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "rproI", "Ioprr")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "Myyycool!deeeeeffffffamming.yy", "!.Macdeeeeeffffffgilmmnooyyyyy")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "itnterpmrete", "eeeimnprrttt")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "The quick brown fo x, jumZLKJIHGFECDCBAps over progrPyothon is an interpreted, high-levequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vpbrownrogranamminA B C   D E Fkfox,     G H I      Fkl, general-purpose pythonmprogramming language.amminthe lazy dog.", "Teh cikqu bnorw fo ,x ABCCDEFGHIJKLZjmpsu eorv Pghnoooprrty is an ,deeeinprrtt -eeghhiilquv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rAaabgimmnnnooprrrw B C   D E ,Ffkox     G H I      ,Fkl -aeeeglnopprrsu agghimmmnnoopprrty .aaaeegghilmmnntu alyz .dgo")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "PyAbCdEfGhIjKlMofnOpQrStUvquiothon", "ACEGIKMOPQSUbdffhhijlnnooopqrttuvy")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "proprognraIInmming.rgrammning", ".IIaaggggiimmmmnnnnnoopprrrrr")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "ZYXWVUTSRQPONMLKJIHGFECDCBA", "ABCCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "Thie", "Tehi")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "sso", "oss")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "Thabcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefghijklmanopqrstuvwxyzHGFEDCBAe lazy Ndog", "Tabcdefghhijklmnopqrstuvwxyz ABCDEFGHIIJKLMNOPQRSTUVWXYZaaabbccddeeeffgghhiijjkkllmmnnooppqqrrssttuuvvwwxxyyzz alyz Ndgo")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "GGqui \t\n \t\n\f\r\vA B AC   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B AC   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "automaabctdopythoInIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAtic", "ABCCDDEEFFGHIIIIJKLMNOPQRSTUVWXYZaaabccdfhimnnooopttttuy")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "gFkfox,arbage", ",Faabefggkorx")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "auttotatc", "aacottttu")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "abcdoDpythonfpyttnisthonmFEDCBA", "ABCDDEFabcdfhhimnnnoooppsttttyy")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "My passwored is a secret. Please do not tell anyoneHGFEDC.", "My adeoprssw is a .ceerst Paeels do not ellt .CDEFGHaennoy")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "abcdopythonIIZYXWVUTSRQPONMLKJIHGFEkDthoynmDCnfFEDCBA", "ABCCDDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhhkmnnnooopttyy")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "pyttI love pythonform prognramming. formIt is so cool!honm", "Iptty elov fhmnooprty .aggimmnnoprr Ifmort is os !chlmnooo")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "abctdopythonIIZYXWVUTSNRQPONMLKJIHGFEDCnfFEDCBA", "ABCCDDEEFFGHIIIJKLMNNOPQRSTUVWXYZabcdfhnnooptty")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "TTThhe", "TTTehh")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "interpreted,", ",deeeinprrtt")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "dZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HGFEDCddo", "IJKLMNOPQRSTUUVWXYZd \t\n\v\f\r A B C   D E F     G H I      CDEFGHddo")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "rgarbage", "aabeggrr")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "The quick bmrown fox, jumps o lazy dog.", "Teh cikqu bmnorw ,fox jmpsu o alyz .dgo")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "abctdopythonIIZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAA", "AABCCDDEEFFGHIIIJKLMNOPQRSTUVWXYZabcdfhnnooptty")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "TThhe", "TTehh")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "aut", "atu")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "HGFEDCddo", "CDEFGHddo")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "pprognramming.r", ".aggimmnnopprrr")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "Pyothon is an interpreted, higgh-level, general-purpose pythonmprogramming language.", "Phnooty is an ,deeeinprrtt ,-eegghhillv -aeeeglnopprrsu agghimmmnnoopprrty .aaegglnu")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "AbCdEfGhIjinterpreted,KlMofnnpnOjpQrStEUv", ",ACEEGIKMOQSUbddeeeffhijjlnnnnoppprrrtttv")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "Imn computer science, garbage coll is a form of automatic memory managmequi \t\n \t\n\f\r\vA B C   D E F  programmnpytthonming   G H I      \f\r\vA B C   D E F     G H I      Fkment.", "Imn cemoprtu ,cceeins aabeggr cllo is a fmor fo aacimottu emmory aaegimmnqu \t\n \t\n\v\f\rA B C   D E F  agghimmmnnnoopprrtty   G H I      \v\f\rA B C   D E F     G H I      .Fekmnt")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "abcdefghijklmnopqrsPythol-purpose programming languagne.tuvwxnyz", "-Pabcdeefghhijkllmnooopppqrrsstuy aggimmnoprr .aaegglnnntuuvwxyz")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "abcdefghijklmnopqrstuvwxLKJIHGFECDBA", "ABCDEFGHIJKLabcdefghijklmnopqrstuvwx")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "C   D E F     G H I     FkCquifox, k", "C   D E F     G H I     ,CFfikoqux k")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "rN", "Nr")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "coolc!honm", "!cchlmnooo")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "The quick bmrown  o lazyg.", "Teh cikqu bmnorw  o .aglyz")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "AbCdEfGhIjinterprejtted,KlMofnOjpQrStUvWxYz", ",ACEGIKMOQSUWYbddeeeffhijjjlnnopprrrttttvxz")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "taqqU", "Uaqqt")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, ",KlMofnOjp \t\n\f\r\v A B C   D E F   I love pythonform  prognramming. InformIt is so cool!QrStU", ",KMOfjlnop \t\n\v\f\r A B C   D E F   I elov fhmnooprty  .aggimmnnoprr IIfmnort is os !QSUcloort")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "Pyothon ins an interpmrete d, high-levenl, general-purpose programming language.", "Phnooty ins an eeeimnprrtt ,d ,-eeghhillnv -aeeeglnopprrsu aggimmnoprr .aaegglnu")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "GGqui   G H I      \f\r\vA B C   D E Fkfox,     G H I      Fk", "GGiqu   G H I      \v\f\rA B C   D E ,Ffkox     G H I      Fk")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, " \t\n\f\r\v\f A B C   D E F     G H MMyI      ", " \t\n\v\f\f\r A B C   D E F     G H IMMy      ")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "AbCdEfGhIjKlMofnOjpQrStUvWxYzW", "ACEGIKMOQSUWWYbdffhjjlnoprtvxz")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "fFkfox,o", ",Fffkoox")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "pyqui", "ipquy")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "ptyttI", "Ipttty")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "AbCdEnfGhIjinteYrpreted,KlMofnOjpQrStUfGGvWxYz", ",ACEGGGIKMOQSUWYYbddeeefffhijjlnnnopprrrtttvxz")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "lzy", "lyz")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "ZUYXWVUTSRQPONC   D E F     G H I      HGFEDC", "CNOPQRSTUUVWXYZ   D E F     G H I      CDEFGH")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "coolInformIt!", "!IIcflmnooort")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "pythonfornhm", "fhhmnnooprty")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "AbCdEfGhIjinterpreted,KlMtEUv", ",ACEEGIKMUbddeeefhijlnprrtttv")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "prognroamming.", ".aggimmnnooprr")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "abbcccdddI love pythonform prognramming. formIth isH so cool!deeeeeffffff", "Iabbcccddd elov fhmnooprty .aggimmnnoprr Ifhmort His os !cdeeeeeffffffloo")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "I love p \t!", "I elov p \t!")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "ttqUUscquickent.e.", "..UUcceeiknqqstttu")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "Pyothon is an interpreted, high-level, general-purpose The quick brown fo x, jumZLKJIHGFECDCBAps over progrPyothon is an interpreted, high-levequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vpbrownrogranamminA B C   D E Fkfox,     G H I      Fkl, general-purpose pythonmprogramming language.amminthe lazy dog.anguage.", "Phnooty is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu Teh cikqu bnorw fo ,x ABCCDEFGHIJKLZjmpsu eorv Pghnoooprrty is an ,deeeinprrtt -eeghhiilquv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rAaabgimmnnnooprrrw B C   D E ,Ffkox     G H I      ,Fkl -aeeeglnopprrsu agghimmmnnoopprrty .aaaeegghilmmnntu alyz ..aadegggnou")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "I love pscquickent.e.ython programming. It is so cool!", "I elov ..cceehiknnopqsttuy .aggimmnoprr It is os !cloo")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "GGqui \t\n \t\n\f\r\vA B AC   D E F     G H I      \f\r\vA B  C   D E Fkfox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B AC   D E F     G H I      \v\f\rA B  C   D E ,Ffkox     G H I      Fk")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "dog.anguage.", "..aadegggnou")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "abcdefghijklmnopqrstuvwanyonInxyz", "Iaabcdefghijklmnnnnoopqrstuvwxyyz")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "prognAbCdEfGhIjKlMofnOjpQrStUvWxYzWram", "ACEGIKMOQSUWWYabdffghjjlmnnoopprrrtvxz")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, ",KlMofn   D E F   I love pythonform prognrammiauttotmatictU", ",KMflno   D E F   I elov fhmnooprty Uaaacgiimmmnooprrtttttu")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "cooscieanyone.UTSRQPONMLKJIHGFEDCnce,l!A", "!,.ACDEFGHIJKLMNOPQRSTUaccceeeilnnnooosy")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "gprkogramminarbagcoompIutere", "Iaaabceegggikmmmnooopprrrrtu")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "ZUYXWVUTSRQPOGFEDC", "CDEFGOPQRSTUUVWXYZ")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "ovzeformfItquisr", "Ieffimooqrrstuvz")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "TPytheon is an interpreted, high-level, gcomputereneral-purpose programming language.h", "PTehnoty is an ,deeeinprrtt ,-eeghhillv -aceeeeglmnooppprrrstuu aggimmnoprr .aaegghlnu")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "progIrammpythonforming.", ".Iafgghimmmnnooopprrrty")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "Mayyy", "Mayyy")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, ",KlInformItMofn", ",IIKMfflmnnoort")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "managmement.own", ".aaeegmmmnnnotw")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "pg.r", ".gpr")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "high-levequi", "-eeghhiilquv")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, " \t\n\f\r\vA B C   D E F     G H  I      G", " \t\n\v\f\rA B C   D E F     G H  I      G")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "rprroI", "Ioprrr")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "x,", ",x")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "dogHGFEDCddo.", ".CDEFGHdddgoo")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "In computer science, garbage collection is a form of automatic memory manag mement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory aagmn .eemmnt")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "bmqui \t\n \t\n\f\r\vA B Cqui \t\n\f\r\vA B C   D E F     G H IprognraIInmming.r      k   D E F     G H I      \f\r\vA B C   D E Fkfox,     G H Ik", "bimqu \t\n \t\n\v\f\rA B Ciqu \t\n\v\f\rA B C   D E F     G H .IIIaggimmnnnoprrr      k   D E F     G H I      \v\f\rA B C   D E ,Ffkox     G H Ik")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "In computer science, garabbcccdddI love pythonform prognramming. formIt is so cool!deeeeeffffffbage collection is a form of automatic memoray managmement.", "In cemoprtu ,cceeins Iaabbcccdddgr elov fhmnooprty .aggimmnnoprr Ifmort is os !abcdeeeeeeffffffgloo cceillnoot is a fmor fo aacimottu aemmory .aaeegmmmnnt")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "ZYXWVUTSRabcdefghijklmnopqrstuvwIxyzQPONMLKJIabcdefgqhijklmnopqrstuvwxyzHGFEDCBA", "ABCDEFGHIIJKLMNOPQRSTUVWXYZaabbccddeeffgghhiijjkkllmmnnooppqqqrrssttuuvvwwxxyyzz")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "thon", "hnot")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "I lovIe p \t!", "I Ielov p \t!")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "qui \t\n\f\r\vA B C    DAbCdEfGhIjinterpreted,KlMtEUv E F     G H I      Fk", "iqu \t\n\v\f\rA B C    ,ACDEEGIKMUbddeeefhijlnprrtttv E F     G H I      Fk")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "teGll", "Gellt")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "HGFEDCInformIt", "CDEFGHIIfmnort")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "manag", "aagmn")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "prognrabbbcoccdddI", "Iabbbcccdddgnooprr")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "Thie quick brofox, jue lazy dog.", "Tehi cikqu ,bfoorx eju alyz .dgo")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, ",KlMoIt is so cool!QrStU", ",IKMlot is os !QSUcloort")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "qcuick", "ccikqu")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "abcdefghijklmVUTSRQPONMLKJIHGFEDC", "CDEFGHIJKLMNOPQRSTUVabcdefghijklm")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "In computer science, garbage collection is a form of automatmement.iry manag mement.", "In cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo .aaeeimmmnortttuy aagmn .eemmnt")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "programm", "agmmoprr")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "abcdefghijmnopqrstuvwIxyz", "Iabcdefghijmnopqrstuvwxyz")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "ZYXWVUTSRQPONMLKKJIHGFEDC", "CDEFGHIJKKLMNOPQRSTUVWXYZ")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "ovefox,managmmanagmeprogrammingment.ement.orr", ",..aaaaaeeeeefggggimmmmmmmmnnnnnooooprrrrttvx")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "progIrammpythonformin", "Iafghimmmnnooopprrrty")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "pythhonm", "hhmnopty")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "memorayPyothon is an interpreted, high-level, general-purpose progng language.", "Paehmmnooortyy is an ,deeeinprrtt ,-eeghhillv -aeeeglnopprrsu ggnopr .aaegglnu")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "TTThea", "TTTaeh")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "uIn computer science, garbage collection is a form of automatic memory managmement.own", "Inu cemoprtu ,cceeins aabeggr cceillnoot is a fmor fo aacimottu emmory .aaeegmmmnnnotw")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "nmGZSyZMp", "GMSZZmnpy")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, " l\t\n\f\r\v A B C   D E F   I love pythonform prognramming. InformIt is so cool!", " \t\n\v\f\rl A B C   D E F   I elov fhmnooprty .aggimmnnoprr IIfmnort is os !cloo")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "ZYXIn computer science, garbage collecti on is a form of automatic memoray managmement.WVUTSRQPONMLKJIHGFEDCmemorayPyothon", "IXYZn cemoprtu ,cceeins aabeggr cceillot no is a fmor fo aacimottu aemmory .CDEFGHIJKLMNOPPQRSTUVWaaaeeeghmmmmmnnnooorttyy")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "dZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   D E F     G H I      HFkfox", "IJKLMNOPQRSTUUVWXYZd \t\n\v\f\r A B C   D E F     G H I      FHfkox")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "qui \t\n \t\n\f\r \vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      k", "iqu \t\n \t\n\f\r \vA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      k")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "prognrabbbcoccddodI", "Iabbbcccdddgnoooprr")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "GGqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E FkAbCdEfGhIjKlMofnOpQrStUvqui \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      FkWxYzox,     G H I      Fk", "GGiqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E ACEFGIKMOQSUbdffhijklnopqrtuv \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      ,FWYkoxxz     G H I      Fk")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "meamorprognrabbcccdddIay", "Iaaabbcccdddegmmnooprrry")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "ddog", "ddgo")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "abbcccddddeeeeefffffff", "abbcccddddeeeeefffffff")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "scqucompputericke.", ".ccceeikmoppqrstuu")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "doo", "doo")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "Pytprogramminhyon", "Paghimmnnooprrtyy")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "prognraacbbcccdddI", "Iaabbccccdddgnoprr")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "My", "My")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "PytpPyothonrogramminhon", "PPaghhimmnnnooooprrttyy")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "nm", "mn")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "jpdfn", "dfjnp")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "prognrabbbcoccddodIabcdoDpythonfpyttnisthonmFEDCBA", "ABCDDEFIaabbbbccccddddfghhimnnnnooooooppprrsttttyy")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "abcdopytFkfoxhonfFEDCBA", "ABCDEFFabcdffhknoooptxy")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, ",KlMofn", ",KMflno")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "I love p \t\ngarabbcccdddI\f\r\v A B C   D E F     G H I      ython!", "I elov p \t\n\v\f\rIaabbcccdddgr A B C   D E F     G H I      !hnoty")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "prognraIInmmi", "IIagimmnnoprr")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "fFkffox,o", ",Ffffkoox")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "Inion is a form of automatic memoray managmement.", "Iinno is a fmor fo aacimottu aemmory .aaeegmmmnnt")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, ",", ",")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "p.r", ".pr")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "abcdopythonIIZYXWVUTSRQPONMLKJIHGFEkDthopbrownrogranamminAynmDCnfFEDCBA", "AABCCDDDEEFFGHIIIJKLMNOPQRSTUVWXYZaaabbcdfghhikmmmnnnnnnooooopprrrttwyy")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "Thabcdefghijklmnopqrstuvwxyz ZYXWVUTSRQPONMLKJIHGFECDCBA", "Tabcdefghhijklmnopqrstuvwxyz ABCCDEFGHIJKLMNOPQRSTUVWXYZ")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C   TD E F     G H I   E   HGFEDCInformIt", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C   DT E F     G H I   E   CDEFGHIIfmnort")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "prognrammig", "aggimmnoprr")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "managmeqMy password is a secool!cret. Please do not teGll anyone.ui", "Maaegmmnqy adoprssw is a !.cceeloorst Paeels do not Gellt .aeinnouy")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "bmr", "bmr")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "auat", "aatu")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "maabcdefghijklmnopqrstuvwIxyjumpsz.", ".Iaabcdefghijjklmmmnoppqrsstuuvwxyz")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "The kfox, jumps over thme lazy dog.", "Teh ,fkox jmpsu eorv ehmt alyz .dgo")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "tqpythonmprogrammingU", "Uagghimmmnnooppqrrtty")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "In computer scqui ckent.", "In cemoprtu ciqsu .ceknt")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "qui \t\n\f\r\vA B C    DAbCdEfGhIjinterpreted,KlMtEUv E F     G H I     , Fk", "iqu \t\n\v\f\rA B C    ,ACDEEGIKMUbddeeefhijlnprrtttv E F     G H I     , Fk")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "k", "k")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "yDyuFGqFG", "DFFGGquyy")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "AbCdEfGhIjKlMofnOpQrStUvqui", "ACEGIKMOQSUbdffhijlnopqrtuv")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "abcdefghijklmnopqrstuvwxyz ZYXWVUTSRabcdeqrstuvwIxyzQPONMLKJIabcdefghijklmanopqrstuv wxyzHGFEDCBA", "abcdefghijklmnopqrstuvwxyz IIJKLMNOPQRSTUVWXYZaaabbccddeefghijklmnopqqrrssttuuvvwxyz ABCDEFGHwxyz")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "abbcccdddI love anpythonform prognramming. formIth isH so cool!deeeeeffffff", "Iabbcccddd elov afhmnnooprty .aggimmnnoprr Ifhmort His os !cdeeeeeffffffloo")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "In computer science, garbacollecti on is a form of autobrownpay managmement.", "In cemoprtu ,cceeins aabccegillort no is a fmor fo aabnooprtuwy .aaeegmmmnnt")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "coolco!honm", "!cchlmnoooo")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "qpyttnisthonm", "himnnopqsttty")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "managmement.WVUTSRQPONMLKJIHGFEDCmemorayPyothon", ".CDEFGHIJKLMNOPPQRSTUVWaaaeeeghmmmmmnnnooorttyy")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "Imn computer science, garbage cojuellection is a form of automatic memory managmequi \t\n \t\n\f\r\vA B C   D E F     G H I      \f\r\vA B C   D E F     G H I      Fkment.", "Imn cemoprtu ,cceeins aabeggr cceeijllnootu is a fmor fo aacimottu emmory aaegimmnqu \t\n \t\n\v\f\rA B C   D E F     G H I      \v\f\rA B C   D E F     G H I      .Fekmnt")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "aabbcceeddffggghhhiiprogrammnpytthonmingyzz", "aaabbccddeeffggggghhhhiiimmmnnnoopprrttyyzz")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "oveoovrr", "eooorrvv")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "Cqui", "Ciqu")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "interrpmrete", "eeeimnprrrtt")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "ddAbCdEfGhIjKlMofnOjpQrStUvWxYzog", "ACEGIKMOQSUWYbdddffghjjlnooprtvxz")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "abctdopythonIIAbCdEnfGhIjinterpreted,KlMofnOjpQrStUvWxYzZYXWVUTSRQPONMLKJIHGFEDCnfFEDCBAA", ",AAABCCCDDEEEFFGGHIIIIJKKLMMNOOPQQRSSTUUVWWXYYZabbcdddeeefffhhijjlnnnnnoooppprrrtttttvxyz")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "In computer science, garbage collection isI love pythabbcccddddeeeeeffffffon programmmingment.ement.", "In cemoprtu ,cceeins aabeggr cceillnoot Iis elov abbcccddddeeeeeffffffhnopty ..aeeeggimmmmmnnnoprrtt")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "FGII", "FGII")
    puts "ok 1002 HEP_OK_TOKEN"
    check(1003, "secr", "cers")
    puts "ok 1003 HEP_OK_TOKEN"
    check(1004, "ZUYXWVUTSRQPONMLKJI \t\n\f\r\v A B C  ckent.CInformIt", "IJKLMNOPQRSTUUVWXYZ \t\n\v\f\r A B C  .CIIcefkmnnortt")
    puts "ok 1004 HEP_OK_TOKEN"
    check(1005, "ppy", "ppy")
    puts "ok 1005 HEP_OK_TOKEN"
  end
end
