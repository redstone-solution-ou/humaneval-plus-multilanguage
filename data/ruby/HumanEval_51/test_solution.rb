require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, text, expected)
    got = remove_vowels(text)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "", "")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "abcdef\nghijklm", "bcdf\nghjklm")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "fedcba", "fdcb")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "eeeee", "")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "acBAA", "cB")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "EcBOO", "cB")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "ybcd", "ybcd")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "hello", "hll")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "This is a Test!", "Ths s  Tst!")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "i am using python", " m sng pythn")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "The quick brown fox jumps over the lazy dog.", "Th qck brwn fx jmps vr th lzy dg.")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "This sentence has vowels: aeiou", "Ths sntnc hs vwls: ")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "strawberries and cream", "strwbrrs nd crm")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "Programming is fun", "Prgrmmng s fn")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "1234567890", "1234567890")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "Python is awesome!", "Pythn s wsm!")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "How are you today?", "Hw r y tdy?")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "This is ai am using python Test!", "Ths s  m sng pythn Tst!")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "1234561207890", "1234561207890")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "1234561207890This is ai am using python Test!", "1234561207890Ths s  m sng pythn Tst!")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "Thise sentence haaei:ou", "Ths sntnc h:")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "The quick over the This sentence has vowels: aeioulazy dog.", "Th qck vr th Ths sntnc hs vwls: lzy dg.")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "1234567890This sentence has vowels: aeiou", "1234567890Ths sntnc hs vwls: ")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "st1234567890m", "st1234567890m")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "123456789The quick over the This sentence has vowels: aeioulazy dog.0", "123456789Th qck vr th Ths sntnc hs vwls: lzy dg.0")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "Pyt hon is awesome!", "Pyt hn s wsm!")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "1234567890This sesntence has vowels: aeiou", "1234567890Ths ssntnc hs vwls: ")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "hel", "hl")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "hellhelloo", "hllhll")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "hel12344567890This sesntence has vowels: aeiou", "hl12344567890Ths ssntnc hs vwls: ")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "strawberries and creaPyt hon is awesome!m", "strwbrrs nd crPyt hn s wsm!m")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "This is ahellhellooi am using python Test!", "Ths s hllhll m sng pythn Tst!")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "This is a T1234561207890This is ai am using python Test!est!", "Ths s  T1234561207890Ths s  m sng pythn Tst!st!")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "This sentence has vowels: a", "Ths sntnc hs vwls: ")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "How are youy today?", "Hw r yy tdy?")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "12345687890", "12345687890")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "123456789The quick over the This sentence has vowels: aeioulazy dogThis is ai am using python Test!.0", "123456789Th qck vr th Ths sntnc hs vwls: lzy dgThs s  m sng pythn Tst!.0")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "hel1234567890l", "hl1234567890l")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "12345629890", "12345629890")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "This sentt!: a", "Ths sntt!: ")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "123465687890", "123465687890")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "123456789The quicThis sentence has vowels: areiouk over t he This sentence has vowels: aeioulazy dog.0", "123456789Th qcThs sntnc hs vwls: rk vr t h Ths sntnc hs vwls: lzy dg.0")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "Pyt hon is awmesome!", "Pyt hn s wmsm!")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "hel12344567890This sesntehellhelloonce has vowels: aeiou", "hl12344567890Ths ssnthllhllnc hs vwls: ")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "helloThis is ai am using python Test!", "hllThs s  m sng pythn Tst!")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "i am using pyt12345687890hon", " m sng pyt12345687890hn")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "1234Python is awesome!5629890", "1234Pythn s wsm!5629890")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "Thhel12344567890This sesntehellhelloonce has vowels: aeioue quick brown fox jumps over azy dog.", "Thhl12344567890Ths ssnthllhllnc hs vwls:  qck brwn fx jmps vr zy dg.")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "How are youyHow are you today? today?", "Hw r yyHw r y tdy? tdy?")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "hel12344567890This sesntehellhelloonce has vowels: aei123465687890ou", "hl12344567890Ths ssnthllhllnc hs vwls: 123465687890")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "123445691207890", "123445691207890")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "This sent t!: a", "Ths snt t!: ")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "Thise ence haaei:ou", "Ths nc h:")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "This sentence has vowels: aeHow are you today?iou", "Ths sntnc hs vwls: Hw r y tdy?")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "Progmming is fun", "Prgmmng s fn")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "i am usinng python", " m snng pythn")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "12314561207890", "12314561207890")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "This senheltence has vowels: aeiou", "Ths snhltnc hs vwls: ")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "hel12344567890This sesntehellhelloonce has vowels: iou", "hl12344567890Ths ssnthllhllnc hs vwls: ")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "This is a T1234561207890This is ai am using pythomn Test!est!", "Ths s  T1234561207890Ths s  m sng pythmn Tst!st!")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "123456789The quick  the This sentence has vowels: aeioulazy dog.0", "123456789Th qck  th Ths sntnc hs vwls: lzy dg.0")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "172345678890", "172345678890")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "The quick over the This senntence has vowels: aeioulazy dog.", "Th qck vr th Ths snntnc hs vwls: lzy dg.")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "1234456912807890", "1234456912807890")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "123456789The quick  sthe This sentence has vowels: aeioulazThis is a T1234561207890This is ai am using python Test!est!y dog.0", "123456789Th qck  sth Ths sntnc hs vwls: lzThs s  T1234561207890Ths s  m sng pythn Tst!st!y dg.0")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "This is a Testi!", "Ths s  Tst!")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "ProgThise ence haaei:oumming is fun1234567890This sentence has vowels: aeiou", "PrgThs nc h:mmng s fn1234567890Ths sntnc hs vwls: ")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "The quick over the This sentence has vowels: aeiouy dog.", "Th qck vr th Ths sntnc hs vwls: y dg.")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "1234Python This is a Test!is awesome!5629890", "1234Pythn Ths s  Tst!s wsm!5629890")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "strawberries an12345687890d cream", "strwbrrs n12345687890d crm")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "Ths sent t!: a", "Ths snt t!: ")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "Thstrawberriehs an12345687890d c a", "Thstrwbrrhs n12345687890d c ")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "Thisa is a Testi!", "Ths s  Tst!")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "This is ahellhellooi am This sentence has vowels: ausing python Test!", "Ths s hllhll m Ths sntnc hs vwls: sng pythn Tst!")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "123140", "123140")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "This is ahellst1234567890mg python Test!", "Ths s hllst1234567890mg pythn Tst!")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "12734567890", "12734567890")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "How are you t oday?", "Hw r y t dy?")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "123445691280789This sentence has vowels: aeHow are you today?iou0", "123445691280789Ths sntnc hs vwls: Hw r y tdy?0")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "CX", "CX")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "This senheltence has v1234568789s: aeiou", "Ths snhltnc hs v1234568789s: ")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "1234656helloThis is ai am using python Test!0", "1234656hllThs s  m sng pythn Tst!0")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "CCX", "CCX")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "Progmminig is fun", "Prgmmng s fn")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "121234Python This is a Test!is awesome!56298903445691207890", "121234Pythn Ths s  Tst!s wsm!56298903445691207890")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "123456121234Python This is a Test!is awesome!562989034456912078901207890", "123456121234Pythn Ths s  Tst!s wsm!562989034456912078901207890")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "Thisa This is a T1234561207890This is ai am using pythomn Test!est!is a Testi!", "Ths Ths s  T1234561207890Ths s  m sng pythmn Tst!st!s  Tst!")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "1234This sentence has vowels: a561207890This is ai am using python Test!", "1234Ths sntnc hs vwls: 561207890Ths s  m sng pythn Tst!")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "hel12344567890This sesntehThise sentence haaei:ouellhelloonce has vowels: waei123465687890ou", "hl12344567890Ths ssnthThs sntnc h:llhllnc hs vwls: w123465687890")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "This is ahhellhellooellhellooi am using python Test!", "Ths s hhllhllllhll m sng pythn Tst!")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "This sentence has vowels: aeiouC", "Ths sntnc hs vwls: C")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "1232140", "1232140")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "1234Python is awesome!123456789The quicThis sentence has vowels: areiouk over t he This sentence has vowels: aeioulazy dog.0", "1234Pythn s wsm!123456789Th qcThs sntnc hs vwls: rk vr t h Ths sntnc hs vwls: lzy dg.0")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "1234562989012344569Programming is fun1207890", "1234562989012344569Prgrmmng s fn1207890")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "123456789The quick e the This sentence has 3vowels: aeioulazy dog.0", "123456789Th qck  th Ths sntnc hs 3vwls: lzy dg.0")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "1236912807890", "1236912807890")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "This is ahhellhellooelThis sentt!: alhellooi am using python Test!", "Ths s hhllhlllThs sntt!: lhll m sng pythn Tst!")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "This sentence has vowelss: aeHow are you today?iou", "Ths sntnc hs vwlss: Hw r y tdy?")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "This senThis is a Test!t t!: a", "Ths snThs s  Tst!t t!: ")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "This is ahhellhellooelThis sentt!helloThis is ai am using python Test!: alhellooi am using python Test!", "Ths s hhllhlllThs sntt!hllThs s  m sng pythn Tst!: lhll m sng pythn Tst!")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "This 123445691280789This sentence has vowels: aeHow are you today?iou0ssentence has vowels: a", "Ths 123445691280789Ths sntnc hs vwls: Hw r y tdy?0ssntnc hs vwls: ")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "i am 123140using python", " m 123140sng pythn")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "Thais sentence has vowels: aeHow are you today?iou", "Ths sntnc hs vwls: Hw r y tdy?")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "This sentence has vowels: aeHowThais sentence has vowels: aeHow are you today?iou are you today?iou", "Ths sntnc hs vwls: HwThs sntnc hs vwls: Hw r y tdy? r y tdy?")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "This sentence hsas vowelss: aeHow are you today?iou", "Ths sntnc hss vwlss: Hw r y tdy?")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "Thisa iProgThise ence haaei:oumming is fun1234567890This sentence has vowels: aeious a Testi!", "Ths PrgThs nc h:mmng s fn1234567890Ths sntnc hs vwls: s  Tst!")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "How ahelloThis is ai am using python Test!re you today?", "Hw hllThs s  m sng pythn Tst!r y tdy?")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "AEIOUaeiouq", "q")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "abcd\n\n\n\nefghijklmnopqrstuvwxyz", "bcd\n\n\n\nfghjklmnpqrstvwxyz")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "Hello, how are you today?", "Hll, hw r y tdy?")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "aaaaAAAABBBCCCdddDEEEE!", "BBBCCCdddD!")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "xXyYzZ", "xXyYzZ")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "Hello world!", "Hll wrld!")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz", "12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "example@example.com", "xmpl@xmpl.cm")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vr!s cps.")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "Th!s", "Th!s")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "Hello worlld!", "Hll wrlld!")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "w!th", "w!th")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "AE", "")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "AxXyYzZE", "xXyYzZ")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "abcd", "bcd")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "Acaps.xXyYzZE", "cps.xXyYzZ")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "AxZXyYzZE", "xZXyYzZ")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "the", "th")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "CaaaaAAAABBBCCCdddDEEEE!", "CBBBCCCdddD!")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "are", "r")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "ATh!s 1s @ str!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "caps.", "cps.")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "worlld!", "wrlld!")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "Hello", "Hll")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "puuat!on,", "pt!n,")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "abquickcd", "bqckcd")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "The", "Th")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "The quitoday?ck brown fo x jumps over the l azy dog.", "Th qtdy?ck brwn f x jmps vr th l zy dg.")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "xXyYZzZ", "xXyYZzZ")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "you", "y")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "w!twh", "w!twh")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "aaaaAAAABBBCCCdddDaEEEE!", "BBBCCCdddD!")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "AEIOUaeioiuq", "q")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "var!ous", "vr!s")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "x", "x")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "AxZX", "xZX")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "vvar!ousar!ous", "vvr!sr!s")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "dog.Hello", "dg.Hll")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "w!wtwh", "w!wtwh")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "over", "vr")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "fo", "f")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "Hello worldThe!", "Hll wrldTh!")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "aaaaAAAABBBCCCfoxdddDaEEEE!", "BBBCCCfxdddD!")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "world!", "wrld!")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZ")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "doelloo", "dll")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "ww!wtwh", "ww!wtwh")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "Hello worlAcaps.xXyYzZEhe!!", "Hll wrlcps.xXyYzZh!!")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "vvar!world!ousar!ous", "vvr!wrld!sr!s")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "vvar!ousar!aaaaAAAABBBCCCdddDaEEEE!", "vvr!sr!BBBCCCdddD!")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "oveHello worlAcaps.xXyYzZEhe!!", "vHll wrlcps.xXyYzZh!!")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "numb3rs,", "nmb3rs,")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "1a2b3c4d5e6f7g8h9i10jklmnopqrstworldThe!zzzzzzz", "12b3c4d56f7g8h910jklmnpqrstwrldTh!zzzzzzz")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "Hello worllquitoday?ck!", "Hll wrllqtdy?ck!")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "how", "hw")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "aAEIOUaeiouqndd", "qndd")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "example@example.colm", "xmpl@xmpl.clm")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "efghijklmnopqrstuvwxyz", "fghjklmnpqrstvwxyz")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "Helww!wtwhlo", "Hlww!wtwhl")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "doelo", "dl")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzz", "12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzz")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "anopqrstuvwxyxXyYZzZz", "npqrstvwxyxXyYZzZz")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXyYZzZ!s cps.YxXyYzZ")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "anazyl", "nzyl")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "thhe", "thh")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "l", "l")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "abcd\n\n\n\nefghlijklmnopqrstuvwxyz", "bcd\n\n\n\nfghljklmnpqrstvwxyz")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "worllquitoday?ck!", "wrllqtdy?ck!")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "lAxZX", "lxZX")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "tworlAcaps.xXyYzZEhe!!hhhe", "twrlcps.xXyYzZh!!hhh")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "caps.AYxXyYzZE", "cps.YxXyYzZ")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "brownAEIOUaeioiuq", "brwnq")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "anorstuvwxyxXyYZzZz", "nrstvwxyxXyYZzZz")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "ATh!s 1s @ strHello,!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "caps.AEAYxXyYzZE", "cps.YxXyYzZ")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "exampletworlAcaps.xXyYzZEhe!!hhhe@example.colm", "xmpltwrlcps.xXyYzZh!!hhh@xmpl.clm")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "Hello worhe!", "Hll wrh!")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "lftoSCkoD", "lftSCkD")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "vvar!worcaps.AYxXyYzZEld!ousar!ous", "vvr!wrcps.YxXyYzZld!sr!s")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "and", "nd")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "ll", "ll")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "Hello wor", "Hll wr")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "str!ng", "str!ng")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "Hello,", "Hll,")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "oveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!", "vHll wstrHll,!ngrlcps.xXyYzZh!!")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "Hello worllquy?ck!", "Hll wrllqy?ck!")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "quick", "qck")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "strHello,!ng", "strHll,!ng")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "@", "@")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "punctuat!on,", "pnctt!n,")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "sSsS", "sSsS")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "pp", "pp")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "AxXyYwzZEworllquitoday?ck!", "xXyYwzZwrllqtdy?ck!")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "dog.", "dg.")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "aaaaAAAABBBCCCfovvar!world!ousar!ousxdddDaEEEE!", "BBBCCCfvvr!wrld!sr!sxdddD!")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "punctuat!oHello worlld!n,", "pnctt!Hll wrlld!n,")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, AxZXand vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, xZXnd vvr!srxXyYZzZ!s cps.YxXyYzZ")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "Th!s 1s @ str!ng wt!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng wt!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "CaaaaAAAABBBCCCdddDEEEEE!", "CBBBCCCdddD!")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "vvar!ousar!ABBBCCCdddDaEEEE!", "vvr!sr!BBBCCCdddD!")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "HTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEello world!", "HTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZll wrld!")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "over1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz", "vr12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "Th!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "doeloIZdDL", "dlZdDL")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "AxZXyYzZbrownE", "xZXyYzZbrwn")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "Hello wd!", "Hll wd!")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "lazy", "lzy")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "xXyYzdoeloIZdDLZ", "xXyYzdlZdDLZ")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "lftoSCkotD", "lftSCktD")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "quitoday?ck", "qtdy?ck")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "Hello theworllquitoday?ck!", "Hll thwrllqtdy?ck!")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "wor", "wr")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "brown", "brwn")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "caps.xXyYzZE", "cps.xXyYzZ")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "abqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcd", "bqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcd")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "1s", "1s")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "thvvayYZzZ!ouse", "thvvyYZzZ!s")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8kh9i10jklmnopqrstuvwxyzzzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8kh910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "ATh!s 1s @ straHello,!ng w!th numb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i", "12b3c4d56fzxXyYzZ7gcps.8h9")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "Hlo wor", "Hl wr")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "wd!", "wd!")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "The quick brown fox jumps over the lazdog.", "Th qck brwn fx jmps vr th lzdg.")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "AxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE", "xZXyYzZbrBBBCCCdddD!wn")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "Hello  worlld!", "Hll  wrlld!")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "AxZXyYzEZE", "xZXyYzZ")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "vvar!ouusarxXyYZzZ!ous", "vvr!srxXyYZzZ!s")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "aaaaAAAABBBCCCfEoxdddDaEEEE!", "BBBCCCfxdddD!")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "w!h", "w!h")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "howoveHello worlAcaps.xXyYzZEhe!!", "hwvHll wrlcps.xXyYzZh!!")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "worlAcaps.xXyYzZEhe!!", "wrlcps.xXyYzZh!!")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "AEIOHlo woroiuq", "Hl wrq")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "ww!wtwth", "ww!wtwth")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "aaaaACCCdddDaEEEE!", "CCCdddD!")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "w!thHello wd!", "w!thHll wd!")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "oveello worlAcaps.xXyYzZEhe!!", "vll wrlcps.xXyYzZh!!")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!ousar!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!sr!s cps.")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "wdoeloIZdDL", "wdlZdDL")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "over1a2b3c4d5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz", "vr12b3c4d5npqrstvwxyxXyYZzZzvwxyzzzzzzz")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "mFjXdJWPBt", "mFjXdJWPBt")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "The quick brown fox jumps ovelftoSCkoDr the lazdog.", "Th qck brwn fx jmps vlftSCkDr th lzdg.")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "HTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!", "HTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "bHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!", "bHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "anazylyou", "nzyly")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "anopqrstuvwTh!sxyxXyYZzZz", "npqrstvwTh!sxyxXyYZzZz")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! worldThe!", "Hll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wrldTh!")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "bHTh!s 1s @ str!ng w!world!, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!", "bHTh!s 1s @ str!ng w!wrld!, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "tworlAcaps.xXyyYzZEhe!!hhhe", "twrlcps.xXyyYzZh!!hhh")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "Helww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYzZbrBBBCCCdddD!wn")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "worlld!n,", "wrlld!n,")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "braaaaAAAABBBCCCfEoxdddDaEEEEn", "brBBBCCCfxdddDn")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!srr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "anazaaaaAAAABBBCCCdddDEEEE!yl", "nzBBBCCCdddD!yl")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "cps.YxXyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "wd!aAAAAAxZXyYzEZEBBBCCCdddDEEEE!", "wd!xZXyYzZBBBCCCdddD!")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "AEIOlHlo woroiuq", "lHl wrq")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "eHello worllquy?ck!wdoeloIZdDL", "Hll wrllqy?ck!wdlZdDL")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "worllquy?ck!wdoeloIZdDL", "wrllqy?ck!wdlZdDL")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "mFjoveHello wstrHello,!ngorlAcaps.xXyYzYZEhe!!JWPBt", "mFjvHll wstrHll,!ngrlcps.xXyYzYZh!!JWPBt")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jkldlZdDLxyzzzzzzzHll wd!BBBCCCdddD!")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "AEE", "")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "doeCaaaaAAAABBBCCCdddDEEEE!lloo", "dCBBBCCCdddD!ll")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "caps.AYxXyYzZEAxZXyYzZE", "cps.YxXyYzZxZXyYzZ")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "lAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoD", "lxZXyYzZbrBBBCCCdddD!wnftSCkD")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "worll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "wrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "AEIOlHlo", "lHl")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "AAxZX", "xZX")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "vousar!ous", "vsr!s")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "vvar!ousar!ABBBCCCdddDaEEBEE!", "vvr!sr!BBBCCCdddDB!")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLxyzzzzzzzaaaHello", "12b3c4d56fz7g8h910jkldlZdDLxyzzzzzzzHll")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "AEIOlareHlo", "lrHl")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "doworoiuqelo", "dwrql")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "Hello theworllquitodacaps.AzZEy?ck!", "Hll thwrllqtdcps.zZy?ck!")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "anorstuvwxyxXyYZzZzdoeloIZdDL", "nrstvwxyxXyYZzZzdlZdDL")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "worlAcaps.xsXyYzZEheAxZXyYzZE!!", "wrlcps.xsXyYzZhxZXyYzZ!!")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "lazyy", "lzyy")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "oveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!!", "vHll wrlcHll wrllqy?ck!ps.xXyYzZh!!")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "over1awt!th2b3c4d5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz", "vr1wt!th2b3c4d5npqrstvwxyxXyYZzZzvwxyzzzzzzz")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "HelAxZXyYzZbrownElo worldThe!", "HlxZXyYzZbrwnl wrldTh!")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "over1a2b3c4d5e6f7g8h9i10jklmnopqrstuvCaaaaAAAABBBCCCdddDEEEEE!wxyzzzzzzz", "vr12b3c4d56f7g8h910jklmnpqrstvCBBBCCCdddD!wxyzzzzzzz")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "tIZdDLhvvayYZzZ!ouse", "tZdDLhvvyYZzZ!s")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "oveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!caps.xXyYzZE!", "vHll wrlcHll wrllqy?ck!ps.xXyYzZh!cps.xXyYzZ!")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "1a2b3c4dmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!", "12b3c4dmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "Hlo wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoDr", "Hl wlxZXyYzZbrBBBCCCdddD!wnftSCkDr")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello", "Hll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "vvar!ous!ar!ous", "vvr!s!r!s")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "yYzZbraaaaAAAABBBCCCdddDaEEEE!ownE", "yYzZbrBBBCCCdddD!wn")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "ww!wtwefghijklmnopqrstuvwxyzuickvcdarr!oush", "ww!wtwfghjklmnpqrstvwxyzckvcdrr!sh")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "wwor", "wwr")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzazzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzqckBBBCCCdddD!")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "punctuat!on,brown", "pnctt!n,brwn")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "Helww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCCCdddD!wn")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "AxXyworlAxcaps.xXyYzZEhe!!YzZE", "xXywrlxcps.xXyYzZh!!YzZ")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "mFjXdJWPBmt", "mFjXdJWPBmt")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "1a2b3c4d5e6f7g8h9i10jklmnopstworldThe!zzzzzzz", "12b3c4d56f7g8h910jklmnpstwrldTh!zzzzzzz")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "1a2b3c4dmnopqrstuvwxyzzzzzzzaaaHello", "12b3c4dmnpqrstvwxyzzzzzzzHll")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "ww!wtwtwh", "ww!wtwtwh")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "1a2b3c4dmnopqrstuvwxyzzzzzzzaabrownaHello", "12b3c4dmnpqrstvwxyzzzzzzzbrwnHll")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "Hestsr!ngllo  worlld!", "Hstsr!ngll  wrlld!")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "eT", "T")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "ov", "v")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "ofo", "f")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "thanopqrstuvwTh!sxyxXyYZzZz", "thnpqrstvwTh!sxyxXyYZzZz")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "AEIOHlo woroiuql", "Hl wrql")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "efghijklmnopqrstuvwxyzuickvcdarr!ous", "fghjklmnpqrstvwxyzckvcdrr!s")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "oveHeleHellolo worlAcaps.xXyYzZEhe!!", "vHlHlll wrlcps.xXyYzZh!!")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "oveHeleHellolo", "vHlHlll")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "var!xXyYZzZous", "vr!xXyYZzZs")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "vvar!ouosar!ous", "vvr!sr!s")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAA1AABBBCCCdddDEEEE!", "12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzz1BBBCCCdddD!")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "oveello", "vll")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXZ")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "oveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!lazy", "vHll wstrHll,!ngrlcps.xXyYzZh!!lzy")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrsaaaaAAAABBBCCCfEoxdddDaEEEE!tuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYEzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrsBBBCCCfxdddD!tvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "Hellcaps.o,", "Hllcps.,")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "over1a2b3c4dt5anopqrstuvwxyxXyYZzZzvwxyzzzzzzz", "vr12b3c4dt5npqrstvwxyxXyYZzZzvwxyzzzzzzz")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "lftoSCkoDl", "lftSCkDl")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "HellHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! wdoeloIZdDLworldThe!yYzZEhe!!", "HllHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wdlZdDLwrldTh!yYzZh!!")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "over1a2b3c4d5e6f7rstuvwxyzzzzzzz", "vr12b3c4d56f7rstvwxyzzzzzzz")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "anzazylyou", "nzzyly")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "caps.AYxXyYzZEworllquy?ck!AxZXyYzZE", "cps.YxXyYzZwrllqy?ck!xZXyYzZ")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "AEIOlHlEo", "lHl")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "AxXyYwzZEworllquitoday?ck!AxXyworlAxcaps.xXyYzZEhe!!YzZE", "xXyYwzZwrllqtdy?ck!xXywrlxcps.xXyYzZh!!YzZ")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "@anazyl", "@nzyl")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "c1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!apZE", "c12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwxyzzzzzzzBBBCCCdddD!pZ")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "quitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "qtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "AxZXyYzZbrotIZdDLhvvayYZzZ!ousewnE", "xZXyYzZbrtZdDLhvvyYZzZ!swn")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "aHello,nazylyou", "Hll,nzyly")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "Helww!wtwhloAxZXyYy?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYy?ck!zZbrBBBCCCdddD!wn")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "ATh!s 1s @ stsr!ng w!th numb3rs, punworllquy?ck!wdoeloIZdDLctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnwrllqy?ck!wdlZdDLctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "vvar!ouusarxXZE", "vvr!srxXZ")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "Hello worl!", "Hll wrl!")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "efghistuvwxyz", "fghstvwxyz")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "hthe", "hth")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "1a2b3cvvar!ouusarxXyYZuzZ!ous4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello", "12b3cvvr!srxXyYZzZ!s4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvBCCCdddDEEEtE!", "12b3c4d56fz7g8h910jklmnpqrstvBCCCdddDt!")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "IZdDL", "ZdDL")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "tworlAcaps.xyyYzZEhe!!hhhe", "twrlcps.xyyYzZh!!hhh")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "dog.HelllftoSCkoDlo", "dg.HlllftSCkDl")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "efghijklmnopqrsttuvwxyz", "fghjklmnpqrsttvwxyz")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "Hello theworllquritoday?ck!", "Hll thwrllqrtdy?ck!")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "Hlo", "Hl")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "worlld!ln,", "wrlld!ln,")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "andbrown", "ndbrwn")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "Hl", "Hl")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "anorstuvwxyxXyYZzZzzdoeloIZdDL", "nrstvwxyxXyYZzZzzdlZdDL")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "abquicckcd", "bqcckcd")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "Helww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownE", "Hlww!wtwhlxZXyYzZbrBBBCCCdpt!n,ddD!wn")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "Helww!wtwhloAxZXyYzZbraaaaworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!AAAABBBCCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYzZbrwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!BBBCCCdddD!wn")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "howoveHello worl!!", "hwvHll wrl!!")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "mFjoveHello", "mFjvHll")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "AAxcaps.AYxXyYzZEAxZXyYzZEZX", "xcps.YxXyYzZxZXyYzZZX")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "abqabcd\n\n\n\nefghijnklmnopqrstuvwxyzuickvcd", "bqbcd\n\n\n\nfghjnklmnpqrstvwxyzckvcd")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "ae", "")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "HelllAxZXo worlAcaps.xXyYzZEhe!!", "HlllxZX wrlcps.xXyYzZh!!")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "AxZXand", "xZXnd")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, a nd vvar!ousar!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n,  nd vvr!sr!s cps.YxXyYzZ")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "1a2b3cz4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzz", "12b3cz4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "ATh!s 1s @ str!ng w!th anazylyounumb3rs, punctuat!on, and var!ous caps.xXyYzZE", "Th!s 1s @ str!ng w!th nzylynmb3rs, pnctt!n, nd vr!s cps.xXyYzZ")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "exaemple@exaHelAxZXyYzZbrownElomple.com", "xmpl@xHlxZXyYzZbrwnlmpl.cm")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "ATh!s 1s @ straHello,!ng w!tATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdarr!ous caps.AYxXyYzZEAxZXyYzZEcaps.xXyYzZE caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!tTh!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!sbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdrr!s cps.YxXyYzZxZXyYzZcps.xXyYzZ cps.xXyYzZ")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "abcd\n\nww!wtwh\n\nefghlijklmnopqrstuvwxyz", "bcd\n\nww!wtwh\n\nfghljklmnpqrstvwxyz")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "vousarr!sous", "vsrr!ss")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "oHelww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownEveelvlo", "Hlww!wtwhlxZXyYzZbrBBBCCCdpt!n,ddD!wnvlvl")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "ppAcaps.xXyYzZE", "ppcps.xXyYzZ")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "oveello worlAcaps.xXyYzZEhhe!!", "vll wrlcps.xXyYzZhh!!")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "strHo,!ng", "strH,!ng")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "stsr!ng", "stsr!ng")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "efghijklmnopqrstuvwxyzhow", "fghjklmnpqrstvwxyzhw")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "Th!s 1s @ str!ng w1!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng w1!th nmb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "numb3randsAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownE,", "nmb3rndsxZXyYzZbrBBBCCCdddD!wn,")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "ofoo", "f")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuv8wxyzzzzzzz", "12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstv8wxyzzzzzzz")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "tworlAcaps.xXyyYzZEhe!h!hhhe", "twrlcps.xXyyYzZh!h!hhh")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "AxZXyYzAcaps.xXyYzZEZE", "xZXyYzcps.xXyYzZZ")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "efghistvuvwxyz", "fghstvvwxyz")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "Th!s 1s @ str!ng w1!th nuHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! worldThe!mb3rs, punctuat!on, and vvar!ousar!ous caps.AzZE", "Th!s 1s @ str!ng w1!th nHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wrldTh!mb3rs, pnctt!n, nd vvr!sr!s cps.zZ")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "The quick brown fox jumps overppAcaps.xXyYzZE lthe lazdog.", "Th qck brwn fx jmps vrppcps.xXyYzZ lth lzdg.")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "lAxazyZX", "lxzyZX")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!ousar!ous ca.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!sr!s c.")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "Th!s 1s @ str!ng w!th nuoveello worlAcaps.xXyYzZEhe!!mb3rs, punctuat!on, and vvar!ouusarxXyYZzZ!ousand caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nvll wrlcps.xXyYzZh!!mb3rs, pnctt!n, nd vvr!srxXyYZzZ!snd cps.YxXyYzZ")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "worll1a2b3c4d5e6f7g8h9iworlld!ln,10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "wrll12b3c4d56f7g8h9wrlld!ln,10jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "twhabcd\n\n\n\nefghijklmnopqrstuvwxyz", "twhbcd\n\n\n\nfghjklmnpqrstvwxyz")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "wdd!", "wdd!")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "aefghistvuvwxyzbcd", "fghstvvwxyzbcd")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8kh9i10jklmnopqrstuvwxyzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8kh910jklmnpqrstvwxyzzzzzqckBBBCCCdddD!")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "HbHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vv", "HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vv")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZ")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "UVzMKnT", "VzMKnT")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "w!thh", "w!thh")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "Th!s 1s @ stsr!ngworlld! w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ngwrlld! w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "dodeloIZdDL", "ddlZdDL")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "1a2b3c4d5e6fzAxXyYzZE7gcap5s.8h9i", "12b3c4d56fzxXyYzZ7gcp5s.8h9")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, ", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, ")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "vanorstuvwxyxXyYZzZzzdoeloIZdDLousarr!sous", "vnrstvwxyxXyYZzZzzdlZdDLsrr!ss")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "capaov.", "cpv.")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "AEIOlHlo uq", "lHl q")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "Thn!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZE", "Thn!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZ")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "efgijklmnopqrstuvwxyzhow", "fgjklmnpqrstvwxyzhw")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "quitodayd?ck", "qtdyd?ck")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "YFx", "YFx")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "dodeloIZd", "ddlZd")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "wwworlld!or", "wwwrlld!r")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "anoorstuvwxyxXyYZzZz", "nrstvwxyxXyYZzZz")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "apuncabqabcd\n\n\n\nefghijklmnopqrstuvwxyzuickvcdtuat!on,brown", "pncbqbcd\n\n\n\nfghjklmnpqrstvwxyzckvcdtt!n,brwn")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "Thn!s 1s @ ouusavrxXZE", "Thn!s 1s @ svrxXZ")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "AEIOlHlo wo", "lHl w")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "w!thHello", "w!thHll")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "wt!th", "wt!th")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "tworlAcaps.xXyyYzZEhe!!hdog.Hellohhe", "twrlcps.xXyyYzZh!!hdg.Hllhh")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "efghijnklmnopqrstuvwxyzuickvcd", "fghjnklmnpqrstvwxyzckvcd")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "HepllHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE! wdoeloIZdDLworldThe!yYzZEhe!!", "HpllHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD! wdlZdDLwrldTh!yYzZh!!")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "vvar!ouusavrxXZE", "vvr!svrxXZ")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "Thn!s 1ss @ ouunsavrxXZE", "Thn!s 1ss @ nsvrxXZ")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "theworllquitodacapwdd!s.AzZEy?ck!", "thwrllqtdcpwdd!s.zZy?ck!")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "eww!wtwhT", "ww!wtwhT")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "efghijklmnopqtIZdDLhvvayYZzZ!ouserstuvwxyz", "fghjklmnpqtZdDLhvvyYZzZ!srstvwxyz")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "braaaaAAAABBBCCCHello worldThe!fEoxdddDaEEEEn", "brBBBCCCHll wrldTh!fxdddDn")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "1a2b3c4dmwnopqrstuvwxyzzzzzzzaabrownaHello", "12b3c4dmwnpqrstvwxyzzzzzzzbrwnHll")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "1a2b3c4d5e6fworldThe!pstworldThe!zzzzzzz", "12b3c4d56fwrldTh!pstwrldTh!zzzzzzz")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "AxHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABthheBBCCCdddDEEEE! worldThe!ZXyYzZDE", "xHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BthhBBCCCdddD! wrldTh!ZXyYzZD")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "bHTh!s 1s @ str!ng w!th numb3vvar!ouusarxXZErs, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!", "bHTh!s 1s @ str!ng w!th nmb3vvr!srxXZrs, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "Thn!s 1s @ ouussavrxXZE", "Thn!s 1s @ ssvrxXZ")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "ATh!s 1s @ straHello,!ng w!th numb3rs, punctuat!.on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pnctt!.n, nd vr!s cps.xXyYzZ")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "vousar!o", "vsr!")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "eHello worllquy?ck!wdouunsavrxXZEloIZdDL", "Hll wrllqy?ck!wdnsvrxXZlZdDL")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "Th!s 1s @ str!ng w1!th numb3rs, puzZE", "Th!s 1s @ str!ng w1!th nmb3rs, pzZ")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "AxXyYwzZEworllquitoday?ck!xcaps.xXyYzZEhe!!YzZE", "xXyYwzZwrllqtdy?ck!xcps.xXyYzZh!!YzZ")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "vv", "vv")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "twporlAcaps.xXyyYzefgijklmnopqrstuvwxyzhowhe", "twprlcps.xXyyYzfgjklmnpqrstvwxyzhwh")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "dog.Hellworhe!o", "dg.Hllwrh!")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "twhawbcd", "twhwbcd")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "ouunsavrxXZE", "nsvrxXZ")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "f1a2b3c4d5e6fz7g8h9i10jklmnopqrTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusarxXZEstuvBCCCdddDEEEtE!", "f12b3c4d56fz7g8h910jklmnpqrTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!srxXZstvBCCCdddDt!")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "ndoveHello worlAcaps.xXyYzZEhe!!d", "ndvHll wrlcps.xXyYzZh!!d")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "Hello1a2b3c4d5e6fz7g8h9i10jklHelww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCCCdddDaEEEE!ownEdoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello", "Hll12b3c4d56fz7g8h910jklHlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCCCdddD!wndlZdDLmnpqrstvwxyzzzzzzzHll")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "exampletworlAycaps.xXyYzZEhe!!hhhe@example.colm", "xmpltwrlycps.xXyYzZh!!hhh@xmpl.clm")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "anorstuvwxyxXHello theworllquitodacaps.AzZEy?ck!L", "nrstvwxyxXHll thwrllqtdcps.zZy?ck!L")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "ooveello", "vll")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "HbHTh!s 1s @ str!ng w!th numb3rs, punctuat!on,brown and vvl", "HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvl")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "mpYworld!rownw!thHelloSq", "mpYwrld!rwnw!thHllSq")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "wwwstrHello,!ngorlAcaps.xXyYzZEhe!!lazy!wtwth", "wwwstrHll,!ngrlcps.xXyYzZh!!lzy!wtwth")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "efghijklmnopqtIZdDLhvvayYZzZ!ouserstuvwxyzAE", "fghjklmnpqtZdDLhvvyYZzZ!srstvwxyz")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "anorstuvwxyxXHello theexample@example.comworllquitodacaps.AzZEy?ck!L", "nrstvwxyxXHll thxmpl@xmpl.cmwrllqtdcps.zZy?ck!L")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "mFjoeHello", "mFjHll")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "oworlAcaps.xsXyYzZEheAxZXyYzZE!!fo", "wrlcps.xsXyYzZhxZXyYzZ!!f")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "ww!wtwefghijklmnopqrstuvwxyzuickanzazylyouvcdarr!oush", "ww!wtwfghjklmnpqrstvwxyzcknzzylyvcdrr!sh")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "Th!s 1s @ str!ng w!th num.b3rs, punctuat!on, and vvnar!ousar!ous caps.", "Th!s 1s @ str!ng w!th nm.b3rs, pnctt!n, nd vvnr!sr!s cps.")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "vvnar!ousar!ous", "vvnr!sr!s")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "vstsr!ngar!xXyYZzZous", "vstsr!ngr!xXyYZzZs")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "oveHelworlAcaps.xXyYzZEhe!!", "vHlwrlcps.xXyYzZh!!")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "ppAcquitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!aps.xXyYzZE", "ppcqtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!ps.xXyYzZ")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "dw!thHello wd!", "dw!thHll wd!")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "evvar!ouusarxXyYZzZ!ousandfghijnklmnopqrstuvwxyzuickvd", "vvr!srxXyYZzZ!sndfghjnklmnpqrstvwxyzckvd")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "efghijklmnwopqrstuvwxyz", "fghjklmnwpqrstvwxyz")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "1amnopqrstuvwxyzzzzzaaaquickaAAAABBBCCCdddDEEEE!", "1mnpqrstvwxyzzzzzqckBBBCCCdddD!")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "efghijklmnopqtaaaaACCCdddDaEEEE!ouserstuvwxyz", "fghjklmnpqtCCCdddD!srstvwxyz")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "AAx1a2b3c4d5e6f7g8h9i10jklmnopstworldThe!zzzzzzzZX", "x12b3c4d56f7g8h910jklmnpstwrldTh!zzzzzzzZX")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ousar!ous caps.AYxXyY zZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!sr!s cps.YxXyY zZ")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "Ththeworllquritoday?ck!n!s 1ssThn!s 1s @ str!ng w!th numb3rs, punctuat!onHello worldThe!, and vvar!ouusavrxXZE @ ouunsavrxXZE", "Ththwrllqrtdy?ck!n!s 1ssThn!s 1s @ str!ng w!th nmb3rs, pnctt!nHll wrldTh!, nd vvr!svrxXZ @ nsvrxXZ")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "AxZXyYzZbraaaaAAAABBBCCCdAEIOHlo woroiuqddDaEEEE!ownE", "xZXyYzZbrBBBCCCdHl wrqddD!wn")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "mFjX1a2b3c4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!dJWPBmmt", "mFjX12b3c4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!dJWPBmmt")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "Hellwo world!", "Hllw wrld!")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "w!wwtwh", "w!wwtwh")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlo woroiuqddDaEEEE!ownE", "xZXyYzZbrBBBCCCdHl wrqddD!wn")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "The quick brown fox juumpos ovelftoSCkoDr the lazdog.", "Th qck brwn fx jmps vlftSCkDr th lzdg.")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "xXCaaaaAEEEE!yYzdoeloIZdDLZ", "xXC!yYzdlZdDLZ")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "Hellcaabcdps.o,", "Hllcbcdps.,")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "oHlabquickcdo", "Hlbqckcd")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "Th!s 1s @ stsr!ngworlld! w!and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ngwrlld! w!nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "worl!", "wrl!")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "He!llwo world!", "H!llw wrld!")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "punctuat!oHello", "pnctt!Hll")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!", "12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "1a2b3c4d5e6fz7g8hC9i10jklmnopqrstuvBCCCdddDEEEtE!", "12b3c4d56fz7g8hC910jklmnpqrstvBCCCdddDt!")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "a", "")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvnar!owusar!ous ca.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvnr!wsr!s c.")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "oo", "")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "aaaaACCCquitoday?cworll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!dddDaEEEEC!", "CCCqtdy?cwrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!dddDC!")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "world!rownw!thHello", "wrld!rwnw!thHll")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "anoorstuvwxyxXYZzZz", "nrstvwxyxXYZzZz")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "anopqrstvvar!ZouusavrxXZEXyYZzZz", "npqrstvvr!ZsvrxXZXyYZzZz")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "The quick brown fox jumpos overppAcaps.xXyYzZE lthe lazdog.", "Th qck brwn fx jmps vrppcps.xXyYzZ lth lzdg.")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "anazzylyou", "nzzyly")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "JmFjXdJWPBt", "JmFjXdJWPBt")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "yYzATh!s 1s @ stsr!ng AxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEw!th numb3rs, punctuat!on, ZbraaaaAAAABBBCCCdddDaEEEE!ownE", "yYzTh!s 1s @ stsr!ng xZXyYzZbrBBBCCCdddD!wnw!th nmb3rs, pnctt!n, ZbrBBBCCCdddD!wn")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "worll1a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqr!stuvwxyzzzzzzuitoday?ck!", "wrll12b3c4d56f7g8h910jklmnpHlww!wtwhlqr!stvwxyzzzzzztdy?ck!")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "The quick brown fox jumpos overptworlAcaps.xXyyYzZEhe!!hhheaps.xXyYzZE lthe lazdog.", "Th qck brwn fx jmps vrptwrlcps.xXyyYzZh!!hhhps.xXyYzZ lth lzdg.")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "aapuncabqabcd", "pncbqbcd")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "wdorld!", "wdrld!")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "eeT", "T")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "punctuwat!oHello worlld!n,", "pnctwt!Hll wrlld!n,")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "exww!wtwthampletwortlAycaps.xXyYzZEhee!!hhhe@example.colm", "xww!wtwthmpltwrtlycps.xXyYzZh!!hhh@xmpl.clm")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "HbHTh!s 1s @ stur!ng w!th numb3rs, punctuat!on,brown and vvl", "HbHTh!s 1s @ str!ng w!th nmb3rs, pnctt!n,brwn nd vvl")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "aaaaAAAABBBCCCfoxdddDaEEEEoveHello wstrHello,!ngorlAcaps.xXyYzZEhe!!", "BBBCCCfxdddDvHll wstrHll,!ngrlcps.xXyYzZh!!")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "caps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE", "cps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "anorstuvwxyxXyYZzZzdoelTh!s 1s @ str!ng w!th numb3rs, punctuat!on, and vvar!ouusavrxXZEoIZdDL", "nrstvwxyxXyYZzZzdlTh!s 1s @ str!ng w!th nmb3rs, pnctt!n, nd vvr!svrxXZZdDL")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "vxXyYZzZvar!ousar!ABBBCCCdddDaEEBEE!", "vxXyYZzZvr!sr!BBBCCCdddDB!")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "AxXyYwzZEworllquitoday?ck!AxXyworlAxcaps.xXyYzZEohe!!YzZE", "xXyYwzZwrllqtdy?ck!xXywrlxcps.xXyYzZh!!YzZ")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "1a2b3c4d5e6f7g8h9i110jklmnopqrstworldThe!zzzzzzz", "12b3c4d56f7g8h9110jklmnpqrstwrldTh!zzzzzzz")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "andbrow1a2b3c4d5e6f7g8h9i110jklmnotworlAcaps.xXyyYzZEhe!h!hhhepqrstworldThe!zzzzzzz", "ndbrw12b3c4d56f7g8h9110jklmntwrlcps.xXyyYzZh!h!hhhpqrstwrldTh!zzzzzzz")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "worll!quy?ck!wdoeloIZdDL", "wrll!qy?ck!wdlZdDL")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "He!llwo", "H!llw")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "over1awt!th2b3c4d5anopqrstuvwxyxXyYyZzZzvwxyzzzzzzz", "vr1wt!th2b3c4d5npqrstvwxyxXyYyZzZzvwxyzzzzzzz")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "f1a2b3c4d5e6fz7g8h9i10jklm6nopqrTh!s", "f12b3c4d56fz7g8h910jklm6npqrTh!s")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "doeloIIIZdDL", "dlZdDL")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "ATh!s 1s @ stsr!ng w!th numb3rs, punctuat!on, and vvar!ousarr!ous caps.AxZXyYzZEcaps.xXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pnctt!n, nd vvr!srr!s cps.xZXyYzZcps.xXyYzZ")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "HHelww!wtwhloAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEellwo world!", "HHlww!wtwhlxZXyYzZbrBBBCCCdddD!wnllw wrld!")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "AEIq", "q")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqrstuvwx0yzzzazzzzaaaquickaAAAABBBCCCdddDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqrstvwx0yzzzzzzzqckBBBCCCdddD!")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "mFjX1wd!aAAAABBBCCCdddDEEEE!dJWPBmmta2b3cd4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABBBCCCdddDEEEE!dJWPBmmt", "mFjX1wd!BBBCCCdddD!dJWPBmmt2b3cd4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wd!BBBCCCdddD!dJWPBmmt")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "ATh!s 1s @ straHello,!ng w!th nwumb3rs, punctuat!.on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nwmb3rs, pnctt!.n, nd vr!s cps.xXyYzZ")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "wdooelo", "wdl")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "worldThe!fEoxdddDaEEEEn", "wrldTh!fxdddDn")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "Th!s 1s @ str!ng w!th numb3rs, punctuat!on, anhd vvar!ouusarxXyYZzZ!ous caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!n, nhd vvr!srxXyYZzZ!s cps.YxXyYzZ")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "efghijklmnopqrsaaaaAAAABBBCCCfEoxdddDaEEEE!tuvwxyzuickvcdarr!ous", "fghjklmnpqrsBBBCCCfxdddD!tvwxyzckvcdrr!s")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlompYworld!rownw!thHelloSq", "xZXyYzZbrBBBCCCdHlmpYwrld!rwnw!thHllSq")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "oHelww!wtwhloAxZXover1a2b3c4dt5anopqrstuvwxyxXyYZzZzvwxyzzzzzzzyYzZbraaaaAAAABBBCCCdpuuat!on,ddDaEEEE!ownEveelvlo", "Hlww!wtwhlxZXvr12b3c4dt5npqrstvwxyxXyYZzZzvwxyzzzzzzzyYzZbrBBBCCCdpt!n,ddD!wnvlvl")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "Hell", "Hll")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "abqabcd\n\n\n\nefghvijnklmnopqrstuvwxyzuickvcd", "bqbcd\n\n\n\nfghvjnklmnpqrstvwxyzckvcd")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "AEIOHlo", "Hl")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEEE!ownEftoSCkoDr", "wlxZXyYzZbrBBBCCCdddD!wnftSCkDr")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "AxZXyYzZbraaaaAAAABBBCCCdAEIoOHlo", "xZXyYzZbrBBBCCCdHl")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "theworllquitoday?ck!", "thwrllqtdy?ck!")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "wAxZXyYzAcaps.xXyYzZEZE!thHello wd!", "wxZXyYzcps.xXyYzZZ!thHll wd!")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "azy", "zy")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "dFymXw", "dFymXw")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "ATh!s 1s @ stsr!ng w!th numbcaps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE, ", "Th!s 1s @ stsr!ng w!th nmbcps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ, ")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "Hello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqr1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!stuvwxyzzzzzzzaaaHello", "Hll12b3c4d56fz7g8h910jkldlZdDLmnpqr12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!stvwxyzzzzzzzHll")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "He!llxXyYZzZwo", "H!llxXyYZzZw")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "1a2b3c4d5zz", "12b3c4d5zz")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "braaaaAAAABBBCCCHello", "brBBBCCCHll")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "ww!wtwefghijklmnopqrstuvwxyzuickanzazylyouvcdsarr!oush", "ww!wtwfghjklmnpqrstvwxyzcknzzylyvcdsrr!sh")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "mFjX1a2b31a2b3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuv8wxyzzzzzzzc4d5e6fz7g8h9i10jklmnopqrstuvwxyzzzzzzzaaaHello wdw!aAAAABBBCCCdddDEEEE!dJWPBmmt", "mFjX12b312b3c4d56f7g8h910jklmnpHlww!wtwhlqrstv8wxyzzzzzzzc4d56fz7g8h910jklmnpqrstvwxyzzzzzzzHll wdw!BBBCCCdddD!dJWPBmmt")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "ATh!s", "Th!s")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "w!aaaaAAAABBBCCCdddDaEEEE!hHello", "w!BBBCCCdddD!hHll")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "AxZXyYzZbraaaaHe!llwoAAAABBBCCCdAEIoOHlo woroiuqddDaEEEE!ownE", "xZXyYzZbrH!llwBBBCCCdHl wrqddD!wn")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "abquiccUVzMKnTvvar!ousar!ouscd", "bqccVzMKnTvvr!sr!scd")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "HelllAxZXo wHellwooexampletworlAcaps.xXyYzZEhe!!hhhe@example.colms.xXyYzZEhe!!", "HlllxZX wHllwxmpltwrlcps.xXyYzZh!!hhh@xmpl.clms.xXyYzZh!!")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "cpaps.", "cpps.")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "theworllqouitoday!", "thwrllqtdy!")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "quitoday?cworll1a2btheworllqouitoday!3c4d5e6f7g8h9i10jklmnopHelww!wtwhloqrstuvwxyzzzzzzzquitoday?ck!", "qtdy?cwrll12bthwrllqtdy!3c4d56f7g8h910jklmnpHlww!wtwhlqrstvwxyzzzzzzzqtdy?ck!")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "Th!s 1s @ str!ng w!th nuoveello worlAcaps.xXyYzZEhrxXyYZzZ!ousand caps.AYxXyYzZE", "Th!s 1s @ str!ng w!th nvll wrlcps.xXyYzZhrxXyYZzZ!snd cps.YxXyYzZ")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "AEIOUaeoHlabquickcdoioiuq", "Hlbqckcdq")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "AAxcaps.AYxXyYzZEAxZZEZX", "xcps.YxXyYzZxZZZX")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "1a2b3cz4d5e6f7g8h910jklmnopqrstuvwxyzzzzzzz", "12b3cz4d56f7g8h910jklmnpqrstvwxyzzzzzzz")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "oveHelleHellolo worlAcaps.worlAcaps.xXyYzZEhXyYzZEhe!!", "vHllHlll wrlcps.wrlcps.xXyYzZhXyYzZh!!")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "doHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqr1a2b3c4d5e6f7g8h9i130jklmnopqrstuvwxyzzzzzzzaaaaAAAABBBCCCdddDEEEE!stuvwxyzzzzzzzaaaHelloeCaaaaAAAABBBCCCdddDEEEE!lloo", "dHll12b3c4d56fz7g8h910jkldlZdDLmnpqr12b3c4d56f7g8h9130jklmnpqrstvwxyzzzzzzzBBBCCCdddD!stvwxyzzzzzzzHllCBBBCCCdddD!ll")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "vvar!ouar!ous", "vvr!r!s")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "1seuvwxyz", "1svwxyz")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "bHTh!s", "bHTh!s")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "Th!s 1s @ stsr!ng w!th numb3rs, punctuatThe!on, and vvar!ousar!ous caps.AYxXyYzZEAxZXyYzZE", "Th!s 1s @ stsr!ng w!th nmb3rs, pncttTh!n, nd vvr!sr!s cps.YxXyYzZxZXyYzZ")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "Helww!wtwhloAxZXyYworllquitoday?ck!zZbraaaaAAAABBBCIZdDLCCdddDaEEEE!ownE", "Hlww!wtwhlxZXyYwrllqtdy?ck!zZbrBBBCZdDLCCdddD!wn")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "aHlnd", "Hlnd")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "HelAxZXyYzZbrownElo wrorldThe!", "HlxZXyYzZbrwnl wrrldTh!")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "vopunctuwat!!oHellousar!ous", "vpnctwt!!Hllsr!s")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "w!wvar!xXyYZzZouswtwh", "w!wvr!xXyYZzZswtwh")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "worllquy?ck!", "wrllqy?ck!")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "numbcaps.AYxXTRzFAAxyYzZEAxZXyYzZEcaps.xXyYzZE,", "nmbcps.YxXTRzFxyYzZxZXyYzZcps.xXyYzZ,")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "theworllquitodacaps.AzZEy?ck!L", "thwrllqtdcps.zZy?ck!L")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "vvar!ouarr!ous", "vvr!rr!s")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "f1a2b3c4d5e6fzrTh!s", "f12b3c4d56fzrTh!s")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "vvar!oAxHello1a2b3c4d5e6fz7g8h9i10jkldoeloIZdDLmnopqrstuvwxyzzzzzzzaaaHello wd!aAAAABthheBBCCCdddDEEEE! worldThe!ZXyYzZDEuusarxXyYZzZ!ous", "vvr!xHll12b3c4d56fz7g8h910jkldlZdDLmnpqrstvwxyzzzzzzzHll wd!BthhBBCCCdddD! wrldTh!ZXyYzZDsrxXyYZzZ!s")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "aHlbHTh!s 1s @ str!ng w!world!, punctuat!on,brown and vvar!ousar!ous caps.AYxXyYzZEello world!rownw!thHello wd!nd", "HlbHTh!s 1s @ str!ng w!wrld!, pnctt!n,brwn nd vvr!sr!s cps.YxXyYzZll wrld!rwnw!thHll wd!nd")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "dogg.", "dgg.")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "@@", "@@")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "varos", "vrs")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "abqabcd", "bqbcd")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "qquick", "qqck")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "wworhow", "wwrhw")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "punctluwat!oHello worlld!jumposp,", "pnctlwt!Hll wrlld!jmpsp,")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "aefghistvuvwxyz", "fghstvvwxyz")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "1a2b3c4d5e6fzAxXyYzZE7gcaps.8h9i10jklmnopqBBBCCCddidDEEEE!", "12b3c4d56fzxXyYzZ7gcps.8h910jklmnpqBBBCCCdddD!")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "ATh!s 1s @ straHello,!ng w!th numb3ros, punctuatThe!on,punctuat!.on, and var!ous caps.xXyYzZE", "Th!s 1s @ strHll,!ng w!th nmb3rs, pncttTh!n,pnctt!.n, nd vr!s cps.xXyYzZ")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "AlftoSCkoDEIOlHlo wo", "lftSCkDlHl w")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "xx", "xx")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "mFjoemHello", "mFjmHll")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "Hlo wolAxZXyYzZbraaaaAAAABBBCCCdddDaEEoveHelworlAcaps.xXyYzZEhe!!EE!ownEftoSCkoDr", "Hl wlxZXyYzZbrBBBCCCdddDvHlwrlcps.xXyYzZh!!!wnftSCkDr")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "Thn!s 1worlAcaps.xXyYzZEhrxXyYZzZ!ousands @ ouusavrxXZE", "Thn!s 1wrlcps.xXyYzZhrxXyYZzZ!snds @ svrxXZ")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "dog.Hellwor", "dg.Hllwr")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "xXCaaaaAEEEE!yYzdoeloIZdDLZvar!ous", "xXC!yYzdlZdDLZvr!s")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "theworllquitodacaps.AzZEy?ack!L", "thwrllqtdcps.zZy?ck!L")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "puzZE", "pzZ")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "fLDZzeBh", "fLDZzBh")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "fox", "fx")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "apuncabqabcd", "pncbqbcd")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "efghijklmnopqtIZdDLoveHello worlAcHello worllquy?ck!aps.xXyYzZEhe!!hvvayYZzZ!ouserstuvwxyz", "fghjklmnpqtZdDLvHll wrlcHll wrllqy?ck!ps.xXyYzZh!!hvvyYZzZ!srstvwxyz")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "worllquy?ck!aps.xXyYzZEhe!!hvvayYZzZ!ouserstuvwxyz", "wrllqy?ck!ps.xXyYzZh!!hvvyYZzZ!srstvwxyz")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "wt!thvvar!ousar!ABBBCCCdddDaEEEE!", "wt!thvvr!sr!BBBCCCdddD!")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "wdw!aAAAABBBCCCddDEEEE!dJWPBmmt", "wdw!BBBCCCddD!dJWPBmmt")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "AAxXyzZE", "xXyzZ")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "EjGkZwKvO", "jGkZwKv")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "anazylyounumb3rs,", "nzylynmb3rs,")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "oveello worlAcaps.xXyYzZEhhe!!lftoSCkoDl", "vll wrlcps.xXyYzZhh!!lftSCkDl")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "AEIOUaeiou", "")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, ".", ".")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "0123456789", "0123456789")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "AbCdeFGHiJklmnOPqRsTuVwXYz", "bCdFGHJklmnPqRsTVwXYz")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "AAaaBBbbCCccDDddEEeeFFff", "BBbbCCccDDddFFff")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "akdj nsoirewqabfj nal kjaks kdas", "kdj nsrwqbfj nl kjks kds")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "\n", "\n")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "    ", "    ")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "\t", "\t")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "\r", "\r")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "Hello worldd!", "Hll wrldd!")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "AEIOUaeHello worldd!iouq", "Hll wrldd!q")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "The quick brown fox jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.", "Th qck brwn fx jBBBCCCdddD!vHll,dg.")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "AEIOUeiouq", "q")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "Th!s 1s @ str!ng w!th numb3rs, punctuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "examplle@example.com", "xmpll@xmpl.cm")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "Hello, how tare you today?", "Hll, hw tr y tdy?")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "example@example.comThe quick brown fox jumps over the lazy dog.", "xmpl@xmpl.cmTh qck brwn fx jmps vr th lzy dg.")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "aaaaAAdDEEEE!", "dD!")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "Hello, h tare you today?", "Hll, h tr y tdy?")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "str!ngand", "str!ngnd")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "The quick brown fox jumps over the lazy  dog.", "Th qck brwn fx jmps vr th lzy  dg.")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "punctuat!oHellolazyn,", "pnctt!Hlllzyn,")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "aaaaaAAdDEEEE!", "dD!")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "aaaaAAdDEEaaaaAAdDEEEE!EEE!", "dDdD!!")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "The quick brown foxy  dog.", "Th qck brwn fxy  dg.")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "examplle@example.copm", "xmpll@xmpl.cpm")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "The quick brown foxy g.", "Th qck brwn fxy g.")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "AEIOUeoiouq", "q")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "1a2b3c4d5e6f7g8h9i10Hello, h tare you today?jklmnoprstuvwxyzzzzzzz", "12b3c4d56f7g8h910Hll, h tr y tdy?jklmnprstvwxyzzzzzzz")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "worl", "wrl")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "str!!ng", "str!!ng")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "aaexample@example.comTheaaAAAABBBCCCdddDEEEE!", "xmpl@xmpl.cmThBBBCCCdddD!")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "The quick brown fox jumps over the lazyog.", "Th qck brwn fx jmps vr th lzyg.")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "str!ngandlazy", "str!ngndlzy")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "punctuat!oHellon,", "pnctt!Hlln,")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "tokday?jklmnoprstuvwxyzzzzzzzz", "tkdy?jklmnprstvwxyzzzzzzzz")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "Hello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzday?", "Hll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzdy?")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "The quick brown fox jumps over the lazy dog.h", "Th qck brwn fx jmps vr th lzy dg.h")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "str!ngl", "str!ngl")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "The quiver the lazy dog.h", "Th qvr th lzy dg.h")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "today?jklmnoprstuvwxyzzzzzzz", "tdy?jklmnprstvwxyzzzzzzz")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "Hello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzThe quick brown fox jumps over the lazy dog.hday?", "Hll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzTh qck brwn fx jmps vr th lzy dg.hdy?")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "Hello, how tare youexample@example.comThe today?", "Hll, hw tr yxmpl@xmpl.cmTh tdy?")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "lazyog.", "lzyg.")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "eHello,", "Hll,")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "AEIOUaeHello worlaaaaAAdDEEEE!dd!iouq", "Hll wrldD!dd!q")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "jyJiBLGfRP", "jyJBLGfRP")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "The quick brown fox jumps odver the lazy dog.h", "Th qck brwn fx jmps dvr th lzy dg.h")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "efghijklmnopqrstuvwxyztare", "fghjklmnpqrstvwxyztr")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "The quick brown fox jumps ovner the lazy  dog.", "Th qck brwn fx jmps vnr th lzy  dg.")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "abcd\n\n\n\nefghijklmnopquickyz", "bcd\n\n\n\nfghjklmnpqckyz")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "efghijklmnopqrstuvwxyzytaredog.hday?", "fghjklmnpqrstvwxyzytrdg.hdy?")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "aaaaAAAABBBCCdDEEEE!", "BBBCCdD!")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "aaaaAAdEexample@example.comTheDEEaaaaAAdDEEEE!EEE!", "dxmpl@xmpl.cmThDdD!!")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "The qThe quick brown fox jumps over the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmps vr th lzy  dg.ck brwn fxy g.")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "foxy", "fxy")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "Hello,  h tare you today?", "Hll,  h tr y tdy?")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "lazzyog.", "lzzyg.")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellon, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hlln, nd vr!s cps.")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "Hellay?", "Hlly?")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "Th!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "Hellobrown world!", "Hllbrwn wrld!")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "Hello,  hh  tare you today?", "Hll,  hh  tr y tdy?")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "g.", "g.")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "aaaAEIOUeiouqquiveraAAdDEEaaaaAAdDEEDEE!EEE!", "qqvrdDdDD!!")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "aaaaaAAAABBBCCdDEEEE!", "BBBCCdD!")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "woyourl", "wyrl")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "MBSXebBdc", "MBSXbBdc")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "efghijklmnogpqrstuvwxyztare", "fghjklmngpqrstvwxyztr")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "1a2b3c4d5e6f7g8h9i10Hello,", "12b3c4d56f7g8h910Hll,")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxkyzzzzzzz", "12b3c4d56f7g8h910jklmnpqrstvwxkyzzzzzzz")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "ayoubcd\n\n\n\nefghijklmnopqrstuvwxyz", "ybcd\n\n\n\nfghjklmnpqrstvwxyz")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "HelThe qThe quick brown fox jumps over the lazy  dog.howuick brown foxy g.lay?", "HlTh qTh qck brwn fx jmps vr th lzy  dg.hwck brwn fxy g.ly?")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "abcdHello, how tare youexample@example.comThe today?", "bcdHll, hw tr yxmpl@xmpl.cmTh tdy?")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "worlefghijklmnopqrstuvwxyztare", "wrlfghjklmnpqrstvwxyztr")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "dog.hday?", "dg.hdy?")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "lazzyaoog.", "lzzyg.")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "s1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzzzzztr!ngl", "s12b3c4d56f7g8h910jklmnpqrstvwxyzzzzzzztr!ngl")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "1a2b34c4d5e6f7g8h9i10Hello,", "12b34c4d56f7g8h910Hll,")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "xkfHeZTld", "xkfHZTld")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "foy", "fy")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "str!gngnandlazy", "str!gngnndlzy")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "str!n", "str!n")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "g.lay?", "g.ly?")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "efghredog.hday?", "fghrdg.hdy?")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "jumps", "jmps")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "Helleo wtoday?jklmnoprstuvwxyzzzzzzzorld!", "Hll wtdy?jklmnprstvwxyzzzzzzzrld!")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!hoHellon, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!hHlln, nd vr!s cps.")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "Helleo", "Hll")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "andd", "ndd")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "anThe quick brown fox jumps over the lazyog.dd", "nTh qck brwn fx jmps vr th lzyg.dd")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "tare", "tr")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "xkfHeZTldAEIOUaeHello worldd!iouq", "xkfHZTldHll wrldd!q")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "str!ngandlaTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.zy", "str!ngndlTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.zy")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "ayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.", "ybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "w!!h", "w!!h")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "aaaaAAAABBBnumb3rs,CCCdddDEEEE!", "BBBnmb3rs,CCCdddD!")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "wayoubcdorl", "wybcdrl")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "abcd\n\n\nc\nefghijklmnopquickyz", "bcd\n\n\nc\nfghjklmnpqckyz")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "aaaaAAAABBBnumb3rs,CCCdddDEw!!hEEE!", "BBBnmb3rs,CCCdddDw!!h!")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "AEIOUThe quick brown fox jumps over the lazy  dog.", "Th qck brwn fx jmps vr th lzy  dg.")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "Hello wefghijklmnopqrstuvwxyztareorldd!", "Hll wfghjklmnpqrstvwxyztrrldd!")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "AEIcaps.zyOUaeiouq", "cps.zyq")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "lo,", "l,")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "ovner", "vnr")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "str!caps.zyngcand", "str!cps.zyngcnd")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.", "jBBBCCCdddD!vHll,dg.")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "worol", "wrl")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "xkfHeZTldAEIOUaeHello worpunctuat,!hoHellon,ldd!iouq", "xkfHZTldHll wrpnctt,!hHlln,ldd!q")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "The quick brown fox jaaaaAAAAeBBBCCCg.", "Th qck brwn fx jBBBCCCg.")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "strTh!s", "strTh!s")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "example@example.comThe", "xmpl@xmpl.cmTh")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "The qThe quick brown fox jumpsexample@example.comThe over the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmpsxmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s cps.")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "wtoday?jklmnoprstuvwxyzzzzzzzorld!", "wtdy?jklmnprstvwxyzzzzzzzrld!")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "dHello,  hh  tare you today?og.h", "dHll,  hh  tr y tdy?g.h")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "abcd\np\n\nc\nefghijklmnopquickyz", "bcd\np\n\nc\nfghjklmnpqckyz")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "ayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.", "ybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "MBSXebnumb3rs,Bdc", "MBSXbnmb3rs,Bdc")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "oHello,  hh h tare you today?", "Hll,  hh h tr y tdy?")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "Th!s 1s @ str!ng  w!th numb3rs, punctuat!uoHellon, and var!ous caps.", "Th!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "wlo,!h", "wl,!h")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "AEIOUaeiojyJiBLRGfRP", "jyJBLRGfRP")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "hHello, how are you today?", "hHll, hw r y tdy?")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "The quick brown fox jaaaaAAAAeBBBCCtoday?og.hCg.", "Th qck brwn fx jBBBCCtdy?g.hCg.")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "abcd\np\n\nc\nefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz", "bcd\np\n\nc\nfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "worldd!", "wrldd!")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEE!EEE!", "dDHll wfghjklmnpqrstvwxyztrrldd!dD!!")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "The qThe quick brown fox jumpseThe qThe quick brown fox jumpsexample@example.comThe over the lazy  dog.uick brown foxy g.xample@example.comThe over the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmpsTh qTh qck brwn fx jmpsxmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.xmpl@xmpl.cmTh vr th lzy  dg.ck brwn fxy g.")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "AEEIOUaeHelHlo", "HlHl")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "abcd\n\n\njc\nefghijklmnopquickyz", "bcd\n\n\njc\nfghjklmnpqckyz")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "The quiTh!s 1s @ str!ng w!th numb3rs, punctuat,!hoHellon, and var!ous caps.ck brown fox jumps odverlazy dog.h", "Th qTh!s 1s @ str!ng w!th nmb3rs, pnctt,!hHlln, nd vr!s cps.ck brwn fx jmps dvrlzy dg.h")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "Helle", "Hll")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "efghijklmnTh!s 1s @ str!ng  w!th numb3rs, punctuat!uoHellon, and var!ous caps.opqrstuvwxyztare", "fghjklmnTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.pqrstvwxyztr")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "gh.", "gh.")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "c", "c")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "xkfHeZld", "xkfHZld")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "jaaaaAAAAeBBBCCCg.", "jBBBCCCg.")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "1a2b3c4d5e6f7g8h9i10Hejcllocaps.ck,", "12b3c4d56f7g8h910Hjcllcps.ck,")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "xkfHld", "xkfHld")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "worlefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzzdd!", "wrlfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzzdd!")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "abcd\np\n\nc\nefghijlazzyog.klmnopquickyz", "bcd\np\n\nc\nfghjlzzyg.klmnpqckyz")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "caps.zy", "cps.zy")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "aaexamDEEEE!", "xmD!")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "punctuat!uoHellon,", "pnctt!Hlln,")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "Hexample@example.comello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzday?", "Hxmpl@xmpl.cmll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzdy?")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "lThe quick brown fox jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.", "lTh qck brwn fx jBBBCCCdddD!vHll,dg.")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "dog.hoday?", "dg.hdy?")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "examplle@example..copm", "xmpll@xmpl..cpm")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "The quick brown AEEIOUaeHelHlofox jumps over the lazyog.", "Th qck brwn HlHlfx jmps vr th lzyg.")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "lazyog.dd", "lzyg.dd")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "example@example.comThe quick brown fvawr!ousox jumps over the lazy dog.", "xmpl@xmpl.cmTh qck brwn fvwr!sx jmps vr th lzy dg.")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "dog.howuick", "dg.hwck")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "quiefghijklmnopquickyzck", "qfghjklmnpqckyzck")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "AEIcaps.zyOUpaeiouq", "cps.zypq")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "abcdHelloanThe, how tare youexample@example.comThe today?", "bcdHllnTh, hw tr yxmpl@xmpl.cmTh tdy?")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "1a2b3c4d5e6fTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.7g8h9i10jklmnopqrstuvwxyzzzzzzz", "12b3c4d56fTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.7g8h910jklmnpqrstvwxyzzzzzzz")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "Hello, hTh!sare you today?", "Hll, hTh!sr y tdy?")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "Hstr!caps.zyngcandllo, how are you today?", "Hstr!cps.zyngcndll, hw r y tdy?")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "The quick kbrown fox jumps overt the lazyog.", "Th qck kbrwn fx jmps vrt th lzyg.")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "punctuat!ocn,", "pnctt!cn,")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "efgxkfHeZTldAEIOUaeHellohijklmnopqrstuvwxyz", "fgxkfHZTldHllhjklmnpqrstvwxyz")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "aaaEaAAdDEEEEE!", "dD!")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "AEIOUe", "")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "The quick brown fosx jumps over the lazyog.", "Th qck brwn fsx jmps vr th lzyg.")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "eThe quickare brown fe", "Th qckr brwn f")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "examplxHello,le@example.com", "xmplxHll,l@xmpl.cm")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "xkfHeZTldAEIOUaeHello worpunctuat,!hoiHellon,ldd!iouq", "xkfHZTldHll wrpnctt,!hHlln,ldd!q")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "youexample@examcaps.ckple.comThe", "yxmpl@xmcps.ckpl.cmTh")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "xkfHeZTldAEIOUaeH worlddd!iouq", "xkfHZTldH wrlddd!q")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "1a2b3c4d5e6f7g8h9i1ja0jklmnopqrstuvwxyzzzzzzz", "12b3c4d56f7g8h91j0jklmnpqrstvwxyzzzzzzz")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "The qThe quick brown fox jumpsexample@example.comThe overfosx the lazy  dog.uick brown foxy g.", "Th qTh qck brwn fx jmpsxmpl@xmpl.cmTh vrfsx th lzy  dg.ck brwn fxy g.")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "MBSXaaaaAAAABBBnumb3rs,CCCdddDEEEE!ebBdc", "MBSXBBBnmb3rs,CCCdddD!bBdc")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "The quick brown fox jumps over the  lazy dog.h", "Th qck brwn fx jmps vr th  lzy dg.h")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "sexamplxHello,le@example.comtr!!ng", "sxmplxHll,l@xmpl.cmtr!!ng")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "lazzyaooog.", "lzzyg.")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "examplle@examle.com", "xmpll@xml.cm")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "Helllay?", "Hllly?")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "puncotuat!oHellon,", "pnctt!Hlln,")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "eample.com", "mpl.cm")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "worlaaaaAAdDEEEE!dd!iouq", "wrldD!dd!q")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "MBSXaaaaAAAABBdc", "MBSXBBdc")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "laovnerzyog.", "lvnrzyg.")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "fe", "f")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "The quick kbrown fox jumpThe quick brown fox jumqTheps over the lazyog.s overt the lazyog.", "Th qck kbrwn fx jmpTh qck brwn fx jmqThps vr th lzyg.s vrt th lzyg.")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "examplle@examexamplle@example.copm.com", "xmpll@xmxmpll@xmpl.cpm.cm")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "xkfHeZTldAEIOUaeHello worpunctua t,!hoiHellon,ldd!iouq", "xkfHZTldHll wrpnct t,!hHlln,ldd!q")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "He", "H")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "yoo", "y")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "The quick brown fox jumps odver the l azy dog.h", "Th qck brwn fx jmps dvr th l zy dg.h")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "caps.ck", "cps.ck")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "laovnerzyog.jyJiBLGfRP", "lvnrzyg.jyJBLGfRP")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "laovnerzhyoHelTheg.jyJiBLGfRP", "lvnrzhyHlThg.jyJBLGfRP")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "punctuaTh!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.t!on,", "pnctTh!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.t!n,")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "t,!hoiHellon,ldd!iouq", "t,!hHlln,ldd!q")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "aaexample@example.comTheaaAAAABabcd\np\n\nc\nefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!", "xmpl@xmpl.cmThBbcd\np\n\nc\nfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz!")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "worrol", "wrrl")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "xkfHeZTldAEIOUaeHello wdd!iouq", "xkfHZTldHll wdd!q")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "Th!s 1s @ str!ngctuat,!oHellon, and var!ous caps.", "Th!s 1s @ str!ngctt,!Hlln, nd vr!s cps.")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "aaaaAAdEexample@example.comTheaDEEaaaaAAdDEEEaE!EEE!", "dxmpl@xmpl.cmThDdD!!")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "Hellodog. world!", "Hlldg. wrld!")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "The quick brown fox jumps over the lazy do.", "Th qck brwn fx jmps vr th lzy d.")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "aaexample@example.comTheaaAAAABabcd", "xmpl@xmpl.cmThBbcd")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!", "dDHxmpl@xmpl.cmll,D!!")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "ww!h", "ww!h")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "Hello, how tare youexamplefghijlazzyog.klmnopquickexample@example.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpqckxmpl@xmpl.cmThyz@xmpl.cmTh tdy?")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "strTh!hpunctuat!oHellon,s", "strTh!hpnctt!Hlln,s")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "The quick brown AEEIOUaeHdo.elHlofox jumps over the lazyog.", "Th qck brwn Hd.lHlfx jmps vr th lzyg.")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "aaaaAAdEexample@aexample.comTheaDEEaaaaAAdDEEEaE!EEE!", "dxmpl@xmpl.cmThDdD!!")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "totokday?jklmnoprstuvwxyzzzzzzzzThe", "ttkdy?jklmnprstvwxyzzzzzzzzTh")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "wtoday?jklmnoprstuvwxHstr!caps.zyngcandllo,yzzzzzzzorld!", "wtdy?jklmnprstvwxHstr!cps.zyngcndll,yzzzzzzzrld!")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "wefghijklmnogpqrstuvwxyztare", "wfghjklmngpqrstvwxyztr")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "HelThe qThe quick brown strTh!hpunctuat!oHellon,ss over the lazy  dog.howuick brown foxy g.?", "HlTh qTh qck brwn strTh!hpnctt!Hlln,ss vr th lzy  dg.hwck brwn fxy g.?")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "caps.t!on,", "cps.t!n,")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "!h", "!h")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "Th!s 1s @", "Th!s 1s @")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "XbFTQMiAwt", "XbFTQMwt")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "MBSXaaaaBAAAABBdc", "MBSXBBBdc")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "eThe quicykare blazzyaoog.rown fe", "Th qcykr blzzyg.rwn f")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "Hello,worldd!iouq   hh  tare you today?", "Hll,wrldd!q   hh  tr y tdy?")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "Hello, h tarAEIOUaeHello worlaaaaAAdDEEEE!dd!iouqe you today?", "Hll, h trHll wrldD!dd!q y tdy?")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "today?og.h", "tdy?g.h")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "aaaaaAAAABBBCCdDEEEE!Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, and var!ous caps.", "BBBCCdD!Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "laovnerzyog.jyJiBLGfRsngandP", "lvnrzyg.jyJBLGfRsngndP")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "The quick brown AEEIayoubcd\n\n\n\nefghijklmnopqrstuvwxyzOUaeHdo.elHlofox jumps over the lazyog.", "Th qck brwn ybcd\n\n\n\nfghjklmnpqrstvwxyzHd.lHlfx jmps vr th lzyg.")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "tokday?jklmnoprstuvwxyzzztzzzzz", "tkdy?jklmnprstvwxyzzztzzzzz")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "xkfHeZTldAHexample@example.comello,EIOUaepHello wdd!iouq", "xkfHZTldHxmpl@xmpl.cmll,pHll wdd!q")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "xkfHeZTldAEIOUaeH", "xkfHZTldH")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "punt!on,", "pnt!n,")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "MBSXadHello,  hh  tare you today?og.hEEEE!ebBdc", "MBSXdHll,  hh  tr y tdy?g.h!bBdc")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "eHellHellodog. world!o,", "HllHlldg. wrld!,")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "The quiHellobrownck brown AEEIOUaeHelHlofox jumps over the lazyog.", "Th qHllbrwnck brwn HlHlfx jmps vr th lzyg.")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "xkfHeZTldAHexample@examllo,EIOUaepHello wdd!iouq", "xkfHZTldHxmpl@xmll,pHll wdd!q")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "Hexample@example.comello, how efge you totokdayzzzzzday?", "Hxmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "CpCOvCPPy", "CpCvCPPy")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "wefghijklmnopqrstuvwxyztareorldd!", "wfghjklmnpqrstvwxyztrrldd!")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "1a2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzzczzz", "12b3c4d56f7g8h910jklmnpqrstvwxyzzzczzz")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "The quick brown fox juamps odver aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!the lazy dog.h", "Th qck brwn fx jmps dvr dDHxmpl@xmpl.cmll,D!!th lzy dg.h")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "tokday?jklumnoprstuvwxyzzztzzzzz", "tkdy?jklmnprstvwxyzzztzzzzz")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "abcdHelloanThe,", "bcdHllnTh,")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "AEEIOUaeHdo.elHlofox", "Hd.lHlfx")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "aaaaAAAABBBCCCdddDElazzyaoog.EE!", "BBBCCCdddDlzzyg.!")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngandlazyE!EEE!", "dDHll wfghjklmnpqrstvwxyztrrldd!dDstr!ngndlzy!!")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "str!!ngstr!!ng", "str!!ngstr!!ng")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "AThe quiver the lazy dog.heiou", "Th qvr th lzy dg.h")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "lago.", "lg.")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and var!ous caps.", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vr!s cps.")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "worlefghijklmnopqrstuvwxyztareyoo", "wrlfghjklmnpqrstvwxyztry")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "watoday?jklmnoprstuvwxyzzzzzzzyoubcdorl", "wtdy?jklmnprstvwxyzzzzzzzybcdrl")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "Hello, how e you totokday?jklmnoprstuvwxyzzzzzzzzday?", "Hll, hw  y ttkdy?jklmnprstvwxyzzzzzzzzdy?")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "quiver", "qvr")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "t,!hoiHellon,ldd!liouq", "t,!hHlln,ldd!lq")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "txkfHeZTldAEIOUaeHare", "txkfHZTldHr")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "xXyjcYzZ", "xXyjcYzZ")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "taree", "tr")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "caayoubd", "cybd")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "Hello, how tare youexamplefghijlazzyog.klmnople.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpl.cmThyz@xmpl.cmTh tdy?")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "Th!s 1s @ str!ngl w!thg.? numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!thg.? nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and vaaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!r!ous caps.", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vdDHxmpl@xmpl.cmll,D!!r!s cps.")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "HelloanThe worldd!", "HllnTh wrldd!")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "aa@example.comTheaDEEaaaaAAdDEEEaE!EEE!", "@xmpl.cmThDdD!!")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "abcd\n\n\nc\novertfghijklmnopquickyz", "bcd\n\n\nc\nvrtfghjklmnpqckyz")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "watodayhow?jklmnoprstuvwxyzzzzzzzyoubcdorl", "wtdyhw?jklmnprstvwxyzzzzzzzybcdrl")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "pun!t!on,", "pn!t!n,")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and vaaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!r!ous .", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vdDHxmpl@xmpl.cmll,D!!r!s .")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "AEIxkfHeZldOUThe quick brown fox jumps over the lazy  dog.", "xkfHZldTh qck brwn fx jmps vr th lzy  dg.")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "cpunctuaTh!s 1s @ str!ng w!th numb3rs, punctuat,!oHellnumb3rs,on, and var!ous caps.t!on,aayoubd", "cpnctTh!s 1s @ str!ng w!th nmb3rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.t!n,ybd")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "The quick brown fox juamps odver a.comello,DEEEE!EEE!the lazy dog.h", "Th qck brwn fx jmps dvr .cmll,D!!th lzy dg.h")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "Heayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.xample@example.comello, how efge you totokdayzzzzzday?", "Hybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.xmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "The quick brown AEEIOUaeHdo.elHlofoxHelloanThe jumps over the lazyog.", "Th qck brwn Hd.lHlfxHllnTh jmps vr th lzyg.")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "abcd\np\n\nc\nefghijklmnopquickytoworld!day?jklmnoprstuvwxyzzzzzzzz", "bcd\np\n\nc\nfghjklmnpqckytwrld!dy?jklmnprstvwxyzzzzzzzz")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "efghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz", "fghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "tkokday?jklmnoprstuvwxyzzztzzzzz", "tkkdy?jklmnprstvwxyzzztzzzzz")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "worlefghijklmnopquickytoday?jklmnoprstuvwxzzzzdd!", "wrlfghjklmnpqckytdy?jklmnprstvwxzzzzdd!")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "jumqTheps", "jmqThps")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "worlaaaaAAd!dd!iouqe", "wrld!dd!q")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "Th!s 1s @ str!ngl w!.th numb3rs, punctuat!oHellon, aand var!ous caps.", "Th!s 1s @ str!ngl w!.th nmb3rs, pnctt!Hlln, nd vr!s cps.")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "punt!Hello wefghijklmnopqrstuvwxyztareorldd!,", "pnt!Hll wfghjklmnpqrstvwxyztrrldd!,")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "aand", "nd")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "The quick brocaayoubcdwn foxr jumps ovner the lazy  dog.", "Th qck brcybcdwn fxr jmps vnr th lzy  dg.")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "xkfHeZTldAHexample@XbFTQMiAwtexample.comello,EIOUaepHello", "xkfHZTldHxmpl@XbFTQMwtxmpl.cmll,pHll")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "lazzy", "lzzy")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "odverlazy", "dvrlzy")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "wMdE", "wMd")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "Hellobrowntare", "Hllbrwntr")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "Th!s 1s @ str!ngl w!.th numb3rs, punctuat!oHellon, aand var!ous caexample@example.comTheps.", "Th!s 1s @ str!ngl w!.th nmb3rs, pnctt!Hlln, nd vr!s cxmpl@xmpl.cmThps.")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "trstuvwxyzzztzzzzz", "trstvwxyzzztzzzzz")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "examplle@Th!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand var!ous caps.exameamplle@example.copm.com", "xmpll@Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cps.xmmpll@xmpl.cpm.cm")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "The quiHellobrownck brown AEEIOUaeHelHlofox jumps over the lazyAEIOUe", "Th qHllbrwnck brwn HlHlfx jmps vr th lzy")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "strTh!hpunctuat!oHel", "strTh!hpnctt!Hl")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "eTheaaaaAAAABBBnumb3rs,CCCdddDEw!!hEEE! quicykare blazzyaoog.rown fe", "ThBBBnmb3rs,CCCdddDw!!h! qcykr blzzyg.rwn f")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "Heayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand quivervar!ous caps.xample@example.comello, how efge you totokdayzzzzzday?", "Hybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd qvrvr!s cps.xmpl@xmpl.cmll, hw fg y ttkdyzzzzzdy?")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "jyJJiBLGfRP", "jyJJBLGfRP")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "The quick br ocaayoubcdwn foxr jumps ovner the lazy  dog.", "Th qck br cybcdwn fxr jmps vnr th lzy  dg.")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "aa@example.comTheaaDEEaaaaAThe quick brown fox juamps odver a.comello,DEEEE!EEE!the lazy dog.hAdDEEEaE!EEE!", "@xmpl.cmThDTh qck brwn fx jmps dvr .cmll,D!!th lzy dg.hdD!!")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "Hellodog. worstr!nld!", "Hlldg. wrstr!nld!")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @Th!s 1s @ str!ng w!th numb3rs, punctuat!oHellon, and var!ous caps. str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @Th!s 1s @ str!ng w!th nmb3rs, pnctt!Hlln, nd vr!s cps. str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "dHello,", "dHll,")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "aa@exampwlo,!hle.comTheaDEEaaaaAAdDEEEaE!EEE!", "@xmpwl,!hl.cmThDdD!!")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "jumpsexamplecaps.xample@example.comello,@example.comThe", "jmpsxmplcps.xmpl@xmpl.cmll,@xmpl.cmTh")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "p,unc,", "p,nc,")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "AEIOUThefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!e quick brown hfox  jumps over the lazy  dog.", "Thfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz! qck brwn hfx  jmps vr th lzy  dg.")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "lagoTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous caps.", "lgTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s cps.")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "br", "br")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "Hellodog. worstr!nltoday?og.hd!", "Hlldg. wrstr!nltdy?g.hd!")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "AEEIayoubc", "ybc")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "caaydoubd", "cydbd")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "dog.howuoverfosxick", "dg.hwvrfsxck")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "aaaaAAdDEEaaaaAHello wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngstr!ngandlaTh!s 1s @ str!ng  w!th numb3rs, punctuat!oHellon, and var!ous caps.zyandlazyE!EEE!", "dDHll wfghjklmnpqrstvwxyztrrldd!dDstr!ngstr!ngndlTh!s 1s @ str!ng  w!th nmb3rs, pnctt!Hlln, nd vr!s cps.zyndlzy!!")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "AEIOUaThe quick brown fox juamps odver aaaaAAdDEEaaaaHexample@example.comello,DEEEE!EEE!the lazy dog.heiou", "Th qck brwn fx jmps dvr dDHxmpl@xmpl.cmll,D!!th lzy dg.h")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "!!anThehwayoubcdorl", "!!nThhwybcdrl")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxy!zTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxy!zTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "lazHellod1a2b3c4d5e6f7g8h9i10Hello,og.zcaexample@example.comTheps.", "lzHlld12b3c4d56f7g8h910Hll,g.zcxmpl@xmpl.cmThps.")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "Th!s 1s @ str!ng w!th numb3rs, punctuat,!oHellon, an d var!ous caps.", "Th!s 1s @ str!ng w!th nmb3rs, pnctt,!Hlln, n d vr!s cps.")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "wdThe quick brown fox jumps over the  lazy dog.hd!iouq", "wdTh qck brwn fx jmps vr th  lzy dg.hd!q")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "thHello, how efghijklmnopqrstuvwxyztare you totokday?jklmnoprstuvwxyzzzzzzzzThe quick brown fox jumps over the lazy dog.hday?wefghijklmnopqrstuvwxyztareorldd!AdDEEEstr!ngstr!ngandlaTh!se", "thHll, hw fghjklmnpqrstvwxyztr y ttkdy?jklmnprstvwxyzzzzzzzzTh qck brwn fx jmps vr th lzy dg.hdy?wfghjklmnpqrstvwxyztrrldd!dDstr!ngstr!ngndlTh!s")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "hHellodog.ow", "hHlldg.w")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "caps.exameamplle@example.copm.com", "cps.xmmpll@xmpl.cpm.cm")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "AEIxkfHeZldOUThe quick bzy  dog.", "xkfHZldTh qck bzy  dg.")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "wlazzyayoubcdorl", "wlzzyybcdrl")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "The quick brown foHello, how tare you today?x jumps over txXyYzZhe lazy dog.h", "Th qck brwn fHll, hw tr y tdy?x jmps vr txXyYzZh lzy dg.h")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "caps.zyandlazyE!EEE!", "cps.zyndlzy!!")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "efgxkfHeZTldAEIOUaeHellohijklmnopqrustuvwxyz", "fgxkfHZTldHllhjklmnpqrstvwxyz")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "jyJHellobrown world!iBLGfRP", "jyJHllbrwn wrld!BLGfRP")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "Tver the  lazy dog.h", "Tvr th  lzy dg.h")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "AEIOUThefghijklmnopquickytoday?jklmnoprstuvwxyzzzzzzzz!e", "Thfghjklmnpqckytdy?jklmnprstvwxyzzzzzzzz!")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "foxx", "fxx")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "The quick br ocaayoubcdwn foxr jukmps ovner the lazy  dog.", "Th qck br cybcdwn fxr jkmps vnr th lzy  dg.")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "AThe", "Th")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "AEIOUae", "")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "quiefghijklmnopquick", "qfghjklmnpqck")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "caps.exameamplAEIOUaele@example.copm.com", "cps.xmmpll@xmpl.cpm.cm")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "jumpseThe", "jmpsTh")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "lagoTh!s 1s @ str!ngl w!th numb3rs,wdd!iouq", "lgTh!s 1s @ str!ngl w!th nmb3rs,wdd!q")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "xkflazyog.ddHld", "xkflzyg.ddHld")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "quiefghijkulmnopquick", "qfghjklmnpqck")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "dHello,  hh  taare you today?og.h", "dHll,  hh  tr y tdy?g.h")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "examplle@examexamplle@exampaa@exampwlo,!hle.comTheaDEEaaaaAAdDEEEaE!EEE!le.copm.com", "xmpll@xmxmpll@xmp@xmpwl,!hl.cmThDdD!!l.cpm.cm")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "dog.hAdDEEEaE!EEE!", "dg.hdD!!")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "Th!s 1s @ str!ngl w!th numb3jaaaaAAAABBBCCCdddDEEEE!oveHello,dog.Hellon, and var!ojyJHellobrown world!iBLGfRPus caps.", "Th!s 1s @ str!ngl w!th nmb3jBBBCCCdddD!vHll,dg.Hlln, nd vr!jyJHllbrwn wrld!BLGfRPs cps.")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "aaaaAAAxkfHeZTldAHexample@example.comello,EIOUaepHelloABBBCCdDEEEE!", "xkfHZTldHxmpl@xmpl.cmll,pHllBBBCCdD!")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "HellTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aanvar!ous.o,", "HllTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nvr!s.,")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "worlefghijklmnopqrstuvwxyzt", "wrlfghjklmnpqrstvwxyzt")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "jummps", "jmmps")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "quiefghijkulmnAEIOUaeiojyJiBLRGfRPopqpuick", "qfghjklmnjyJBLRGfRPpqpck")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxy!zTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aar!ous caps.ps.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxy!zTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, r!s cps.ps.")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "pun!t!onworld!iBLGfRPus,", "pn!t!nwrld!BLGfRPs,")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "youexamplefghijlazzyog.klmnopquickexample@example.comTheyze@example.comThe", "yxmplfghjlzzyg.klmnpqckxmpl@xmpl.cmThyz@xmpl.cmTh")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "HHe", "HH")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "caps.ps.", "cps.ps.")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "aaexamDEEE!", "xmD!")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "aaaaAAAABBBnumb3t,!hoiHellon,ldd!liouqrs,CCCdddDEEEE!", "BBBnmb3t,!hHlln,ldd!lqrs,CCCdddD!")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "foHello,worlaaaaAAdDEEEE!dd!iouq", "fHll,wrldD!dd!q")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "Th!s 1s @ str!ngl w!thg.? numb3rs, puncotuat!oHellon, and var!ous caayoubcd\n\n\n\nefghijklmnopqrstuvwxyzTh!s 1s @ str!ngl w!th numb3rs, punctuat!oHellon, aand vawr!ous caps.ps.1a2b34c4d5e6f7g8h9i10Hello,", "Th!s 1s @ str!ngl w!thg.? nmb3rs, pnctt!Hlln, nd vr!s cybcd\n\n\n\nfghjklmnpqrstvwxyzTh!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vwr!s cps.ps.12b34c4d56f7g8h910Hll,")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "lworldd!azzyog.", "lwrldd!zzyg.")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "Hello, how tare youexamplefghijlazzyog.klmnopquickexamplle@example.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpqckxmpll@xmpl.cmThyz@xmpl.cmTh tdy?")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "!!anThcehwayoubcdorl", "!!nThchwybcdrl")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "todTh!s 1s @ str!ng at,!jyJJiBLGfRPoHellon, and var!ous caps.ay?og.h", "tdTh!s 1s @ str!ng t,!jyJJBLGfRPHlln, nd vr!s cps.y?g.h")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "Hello, how tare youexamplefghijlazzyog.klmnopayoubcd\n\n\n\nefghijklmnopqrstuvwxyzle.comTheyze@example.comThe today?", "Hll, hw tr yxmplfghjlzzyg.klmnpybcd\n\n\n\nfghjklmnpqrstvwxyzl.cmThyz@xmpl.cmTh tdy?")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "1xkfHeZTldAEIOUaeHelloa2b3c4d5e6f7g8h9i10jklmnopqrstuvwxyzzz", "1xkfHZTldHll2b3c4d56f7g8h910jklmnpqrstvwxyzzz")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "w", "w")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "aaaaAAdDEEaaaaHEexample@example.comello,DEEEE!EEE!", "dDHxmpl@xmpl.cmll,D!!")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "cpunctuaTh!s", "cpnctTh!s")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "strtokday?jklmnoprstuvwxyzzztzzzzz!ng", "strtkdy?jklmnprstvwxyzzztzzzzz!ng")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "Th!s 1s @ str!ngl w!th numb3rs, puncotuat!oHellon, and var!ous cappun!t!onworld!iBLGfRPus,s.", "Th!s 1s @ str!ngl w!th nmb3rs, pnctt!Hlln, nd vr!s cppn!t!nwrld!BLGfRPs,s.")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "caps.worlefghijklmnopqrstuvwxyztareyoot!on,", "cps.wrlfghjklmnpqrstvwxyztryt!n,")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "The quick tbrown AEEIayoubcd\n\n\n\nefghijklmnopqrstuvwxyzOUaeHdo.elHlofox jumps over the lazyog.", "Th qck tbrwn ybcd\n\n\n\nfghjklmnpqrstvwxyzHd.lHlfx jmps vr th lzyg.")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "hHello,", "hHll,")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "jaaaaAAAAeBBBCCtoday?og.hCg.", "jBBBCCtdy?g.hCg.")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "Th!s 1s @ str!ng w!th numb3Hello, how e you totokday?jklmnoprstuvwxyzzzzzzzzday?rs, punctuat,!oHellnumb3rs,on, and var!ous caps.", "Th!s 1s @ str!ng w!th nmb3Hll, hw  y ttkdy?jklmnprstvwxyzzzzzzzzdy?rs, pnctt,!Hllnmb3rs,n, nd vr!s cps.")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "The quick brown ox jumps over the  lazy dog.h", "Th qck brwn x jmps vr th  lzy dg.h")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "tokday?jkxkfHeZTldAEIOUaeHlmnoprstuvxwxyzzzzzzzz", "tkdy?jkxkfHZTldHlmnprstvxwxyzzzzzzzz")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "gefghredog.hday?", "gfghrdg.hdy?")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "aaaaAAAAABBBCCCdddDElazzyaoog.EE!", "BBBCCCdddDlzzyg.!")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "Hello,  hh  tare you tod?", "Hll,  hh  tr y td?")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "dog.hoAEIOUaeHello worlaaaaAAdDEEEE!dd!iouqwuick", "dg.hHll wrldD!dd!qwck")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "str!ngctuat,!oHellon,", "str!ngctt,!Hlln,")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "xXyjcYzZwntare", "xXyjcYzZwntr")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "The qexamplle@example.comuick brown foxw!!hy g", "Th qxmpll@xmpl.cmck brwn fxw!!hy g")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "eThe", "Th")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "caps.efghijklmnTh!szy", "cps.fghjklmnTh!szy")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "aaexamDEE!", "xmD!")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "trstuvwxHello world!yzzztzzzzz", "trstvwxHll wrld!yzzztzzzzz")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "w!hthAEEIOUaeHelHlo", "w!hthHlHl")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "qexamplle@example.comuick", "qxmpll@xmpl.cmck")
    puts "ok 1002 HEP_OK_TOKEN"
  end
end
