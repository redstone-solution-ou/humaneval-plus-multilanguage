require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, string, expected)
    got = strlen(string)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "", 0)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "x", 1)
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "asdasnakj", 9)
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "Hello, World!", 13)
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "12345", 5)
    puts "ok 4 HEP_OK_TOKEN"
    check(5, " ", 1)
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "This is a long string that has many characters in it", 52)
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "abcdefghijklmnopqrstuvwxyz", 26)
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "Testing testing 123", 19)
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "The quick brown fox jumps over the lazy dog", 43)
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "one\ntwo\nthree\nfour\nfive", 23)
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "1234567890", 10)
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "This string has a \n newline character", 37)
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "one\ntwo\nthree\nf\nfoive", 21)
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "The quick brown fox jumps overq the lazy dog", 44)
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "abcdefgjklmnopqrstuvwxyz", 24)
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "three\nfour\nfive", 15)
    puts "ok 16 HEP_OK_TOKEN"
    check(17, " This striThis is a long string that has many characters in itng has a \n newline character", 90)
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "The quick brown fox jumps over the lazy This striThis is a long string that has many characters in itng has a \n newline character dog", 133)
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "1234 This striThis is a long string that has many characters in itng has a \n newline character5", 95)
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "The quick brown fox jumps over the lazy This striThis is aaracter dog", 69)
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "one\ntwot\nthree\nfour\nfive", 24)
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "11234567890", 11)
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "one\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive", 76)
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "The quick brown f ox jumps over the lazy dog", 44)
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "122345", 6)
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "Testing testingone\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive 123", 95)
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "one\ntwot\nthrThis is a long string thtat has many characters in itee\nfour\nfive", 77)
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "123345", 6)
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog", 69)
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "GNDKQyadEb", 10)
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "Hello, Woorld!", 14)
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "of\nfoive", 8)
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "The quick brown fox jumps overq theHello, World! lazy dog", 57)
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "M", 1)
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "NEvG", 4)
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "Hello, Woorlod!", 15)
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "thrieeThe quick brown fox jumps overq the lazy dog\nfour\nfive", 60)
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "one\ntwot\nthree\nfour\nfiv", 23)
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "abcdefghijklmnopq1234 This striThis is a long string that has many characters in itng has a \n newline character5rstuvwxyz", 121)
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "Hello, Woo12345rld!", 19)
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "one\ntwot This striThis is a long streing that has many characters in itng has a \n newline character\nthree\nfour\nfive", 115)
    puts "ok 41 HEP_OK_TOKEN"
    check(42, " This striThis is a long string that has many characters in itng has a \n neawline character", 91)
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "1223545", 7)
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "one\ntwota\nthrThis is a long string that has many characters in itee\nfour\nfive", 77)
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "The quick brzown fox jumps over the leazy Thisis is aaracter dog", 64)
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "1234 This sitriThis is a long string that has many characters in itng has a \n newline character5", 96)
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "TestiTng testing 123", 20)
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "GNDThis string has a \n newline characterdEb", 43)
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "The quick brzown fox sjumps over the leazy Thisis is aaracter dog", 65)
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "G1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKQyadEb", 106)
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "The quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dog", 113)
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "G1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dogQyadEb", 219)
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "oef\nffoive", 10)
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "one\ntwot\nthrThis is a long string that has many characters in itee\nfoour\nfive", 77)
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "of\nfoivfe", 9)
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "Testing te stingone\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfive 123", 96)
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "Hello, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazby Thisthree\nfour\nfiveracter dogQyadEborlod!", 235)
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "Hello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld!", 88)
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "Hello, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quick brown fox jumps over theThe quick by Thisthree\nfour\nfiveracter dogQyadEborlod!", 197)
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "off\nfoiivfe", 11)
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "912345667890", 12)
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "abcdefgjklmnopqrstuvwxyzive", 27)
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "The quick brown fox jumps over the lazy This striThis is aaracter dogM", 70)
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "Hello, WoG1234 This sitriThis is a long string that has many characters in itng h as a \n newline character5NDKThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazby Thisthree\nfour\nfiveracter dogQyadEborlod!", 236)
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "The quick brown f ox jumps over the lazyg", 41)
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "one\ntwot\nthrThis is a long string that has  many characters in itee\nfour\nfive", 77)
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "one\n\ntwot\nthrThis is a long string that has many characters in itee\nfoour\nfive", 78)
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "thrieeThe quick brown f ox jumps over the lazy dogThe quick brown fox jumps overq the lazy dog\nfour\nfive", 104)
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "G1The quick brown f ox jumps over the lazy dog234  has a \n newline character5NDKQyadEb", 86)
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "TheHello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld! quick broThis string Thas a \n newline characterwn fox jumps over the lazy Thisthree\nfour\nfiveracter dog", 195)
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "off\nfoivife", 11)
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "three\nefour\noff\nfoiivfe", 23)
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "Test1iTng testing 123", 21)
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "one\ntwota\nthrThis is a long string that has many chone\ntwot\nthrThis is a long string that has  many characters in itee\nfour\nfivearacters in itee\nfour\nfive", 154)
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "TheHello,The quick brown fox jumps over the lazy Thisthree\nfour\nfiveracter dog Woo12345rld! quick broThis string Thas a \n newline characterwn fox jumps over theone\ntwota\nthrThis is a long string that has many characters in itee\nfour\nfive dog", 241)
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "thrieeThe quick brown f ox jumps over the lazy dogThe quick brown fox jumps overq the lazy dog\nfour\nfive ", 105)
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "oene", 4)
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "off\nabcdefgjklmnopqrstuvwxyzfoivife", 35)
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "The quick brown f ox jumps over the lazy", 40)
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "abcdefghijklTest1iTng testing 123mnopq1234 This striThis is a long string that has many characters in itnghas a \n newline character5rstuvwxyz", 141)
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "abcdeflghijklmnopqrstuvwxyz", 27)
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "1o, Woorld!890", 14)
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "12333345", 8)
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "1122345", 7)
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "one\ntwota\nthrThis is a long string that has many characters ien itee\nfour\nfive", 78)
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "Hello, W123345orld!", 19)
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "one\ntwo\nthrfoive", 16)
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "one\ntwot\nthrThis is a long string that has  many characterns in itee\nfour\nfive", 78)
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "one\ntwotaa\nthrThis is a long string that has many characters ien itee\n1234 This sitriThis is a long string that has many characters in itng has a \n newline character5four\nfive", 175)
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "The quick brzown fox sjumps over the leazy Thisis is aaThe quick brown fox jumps overq theHello, World! lazy dogracter dog", 122)
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "MThe quick brown fox jumps over the lazy This striThis is aaracter dogM", 71)
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "The quick brzown fox jumps over the leazy Thisis is aaracter Hello, Woorld!dog", 78)
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "1234 This sitriThis is a long string that has many character12345s in itng has a \n newline character5", 101)
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "1234 This sitriThis is a long string that has many characters in itng has a \n neThe quick brown f ox jumps over the lazygwline character5", 137)
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "912345667890The quick brown fox jumps over the lazy This striThis is aaracter dogM", 82)
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "Hellone\ntwot\nthree\nfour\nfivo, WoG1234 This sitriThis is a long string that has many characters in itng has a \n newline character5NDKThe quirck brown fox jumps over theThe quick by Thisthree\nfour\nfiveracter dogQyadEborlod!", 221)
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "The quick brown fox11234567890 jumps over the lazy This striThis is aaracter dog", 80)
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "one\ntwota\nthrThis is a long string that has many characters iThe quick bis striThis is aaracter dogMen itee\nfour\nfive", 117)
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "The quick brown fox jumps over theThe quick brown fox jxumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dog", 114)
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "one\ntwot\nthrThis is a long string that has many characters in itee\nfour\nfiveabcdefghijklmnopqrstuvwxyz", 102)
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "Testing te stingone\ntwot\nthrThis is a long strinThe quick brown fox jumps over theThe quick brown fox jumps overq the lazy dog lazy Thisthree\nfour\nfiveracter dogg that has many characters in itee\nfour\nfive 123", 209)
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "  ", 2)
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "\t", 1)
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "\n", 1)
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "\r", 1)
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 26)
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "This is a sample string to test the function", 44)
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "The Quick Brown Fox Jumps Over The Lazy Dog", 43)
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t", 35)
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "          ", 10)
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "   \n\n   ", 8)
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "Quick", 5)
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "   ", 3)
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "           ", 11)
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 37)
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "      ", 6)
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "w1th", 4)
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "Th!", 3)
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "   \n\n 1s  ", 10)
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "Jumps", 5)
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "Fox", 3)
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "1t", 2)
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "    This is a sample string to test the function          ", 58)
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "Th!s 1s 4 str1ng wtest5ymb0ls !n 1t", 35)
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "    This is a sampleto string to test the function          ", 60)
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "Qukick", 6)
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "    \t ", 6)
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "            ", 12)
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "   \n\n  string", 13)
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "Tish!", 5)
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n", 36)
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "ps", 2)
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "a", 1)
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "Dog", 3)
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "Tish!           ", 16)
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "4", 1)
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "is", 2)
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "Jummtops", 8)
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "!n", 2)
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "Tish!           4", 17)
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "yLazy", 5)
    puts "ok 141 HEP_OK_TOKEN"
    check(142, " \u{e3}          \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 38)
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "LqNCZA", 6)
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "Over", 4)
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "hyNcJH", 6)
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "QFoxukick", 9)
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "Fo    This is a sampleto string to test the function  n        x", 64)
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "!nn", 3)
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "\t\t", 2)
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "whyNcJH1th", 10)
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "TheTe", 5)
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "    This is a sampl           eto string to test the func tion          ", 72)
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "     \u{e3}          \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  ", 44)
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "QFoQxukick", 10)
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "tn", 2)
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "Th!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\n", 44)
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "iw1th", 5)
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "x      ", 7)
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "D\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}4\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}gog", 31)
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "    This is a sample    \n\n 1s  string to test the functoion          ", 69)
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "isJumps", 7)
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "function", 8)
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "func", 4)
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "D\u{eb}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}4\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{ff}\u{e7}gog", 30)
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "sampl", 5)
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "funcc", 5)
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "Lazy", 4)
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "Th!s 1s 4 str1ng wtest5ymb40ls !n 1t\n", 37)
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "n", 1)
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "Doo", 3)
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "aOver", 5)
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "Th!s 1s 4 str1ng wtest5ymb0lse !n 1t\n", 37)
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "D\u{eb}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{f5}\u{e4}\u{eb}\u{ef}\u{ff}\u{e7}gog", 16)
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "str1ng", 6)
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "    This is a sampl            eto string to test the func Theon          ", 74)
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "Tish!           4!n", 19)
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "Th!s40ls !n 1t\n", 15)
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "cQukick", 7)
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "   \n\n     ", 10)
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "QuaOverick", 10)
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "Te", 2)
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "QFoxuk", 6)
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "Jum5ymb0lsmtops", 15)
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "Th!s40ls", 8)
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "   \n\n  1s  ", 11)
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "funnc", 5)
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "eto", 3)
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "    This is a sample string to test the function  i        ", 59)
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "sample", 6)
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "        functoion   ", 20)
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "     \u{e3}         \u{f4} \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  ", 45)
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "Tetn", 4)
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "mThfGqorZJum5ymb0lsmtops", 24)
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "   \n\nwtest5ymb40ls    ", 22)
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "    This is a sample strinisg to test the function          ", 60)
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "   \nhyNcJH\n  string", 19)
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "str1ngsampl", 11)
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "       ", 7)
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "   \n\nwwtest5ymb40ls    ", 23)
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "iwTish!1th", 10)
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "test", 4)
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "TTetn", 5)
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "    ", 4)
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "   \n\nwwtes            ls    ", 28)
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyicky", 40)
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "ver", 3)
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "    4\n\n  1s  ", 13)
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "    This is a sample TTetnstrinisg to test the function           ", 66)
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "This is a sample string    This is a sampl            eto string to test the func Theon           to test the function", 118)
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "tn \u{e3}          \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 40)
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "Tish!          4", 16)
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "strin", 5)
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{e8}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 27)
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string", 80)
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "funthec", 7)
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "  Tish!           4!n \n\n  1s  ", 30)
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "funtThis is a sample string    This is a sampl            eto string to test the func Theon           to test the functionhec", 125)
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "        ", 8)
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "Th!s1s 1s 4 str1ng w1th 5ymb0ls !n 1t", 37)
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "   \n\nBrown", 10)
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "   \n\n wwtest5ymb40ls    ", 24)
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "iis", 3)
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "                \u{e3}           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{f6}\u{fc}\u{ff}\u{e7}   ", 41)
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "astr1ngsampl", 12)
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "QQFoxuk", 7)
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "functoion", 9)
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "   \nTetn\nBrown", 14)
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "Th!s40ls !n 1t   \n\n wwtest5ymb40ls    \n", 39)
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "nFo", 3)
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "The QuiisJumpsck Brown Fox Jg", 29)
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "Th!s 1s 4 stTheTer1ng wtest5ymb0lse !n 1t\n", 42)
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "Jum5ymb0lsmfunction", 19)
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "iiis", 4)
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "        funthec    ", 19)
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "hyNcJ", 5)
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "TTh!s40lsh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n", 45)
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "    This is a sample string to tea  ", 36)
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "fufncc", 6)
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "p1ss", 4)
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "wiw1th", 6)
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "44", 2)
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "eeTe", 4)
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 47)
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "Lazyy", 5)
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "This is a sample string    This is a sampl            eto string to test the func Theon       to test the function", 114)
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "RLkion", 6)
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "stricQukickn", 12)
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "funtht", 6)
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "TheyLazyTe", 10)
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string4", 81)
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "i        s", 10)
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "etoo", 4)
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "Th!s 1s 4 str1ng wtest5ymb40ls s!n 1t\n", 38)
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "FoFxuk", 6)
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "The Quick Brown Fox Jumpe Lazy Dog", 34)
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "4!n", 3)
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "QuiisJumpsck", 12)
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "This is a sample string    This is a sampl            eto string to LqNCZAtest the func Theon           to test the function", 124)
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "         ", 9)
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "!", 1)
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "TT", 2)
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "mThftGqorZJum5ymb0lsmtops", 25)
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "wwtes", 5)
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "Tis          ", 13)
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "wtest5ymb40ls", 13)
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "    This is a sample strintg to test the function          ", 59)
    puts "ok 266 HEP_OK_TOKEN"
    check(267, " \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  \n\nwtest5ymb40ls    ", 58)
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "QFoxukcick", 10)
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "Tis", 3)
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "fux      ncc", 12)
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "fux", 3)
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "YJvcL", 5)
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "Qck", 3)
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "TTh!s40lsh!s 1s 4 str1nb0lse !n 1t\n", 35)
    puts "ok 274 HEP_OK_TOKEN"
    check(275, " Th!s  \n\n 1s  ", 14)
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "    This is a sampl          tothe func tion          ", 54)
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "nn", 2)
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "sTh!s4strinisg05ymb0lsls", 24)
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "  Th!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\n", 46)
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "whyNcJH1thfunnc", 15)
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "why1NcJH1th", 11)
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "iisTe", 5)
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "Th!s40ls !n 1This is a sample string    This is a sampl            eto string to LqNCZAtest the func Theon           to test the functi           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}nt\n", 175)
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "stcricQukDogickn", 16)
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "why1N    This is a sampleto string to test the function          cJH1th", 71)
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "ssps", 4)
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "Th    This is a sample TTetnstrinisg to test the function           !s40ls !n 1t\n", 81)
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "    This irs a sample string to tea  ", 37)
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "fuwhy1N    This is a sampleto string to test the function          cJH1th", 73)
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "   \n\nwwtes            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 64)
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "hy", 2)
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "strinisg", 8)
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "           fux", 14)
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "ii\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{e8}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 29)
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  strin", 79)
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "why1N", 5)
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyicky", 52)
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "   \nhy    This is a sample strinisg to test othe fuunction          NcJH\n  string4", 82)
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "!s40ls", 6)
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "This is a sample string    This is a sampl            eto string to test thLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickythe function", 139)
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "Theon", 5)
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "t1t", 3)
    puts "ok 302 HEP_OK_TOKEN"
    check(303, " cJH1th1s 4         funthec    ls !nsampleto 1t\n", 48)
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "Th!s 1s 4 stsr1ng wtest5ymb0ls !n 1t\n", 37)
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}", 16)
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "       This is a sample string to test the function          1s  ", 65)
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "whyLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickytothe  \t H1th", 68)
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "wwwtes", 6)
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickythe", 28)
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "   \n\nBro   \n\n 1s  n", 19)
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "    This is a sample TTetnstrinisg tiiiso test the function           ", 70)
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "\n\n", 2)
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "Tishstrintg4", 12)
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "why1N    This is a sampleto string to test e function          cJH1th", 69)
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "sThe Quick Brown Fox Jumps Over The Lazy DogtcricQukDogickn", 59)
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "    This is a sample sttotherintg to test the function          ", 64)
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "to", 2)
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "tt1t", 4)
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "RL   \n\n  1s  kion", 17)
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "LqNCZAtest", 10)
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "ps1ss", 5)
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "nF", 2)
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "wwhyNcJH1thfunnchy1N", 20)
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{f6}\u{fc}\u{ff}\u{e7}", 10)
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "sJummtops", 9)
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "   \n\nwwtens            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 65)
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "   \u{e3} \t ", 7)
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "fuunction", 9)
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "\n\nfunc", 6)
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "wtest5ymb0lse", 13)
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "QQFoTTxuk", 9)
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "sQuiisJsumpsck", 14)
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "Brown", 5)
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "FMc", 3)
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "p1sBrown", 8)
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "TlTh!s40lsh!s", 13)
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "This is a sample string    This is a sampl            eto string to test thLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  Bro1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickythe function", 142)
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "i        s   ", 13)
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "    This is a sample sttotherintg to test the funcstricQukickntion          ", 76)
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "  LqNCZAtest", 12)
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "hyisJumpsJ", 10)
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "   \nhyN cJH\n  string", 20)
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "OvhyNcJer", 9)
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "othe", 4)
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}QFoxukcky", 18)
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}iisTe\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}", 21)
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "fuuni        sction", 19)
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "fuon", 4)
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "stgrsr1ng", 9)
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "Ove    This is a sample    \n\n 1s  string to test the functoion          r", 73)
    puts "ok 350 HEP_OK_TOKEN"
    check(351, " Tsh!s   \n\n 1s  ", 16)
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "Jum5ymbops", 10)
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "The", 3)
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "whyLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickytothe  \t H1th", 67)
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "tiiiiso", 7)
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "pFomThfGqorZJum5ymb0lsmtopss", 28)
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "LqqNCZA", 7)
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "ncc", 3)
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "Tishstrintgi        s4", 22)
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "!ncnncc", 7)
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "string", 6)
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "   \n   \n\nBrownrown", 18)
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "4n", 2)
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "B        functoion   rown", 25)
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "vemThfGqorZJum5ymb0lsmtopsr", 27)
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "Th!s40ls !n 1This is a sample string    This is a samplt1t            eto string to LqNCZAtest the func Theon           to test the functi           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}nt\n", 178)
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 36)
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "Th    This is a sample TTetnstrinisg Jumpeto test the function           !s40ls !n 1t\n", 86)
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "Ove", 3)
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "FoF1Thisxuk", 11)
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "   \n\nwwtes            ls    Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 65)
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "B", 1)
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "\n\nfnunc", 7)
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "sns", 3)
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "wiw1thstricQukickn", 18)
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "  ring to tea  ", 15)
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "DogtcricQukDogickn", 18)
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "D\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}4\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}p1ss\u{e2}\u{ea}\u{ee}\u{f4}cJH1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}gog", 41)
    puts "ok 378 HEP_OK_TOKEN"
    check(379, " Th!s   \n\n 1s  ", 15)
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "  Th!s 1s 4 str1ng wtest5nymb0ls !nsampleto 1t\n", 47)
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "Do", 2)
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "   \n\n  striing", 14)
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "Th!s 1s 4 stsr1ng wtest5ymb0TTh!s40lsh!sls !n 1t\n", 49)
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "striing", 7)
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "wteb40ls", 8)
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "fJumpeuon", 9)
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "hyNycJ", 6)
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "mThfGeeTeqorZJum5ymb0lsmtops", 28)
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "cJH1th", 6)
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "TTh!s40lsh!s", 12)
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "nfuntThis is a sample string    This is a sampl            eto string to test the func Theon           to test the functionheccc", 128)
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "fnunnc", 6)
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "                \u{e3}           ", 28)
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "whyLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}", 19)
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "\u{f4}", 1)
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "LaazLyy", 7)
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "psx       ", 10)
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "stgrsr1ngLqNCZAtest", 19)
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "This is a sample string    This is a sampl            eto string to test thLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}h\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  Bro1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxwtest5ymb0lseukyickythe function", 156)
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "This is a sample string    This is a sampl            eto string to LqNCZAtmThfGeeTeqorZJum5ymb0lsmtopsest the func Theon           to test the function", 152)
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "Foxx", 4)
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyicky", 25)
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "The Quick Br owsttotherintgn Fox Jumpe Lazy og", 46)
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "og", 2)
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "str1ngsampaOverl", 16)
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "Fo stgrsr1ng   This is aTh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n sampleto string to test the function  n        x", 110)
    puts "ok 406 HEP_OK_TOKEN"
    check(407, " \u{e3}          \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}\u{fc}\u{ff}\u{e7}", 64)
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "This", 4)
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "    This is a sampl           eto string to test thes func tion          ", 73)
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "funthstr1ng", 11)
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "tet", 3)
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "whyNcJH1c", 9)
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "    This is a sample strinisg to test the functiostgrsr1ngLqNCZAtestn          ", 79)
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "    This is a sample    \n\n 1s  string to te   ", 46)
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "x  cJH1th1s 4         funthec    ls !nsampleto 1t\n     ", 55)
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "hTheTe", 6)
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "funaTh!s", 8)
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "   \nhy    This is a sample strinisg to test the fuunction          NcJH\n  string4cJH1Jth", 88)
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "BB", 2)
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "why1N  p  This is a sampleto string to test the function          cJH1th", 72)
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "mThftGqorZJum5ymb0lsmtstricQukicknops", 37)
    puts "ok 421 HEP_OK_TOKEN"
    check(422, " \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!!1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  \n\nwtest5ymb40ls    ", 59)
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "   \n\nRL 1s  ", 12)
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "Th!s 1s RL4 str1ng wtest5ymb0l !n 1t\n", 37)
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "str1nb0lse", 10)
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "   \nhy    This  is a sample strinisg to test the fuunction          NcJH\n  string4cJH1Jth", 89)
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "nfuntThis", 9)
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "samplt1t", 8)
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "wiw1s1th", 8)
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "  Th!s 1s 4 st1r1ng wtest5nymb0ls !nsampleto 1t\n", 48)
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "nfuntThis        ", 17)
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "Tish!  TTh!s40lsh!s 1s 4 str1ng wtest5ymb0lse !n 1t\n         ", 61)
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "Tish!          This is a sample string    This is a sampl   unction4", 68)
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "p", 1)
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "Th!s 1s str1ng wtest5ymb0ls !n 1t\n", 34)
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "FMcc", 4)
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "BBo", 3)
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "f\n\nfnunc", 8)
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoyQxukyickythe", 29)
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "functionheccc", 13)
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "Th!s40ls !n 1This is a sample string    This is a samplt1t            etto string to LqNCZAtest the func Theon           to test the functi           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}nt\n", 179)
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "Bro", 3)
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "JTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunction", 63)
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukDogickn", 60)
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "sTh!s4strinisg05ymb0lslTs", 25)
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "puobAuk", 7)
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "Juom5ymbops", 11)
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}QFoxxukcky", 19)
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "whyNcJH1funnc", 13)
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "Th", 2)
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "Jg", 2)
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "thLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}", 18)
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "fuwhy1N", 7)
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "fuuni", 5)
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "Bro1s", 5)
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "\r\r", 2)
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "why1N  p  This is a samplefunction          cJH1th", 50)
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "QQFoTfuuniTxuk", 14)
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "     o test the function1s  ", 28)
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "QFoxucick", 9)
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f1}\u{f6}\u{fc}\u{ff}\u{e7}", 37)
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "fnuncc", 6)
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "Th!s 1s 4 sTtTheTer1ng wtest5ymb0lse !n 1t\nJum5ymb0lsmfunction", 62)
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "Ths !n\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoyQxukyickythe 1t\n", 39)
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "p1s4Bnrown", 10)
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "   \n\n  ", 7)
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "k", 1)
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "etfuntThisoo", 12)
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}\u{fc}\u{ff}\u{e7}", 52)
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "La\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickThs !n\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoyQxukyickythe 1t\ny", 78)
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "hy\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}\u{fc}\u{ff}\u{e7}", 54)
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "Tish!whyNcJH1th          4", 26)
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "Th    This iTh!s 1s RL4 str1ng wtest5ymb0l !n 1t\ns a sample TTetnstrinisg Jumpet   \n\nwtest5ymb40ls    t\n", 104)
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "Tish!whyNcJH1whyLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickytothe  \t H1th  4", 83)
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "wDohycJHt", 9)
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "TtTetn", 6)
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "isJuis", 6)
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "Th!s1s", 6)
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "   s is a sample    \n\n 1s  string to te   ", 42)
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "wiiw1th", 7)
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "OvOe", 4)
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "sJTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunctionJummtop    This is a sample sttotherintg to test the function      QuaOverick     s", 147)
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "La\u{e0}a\u{e8}\u{ec}\u{f2}\u{f9}!nn\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}", 20)
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukDogickn      4!n \n\n  1s  ", 90)
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "!nirs", 5)
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "sJTh!s 1s 4 str1ng wtest5ymb0ls !nsampleto 1t\num5ymb0lsmfunctionJummtop    This is a sample sttotherintg to test           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QuaOverick     s", 165)
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTstgrsr1ng\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 43)
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "Tsh!s", 5)
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}is\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}\u{fc}\u{ff}\u{e7}", 54)
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "i       s   ", 12)
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttcricQukickn      4!n \n\n  1s  ", 87)
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "RL4", 3)
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "st1r1ng", 7)
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "sTtTheTer1stgrsr1ngLqNCZAtestng", 31)
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "zPyWTI", 6)
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "aTh!s", 5)
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "Fow1thF1Thisxuk", 15)
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "saTh!s40lsmplt1t", 16)
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "     nFo   ", 11)
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "t1", 2)
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "    This is a sample sttotherintg t\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{f6}\u{fc}\u{ff}\u{e7}o test the funcstricQukickntion          ", 86)
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "   \n\nwwtes        t    ls    Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 66)
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "string4cJH1Jth", 14)
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "     This is a sampl          tothe func tion          ", 55)
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "BBro", 4)
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "nnnp1ss", 7)
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "BBBo", 4)
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "The QuiisJumpsck Brown Fox JgLa\u{e0}a\u{e8}\u{ec}\u{f2}\u{f9}!nn\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}", 49)
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "wtest5ymb0lscQukiwhyLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickytothe  \t H1thkn", 87)
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "TBrownrown", 10)
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "vemThfGqorZJum5ymb0lsmtstgrsr1ngLqNCZAtestpsr", 45)
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "   \nhy    This is a sample strinisg to ttest the fuunction          NcJH\n  string", 81)
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "wtest5nymb0ls", 13)
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "whyNcJH1thFox", 13)
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "1This", 5)
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "x  cJH1th1s 4         funtthec    ls !nsampleto 1t\n     ", 56)
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "eo", 2)
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "  Th!s 1s 4 st1   \n\nwwtest5ymb40ls    r1ng wtest5nymb0ls !nsampleto 1t\n", 71)
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "     \u{e3}          \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{ec}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}stgrsr1ng\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  ", 54)
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "wtest5ymb0T\u{ee}\u{f4}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickytothesh!sls", 46)
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "This is a sample string    This is a sampl            eto string to test thLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}h\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  Bro1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxwtest5ymb0lseukyickythe ction", 153)
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "striing     This is a sampl          tothe func tion          ", 62)
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "QQFoTkTxu", 9)
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "thes", 4)
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "Th!s40ls !n 1This is a sample string    This D\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}4\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}gogis a samplt1t            etto string to LqNCZAtest the func Theon           to test the functi           \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}Qck\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}nt\n", 213)
    puts "ok 525 HEP_OK_TOKEN"
    check(526, " \u{e3}          \u{e0}\u{e8}\u{f2}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}\u{fc}\u{ff}\u{e7}", 65)
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "rBrown", 6)
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "hy         functoio", 19)
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "nnshthes", 8)
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "wtest5ymb0l", 11)
    puts "ok 530 HEP_OK_TOKEN"
    check(531, " \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!!1th1\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  \n\nwtest5ymb40ls    ", 60)
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "This is a sample string Theonto test the function", 49)
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "     \u{e3}          \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}DogttcricQukDogickn\u{e9}\u{ed}\u{f3}\u{fa}\u{ec}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}stwhy1Ngrsr1ng\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  ", 78)
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "sQuiisJsmpsck", 13)
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}iwTish!!1th\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}tnwtest5ymb0lscQukiwhyLLa\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{f9}\u{fd}\u{e2}\u{ea}   \n\n  1s  \u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxukyickytothe  \t H1thkn\nBrown", 133)
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "   Jum5ymbops \u{e3} i\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}  ", 25)
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "o", 1)
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "why1N  p  This is a sampleto string to test the function          cJH1t1sh", 74)
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "ywwtensLazy    This is a samQuaOverickple TTetnstrinisg to test the function           ", 87)
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "OZn", 3)
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "cJH1t1s", 7)
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "stgrsr1ngLqNtCZAtest", 20)
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "    This  is a sample TTetnstrinisg to test the function           ", 67)
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "yyy", 3)
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "Th!s 1s 4 str1n0g wtest5ymb0lse !n 1t\n", 38)
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "kRLkion", 7)
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "Juom5This is a sample string    This is a sampl            eto string to test the func Theon       to test the functionymbops", 125)
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "   \n\nRL 1Ls  ", 13)
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "Th!s 1s 4 sTtTheTer1ng wtest5ymb0lse !n 1t\nJum5ymb0lsmfunct ion", 63)
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "        funthec  tothet ", 24)
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "  Tish!     sThe Quick Brown Fox Jumps Over The Lazy DogttTcricQukickn      4!n \n\n  1s  ", 88)
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "    This is a sample strinitsg to test  the functiostgrsr1ngLqNCZAtestn          ", 81)
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "hyNJcJ", 6)
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "    This is a sample TTetnstrinisg tiiiso test the function       n    ", 71)
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "iwTish!1Fo", 10)
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "Tish!          This is a sample string    This is a sampl   unction!n4", 70)
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "whyNcJH11th\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}QFoQxwtest5ymb0lseukyickythefunnc", 57)
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "strinifunctitsg", 15)
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "44n", 3)
    puts "ok 559 HEP_OK_TOKEN"
    check(560, " cJH1th1s 4         funthec    lwiiw1ths !nsampleto 1t\n", 55)
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "    This is a           ", 24)
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "    \n\nwwtes            ls   Th!s 1s 4 str1ng wtest5ymb0ls !n 1t\n ", 65)
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "st1r1n", 6)
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "fuwiw1thstricQukicknnc", 22)
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "cJH1t1sh", 8)
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "mThfGeeTebqorZJum5ymb0lsmtops", 29)
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "wtestm5nTheymb0ls", 17)
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "iTh!s", 5)
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "This is a sample string    Thits is a sampl            eto string to test the func Theon       to test the function", 115)
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "tion", 4)
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "funtThis is a sample string    This is a sampl            eto string to test the func Theon               \u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}       to test the functionhec", 162)
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "Th!st\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{f6}\u{fc}\u{ff}\u{e7}o40ls !n 1t\n", 27)
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "D\u{eb}\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}hyNJcJ\u{f5}\u{e4}\u{eb}\u{ef}\u{ff}\u{e7}g", 20)
    puts "ok 573 HEP_OK_TOKEN"
    check(574, " zPyWTI        functoion   ", 27)
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "aOwtest5nymb0lsver", 18)
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "QQFoTfuuniTxusample", 19)
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "rstn1r1n", 8)
    puts "ok 577 HEP_OK_TOKEN"
    check(578, " \u{e0}\u{e8}\u{ec}\u{f2}h  ", 8)
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "     ", 5)
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789", 99)
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "MNhqmCdV", 8)
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "      The    ", 13)
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "    1t  The    ", 15)
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "MNhqmCV", 7)
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "MNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCV", 55)
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "1s", 2)
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "sampLazyle", 10)
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "ttest", 5)
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "Lazy  ", 6)
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "ThTis", 5)
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "MN!nhqmCCdV", 11)
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "MNhqThe", 7)
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "  \r \n   ", 8)
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "MNhqThe CQuick Brown Fox Jumps Over The BrownLazy DogmCV", 56)
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "  \r \n  ", 7)
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "BrownLazy", 9)
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "samplse", 7)
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "Lazy z ", 7)
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "  \r \n\r  ", 8)
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "TTBrownis", 9)
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f5}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 27)
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "MNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV", 57)
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "ThTi", 4)
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "MNhqThe CQuick Brown Fox oJumps Over The BrownLazy DogmCV", 57)
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "MNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\n", 58)
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "MNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCV", 59)
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "BBrownLazyLazy  ", 16)
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "BrownsampBrownleLazy", 20)
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "MNMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\nhqmCV", 65)
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "This is a sample strOvering to test the function", 48)
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "MNhqThe CQuicJumpsk Brown Fox Jumps Over The BrownLazy DogmCV", 61)
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test the function The BrownLazy DogmCV", 105)
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "   \n\n   z", 9)
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "  \r \n    ", 9)
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "CQuick", 6)
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "This is a sample strintog to test the function", 46)
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "TTBrownis   ", 12)
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "    1t 1 The    ", 16)
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "testt", 5)
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "    \n\n   ", 9)
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "aa", 2)
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "   This is a sample string to test the function\n\n   z", 53)
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "BrownLazys", 10)
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "ThT    1t 1 The    i", 20)
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "BBrownLazyLazy", 14)
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "GThT    1t 1 The    ic", 22)
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1t", 41)
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "RGTk", 4)
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "MNhqTMNMNhqThehe", 16)
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "CQuicJumpsk\r", 12)
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "DogmVCVBBrownLazyLazy  ", 23)
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "MNhqThe Quick Brown FoxJumps Over The BrownLazy DogmCV", 54)
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f5}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}\u{e7}", 28)
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "BBrownLaazyLazy  ", 17)
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "This is a sample strintog ton test the function", 47)
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazy", 79)
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "Lazy zThTi ", 11)
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "MNhqThe CQuick Brown Fox oJutesttmps Over The BrownLazy DogmCV", 62)
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "w1This is a sample sstrintog ton test the functiont", 51)
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "    \n\n function  ", 17)
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "   \r\n \n   ", 10)
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thCV", 76)
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "Th!s 1s 4 sstr1str1ngng w1th 5ymb0ls !n 1t", 42)
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "OverThisBBrownLaazyLazy  ", 25)
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "  \r  \n   ", 9)
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazy", 87)
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "CQuicJstrOveringumpsk", 21)
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "thCV", 4)
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "Jumpes", 6)
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "      1t  The    ", 17)
    puts "ok 650 HEP_OK_TOKEN"
    check(651, " MNhqm CdV ", 11)
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "MNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCV", 77)
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "ThhT    1t 1 The    i", 21)
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "ThTTi", 5)
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "Foxa", 4)
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TTBrownisgmCV", 58)
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "     str1ng 1t  The    This is a sampleOvering to test the function", 67)
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrownLazys", 51)
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "BrownL  \r  \n   azys", 19)
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f5}\n\u{e7}", 7)
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "BBrownLaazyLazy", 15)
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "MNhqmCdCQuicJumpsk\r", 19)
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "      The      ", 15)
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "BBrownLMNhqThe CQuick BrMNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCVown Fox Jumpes Over The BrownLazy DogmCVaazyLazy  ", 129)
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "BrLownL  \r  \n   azys", 20)
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "OverThis", 8)
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "     str1ng 1t  The    This is a samp leOvering to test the function", 68)
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "   This is a sample string to test th e function\n\n   z", 54)
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "This nction", 11)
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "zThTi ", 6)
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "BBrownLMNhqThehTTi", 18)
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "Th!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrow", 45)
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DogmCV", 57)
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "oJutesttmps", 11)
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "functont", 8)
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "MNMNhqThe CQuick Brown Fox Jumpes OvewnLazy DogmCV\nhqmCV", 56)
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "Fstrintogwox", 12)
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "MNhqThe CQuicJumpsk BrowMNhqmn Fox Jumps OverThis  to test t", 60)
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "ic", 2)
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "MNhqThe CQuick Brown Fox oJutesttmps Oqver The BrownLazy DogmCV", 63)
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "This sample string to      The     test the function", 52)
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "DogmCVown  GThT ", 16)
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "Th!s 1s 4 str1str1ngnsg w1th 5ymb0ls !n 1t", 42)
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "Do      The    g", 16)
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "\t\t\t", 3)
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "    \n\n func!ntion  ", 19)
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "te      1t  The    stt", 22)
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "ThT     testt1t 1 The    i", 26)
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "bUmvrK", 6)
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "Tihis sample string to      The     test the function", 53)
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "Th!s 1s 4 str1ng w1thTTBrownis    5ymb0ls !n 1t", 47)
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "ThT", 3)
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "r1ng", 4)
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "leOvering", 9)
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "te      1t  sThe    s tt", 24)
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "ttV", 3)
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "   This is a sample stringunction\n\n   z", 39)
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "The The Lazy Dog", 16)
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV", 76)
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "TThTi", 5)
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "MNhq1TMNMNhqThehe", 17)
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "      T he    ", 14)
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "MNhqmC      The      ", 21)
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "aaa", 3)
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLazyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1ts", 118)
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "TTBrownisgmCV", 13)
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "MNhqThe CQuicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV", 88)
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "leOvMNhqThe CQuick Brown Fox oJumps Over The BrownLazy DogmCVering", 66)
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "ThT OverThisBBrownLaazyLazy   t1t 1 The    i", 44)
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "MNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps Oqver The BrownLazy DogmCV", 85)
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "BzyLazy", 7)
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "MNhqThe CQuicJumpsk Brown Fox Jumpsw1This is a sample sstrintog ton test the functiont OverThis is a sample string to test the function The BrownLazy DogmCV", 156)
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "ThT     testt1t 1 The    iMNhq1TMNMNhqThehe", 43)
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "ThT    1sampLazylet 1 The    i", 30)
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "s", 1)
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "ThT     i", 9)
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "  CdV  ", 7)
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "\t\t\t\t", 4)
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}BrMNhqThe\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 35)
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "    \n\n !func!ntion  ", 20)
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "    1t 1   ", 11)
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "    1tBrownsampBrownleLazy 1   ", 31)
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "tVhCV", 5)
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "BBrownLaayLazy  ", 16)
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "MNhqThe CQuick Brown Fox Jumpes OveJr The BrownLazy DogmCV", 58)
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "BrownL", 6)
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "BwBrownLazyLazy  ", 17)
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "BwownLazyLazy  ", 15)
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "TTBris   ", 9)
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "      1t   The    ", 18)
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "MNhqThe CQuick Brown Fox Jumps Over The BrownLaz   \n\n   zy DomgmCV", 66)
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "Th!s 1sr 4 str1str1ngnsg w1th 5ymb0ls !n 1t", 43)
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "ttV\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}", 29)
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "MNhqThe CQuticJumpsk Brown Fox Jumps OverThis is a sample string to test thCV", 77)
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "MNhqmCdCQuicJumpsk\rhqmCV", 24)
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "DogmCVering", 11)
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "OverThisBBrownLaazyLazy  \t\t\t", 28)
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "MNhqThe CQuicJumpsk BBrownLazyLazyBrown Fox Jumps  OverThis is a sample string to test thCV", 91)
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "   This is a sample strg to test t function\n\n   z", 49)
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "MNe CQuick Brown Fox oJumps Over The BrownLazy DogmCV", 53)
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "DogmCVerinDog", 13)
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "JumbUmvrKpes", 12)
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazy", 66)
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "    1t 1 Thestring    ", 22)
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "rstr1ng", 7)
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "to   This is a sample string to test the function\n\n   z", 55)
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test th e functionCdV The BrownLazy DogmCV", 109)
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "BwownisLazyLazy  ", 17)
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "ThT Th!s 1s 4 sstr1str1ngng w1th 5ymb0ls !n 1t   1t 1 The    i", 62)
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "CQuicJumpskg\r", 13)
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "s    \n\n !func!ntion  e", 22)
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "aLLa zy z aa", 12)
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "ThTMNei", 7)
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "g", 1)
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "MNhqThe CQuicJumpsk Browno Fox Jumps Over The BrownLazy DogmCV", 62)
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "BrownsampBrownlMNhqThe CQuicJumpsk BBrownLazyLazyBrown Fox Jumps  OverThis is a sample string to test thCVeLazy", 111)
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "thCVeLBrownLazazy", 17)
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "JuTTBrownismbUmvrKpes", 21)
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "CQuDogmCVnsampBrownleLazyick", 28)
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "Th1tBrownsampBrownleLazy!s 1s 4 str1str1ngng w1th 5ymb0ls !n 1tBrownLazys", 73)
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "samp", 4)
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "rrstr1ng", 8)
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TrownisgmCV", 56)
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCV", 73)
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "Brow", 4)
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "\u{e0}\u{e8}\u{ec}\u{f2}\u{f5}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}", 26)
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "MNhqThe CQuick Brown hFox Jumps OveMNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCVr The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV", 153)
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "bUmv", 4)
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "  \rLazy \n\r  ", 12)
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "stri     ntog", 13)
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "Th!s 1s 4 str1ng w1thTTBrownis    55ymb0ls !n 1t", 48)
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "teestt", 6)
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to test t", 114)
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "tetest", 6)
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "  t     ", 8)
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "OverThisBBrownLaazLazy  ", 24)
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "DogmCLazyk", 10)
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "Thi", 3)
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "MNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy DogmCV", 128)
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "aaaaa", 5)
    puts "ok 780 HEP_OK_TOKEN"
    check(781, " Th!s 1s 4 str1ng w1th 5ymb0ls !n 1t Over The TTBrownisgmCV", 59)
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCVstrC1ng", 80)
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "    1tBrownsampBrownleLazy 1   \t", 32)
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "Tntoghis", 8)
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "functontMNhqThe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy DogmCV", 136)
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "1CQuicJstrOveringumpskt", 23)
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "JumJp", 5)
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "  \rLazy \n\r Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testt1tt Over The TBrowMNhqmnrownisgmCVstrC1ng 1s", 94)
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "BBroownLazyLazy", 15)
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "s    \n\n !fu55ymb0lsnc!ntion  e", 30)
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "tVtV", 4)
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "MNhqmCdCV", 9)
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "oMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thCV", 77)
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "MNhqThe CuQuicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV", 89)
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "RDogmCLazyGGTk", 14)
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "Th!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCV", 130)
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "MNhqThe CQu\t\t\tick Brown func!ntionFox oJutesttmps Over The BrownLazy DogmCV", 75)
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "This is ao sample starintog ton test the function", 49)
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "MNhqThe\t\t", 9)
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "to   Thihs is a sa\nmple string to test the function\n\n   z", 57)
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "FstrintoBrLownLgwox", 19)
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "ttV\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{ec}\u{f6}\u{fc}\u{ff}\u{e7}", 30)
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "BwownLazyLazy", 13)
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "BrowwnL", 7)
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "Th!s", 4)
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhThis is a sample strintog to test the function\rgmCV", 107)
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "MNMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCV\nhCV", 63)
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to tehst t", 115)
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "MNMNhqThe CQuick Brown Fox JumpBrownL  \r  \n   azyses Over The BrownLazy DogmCV\nhCV", 82)
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "MNhqThe CQuick Brown Fox Jumpes OveJr The BrownLazy DogmBrownCV", 63)
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "r1g", 3)
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "UcBwownisLazyLazy  ", 19)
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "UcBwDomgmCVownisLazyLazy  ", 26)
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "MNhqThe C Quick Brown Fox Jumps Over The BrownLazy DogmCV", 57)
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "BrownL  tt\r  \n   azys", 21)
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "stCQuicJstrOveringumpskt", 24)
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "LaOverThisBBrownLaazyLazy  \t\t\tzy  ", 34)
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "TTBr ownis   ", 13)
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "aLLa zy z a", 11)
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "This is ao sample starintog ton test the n", 42)
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "      1t  T", 11)
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "     str1ng 1t  The    This is a samThT    1sampLazylet 1 The    ipleOvering to test the function", 97)
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "TTBrownnnis   ", 14)
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "    1tBrownsampBrownleLazy B1   \t", 33)
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "functBwownisLazyLazy  ion", 25)
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "MNhqThe C Quick Brown Fox zy DogmCV", 35)
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "ickk", 4)
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "BrozwnLazys", 11)
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "This i s a sample strintog to test the hfuncti on", 49)
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "1tBrownLazys", 12)
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "z", 1)
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "Lazyy z ", 8)
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "BBrownLLazyLazy  ", 17)
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "stCQuicMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVstrOveringumpskt", 80)
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "i", 1)
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "CQuDogmCVnsampBrownfunctBwownisLazyLazy", 39)
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "aLLaa zz aa", 11)
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "UcBwDomgmCVownisLazyLazy", 24)
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "DogmCLazy", 9)
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "BrownLazMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test th e functionCdV The BrownLazy DogmCVys", 119)
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "1testt1tt", 9)
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "sThe", 4)
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "MNhqThe C Quic   k Brown FTh!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCVox Jumps Over TheC BrownLazy DogmCV", 191)
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "Jumpsw1This", 11)
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "QGLWea", 6)
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "1testt1t", 8)
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "CCQuicJumpsk", 12)
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "MNhqmThTis  ", 12)
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "This is a sample strintog to tesMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test the function The BrownLazy DogmCVt the function", 151)
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "   This is a sampleT stringunction\n\n   z", 40)
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "aLLa zyz z a", 12)
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "nction", 6)
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "TBrowMNhqmnrownisgmCV", 21)
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "DogmC    \n\n func!ntion  Lazyk", 29)
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "BryownLazys", 11)
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "ThTiTi", 6)
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "TMNhqmCVhis is ao sample starintog ton test the n", 49)
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "     str1ng 1t  The    This is a samThT    1sampLazylet 1 The  MNhqThe CuQuicJumpsk Brown Fo    \n\n   xstr1str1ngng Jumps OverThis is a sample string to test thCVt the function", 175)
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "ntog", 4)
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "hCV", 3)
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "Th!s 1s 4Cr1ngng w1th 5ymb0ls !n 1t", 35)
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "ThT OverThisBBrownLaazyLazy   t1DomgmCV  i", 42)
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "  \r  \n   \u{e0}\u{e8}\u{ec} t   1t  The    \u{f2}\u{f5}\u{f9}\u{e1}\u{e9}\u{ed}\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}", 51)
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "samplsme", 8)
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "on", 2)
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "ThT     ttestt1t 1 TBrownLazyhe    i", 36)
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "sasmplsme", 9)
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "\n\n\n", 3)
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "CQuticJumpsk", 12)
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "OqvveThT", 8)
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "functontMNhqThLe CQuDogmCVnsampBrownleLazyick Brown Fox oJutesttmps OqveThT     testt1t 1 The    iMNhq1TMNMNhqTheher The BrownLazy D\u{e0}\u{e8}\u{ec}\u{f2}\u{f9}\u{e1}\u{e9}\u{ed}BrMNhqThe\u{f3}\u{fa}\u{fd}\u{e2}\u{ea}\u{ee}\u{f4}\u{fb}\u{e3}\u{f1}\u{f5}\u{e4}\u{eb}\u{ef}\u{f6}\u{fc}\u{ff}\u{e7}ogmCV", 172)
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "C", 1)
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "sTe", 3)
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "w1thTTBrownis", 13)
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "    samThT ", 11)
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "CQuicJumpskg", 12)
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "CQuicJumpskg\r\r", 14)
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "!func!ontion", 12)
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "MNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sample string to test thhe function The BrownLazy DogmCV", 106)
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "Jumpsw1Tntoghiss", 16)
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "BBrownLaayLazy", 14)
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "saasmplsme", 10)
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "MNhqThe Quick Brown Fox Jumps Over The BrownLazy DogmCrV", 56)
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "1seampLazyleat", 14)
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "ThhT", 4)
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "    1t 1 The    aaaaa", 21)
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "BrownLazMNhqThe CQuicJumpsk Brown Fox Jumps OverThis is a sastr1str1ngnsgmple string to test th e functionCdV The BrownLazy DogmCVys", 132)
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "MNhqThe CQuick Brown hFox Jumps Over The BrownLazy DoMNhThis is a sample strintoTh!s 1s 4 str1ng w1th 5ymb0ls !n 1testMNhqThe CQuick Brown Fox Jumpes Over The BrownLazy DogmCVt1tt Over The TBrowMNhqmnrownisgmCVg to test the function\rgmCV", 237)
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "GThT    1t 1 The CuQuicJumpsk   ic", 34)
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "      The     ", 14)
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "BBrownLaayLazystringunction", 27)
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "UcBwDnomgmCVownisLazyLazy", 25)
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "BBrownLaayLazystrizngunction", 28)
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLaLazy z zyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1ts", 125)
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "zz", 2)
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "w  CdV  1This is a sample sstrintogt ton test the functiont", 59)
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "qygh", 4)
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over The BrownLazuey DogmCVnsampBrownleLazy", 88)
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "TheC", 4)
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "    1t 1  The    ", 17)
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "  te      1t  sThe    s tt\r \n\r Foxstr1str1ngng", 46)
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "DogmCV", 6)
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "OverTh", 6)
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "   ThiBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazys is a sample string to test th e function\n\n   z", 120)
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "     str1ng 1t  The    This is a samThT    1sampLazylet i1 The  MNhqThe CuQuicJumpBsk Brown Fo    \n\n   xstr1str1ngng Jumps OverThis is a sample string to test thCVt the function", 177)
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "Th!s 1s 4 str1str1 1t", 21)
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "nctoion", 7)
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "TTBrown", 7)
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "BBroownLaaLLa zy z aazyLazy", 27)
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "str1g", 5)
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "MNhqThBrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCLazyk BrowMNhqmn Fox Jumps OverThis  to ytehst t", 116)
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "BrowMNhqThe CQuick Brown Fstrintogwox Jumpes Over zy", 52)
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "    1t  Theion    ", 18)
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "TTBrownis    ", 13)
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "MNhqm", 5)
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "   ThiBrowMNhqThe CQuick FoxJumpsBrown Fwox Jumpes Over The BrownLazey DogmCLazys is a sample string to test th e function\n\n   z", 128)
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "Th!s 1s 4 str1ng w1th 5ymb0ls !nw 1testt1tt Over The TBrowMNhqmnrownisgmCV", 74)
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "JumbstringunctionUmvrKpes", 25)
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "Lazy ", 5)
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "BwownLazyaLa zy  ", 17)
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "CCQuicJumt1DomgmCVpsk", 21)
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "Jumpsw1TntoghiTTBrisss", 22)
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "BrownL  tt\r  \n   aCQuDogmCVnsampBrownleLazyickzys", 49)
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "UrK", 3)
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "BBrownLaayLazystringunctionn", 28)
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "VhCV", 4)
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "CQuicJstrOveJringumpsk", 22)
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "MNhqThe CQuick Brown hFox Jumps OcveMNhqThe CQuicJumpsk Brown Fox Jumps  OverThis is a sample string to test thCVr The BrownLazy DoMNhqmCdCQuicJumpsk\rgmCV", 154)
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "BrowMNhqThe CQuick Brown Fwox Jumpes Over The BrownLazey DogmCVnsampBrownleLaLazy z zyhTiTh!s 1s 4 str1ng w1th 5ymb0ls !n 1tsrrstr1ng", 133)
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "OverThisBBrownLaazyLazy", 23)
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "aCQuDogmCVnsampBrownleLazyickzys", 32)
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "UcBwownisLazzyz ", 16)
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "iii", 3)
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "s    \n\n !func!ntio    \n\n func!ntion  n  e", 41)
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "Th!s 1s 4 str1sMNhqmtr1 1t", 26)
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "testVhCVtt", 10)
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "DogmCVBrownsampBrownlMNhqThensampBrownleLazy", 44)
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "  te      1t  sThe    s tt\r \n1\r Foxstr1str1ngng", 47)
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "MNhqThe Quick BrowTBrowMNhqmnrownisgmCVgn FoxJumpws Over The BrownLazy DogmCV", 77)
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "Th!s 1s 4 str1str1ngng w1th 5ymb0lDogmVCVBBrownLazyLazy  s !n 1tBrow", 68)
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "Ju   This is a sampleT stringunction\n\n   zTTBrownismbUmvrKpes", 61)
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "\u{e7}", 1)
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "TBrowMNhqmnrownisgmCVstrC1ng", 28)
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "   This is a sample strinazysgunction\n\n   z", 43)
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "aLLa", 4)
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "Th!s 1s 4s str1str1ngng w1th 5ymb0ls !n 1tBrow", 46)
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "BrownLazuey", 11)
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "MNhqThe CQugicJumpsk Brown Foxstr1str1ngng Jumps OverThis is a sample string to test thCV", 89)
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "\nzTTBrownismbUmvrKpesBrMNhqThe\nTh!s 1s 4 str1str1ngng w1th 5ymb0lDogmVCVBBrownLazyLazy  s !n 1tBrow\n", 100)
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "LaOverThissBBrownLaazyLazy  \t\t\tzy  ", 35)
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "stCQuicJstrOveringumpsktoJutesttmps", 35)
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "tstr1g", 6)
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "Th!s 1s !4 str1str1ngnsg w1th 5ymb0ls !n 1t", 43)
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "leOvMNhqThe CQuick Brown Fox oJumps Ovepr The BrownLazy DogmCVering", 67)
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "CQuck", 5)
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "aLaLBrowTBrowMNhqmnrownisgmCVgna", 32)
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "thThT OaverThisBBrownLaazyLazye   t1t 1 The    iCVeLBrownLazazy", 63)
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "BBrownLLazyLazy", 15)
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "Th!s 1s w1This is a sample sstrintog ton test the functiont4 str1str1ngng w1th 5ymb0ls !n 1t", 92)
    puts "ok 959 HEP_OK_TOKEN"
    check(960, " Th!s 1s 4 str1ng w1thn 5ymb0ls !n 1t Over The TTBrownisgmCV", 60)
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "testtt", 6)
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "aLLaa zz aaick", 14)
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "DogmCrV", 7)
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "hThT     testt1t 1 The    iMNhq1TMNMNhqThehe", 44)
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "         The     ", 17)
    puts "ok 965 HEP_OK_TOKEN"
  end
end
