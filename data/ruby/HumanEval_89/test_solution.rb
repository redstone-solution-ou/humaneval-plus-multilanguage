require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, s, expected)
    got = encrypt(s)
    assert_equal(expected, got, "case #{c}:")
  end

  def test_0000
    check(0, "hi", "lm")
    puts "ok 0 HEP_OK_TOKEN"
    check(1, "asdfghjkl", "ewhjklnop")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, "gf", "kj")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, "et", "ix")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, "faewfawefaewg", "jeiajeaijeiak")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, "hellomyfriend", "lippsqcjvmirh")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, "dxzdlmnilfuhmilufhlihufnmlimnufhlimnufhfucufh", "hbdhpqrmpjylqmpyjlpmlyjrqpmqryjlpmqryjljygyjl")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, "a", "e")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, "abcde", "efghi")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, "uvwxyz", "yzabcd")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, "", "")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, "test123", "xiwx123")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, "1a2b3c", "1e2f3g")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, "hello world", "lipps asvph")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, "monitor", "qsrmxsv")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, "abc", "efg")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, "kmt", "oqx")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, "park", "tevo")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, "mtkmt", "qxoqx")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, "testpark123", "xiwxtevo123")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, "uvuvwxyzwxyz", "yzyzabcdabcd")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, "abcdetest123", "efghixiwx123")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, "testpark1233", "xiwxtevo1233")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, "parrte1a2b3cstpark123", "tevvxi1e2f3gwxtevo123")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, "pamonitork", "teqsrmxsvo")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, "uvwabcxyuz", "yzaefgbcyd")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, "uvuvwxyzwxz", "yzyzabcdabd")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, "t", "x")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, "uvz", "yzd")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, "kuvz", "oyzd")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, "kkuvz", "ooyzd")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, "abct", "efgx")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, "tes2tpark1233", "xiw2xtevo1233")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, "at", "ex")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, "tkmtkmtuvwabcxyuzmt", "xoqxoqxyzaefgbcydqx")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, "uvuvwxyzwxzyz", "yzyzabcdabdcd")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, "tkmtkmtuvwabuvuvwxyzwxzcxyuzmt", "xoqxoqxyzaefyzyzabcdabdgbcydqx")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, "tsest123", "xwiwx123")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, "uvutvwxyzwxzyz", "yzyxzabcdabdcd")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, "uvwparrkxyz", "yzatevvobcd")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, "tsest123aparrte1a2b3cstpark123", "xwiwx123etevvxi1e2f3gwxtevo123")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, "abctabcde", "efgxefghi")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, "tes2testpark123tpark1233", "xiw2xiwxtevo123xtevo1233")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, "uvwabbczxyuz", "yzaeffgdbcyd")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, "uvvz", "yzzd")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, "tsest123aparrte1a2b3cstpatrk123", "xwiwx123etevvxi1e2f3gwxtexvo123")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, "paabctak", "teefgxeo")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, "zz", "dd")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, "pararte1a2b3cstpark123", "tevevxi1e2f3gwxtevo123")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, "pamonintork", "teqsrmrxsvo")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, "uvutvwxyzwxzyzabckuvz", "yzyxzabcdabdcdefgoyzd")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, "uvutvwzzxyzwxzyz", "yzyxzaddbcdabdcd")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, "tabcdtabcde", "xefghxefghi")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, "uvwxwyz", "yzabacd")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, "aabcde", "eefghi")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, "cpararte1a2b3cstpark1abct23", "gtevevxi1e2f3gwxtevo1efgx23")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, "tse3st23", "xwi3wx23")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, "mtuvwxyzkmt", "qxyzabcdoqx")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, "tsest123aparrte1a2b3cstapark123", "xwiwx123etevvxi1e2f3gwxetevo123")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, "cpaararuvvzte1a2b3cstpark1abct23", "gteevevyzzdxi1e2f3gwxtevo1efgx23")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, "tse32st23", "xwi32wx23")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, "uvutvwxyzwxzyzabckumtkmtvz", "yzyxzabcdabdcdefgoyqxoqxzd")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, "uvwaubcxyuz", "yzaeyfgbcyd")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, "abuvutvwxyzwxzyzabckuvzct", "efyzyxzabcdabdcdefgoyzdgx")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, "tes2testppark1233", "xiw2xiwxttevo1233")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, "uvwxpaabctakyzuvutvuvutvwxyzwxzyzwxyzwxzywz", "yzabteefgxeocdyzyxzyzyxzabcdabdcdabcdabdcad")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, "xuvuvwxyzwxzyz", "byzyzabcdabdcd")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, "wuvwxyz", "ayzabcd")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, "aabdcde", "eefhghi")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, "uvwxyzwxyz", "yzabcdabcd")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, "cpararte1a2b3cstpark1abctuvwxpaabctakyzuvutvuvutvwxyzwxzyzwxyzwxzywz23", "gtevevxi1e2f3gwxtevo1efgxyzabteefgxeocdyzyxzyzyxzabcdabdcdabcdabdcad23")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, "tkumtkmtuvwabuvuvwxyzwxzcxyuzmt", "xoyqxoqxyzaefyzyzabcdabdgbcydqx")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, "uvwxpaabctakyzuvutvuvutvwxyzwxzyztsest123aparrte1a2b3cstapark123wxyzwxzywz", "yzabteefgxeocdyzyxzyzyxzabcdabdcdxwiwx123etevvxi1e2f3gwxetevo123abcdabdcad")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, "wuvwxyzz", "ayzabcdd")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, "xzyzabckumtkmtvz", "bdcdefgoyqxoqxzd")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, "zzz", "ddd")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, "ts2e3st23", "xw2i3wx23")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, "uvzmonitorz", "yzdqsrmxsvd")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, "t3se3", "x3wi3")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, "uvutvwzzxz", "yzyxzaddbd")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, "uvuvzwxyzwxz", "yzyzdabcdabd")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, "cpararteuvwxwyz1a2b3cstpark1abct23", "gtevevxiyzabacd1e2f3gwxtevo1efgx23")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, "stsest123", "wxwiwx123")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, "tsest123aparrte1a2b3cstapark1213", "xwiwx123etevvxi1e2f3gwxetevo1213")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, "uvutvwvxyzwxzuvwxpaabctakyzuvutvuvutvwxyzwxzyztsest123aparrte1a2b3cstapark123wxyzwxzywz", "yzyxzazbcdabdyzabteefgxeocdyzyxzyzyxzabcdabdcdxwiwx123etevvxi1e2f3gwxetevo123abcdabdcad")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, "kparrte1a2b3cstpark123", "otevvxi1e2f3gwxtevo123")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, "pamonintorkpamonitoork", "teqsrmrxsvoteqsrmxssvo")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, "tsestcpararte1a2b3cstpark1abct23123apa3", "xwiwxgtevevxi1e2f3gwxtevo1efgx23123ete3")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, "abctest123", "efgxiwx123")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, "xzyzauvwxyzwxyzbckumtzkmtvz", "bdcdeyzabcdabcdfgoyqxdoqxzd")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, "1testpark1233", "1xiwxtevo1233")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, "tse32st233", "xwi32wx233")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, "testtpark", "xiwxxtevo")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, "abuvutvwxystsest123zwxzyzabckuvzct", "efyzyxzabcwxwiwx123dabdcdefgoyzdgx")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, "kmuvwxpaabctakyzuvutvuvutvwxyzwxzyztsest123aparrte1a2b3cstapark123wxyzwxzywzt", "oqyzabteefgxeocdyzyxzyzyxzabcdabdcdxwiwx123etevvxi1e2f3gwxetevo123abcdabdcadx")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, "xzyzabckumtkmtvzz", "bdcdefgoyqxoqxzdd")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, "uvuvwxyzzyzpamonitork", "yzyzabcddcdteqsrmxsvo")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, "ut3se3vwxpaabctakyzuvutvuvutvwxyzwxzyzwxyzwxzywz", "yx3wi3zabteefgxeocdyzyxzyzyxzabcdabdcdabcdabdcad")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, "abuvutvwxyzwxvzyzabckuvzct", "efyzyxzabcdabzdcdefgoyzdgx")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, "monitormuvvztkmt", "qsrmxsvqyzzdxoqx")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, "uvxwpuvuvwxyzwxyzarrkxyz", "yzbatyzyzabcdabcdevvobcd")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, "uvwxzwyz", "yzabdacd")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, "monitomrmuvvztkmt", "qsrmxsqvqyzzdxoqx")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, "parrte1a2b3cstpark123uvwabcxyuzuvwaxbbczxyuz", "tevvxi1e2f3gwxtevo123yzaefgbcydyzaebffgdbcyd")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, "uvutvwxyzwxzyzabckuvzabctest123", "yzyxzabcdabdcdefgoyzdefgxiwx123")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, "parkk", "tevoo")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, "uvwabbcxzxyuz", "yzaeffgbdbcyd")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, "parrte1a2b3cst2park123", "tevvxi1e2f3gwx2tevo123")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, "bcd&^%", "fgh&^%")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, "thequickbrownfoxjumpsoverthelazydog", "xliuymgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, "abcdefghijklmnopqrstuvwxyz", "efghijklmnopqrstuvwxyzabcd")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, "wxy", "abc")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, "yzzzzzzzzzzzzzzzzzzzzzzzzz", "cddddddddddddddddddddddddd")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, "hi    et a gf hellomyfriend", "lm    ix e kj lippsqcjvmirh")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, "thequickbrownfoxjumpsoverthelazydo", "xliuymgofvsarjsbnyqtwszivxlipedchs")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, "hi    et a gf hellomyfrienhellod", "lm    ix e kj lippsqcjvmirlippsh")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, "hello", "lipps")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, "wxxy", "abbc")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, "ho", "ls")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, "helo", "lips")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, "heti    get a gf hellomyfrienhellod", "lixm    kix e kj lippsqcjvmirlippsh")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, "helothequickbrownfoxjumpsoverthelazydo", "lipsxliuymgofvsarjsbnyqtwszivxlipedchs")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, "yzzzzzzzzzzzzzzzzzzzzzzzzzz", "cdddddddddddddddddddddddddd")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, "hbcd&^%elo", "lfgh&^%ips")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, "b&cd&^", "f&gh&^")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, "ythequickbrownfoxjumpsoverthelazydo", "cxliuymgofvsarjsbnyqtwszivxlipedchs")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, "hello heloworld", "lipps lipsasvph")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, "heloworld", "lipsasvph")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, "abcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoverthelazydo", "efghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszivxlipedchs")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, "hi    et a rgf hellomyfrienhellod", "lm    ix e vkj lippsqcjvmirlippsh")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, "heti    get a gf hellomyferienhellod", "lixm    kix e kj lippsqcjivmirlippsh")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, "hi    et a gf helloetmyfrienhellod", "lm    ix e kj lippsixqcjvmirlippsh")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, "thi    et a gf helloetmyfrienhellodhequickbrownfoxjumpsoverthelazydog", "xlm    ix e kj lippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, "rgf", "vkj")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, "abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydo", "efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchs")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, "helothequickbrownfoxumpsoverthelazydo", "lipsxliuymgofvsarjsbyqtwszivxlipedchs")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, "abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoe", "efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsi")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, "helothequickbrownfoxumpsovekrthelazydo", "lipsxliuymgofvsarjsbyqtwsziovxlipedchs")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, "helothequickbrownfoxjumpsgetoverthelazydo", "lipsxliuymgofvsarjsbnyqtwkixszivxlipedchs")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, "hi    et  a gf hellomyfrienhellod", "lm    ix  e kj lippsqcjvmirlippsh")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, "yywxy", "ccabc")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, "hi    ergft a gf helloetmyfrthi    et a gf helloetmyfrienhellodhequickbrownfoxjumpsoverthelazydogod", "lm    ivkjx e kj lippsixqcjvxlm    ix e kj lippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedchsksh")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, "ythequickbrownfhi    et a gf hellomyfriendoxjumpsoverthelazydo", "cxliuymgofvsarjlm    ix e kj lippsqcjvmirhsbnyqtwszivxlipedchs")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, "hi    etrgf hhellomyfrienhellod", "lm    ixvkj llippsqcjvmirlippsh")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, "hhellomyfrienhellod", "llippsqcjvmirlippsh")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, "abcdefghijfklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydo", "efghijklmnjopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchs")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, "hello helhi    ergft a gf helloetmyfrthi    et a gf helloetmyfrienhellodhequickbrownfoxjumpsoverthelazydogodoworld", "lipps liplm    ivkjx e kj lippsixqcjvxlm    ix e kj lippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedchskshsasvph")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, "hellomyfriendoxjumpsoverthelazydo", "lippsqcjvmirhsbnyqtwszivxlipedchs")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, "thequickbheti    get a gf hellomyfrienhellodrownfoxjumpsoverthelazydo", "xliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwszivxlipedchs")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, "heti    get a gf hellomyfrieonhellod", "lixm    kix e kj lippsqcjvmisrlippsh")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, "hi    et a gf hellomyfrienhellood", "lm    ix e kj lippsqcjvmirlippssh")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, "yywx", "ccab")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, "ythequickbrownfhi    et a gf helbcd&^%lomyfriendoxjumpsoverthelazydo", "cxliuymgofvsarjlm    ix e kj lipfgh&^%psqcjvmirhsbnyqtwszivxlipedchs")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, "ythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydo", "cxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchs")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, "helowythequickbrownfhiorld", "lipsacxliuymgofvsarjlmsvph")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, "wxxyy", "abbcc")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, "hi    let a gf hellomyfriend", "lm    pix e kj lippsqcjvmirh")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, "yzzzzzzzzzzzzzzzzzzzzzzzz", "cdddddddddddddddddddddddd")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, "hhellomyfrinhellod", "llippsqcjvmrlippsh")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, "hellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydo", "lippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchs")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, "helloetmyfrienhellodhequickbrownfoxjumpsoverthelazydogod", "lippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedchsksh")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, "hi    et a gf hellomyfrie", "lm    ix e kj lippsqcjvmi")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, "ythequickbrownfhi", "cxliuymgofvsarjlm")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, "heti    get a gf hellomyfrieonhello d", "lixm    kix e kj lippsqcjvmisrlipps h")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, "wxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoexyy", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsibcc")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, "heti    get a mgf hellomyfrienhellod", "lixm    kix e qkj lippsqcjvmirlippsh")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, "hellomyfrienhellodrownfoxjumpsoverthelazydo", "lippsqcjvmirlippshvsarjsbnyqtwszivxlipedchs")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, "eetrgft", "iixvkjx")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, "eetrgf", "iixvkj")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, "hellomyferienhellod", "lippsqcjivmirlippsh")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, "b&helothequickbrownfoxjumpsgetoverthelazydocd&^", "f&lipsxliuymgofvsarjsbnyqtwkixszivxlipedchsgh&^")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, "hi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, "hi    et a gf hellomyfrienheod", "lm    ix e kj lippsqcjvmirlish")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, "yywxxy", "ccabbc")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, "helbcd&^%lomyfriendoxjumpsoverthelazydo", "lipfgh&^%psqcjvmirhsbnyqtwszivxlipedchs")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, "abcdefghijklmnopqrstuvwxwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoexyyyzythequickbrhownfoxjumpsoverthelazydoe", "efghijklmnopqrstuvwxyzababefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsibcccdcxliuymgofvlsarjsbnyqtwszivxlipedchsi")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, "ohhellomyfrienhellod", "sllippsqcjvmirlippsh")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, "wxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjupmpsoverthelazydoexyy", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnytqtwszivxlipedchsibcc")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, "hello heloworlthequickbheti    get a gf hellomyfrienhellodrownfoxjumpsoverthelazydo", "lipps lipsasvpxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwszivxlipedchs")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, "ohhellomyfriend", "sllippsqcjvmirh")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, "wxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyy", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibcc")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, "hellomyfrienheod", "lippsqcjvmirlish")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, "wolrld", "aspvph")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, "hi    et a gf helloetmthelquickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ix e kj lippsixqxlipuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, "heloworlthequickbheti", "lipsasvpxliuymgoflixm")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, "ergft", "ivkjx")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, "hel", "lip")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, "tlet", "xpix")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, "hi    letheti    get a gf hellomyfrieonhello df hellomyfriend", "lm    pixlixm    kix e kj lippsqcjvmisrlipps hj lippsqcjvmirh")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, "abcdefghijfklmnopeetrgftqrstuvwxyzythequickbrhownfoxjumpsoverthelazydo", "efghijklmnjopqrstiixvkjxuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchs")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, "habcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoi    get a gf hellomyfrieonhello d", "lefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsm    kix e kj lippsqcjvmisrlipps h")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, "hi    et a rgf hellomyfrienhelb&cd&^lod", "lm    ix e vkj lippsqcjvmirlipf&gh&^psh")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, "hellomyfrienhelb&cd&^lod", "lippsqcjvmirlipf&gh&^psh")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, "helowythehquickbrownfhhiorld", "lipsacxliluymgofvsarjllmsvph")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, "ohhelyfrienhellod", "sllipcjvmirlippsh")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, "hi    ehi    et a gf hellomyfrietrgf hhellomyfrienhellod", "lm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirlippsh")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, "bythequickbrownfhi    et a gf helbcd&^%lomyfriendoxjumpsoverthelazydo&cd&d^", "fcxliuymgofvsarjlm    ix e kj lipfgh&^%psqcjvmirhsbnyqtwszivxlipedchs&gh&h^")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, "hellomyfrienhellod", "lippsqcjvmirlippsh")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, "hi    et a ohhellomyfrienhellodrgf hellomyfrienhellod", "lm    ix e sllippsqcjvmirlippshvkj lippsqcjvmirlippsh")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, "eeetrgft", "iiixvkjx")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, "hellomyfriendoxjumpsovelrthelazydo", "lippsqcjvmirhsbnyqtwszipvxlipedchs")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, "hellomyfrienhellood", "lippsqcjvmirlippssh")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, "ythequickbrownfoxthequickbheti", "cxliuymgofvsarjsbxliuymgoflixm")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, "hellomyfrietrgf", "lippsqcjvmixvkj")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, "hellomyfrieonhello", "lippsqcjvmisrlipps")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, "ehel", "ilip")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, "helflomyfrietrgf", "lipjpsqcjvmixvkj")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, "hhellyomyfrienhellod", "llippcsqcjvmirlippsh")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, "helloetmthelquickbrownfoxjumpsoverthelazydoyfrienhellod", "lippsixqxlipuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, "hi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, "ythehelloetmthelquickbrownfoxjumpsoverthelazydoyienhellodnfhi", "cxlilippsixqxlipuymgofvsarjsbnyqtwszivxlipedchscmirlippshrjlm")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, "wxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsovierthi", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszmivxlm")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, "heti    get a gfrieonhello d", "lixm    kix e kjvmisrlipps h")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, "eeet", "iiix")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, "hi    ehi    et a gf hellomyfrietrogf hhellomyfrienhellod", "lm    ilm    ix e kj lippsqcjvmixvskj llippsqcjvmirlippsh")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, "hi    et ehia rgf hellomyfrienhellod", "lm    ix ilme vkj lippsqcjvmirlippsh")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, "let", "pix")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, "hellomyfriendoxjumpsovelrathelazydo", "lippsqcjvmirhsbnyqtwszipvexlipedchs")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, "hi    et a gf helloetmyfrienhellothequickbhetid", "lm    ix e kj lippsixqcjvmirlippsxliuymgoflixmh")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, "yzwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzz", "cdabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddddddddddd")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, "heti    get a mgf hehi    et ehia rgf hellomyfrienhellodllomyfrienhellod", "lixm    kix e qkj lilm    ix ilme vkj lippsqcjvmirlippshppsqcjvmirlippsh")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, "helloomyfrienheod", "lippssqcjvmirlish")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, "hi   helowythehquickbrownfhhiorld ehi    et a gf hellomyfrietrgf hhellomyfrienhellod", "lm   lipsacxliluymgofvsarjllmsvph ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirlippsh")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, "hello heloworlthequickbheti    get a gf hellomyfrienhellodrownfoxjumpsothequickbhetiverthelazydo", "lipps lipsasvpxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwsxliuymgoflixmzivxlipedchs")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, "abcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydo", "efghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchs")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, "d", "h")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, "hi    et a ohhelolomyfrienhellodrgf hellomyfrienhellod", "lm    ix e sllipspsqcjvmirlippshvkj lippsqcjvmirlippsh")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, "hellomyfrienhellodllomyfrienhellod", "lippsqcjvmirlippshppsqcjvmirlippsh")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, "hhelothequickbrownfoxumpsovekrthelazydo", "llipsxliuymgofvsarjsbyqtwsziovxlipedchs")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, "hi    et a gf helloetmtwxxyyhequickbrownfoxjumpsovehelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzrthelazydoyfrienhellod", "lm    ix e kj lippsixqxabbccliuymgofvsarjsbnyqtwszilippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddvxlipedchscjvmirlippsh")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, "heti    get a mgf hehi   e et ehia rgf hellomyfrienhellodllomyfrhoienhellod", "lixm    kix e qkj lilm   i ix ilme vkj lippsqcjvmirlippshppsqcjvlsmirlippsh")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, "helll", "lippp")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, "helothequickbrownfoxjumpsgetovehrthelazydo", "lipsxliuymgofvsarjsbnyqtwkixszilvxlipedchs")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, "hellthi", "lippxlm")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, "yzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzz", "cdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddddddddddd")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, "abcdefghijklmnopqrstuvwxyzythequickbrownfoxjumabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoverthelazydopsoveletthelazydo", "efghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszivxlipedchstwszipixxlipedchs")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, "hellomyfrrienhelb&cd&^lod", "lippsqcjvvmirlipf&gh&^psh")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, "yzzzzzzzzzzzzzzzzzzzzzzzzhel", "cddddddddddddddddddddddddlip")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, "hi    et a gf helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetid", "lm    ix e kj lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmh")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, "helloetmthequickbrowoxjumpsoverthelazydoyfrienhellod", "lippsixqxliuymgofvsasbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, "hellomyfrieendoxjumpsovelrthelazydo", "lippsqcjvmiirhsbnyqtwszipvxlipedchs")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, "helloetmyfrienhellodhequickbrownfoxjumpsoverthelazydogodoworld", "lippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedchskshsasvph")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, "ythequickbrownfhi    et a gf hellomyfriendoxjumpsojverthelazydo", "cxliuymgofvsarjlm    ix e kj lippsqcjvmirhsbnyqtwsnzivxlipedchs")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, "hellomyfrienhellodllomyfrhoienhellod", "lippsqcjvmirlippshppsqcjvlsmirlippsh")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, "woolrld", "asspvph")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, "bcd", "fgh")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, "hellomyfergetienhellod", "lippsqcjivkixmirlippsh")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, "erghi    et a gf helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetidftd", "ivklm    ix e kj lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmhjxh")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, "bcdhellomyfrienhelb&cd&^lod", "fghlippsqcjvmirlipf&gh&^psh")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, "helothequickbrowonfoxumpsovekrthelazydo", "lipsxliuymgofvsasrjsbyqtwsziovxlipedchs")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, "ythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydo", "cxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchs")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, "hhellomyfriod", "llippsqcjvmsh")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, "mgf", "qkj")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, "ehi  abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoe  et a gf helloetmthelquickbrownfoxjumpsoverthelazydoyfrienhellod", "ilm  efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsi  ix e kj lippsixqxlipuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, "etrf", "ixvj")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, "helhi", "liplm")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, "bcd&%", "fgh&%")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, "hhi    et a ohhellomyfrienhellodrgf hellomyfrienhellodellomyfrienhellood", "llm    ix e sllippsqcjvmirlippshvkj lippsqcjvmirlippshippsqcjvmirlippssh")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, "e", "i")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, "hi    et a rgf hellomyfrienhelb&cd&^llod", "lm    ix e vkj lippsqcjvmirlipf&gh&^ppsh")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, "bcdhellhelothequickbrowonfoxumpsovekrthelazydoomyfrienhelb&cd&^lod", "fghlipplipsxliuymgofvsasrjsbyqtwsziovxlipedchssqcjvmirlipf&gh&^psh")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, "wwxy", "aabc")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, "habcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoi    t a gf hellomyfrieonhello d", "lefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsm    x e kj lippsqcjvmisrlipps h")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, "hlelll", "lpippp")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, "eheel", "iliip")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, "heti    get a gfrieonhello helothequickbrownfoxumpsovekrthelazydod", "lixm    kix e kjvmisrlipps lipsxliuymgofvsarjsbyqtwsziovxlipedchsh")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, "heolo", "lisps")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, "ehelhellomyfrienhelb&cd&^lod", "iliplippsqcjvmirlipf&gh&^psh")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, "helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetid", "lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmh")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, "ehelloetmyfrthirgft", "ilippsixqcjvxlmvkjx")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, "helbcd&^%lomyfriendoxhi    etrgf hhellomyfrienhellodjumpsoverthelawwxyzydo&cd&d^", "lipfgh&^%psqcjvmirhsblm    ixvkj llippsqcjvmirlippshnyqtwszivxlipeaabcdchs&gh&h^")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, "ohhelolomyfrienhellodrgf", "sllipspsqcjvmirlippshvkj")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, "thequickbrownfoxjumpsoverthi    et a gf helloetmyfrienhellodhelazydo", "xliuymgofvsarjsbnyqtwszivxlm    ix e kj lippsixqcjvmirlippshlipedchs")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, "helhi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodlomyferienhellod", "liplm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshpsqcjivmirlippsh")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, "helloetmyfrienhellothequickbhetid", "lippsixqcjvmirlippsxliuymgoflixmh")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, "trhequickbrownfoxjumpsoverthelazydog", "xvliuymgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, "hellomyfriendoxjumpsojverthelazydo", "lippsqcjvmirhsbnyqtwsnzivxlipedchs")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, "eeetrgfthellomyfrienhellodrownfoxjumpsoverthelazydo", "iiixvkjxlippsqcjvmirlippshvsarjsbnyqtwszivxlipedchs")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, "gfrieonhello", "kjvmisrlipps")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, "heloo", "lipss")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, "helloetmthequickbrowoxjumpsoverthelazydoyfrienhellodget", "lippsixqxliuymgofvsasbnyqtwszivxlipedchscjvmirlippshkix")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, "hi    et ehia rgf he llomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollod", "lm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppsh")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, "hi    et a gf helloetmtwxxyyhequickbrownfoxjumpsovehelloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzrthelazydoyfrienhellod", "lm    ix e kj lippsixqxabbccliuymgofvsarjsbnyqtwszilippsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddvxlipedchscjvmirlippsh")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, "helloomyfrienhhi    ehi    et a gf hellomyfrietrogf hhellomyfrienhellodeod", "lippssqcjvmirllm    ilm    ix e kj lippsqcjvmixvskj llippsqcjvmirlippshish")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, "ehellgft", "ilippkjx")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, "hehi    et a ohhelolomyfrienhellodrgf hellomyfrienhellodlflomyfrietrgf", "lilm    ix e sllipspsqcjvmirlippshvkj lippsqcjvmirlippshpjpsqcjvmixvkj")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, "hello wlorld", "lipps apsvph")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, "helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyy", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibcc")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, "abcdefghijklmnopqrsquickbrownfoxjumpsovferthelazydo", "efghijklmnopqrstuvwuymgofvsarjsbnyqtwszjivxlipedchs")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, "helloetmyfrienhellod", "lippsixqcjvmirlippsh")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, "hi    helotheqolod", "lm    lipsxliuspsh")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, "wxabcdefghijklmoxjumpsoverthelazydoexyy", "abefghijklmnopqsbnyqtwszivxlipedchsibcc")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, "thequickbrownfoxjumpsovertheazydo", "xliuymgofvsarjsbnyqtwszivxliedchs")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, "hi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollod", "lm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppsh")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, "abcdefghijfklmnopeetrgftqazydo", "efghijklmnjopqrstiixvkjxuedchs")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, "helothequickbrownfonxjumpsgetoverthelazydo", "lipsxliuymgofvsarjsrbnyqtwkixszivxlipedchs")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, "hellomyfrie", "lippsqcjvmi")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, "eehia", "iilme")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, "bcohhellomyfrienhellodd", "fgsllippsqcjvmirlippshh")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, "helbcdhhellyomyfrienhellod&^%lomyfriendoxjumpsoverthelazydo&cd&d^", "lipfghllippcsqcjvmirlippsh&^%psqcjvmirhsbnyqtwszivxlipedchs&gh&h^")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, "hellomyfergetienhelllod", "lippsqcjivkixmirlipppsh")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, "helbcd&^%lomyfriendoxhihhello", "lipfgh&^%psqcjvmirhsblmllipps")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, "aa", "ee")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, "hi    ehi    et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellod", "lm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippsh")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, "wxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjupompsoverthelazydoexyy", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnytsqtwszivxlipedchsibcc")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, "hi    et ehia rgf he llomyfrienhehellomyfrienhhi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollodxjumpsoverthelazyddojumpsoverthelazydollod", "lm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirllm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppshbnyqtwszivxlipedchhsnyqtwszivxlipedchsppsh")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, "hello heti    get a gf hellomyfrieonhello dd", "lipps lixm    kix e kj lippsqcjvmisrlipps hh")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, "abcdefghijfklmnopqrstuvwxyzythequickbrhownfoxjumphi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodsoverthelazydo", "efghijklmnjopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtlm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshwszivxlipedchs")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, "helothequickbrownfoxjuhielazydo", "lipsxliuymgofvsarjsbnylmipedchs")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, "hi    et aheallomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ix elieppsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, "hello heti    get a gf hellomyfheti    get a mgf hellomyfrienhellodo dd", "lipps lixm    kix e kj lippsqcjlixm    kix e qkj lippsqcjvmirlippshs hh")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, "hello helowhellomyfrrienhelb&cd&^lodorld", "lipps lipsalippsqcjvvmirlipf&gh&^pshsvph")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, "yzzzzzzzzzzzzzzeheelzzzzzzzzzzz", "cddddddddddddddiliipddddddddddd")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, "bcohhellomyfrieythequickbrownfoxthequickbhetinhellodd", "fgsllippsqcjvmicxliuymgofvsarjsbxliuymgoflixmrlippshh")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, "hhellomyffrienhellod", "llippsqcjjvmirlippsh")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, "ehi  abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjuyzwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthickbrownfoxjumpsoverthelazydoyfrienhellod", "ilm  efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnycdabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, "haaellomyfergetienhellhhehi    ehi    et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellodnhellodlod", "leeippsqcjivkixmirlippllilm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippshrlippshpsh")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, "ythequichi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodkbrownfhi    et a gf hellomyfriendoxjumpsojverthelazydo", "cxliuymglm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshofvsarjlm    ix e kj lippsqcjvmirhsbnyqtwsnzivxlipedchs")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, "helothequickbrowonfoxumpsovekrwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoexyythelazydo", "lipsxliuymgofvsasrjsbyqtwsziovabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsibccxlipedchs")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, "ef", "ij")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, "helloetmyfrienhellodhequicokbrownfoxjumpsoverthelzazydogod", "lippsixqcjvmirlippshliuymgsofvsarjsbnyqtwszivxlipdedchsksh")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, "helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetidheloworld", "lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmhlipsasvph")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, "erghi", "ivklm")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, "hhellomyfriengfrieonhellohellodnhellodlod", "llippsqcjvmirkjvmisrlippslippshrlippshpsh")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, "helothequickbrownfoxjumpsgmetovehrthelazydo", "lipsxliuymgofvsarjsbnyqtwkqixszilvxlipedchs")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, "hellb&helothequickbrownfoxjumpsgetoverthelazydocd&^frietrogf", "lippf&lipsxliuymgofvsarjsbnyqtwkixszivxlipedchsgh&^jvmixvskj")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, "ythequichi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodkbrownfhi    eyzzzzzzzzzzzzzzzzzzzzzzzzzt a gf hellomyfriendoxjumpsojverthelazydo", "cxliuymglm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshofvsarjlm    icdddddddddddddddddddddddddx e kj lippsqcjvmirhsbnyqtwsnzivxlipedchs")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, "lehelhi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodlomyferienhellodt", "piliplm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshpsqcjivmirlippshx")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, "hi    et ahellomyfriendoxjumupsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ix elippsqcjvmirhsbnyqytwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, "hi    et a gfi hellomyfrie", "lm    ix e kjm lippsqcjvmi")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, "hello helowhellomyhellomyfrienhelb&cd&^lodfrrienhelb&cd&^lodorld", "lipps lipsalippsqclippsqcjvmirlipf&gh&^pshjvvmirlipf&gh&^pshsvph")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, "hi    et a rgf hellomyfrietnhelb&cd&^lod", "lm    ix e vkj lippsqcjvmixrlipf&gh&^psh")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, "hi    et a gf lhgfrieonhelloellomyfrie", "lm    ix e kj plkjvmisrlippsippsqcjvmi")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, "hellomyfrieonhellod", "lippsqcjvmisrlippsh")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, "helbcd&^hellomyfrienhellodellomyfrienhellood%lomyfriendoxhihhello", "lipfgh&^lippsqcjvmirlippshippsqcjvmirlippssh%psqcjvmirhsblmllipps")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, "get", "kix")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, "helhlellllthi", "liplpippppxlm")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, "helloetmyfrienhellohellomyfrienhellodrownfoxjumpsoverthelazydothequickbhetid", "lippsixqcjvmirlippslippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsxliuymgoflixmh")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, "hi    et ehia rgf he llomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazyollod", "lm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedcsppsh")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, "hi    ehi   l et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellod", "lm    ilm   p ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippsh")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, "hbcd&^%eo", "lfgh&^%is")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, "ohhelolomyfetrienhellrgf", "sllipspsqcjixvmirlippvkj")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, "thequicukbheti    get a gf hellomyfrienhellodrownfoxjumpsoverthelazydo", "xliuymgyoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwszivxlipedchs")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, "ythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumhello wlorldpsoveletthelazydosoverthelazydojumpsoverthelazydo", "cxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqlipps apsvphtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchs")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, "helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigbhetiid", "lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkflixmmh")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, "hellomyfrrienhelb&cdlod", "lippsqcjvvmirlipf&ghpsh")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, "helowythequicckbrownfhihi    et a gf hellomyfriendorld", "lipsacxliuymggofvsarjlmlm    ix e kj lippsqcjvmirhsvph")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, "hello helhi    ergft a gf helloetmyfrthi    et a gf helloetmyfrienhellodhequickbrownfoxjumpesovoworld", "lipps liplm    ivkjx e kj lippsixqcjvxlm    ix e kj lippsixqcjvmirlippshliuymgofvsarjsbnyqtiwszsasvph")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, "abcdefghijklmnopqrstuvwxwxabcdefghijklmnopqrstuvwxyyzythequickbrhownfoxjumpsoverthelazydoe", "efghijklmnopqrstuvwxyzababefghijklmnopqrstuvwxyzabccdcxliuymgofvlsarjsbnyqtwszivxlipedchsi")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, "hi    ehi   l et a gf hellobcohhellomyfrieythequickbrownfoxtheequickbhetinhelloddmyfrietrgf hhellomyfriengfrieonhellohellod", "lm    ilm   p ix e kj lippsfgsllippsqcjvmicxliuymgofvsarjsbxliiuymgoflixmrlippshhqcjvmixvkj llippsqcjvmirkjvmisrlippslippsh")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, "efrgft", "ijvkjx")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, "ythequickbrownfoxjumpsoverthelazydoythequickbrownoxjumpsoverthelazydo", "cxliuymgofvsarjsbnyqtwszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchs")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, "ehehif", "ililmj")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, "woohi    et ehia rgf he llomyfrienhehellomyfrienhhi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollodxjumpsoverthelazyddojumpsoverthelazydollodlrld", "asslm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirllm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppshbnyqtwszivxlipedchhsnyqtwszivxlipedchsppshpvph")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, "hello heloworlthequickbheeti    get a gf hellomyfrienhellodrownfoxjumpsothequickbhetiverthelazydohi    etrgf hhellomyfrienhellod", "lipps lipsasvpxliuymgofliixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwsxliuymgoflixmzivxlipedchslm    ixvkj llippsqcjvmirlippsh")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, "heheti    get a gf hellomyfrieonhellyodllomyfergetienhelllob&cd&^d", "lilixm    kix e kj lippsqcjvmisrlippcshppsqcjivkixmirlipppsf&gh&^h")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, "hi    et aheallomyfriendoxjumpsoverthelazydo gf helloetmtheqoxjumpsoverthelazydoyfrienhellod", "lm    ix elieppsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliusbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, "ehelloetmhi    et ehia rgf he llomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollodgft", "ilippsixqlm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppshkjx")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, "hi e   let a gf hellomyfriend", "lm i   pix e kj lippsqcjvmirh")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, "hllelll", "lppippp")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, "hhellyomyfrielod", "llippcsqcjvmipsh")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, "thequythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumpsoverthelazydog", "xliuycxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, "hello wbcdhellhelothequickbrowonfoxumpsovekrthelazydoomyfrienhelb&cd&^lodlorld", "lipps afghlipplipsxliuymgofvsasrjsbyqtwsziovxlipedchssqcjvmirlipf&gh&^pshpsvph")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, "helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodlomyferienhellodt", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshpsqcjivmirlippshx")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, "hi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsthelazydollod", "lm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwxlipedchsppsh")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, "ft", "jx")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, "yzzzzzzzzzzzzzzzeheelzzzzzzzzzzz", "cdddddddddddddddiliipddddddddddd")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, "ythequichi", "cxliuymglm")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, "helloetmyfrienhellodhequickbrownfoxjumpsoverthelazeydog", "lippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedichsk")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, "aickbrownfoxjumpsoveletthelazydo", "emgofvsarjsbnyqtwszipixxlipedchs")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, "b&helothequickownfoxjumpsgetoverthelazydocd&^", "f&lipsxliuymgosarjsbnyqtwkixszivxlipedchsgh&^")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, "helothequickbrownfoxjumphellomyfergetienhelllodsoverthelazydo", "lipsxliuymgofvsarjsbnyqtlippsqcjivkixmirlipppshwszivxlipedchs")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, "heythequickbrownfoxjumpshi    ehi    et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellodoverthelazydoythequickbrownoxjumpsoverthelazydollomyfrietrgf", "licxliuymgofvsarjsbnyqtwlm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippshszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchsppsqcjvmixvkj")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, "df", "hj")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, "b&helothequickownfoxjumpsgetovcerthelazydocd&^", "f&lipsxliuymgosarjsbnyqtwkixszgivxlipedchsgh&^")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, "helothequickhelothequichellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydokbrownfoxumpsovekrthelazydobrownfoxjumpsoverthelazydo", "lipsxliuymgolipsxliuymglippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsofvsarjsbyqtwsziovxlipedchsfvsarjsbnyqtwszivxlipedchs")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, "hehi", "lilm")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, "thequythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumpsoverzydog", "xliuycxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqtwszivdchsk")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, "helloetmtwxxyyhequickbrownfoxjumpsovehelloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzrthelazydoyfrienhellodfoxthequickbheti", "lippsixqxabbccliuymgofvsarjsbnyqtwszilippsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddvxlipedchscjvmirlippshjsbxliuymgoflixm")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, "hemlloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetidheloworld", "liqppsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmhlipsasvph")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, "hhelloetmyfrienhellodhelazydol", "llippsixqcjvmirlippshlipedchsp")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, "hehi    ehi    et a gf hellomyfrietrogf hhellomyfrienhellodlothequickbrownfoxumpsoverthelazydo", "lilm    ilm    ix e kj lippsqcjvmixvskj llippsqcjvmirlippshpsxliuymgofvsarjsbyqtwszivxlipedchs")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, "hi e hhellomyfriengfrieonhellohellodoverthelazydoythequickbrownoxjumpsoverthelazydollomyfrietrgf  let a gf hellomyfriend", "lm i llippsqcjvmirkjvmisrlippslippshszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchsppsqcjvmixvkj  pix e kj lippsqcjvmirh")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, "ythequickbrownfoxjum", "cxliuymgofvsarjsbnyq")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, "helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodkbrownfhi", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshofvsarjlm")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, "thequicukbheti    get a gf hellomyfrienhellodrownfoxjumpsoverthhhellomyfriengfrieonhellohellodelazydo", "xliuymgyoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwszivxlllippsqcjvmirkjvmisrlippslippshipedchs")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, "helothequetovehrthelazydo", "lipsxliuyixszilvxlipedchs")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, "hi   helowythehquickbrownfhhiorlde ehi    et a gf hellomyfrietrgf hhellomyfrienhellod", "lm   lipsacxliluymgofvsarjllmsvphi ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirlippsh")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, "abcdefghijfklmnopqrstuvwxyzythequickbrhownfohi    et a ohhelolomyfrienhellodrgf hellomyfrienhellodxjumpsoverthelazydo", "efghijklmnjopqrstuvwxyzabcdcxliuymgofvlsarjslm    ix e sllipspsqcjvmirlippshvkj lippsqcjvmirlippshbnyqtwszivxlipedchs")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, "hellomyfrreienhelb&cdlod", "lippsqcjvvimirlipf&ghpsh")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, "llomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazyollod", "ppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedcsppsh")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, "hhelothequickbrowhelowythequicckbrownfhihinfoxumpsovekrthelazydo", "llipsxliuymgofvsalipsacxliuymggofvsarjlmlmrjsbyqtwsziovxlipedchs")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, "thequickbheti", "xliuymgoflixm")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, "heti    get a gf hellomyfrieonhelllo d", "lixm    kix e kj lippsqcjvmisrlippps h")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, "hi    et ehia rhelowhellomyhellomyfrienhelb&cd&^lodfrrienhelb&cd&^lodorldgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsolehelhithelazydollod", "lm    ix ilme vlipsalippsqclippsqcjvmirlipf&gh&^pshjvvmirlipf&gh&^pshsvphkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwspiliplmxlipedchsppsh")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, "fwwxy", "jaabc")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, "hhi    et a ohhellomyfrienhellodrgf hellomyfrienhellodellomyfrienhelloold", "llm    ix e sllippsqcjvmirlippshvkj lippsqcjvmirlippshippsqcjvmirlippssph")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, "helloetmthequickbrownfoxjumpsoverthelazydoyhellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumheti    get a mgf hehi    et ehia rgf hellomyfrienhellodllomyfrienhellodpsoverthelazydogfrienhellodhelazydoexyy", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchsclippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqlixm    kix e qkj lilm    ix ilme vkj lippsqcjvmirlippshppsqcjvmirlippshtwszivxlipedchskjvmirlippshlipedchsibcc")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, "helloetmtwxxyyhequickbrownfoxjhehi    et a ohhelolomyfrienhellodrgf hellomyfrienhellodlflomyfrietrgfumpsovehelloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzhi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollodzzzzzzzzzrthelazydoyfrienhellodfoxthequickbheti", "lippsixqxabbccliuymgofvsarjsbnlilm    ix e sllipspsqcjvmirlippshvkj lippsqcjvmirlippshpjpsqcjvmixvkjyqtwszilippsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddlm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppshdddddddddvxlipedchscjvmirlippshjsbxliuymgoflixm")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, "helhlellelltihi", "liplpippippxmlm")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, "bcohhellomyfyrienhellodd", "fgsllippsqcjcvmirlippshh")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, "hhelllomyfriod", "llipppsqcjvmsh")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, "hellomyfrienhellodrownfooxjumpsoverthelazydo", "lippsqcjvmirlippshvsarjssbnyqtwszivxlipedchs")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, "helloetmyfrienhellzodhequickbrownfoxjumpsoverthelazydogodoworld", "lippsixqcjvmirlippdshliuymgofvsarjsbnyqtwszivxlipedchskshsasvph")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, "hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumpsoverthelazydog", "lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, "hellomyfrienhellodrownfoxjuhelothequickbrownfoxjumpsgetoverthelazydompsoverthelazydojumpsoverthelazydo", "lippsqcjvmirlippshvsarjsbnylipsxliuymgofvsarjsbnyqtwkixszivxlipedchsqtwszivxlipedchsnyqtwszivxlipedchs")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, "yzzzzzzzzzzzzzythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumhello wlorldpsoveletthelazydosoverthelazydojumpsoverthelazydozzzzzzzzzzzz", "cdddddddddddddcxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqlipps apsvphtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsdddddddddddd")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, "ythequichi    et a gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodkbrownfhi    eyzzzzzzzzzzzhelloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigbhetiidoxjumpsojverthelazydo", "cxliuymglm    ix e kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshofvsarjlm    icdddddddddddlippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkflixmmhsbnyqtwsnzivxlipedchs")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, "yzzzzzzzzzzzzzzeheelzzzzzzzzzzzz", "cddddddddddddddiliipdddddddddddd")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, "etrgf", "ixvkj")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, "hi l   ehi   l et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellod", "lm p   ilm   p ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippsh")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, "yzhzzzzzzzzzzzzzzeheelzzzzzzzzzzz", "cdlddddddddddddddiliipddddddddddd")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, "ythequickbrownfoxjumpsovownoxjumpsoverthelazydo", "cxliuymgofvsarjsbnyqtwszsarsbnyqtwszivxlipedchs")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, "hi    et ahewxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjupompsoverthelazydoexyyllomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ix eliabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnytsqtwszivxlipedchsibccppsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, "yywahellomyfriendoxjumupsoverthelazydoxy", "ccaelippsqcjvmirhsbnyqytwszivxlipedchsbc")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, "hhellyoomyfrielod", "llippcssqcjvmipsh")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, "bcohhellhomyfrienhellodd", "fgsllipplsqcjvmirlippshh")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, "ehelothequickbrownfonxjumpsgetoverthelazydot", "ilipsxliuymgofvsarjsrbnyqtwkixszivxlipedchsx")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, "hlel", "lpip")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, "helloetmyfrthi", "lippsixqcjvxlm")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, "hellomyfergetienfhelllod", "lippsqcjivkixmirjlipppsh")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, "helowythequicckbrownfhihi    ethhelothequickbrownfoxumpsovekrthelazydo a gf hellomyfriendorld", "lipsacxliuymggofvsarjlmlm    ixllipsxliuymgofvsarjsbyqtwsziovxlipedchs e kj lippsqcjvmirhsvph")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, "hello helhi    ergft a gf helloetmyfrthi    et a gf helloetmyfrienhellodhequickbrownfoxjumpesovow orld", "lipps liplm    ivkjx e kj lippsixqcjvxlm    ix e kj lippsixqcjvmirlippshliuymgofvsarjsbnyqtiwszsa svph")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, "ohhhelllellomyfrienhellod", "slllipppippsqcjvmirlippsh")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, "eff", "ijj")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, "b&heythequickbrownfoxjumpsovownoxjumpsoverthelazydolothequicbcohhellhomyfrienhelloddkownfoxjumpsgetoverthelazydocd&^", "f&licxliuymgofvsarjsbnyqtwszsarsbnyqtwszivxlipedchspsxliuymgfgsllipplsqcjvmirlippshhosarjsbnyqtwkixszivxlipedchsgh&^")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, "h eti    get a mgf hellomyfrienhellod", "l ixm    kix e qkj lippsqcjvmirlippsh")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, "hellomyfrietnhelb&cd&^lod", "lippsqcjvmixrlipf&gh&^psh")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, "b&cdheythequickbrownfoxjumpshi", "f&ghlicxliuymgofvsarjsbnyqtwlm")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, "helhlomyfriend", "liplpsqcjvmirh")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, "bcdhhelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzellomyfrienhelb&cd&^lod", "fghllippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddippsqcjvmirlipf&gh&^psh")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, "eeewxabcdefghijklmohelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzxjumpsoverthelazydoexyyt", "iiiabefghijklmnopqslippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddbnyqtwszivxlipedchsibccx")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, "hellhi    ehi    et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellodoomyfrienhhi    ehi    et a gf hellomyfrietrogf hhhellomyfrienhellodeod", "lipplm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippshssqcjvmirllm    ilm    ix e kj lippsqcjvmixvskj lllippsqcjvmirlippshish")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, "hhelothequickbrowhelhowythequicckbrownfhihinfoxumpsovekrthelazydo", "llipsxliuymgofvsaliplsacxliuymggofvsarjlmlmrjsbyqtwsziovxlipedchs")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, "hi    et a rg f hellomyfrietnhelb&cd&^lod", "lm    ix e vk j lippsqcjvmixrlipf&gh&^psh")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, "bcohhellomyfyrienhellodwxabcdefghijklmoxjumpsoverthelazydoexyyd", "fgsllippsqcjcvmirlippshabefghijklmnopqsbnyqtwszivxlipedchsibcch")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, "hi    et a helolomyfrienhellodrgf hellomyfrienhellod", "lm    ix e lipspsqcjvmirlippshvkj lippsqcjvmirlippsh")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, "helolomyfrienhellorgf", "lipspsqcjvmirlippsvkj")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, "ehelloetmhi    et ehia rgf he llomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydolleodgft", "ilippsixqlm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppishkjx")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, "heeloo", "liipss")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, "bcohhellomyfyrienhellodwxabcdefghijklmoxjumpsovertyhelazydoexyyd", "fgsllippsqcjcvmirlippshabefghijklmnopqsbnyqtwszivxclipedchsibcch")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, "fhellfomyfrie", "jlippjsqcjvmi")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, "gget", "kkix")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, "abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjuyzwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthickbrownfoxjumpsodverthelazydoyfrienhellod", "efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnycdabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmgofvsarjsbnyqtwshzivxlipedchscjvmirlippsh")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, "heelazydo", "liipedchs")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, "eeetrwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjupompsoverthelazydoexyygft", "iiixvabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnytsqtwszivxlipedchsibcckjx")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, "helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodsoverthelazydo", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshwszivxlipedchs")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, "helloetmthequickbrowoxjumpsoverthelazydoyfrieunhellodget", "lippsixqxliuymgofvsasbnyqtwszivxlipedchscjvmiyrlippshkix")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, "ahellomyfriendoxjumupsoverthelazydo", "elippsqcjvmirhsbnyqytwszivxlipedchs")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, "helowythehquickbrownfhhiorlde", "lipsacxliluymgofvsarjllmsvphi")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, "ithi", "mxlm")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, "bcohhellomyfyrienhellodwxabcdefghijklmoxjumpsovertyhelazydoexyyhellomyfrienhelb&cd&^loddeeetrgft", "fgsllippsqcjcvmirlippshabefghijklmnopqsbnyqtwszivxclipedchsibcclippsqcjvmirlipf&gh&^pshhiiixvkjx")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, "habcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoi    get a gf helrlomyfrieonhello d", "lefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsm    kix e kj lipvpsqcjvmisrlipps h")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, "hellomyfrietrogf", "lippsqcjvmixvskj")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, "habcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoi", "lefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsm")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, "ythequickbrowunfoxthequickbheti", "cxliuymgofvsayrjsbxliuymgoflixm")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, "bcohhellomyfyrienhellofdwxabcdefghijklmoxjumpsovertyhelazydoexyyd", "fgsllippsqcjcvmirlippsjhabefghijklmnopqsbnyqtwszivxclipedchsibcch")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, "habcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelcazydoi    t a gf hellomyfrieonhello d", "lefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipgedchsm    x e kj lippsqcjvmisrlipps h")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, "hi    et ehia rgf he llomyfrihi    et a helolomyfrienhellodrgf hellomyfrienhellodverthelazyollod", "lm    ix ilme vkj li ppsqcjvmlm    ix e lipspsqcjvmirlippshvkj lippsqcjvmirlippshzivxlipedcsppsh")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, "helhlellelltiihi", "liplpippippxmmlm")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, "ohhhelllellomyfrienheellod", "slllipppippsqcjvmirliippsh")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, "hellomyfrilehelhi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodlomyferienhellodtgf", "lippsqcjvmpiliplm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshpsqcjivmirlippshxkj")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, "helothequickbrowonfoxumpsovekrwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelahelflomyfrietrgfzydoexyythelazydo", "lipsxliuymgofvsasrjsbyqtwsziovabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipelipjpsqcjvmixvkjdchsibccxlipedchs")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, "hhellyomyfrienyhello", "llippcsqcjvmirclipps")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, "hhellyomyfriehello heloworlthequickbheti    get a gf hellomyfrienhellodrownfoxjumpsothequickbhetiverthelazydonyhello", "llippcsqcjvmilipps lipsasvpxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtwsxliuymgoflixmzivxlipedchsrclipps")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, "ohhhelllellomyfriabcdefghijfklmnopeetrgftqrstuvwxyzythequickbrhownfoxjumpsoverthelahzydoenhellod", "slllipppippsqcjvmefghijklmnjopqrstiixvkjxuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipeldchsirlippsh")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, "thequythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxojumpsoverthelazydog", "xliuycxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbsnyqtwszivxlipedchsk")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, "hellomyfrienhellodlflomyfrietrgf", "lippsqcjvmirlippshpjpsqcjvmixvkj")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, "hi    et a rgf hellomyfrietnhelb&bcdhhelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzellomyfrienhelb&cd&^lodcd&^lod", "lm    ix e vkj lippsqcjvmixrlipf&fghllippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddippsqcjvmirlipf&gh&^pshgh&^psh")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, "helxloetmthequickbrowoxjumpsoverthelazydoyfrieunhellodget", "lipbpsixqxliuymgofvsasbnyqtwszivxlipedchscjvmiyrlippshkix")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, "helhlellelletiihi", "liplpippippixmmlm")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, "abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjuyzwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthickbrownfoxjumpsodverthyfrienhellod", "efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnycdabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmgofvsarjsbnyqtwshzivxlcjvmirlippsh")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, "abcdefghijklmnopqrsteuvwxwxabcdefghijklmnopqrstuvwxyyzythequickbrhownfoxjsumpsoverthelazydoe", "efghijklmnopqrstuvwxiyzababefghijklmnopqrstuvwxyzabccdcxliuymgofvlsarjsbnwyqtwszivxlipedchsi")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, "hi    etrgf hhellomyfrienhellodehi  abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjuyzwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthickbrownfoxjumpsoverthelazydoyfrienhellod", "lm    ixvkj llippsqcjvmirlippshilm  efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnycdabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, "hhellomyfriengrieonhellohellodnhellodlod", "llippsqcjvmirkvmisrlippslippshrlippshpsh")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, "hhellyomyfriehello", "llippcsqcjvmilipps")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, "bcd&hellomoyfrienhellodrownfoxjumpsoverthhhellomyfriengfrieonhellohellodelazydo%", "fgh&lippsqscjvmirlippshvsarjsbnyqtwszivxlllippsqcjvmirkjvmisrlippslippshipedchs%")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, "hellomyfrienhellodrownfoxjuhelothequickbrownfoxjumpsgetoverthelazydompsoverthelazydojumhellomyfrienheodpsoverthelazydo", "lippsqcjvmirlippshvsarjsbnylipsxliuymgofvsarjsbnyqtwkixszivxlipedchsqtwszivxlipedchsnyqlippsqcjvmirlishtwszivxlipedchs")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, "wxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydooexyy", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchssibcc")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, "hi    elt a rgf hellomyfrienhellod", "lm    ipx e vkj lippsqcjvmirlippsh")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, "heloloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzhhelloetmyfrienhellodhelazydolzzzzzzzzzzzzzzzz", "lipspsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddllippsixqcjvmirlippshlipedchspdddddddddddddddd")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, "helhi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsovebcohhellomyfyrienhelloddrthelazydoyfrienhellodlomyferienhellod", "liplm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszifgsllippsqcjcvmirlippshhvxlipedchscjvmirlippshpsqcjivmirlippsh")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, "helflomyfriietrgf", "lipjpsqcjvmmixvkj")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, "ehiabcdefghijklmnopqrwnfxjumpsoveletthelazydoa", "ilmefghijklmnopqrstuvarjbnyqtwszipixxlipedchse")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, "healloetmyfrienhellodhequickbrownfoxjumpsoverthelazeydog", "lieppsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedichsk")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, "lhgfrieonhelloellomyfrie", "plkjvmisrlippsippsqcjvmi")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, "hhellylomyfrienhellod", "llippcpsqcjvmirlippsh")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, "hfsoverthigfthequickbhetid", "ljwszivxlmkjxliuymgoflixmh")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, "haaellomyfergetieinhellhhehi    ehi    et a gf hellomyfrietrgf hhelloemyfriengfrieonhellohellodnhellodlod", "leeippsqcjivkixmimrlippllilm    ilm    ix e kj lippsqcjvmixvkj llippsiqcjvmirkjvmisrlippslippshrlippshpsh")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, "yywbcdhellhelothequickbrowonfoxumpsovekrthelazydoomyfrienhelb&cd&^lodlorldwxy", "ccafghlipplipsxliuymgofvsasrjsbyqtwsziovxlipedchssqcjvmirlipf&gh&^pshpsvphabc")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, "bcdhellomyfrieonhellod&^%", "fghlippsqcjvmisrlippsh&^%")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, "aheallomyfriendoxjumpsoverthelazydo", "elieppsqcjvmirhsbnyqtwszivxlipedchs")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, "aheallomyfriendoxjumpsoverthwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsovierthielazydo", "elieppsqcjvmirhsbnyqtwszivxlabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszmivxlmipedchs")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, "hellomyfergetienhi    et ahellomyfriendoxjumupsoverthelazydo gf helloetmpsoverthelazydoyfrienhellodfhelllod", "lippsqcjivkixmirlm    ix elippsqcjvmirhsbnyqytwszivxlipedchs kj lippsixqtwszivxlipedchscjvmirlippshjlipppsh")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, "hhellohelloetmyfrienhellodhequickbrownfoxjumpsoverthelazydogodoworldmyfrienhellodeod", "llippslippsixqcjvmirlippshliuymgofvsarjsbnyqtwszivxlipedchskshsasvphqcjvmirlippshish")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, "hellomyfrienhellodlflomyfrietrgfumpsovehelloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzhi", "lippsqcjvmirlippshpjpsqcjvmixvkjyqtwszilippsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddlm")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, "helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoveorthigfthequickbhetidheloworld", "lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszisvxlmkjxliuymgoflixmhlipsasvph")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, "helloetmtwxxyyhequickbrownfoxjumpsovehelloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzrthelazydoyfrienhellod", "lippsixqxabbccliuymgofvsarjsbnyqtwszilippsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddvxlipedchscjvmirlippsh")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, "eflie", "ijpmi")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, "ohhelyfrienhellood", "sllipcjvmirlippssh")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, "ehellioetmhi", "ilippmsixqlm")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, "bcohhellomyfhi e hhellomyfriengfrieonhellohellodoverthelazydoythequickbrownoxjumpsoverthelazydollomyfrietrgf  let a gf hellomyfriendyrienhellodwxabcdefghijklmoxjumpsovertyhelazydoexyyd", "fgsllippsqcjlm i llippsqcjvmirkjvmisrlippslippshszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchsppsqcjvmixvkj  pix e kj lippsqcjvmirhcvmirlippshabefghijklmnopqsbnyqtwszivxclipedchsibcch")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, "ahellomyfriendoxjumupsoverthelaefzydo", "elippsqcjvmirhsbnyqytwszivxlipeijdchs")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, "hellomyfrieonhenllod", "lippsqcjvmisrlirppsh")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, "hlelloetmtheqoxjumpsoverthelazydoyfrienhellod", "lpippsixqxliusbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, "hi    helothelbcd&^%lomyfriendoxhihhelloheqolod", "lm    lipsxlipfgh&^%psqcjvmirhsblmllippsliuspsh")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, "helloomyfrienhhi    ehi    et a gf hellomyfrietrogf hhellohehetimyfrienhellodeod", "lippssqcjvmirllm    ilm    ix e kj lippsqcjvmixvskj llippslilixmqcjvmirlippshish")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, "hl", "lp")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, "helhii", "liplmm")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, "hellomyfriendoxjumpsojvertaheallomyfriendoxjumpsoverthelazydoazydo", "lippsqcjvmirhsbnyqtwsnzivxelieppsqcjvmirhsbnyqtwszivxlipedchsedchs")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, "bythequickbrownfhi    et a gf helbcd&^%lomyfriendoxjumpsoheti    get a gf hellomyferienhellodd&d^", "fcxliuymgofvsarjlm    ix e kj lipfgh&^%psqcjvmirhsbnyqtwslixm    kix e kj lippsqcjivmirlippshh&h^")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, "yzzzzzzzzzzzzzythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumhello wlorldpsoveletthelazydozz", "cdddddddddddddcxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqlipps apsvphtwszipixxlipedchsdd")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, "hellomyfrienhellodverthelazyollod", "lippsqcjvmirlippshzivxlipedcsppsh")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, "eheihif", "ilimlmj")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, "helothequickbrownfoxjumtpsgmetovehrthelazydo", "lipsxliuymgofvsarjsbnyqxtwkqixszilvxlipedchs")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, "hi    helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzet a rgf hellomyfrietnhelb&cd&^lod", "lm    lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddix e vkj lippsqcjvmixrlipf&gh&^psh")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, "ythequickbrownfoxthuickbheti", "cxliuymgofvsarjsbxlymgoflixm")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, "hehelloomyfrienhhi    ehi    et a gf hellomyfrietrogf hhellomybythequickbrownfhifrienhellodeodloo", "lilippssqcjvmirllm    ilm    ix e kj lippsqcjvmixvskj llippsqcfcxliuymgofvsarjlmjvmirlippshishpss")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, "wxabcdefghijklmnopqrstuvwxyzythequickbrhowhelloetmthequickbrownfoxjumpsoverthelazydoyhellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumhetinfoxjupmpsoverthelazydoexyy", "abefghijklmnopqrstuvwxyzabcdcxliuymgofvlsalippsixqxliuymgofvsarjsbnyqtwszivxlipedchsclippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqlixmrjsbnytqtwszivxlipedchsibcc")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, "hi  df  et ehia rgf he llomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazyollod", "lm  hj  ix ilme vkj li ppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedcsppsh")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, "fhellfomyfrieheeloo", "jlippjsqcjvmiliipss")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, "heythequickbrownfoxjumpshi    ehi    et a gf hellomyfrietrgf hhellomyfriengfrieonhellohellodoverthelazydoythequickbrownoxjumpsoverthelazydollllomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydolleodgftomyfrietrgf", "licxliuymgofvsarjsbnyqtwlm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrlippslippshszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchsppppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppishkjxsqcjvmixvkj")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, "helloetmyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbheohhellomyfriendtidftd", "lippsixqcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflisllippsqcjvmirhxmhjxh")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, "yzzzzzzzzzzzzzzzzzzzzzzzzhelb&heythequickbrownfoxjumpsovownoxjumpsoverthelazydolothequicbcohhellhomyfrienhelloddkownfoxjumpsgetoverthelazydocd&^", "cddddddddddddddddddddddddlipf&licxliuymgofvsarjsbnyqtwszsarsbnyqtwszivxlipedchspsxliuymgfgsllipplsqcjvmirlippshhosarjsbnyqtwkixszivxlipedchsgh&^")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, "thequythequickbrownfoxthequickbheti    get a gf hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoerthelazydojumpsoverthelazydoickbrownfoxojumpsoverthelazydog", "xliuycxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsivxlipedchsnyqtwszivxlipedchsmgofvsarjsbsnyqtwszivxlipedchsk")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, "helothequickhelothequichellomyfrienhelloddrownfoxjumpsoverthelazydojumpsoverthelazydokbrownfoxumpsovekrthelazydobrownfoxjumpsoverthelazydo", "lipsxliuymgolipsxliuymglippsqcjvmirlippshhvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsofvsarjsbyqtwsziovxlipedchsfvsarjsbnyqtwszivxlipedchs")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, "hhellomyfriengfrieonhellohellodoverthelazydoythequickbrownoxjumpsoverthelazydollllomyfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydolleodgftomyfrietrgf", "llippsqcjvmirkjvmisrlippslippshszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchsppppsqcjvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppishkjxsqcjvmixvkj")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, "hellomyfrienhellodlflomyfrietrgfumpsoveheylloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzhi", "lippsqcjvmirlippshpjpsqcjvmixvkjyqtwszilicppsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddlm")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, "helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzet", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddix")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, "ohhellomyfrienheellod", "sllippsqcjvmirliippsh")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, "iheheti", "mlilixm")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, "helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodlomyferienhellodtgf", "lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshpsqcjivmirlippshxkj")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, "hello heti    get a gf hellomyllo dd", "lipps lixm    kix e kj lippsqcpps hh")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, "bcohhellomyfyrienhellodwxabcdefghijklmoxjumpsoevertyhelazydoexyyhellomyfrienhelb&cd&^loddeeetrgft", "fgsllippsqcjcvmirlippshabefghijklmnopqsbnyqtwsizivxclipedchsibcclippsqcjvmirlipf&gh&^pshhiiixvkjx")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, "f", "j")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, "eehhi    et a gf helloetmthelquickbrownfoxjumpsohverthelazydoyfrienhellodia", "iillm    ix e kj lippsixqxlipuymgofvsarjsbnyqtwslzivxlipedchscjvmirlippshme")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, "heti    get a mgf hellomyfrienhellodhl", "lixm    kix e qkj lippsqcjvmirlippshlp")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, "hellomyfrienhellodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickhelloetmthequickbrowoxjumpsoverthelazydoyfrieunhellodgetbrownfoxjumpsoveletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumpsoverthelazydog", "lippsqcjvmirlippshvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgolippsixqxliuymgofvsasbnyqtwszivxlipedchscjvmiyrlippshkixfvsarjsbnyqtwszipixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, "thequhelothequickbrownfoxjumpsgetovehrthelazydoyfrienhellodrownfoxjumpsoverthelazydo", "xliuylipsxliuymgofvsarjsbnyqtwkixszilvxlipedchscjvmirlippshvsarjsbnyqtwszivxlipedchs")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, "helolomyfrienhhelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodellorgf", "lipspsqcjvmirllippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshippsvkj")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, "hellomyferienhelhabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelazydoiod", "lippsqcjivmirliplefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipedchsmsh")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, "helloetmtwxxyyhequickbrownfoxjumpsovehelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzrthelazydoyfrienhellod", "lippsixqxabbccliuymgofvsarjsbnyqtwszilippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddvxlipedchscjvmirlippsh")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, "ythequichbcdeeetrwxabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjupompsoverthelazydoexyygft&^%eohi", "cxliuymglfghiiixvabefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnytsqtwszivxlipedchsibcckjx&^%islm")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, "heeoloo", "liispss")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, "helhi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsovhhellyoomyfrieloderthelazydoyfrienhellodlomyferienhellod", "liplm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszllippcssqcjvmipshivxlipedchscjvmirlippshpsqcjivmirlippsh")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, "hellomyfrienhellodxjumpsoverthelazydo", "lippsqcjvmirlippshbnyqtwszivxlipedchs")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, "aickbrownfoxjhumpsoveletthelazydo", "emgofvsarjsbnlyqtwszipixxlipedchs")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, "hemlloetmyfrienhelloyzwxabcdefghcijklmnopqrsjtuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetidheloworld", "liqppsixqcjvmirlippscdabefghijklgmnopqrstuvwnxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmhlipsasvph")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, "hhellomyfriengfrieonhellohellodoverthelazydoythequickbrownoxjumpsoverthelazydollomyfrietrgf", "llippsqcjvmirkjvmisrlippslippshszivxlipedchscxliuymgofvsarsbnyqtwszivxlipedchsppsqcjvmixvkj")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, "helbcdhhellyomyfrienhellod&^%lomyfriendoxjumpsovertlhelazydo&cd&d^", "lipfghllippcsqcjvmirlippsh&^%psqcjvmirhsbnyqtwszivxplipedchs&gh&h^")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, "hi    et a gf helllomyfrienhellood", "lm    ix e kj lipppsqcjvmirlippssh")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, "hellomyfrienhellodrownfoxjumpsothequickbhetiverthelazydohi", "lippsqcjvmirlippshvsarjsbnyqtwsxliuymgoflixmzivxlipedchslm")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, "hhelloetmyhi    et a gf hellomyfriendfrienhellodhelazydol", "llippsixqclm    ix e kj lippsqcjvmirhjvmirlippshlipedchsp")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, "wlorld", "apsvph")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, "ythehelloetmthelquickbrownfoxjumpsoverthelhellomyfrienhellodellomyfrienhelloodazydoyienhellodnfhi", "cxlilippsixqxlipuymgofvsarjsbnyqtwszivxliplippsqcjvmirlippshippsqcjvmirlippsshedchscmirlippshrjlm")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, "hellohehi    et a ohhelolomyfrienhellodrgf hellomyfrienhellodlflomyfrietrgfetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyy", "lippslilm    ix e sllipspsqcjvmirlippshvkj lippsqcjvmirlippshpjpsqcjvmixvkjixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibcc")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, "helolnhello dd", "lipsprlipps hh")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, "ehi  abcdefghijklmnopqrstuvwxyzythequickbrhownfoxjusmpsoverthelazydoe  et a gf helloetmthelquickbrownfoxjumpsoverthelazydoyfrienhellod", "ilm  efghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnywqtwszivxlipedchsi  ix e kj lippsixqxlipuymgofvsarjsbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, "ythbequickbrownfhi    et a gf helbcd&^%lomyfriendoxjumpsoverthelazydo", "cxlfiuymgofvsarjlm    ix e kj lipfgh&^%psqcjvmirhsbnyqtwszivxlipedchs")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, "hellomdyfriendoxjumpsojverthelazydo", "lippsqhcjvmirhsbnyqtwsnzivxlipedchs")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, "helloetmtheqoxjumpsoverthelazydoyfrienhellod", "lippsixqxliusbnyqtwszivxlipedchscjvmirlippsh")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, "helloetmyfrienhellodhequickbrownhellomyfrietnhelb&bcdhhelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzellomyfrienhelb&cd&^lodcd&^lodfoxjumpsoverthelazydogod", "lippsixqcjvmirlippshliuymgofvsarlippsqcjvmixrlipf&fghllippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddippsqcjvmirlipf&gh&^pshgh&^pshjsbnyqtwszivxlipedchsksh")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, "helbcdhhellyom&yfrienhellod&^%lomyfriendoxjumpsovertlhelazydo&cd&d^", "lipfghllippcsq&cjvmirlippsh&^%psqcjvmirhsbnyqtwszivxplipedchs&gh&h^")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, "helbcdhhellyofmyfrienhellod&^%lomyfriendoxjumpsovertlhelazydo&cd&d^", "lipfghllippcsjqcjvmirlippsh&^%psqcjvmirhsbnyqtwszivxplipedchs&gh&h^")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, "habcdefghijklmnopqrstuvwxyzy thequickbrhownfoxjumpsoverthelaziydoi    get a gf helrlomyfrieonhello d", "lefghijklmnopqrstuvwxyzabcdc xliuymgofvlsarjsbnyqtwszivxlipedmchsm    kix e kj lipvpsqcjvmisrlipps h")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, "llomyfrienhehellomyfrienhellooxjumpsoverthelazyollod", "ppsqcjvmirlilippsqcjvmirlippssbnyqtwszivxlipedcsppsh")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, "hellomyfrienhellodlflomyfrietrgfumpsoveheylloetmthequicheelazydokbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzhi", "lippsqcjvmirlippshpjpsqcjvmixvkjyqtwszilicppsixqxliuymgliipedchsoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddlm")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, "yzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthi", "cdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlm")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, "helolnhelnlo", "lipsprliprps")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, "helloetmtwxxyyhequickbrownfoxjumpsovehelloetmtheabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumpsoverthelazydopsoveletthelazydoquickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzrthelazydoyfrienhellod", "lippsixqxabbccliuymgofvsarjsbnyqtwszilippsixqxliefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqtwszivxlipedchstwszipixxlipedchsuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddvxlipedchscjvmirlippsh")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, "hi    ehi    et a gf hellomyfrietrogf hhellohemlloetmyfrienhelloyzwxabcdefghcijklmnopqrsjtuvwxyzythequickbrhownfoxjumpsoverthigfthequickbhetidheloworldmyfrienhellod", "lm    ilm    ix e kj lippsqcjvmixvskj llippsliqppsixqcjvmirlippscdabefghijklgmnopqrstuvwnxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflixmhlipsasvphqcjvmirlippsh")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, "wxxyyworld", "abbccasvph")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, "bcohhellomyfhi", "fgsllippsqcjlm")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, "haaellomyfergetieinhellhhehi    ehi    et a gf hellomyfrietrgf hhelloemyfriengfrieonhellhellodn hellodlod", "leeippsqcjivkixmimrlippllilm    ilm    ix e kj lippsqcjvmixvkj llippsiqcjvmirkjvmisrlipplippshr lippshpsh")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, "heloethequickbrownfoxjumpsgmetovehrthelazydo", "lipsixliuymgofvsarjsbnyqtwkqixszilvxlipedchs")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, "yzhzzzzzzzzzzzzzzeyheelzzzzzzzzzzz", "cdlddddddddddddddicliipddddddddddd")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, "hi    et a gf helloetmthelquickbrownfoxjumpsoverthnelazydoyfrienhellod", "lm    ix e kj lippsixqxlipuymgofvsarjsbnyqtwszivxlripedchscjvmirlippsh")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, "helloetmpsoverthelazydoyfrienhellodfhelllod", "lippsixqtwszivxlipedchscjvmirlippshjlipppsh")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, "hellll", "lipppp")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, "helhlelthi", "liplpipxlm")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, "ohhellomyfrieod", "sllippsqcjvmish")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, "helothelbcd&^%lomyfriendoxhihhelloheqolod", "lipsxlipfgh&^%psqcjvmirhsblmllippsliuspsh")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, "ohhelllomyfriend", "sllipppsqcjvmirh")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, "hellhi", "lipplm")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, "thelothequickbrownfonxjumpsgetoverthelazydo", "xlipsxliuymgofvsarjsrbnyqtwkixszivxlipedchs")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, "hhhellyomyfrienhellodl", "lllippcsqcjvmirlippshp")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, "helloetmyfrienhelloyzwxabcdefghcijkqlmnopqrstuvwxyzythequickbrhownfoxjumpsoverthigfthequickbheohhellomyfriendtidftd", "lippsixqcjvmirlippscdabefghijklgmnoupqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmkjxliuymgoflisllippsqcjvmirhxmhjxh")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, "ohhelolomyfrienhellodgf", "sllipspsqcjvmirlippshkj")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, "haaellomyfergetienhellhhehi    ehi    et a gf hellomyfrietrgf hhellomyfriengfrieonheellohellodnhellodlod", "leeippsqcjivkixmirlippllilm    ilm    ix e kj lippsqcjvmixvkj llippsqcjvmirkjvmisrliippslippshrlippshpsh")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, "hhellomyfriengfrieonhelheti    get a gf hellomyfrieonhello dlohellod", "llippsqcjvmirkjvmisrliplixm    kix e kj lippsqcjvmisrlipps hpslippsh")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, "hhelyfrienhellod", "llipcjvmirlippsh")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, "b&cc^", "f&gg^")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, "helothequickbrownfhelloetmtwxxyyhequickbrownfoxjhehi    et a ohhelolomyfrienhellodrgf hellomyfrienhellodlflomyfrietrgfumpsovehelloetmthequickbhrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzhi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollodzzzzzzzzzrthelazydoyfrienhellodfoxthequickbhetioxjumpsgetoverthelazydo", "lipsxliuymgofvsarjlippsixqxabbccliuymgofvsarjsbnlilm    ix e sllipspsqcjvmirlippshvkj lippsqcjvmirlippshpjpsqcjvmixvkjyqtwszilippsixqxliuymgoflvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddlm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppshdddddddddvxlipedchscjvmirlippshjsbxliuymgoflixmsbnyqtwkixszivxlipedchs")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, "heti    get a gfrieonhello helothequickbrownfoxumpsovekrthelazydodehel", "lixm    kix e kjvmisrlipps lipsxliuymgofvsarjsbyqtwsziovxlipedchshilip")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, "hello helowhellomyfrrienhelhb&cd&^lodorld", "lipps lipsalippsqcjvvmirliplf&gh&^pshsvph")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, "bchllomyfhi", "fglppsqcjlm")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, "hi lehelhi    et ahellomyfriendoxjumpsoverthelazydo gf helloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodlomyferienhellodtlod", "lm piliplm    ix elippsqcjvmirhsbnyqtwszivxlipedchs kj lippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshpsqcjivmirlippshxpsh")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, "hhellomyfrienhellodehi", "llippsqcjvmirlippshilm")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, "helothequickbrownfoxumpsovekrthelazydodehel", "lipsxliuymgofvsarjsbyqtwsziovxlipedchshilip")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, "wolohi    et ehia rgf he llomyfrienhehellomyfrienhhi    et ehia rgf hfrienhehellomyfrienhellodrownfoxjumpsoverthelazydojumpsoverthelazydollodxjumpsoverthelazyddojumpsoverthelazydollodlrld", "aspslm    ix ilme vkj li ppsqcjvmirlilippsqcjvmirllm    ix ilme vkj ljvmirlilippsqcjvmirlippshvsarjsbnyqtwszivxlipedchsnyqtwszivxlipedchsppshbnyqtwszivxlipedchhsnyqtwszivxlipedchsppshpvph")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, "gehelloetmpsoverthelazydoyfrienhellodfhelllod", "kilippsixqtwszivxlipedchscjvmirlippshjlipppsh")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, "hellomyfrienhelleodrownfoxjumpabcdefghijklmnopqrstuvwxyzythequickbrownfoxjumhello", "lippsqcjvmirlippishvsarjsbnyqtefghijklmnopqrstuvwxyzabcdcxliuymgofvsarjsbnyqlipps")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, "heti    get a gfrieonhello helothequicikbrownfoxumpsovekrthelazydodehel", "lixm    kix e kjvmisrlipps lipsxliuymgmofvsarjsbyqtwsziovxlipedchshilip")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, "hod", "lsh")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, "hhelloehellomyfrieonhelllotmyhi    et a gf hellomyfriendfrienhellodhelazydol", "llippsilippsqcjvmisrlipppsxqclm    ix e kj lippsqcjvmirhjvmirlippshlipedchsp")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, "hhellomyfriengfrieonhelheti", "llippsqcjvmirkjvmisrliplixm")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, "ehabcdefghijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthelcazydoit", "ilefghijklmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlipgedchsmx")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, "thequythequickbrownfoxthequickbheti    get a gf hellomyfrienhelltodrownfoxjumpabcckbrownfoxjumpsovehlelletthelazydosoverthelazydojumpsoverthelazydoickbrownfoxjumpsoverzydog", "xliuycxliuymgofvsarjsbxliuymgoflixm    kix e kj lippsqcjvmirlippxshvsarjsbnyqtefggofvsarjsbnyqtwszilpippixxlipedchswszivxlipedchsnyqtwszivxlipedchsmgofvsarjsbnyqtwszivdchsk")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, "eeewxabcdefghijklmohelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzhelloetmthequickbrownfoxjumpsoverthelazydoyfrienhellodhelazydoexyyzzzzzzzzzzzzzzzzzzetzxjumpsoverthelazydoexyyt", "iiiabefghijklmnopqslippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccdddddddddddddddddlippsixqxliuymgofvsarjsbnyqtwszivxlipedchscjvmirlippshlipedchsibccddddddddddddddddddixdbnyqtwszivxlipedchsibccx")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, "ehelloetyfrienhelloyzwxabcdefghcijklmnopqrstuvwxyzythequickbrhownfoxjumpsoverthiet", "ilippsixcjvmirlippscdabefghijklgmnopqrstuvwxyzabcdcxliuymgofvlsarjsbnyqtwszivxlmix")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, "helowythequicckbrownfhihi hi    ehi   l et a gf hellobcohhellomyfrieythequickbrownfoxtheequickbhetinhelloddmyfrietrgf hhellomyfriengfrieonhellohellod   ethhelothequickbrownfoxumpsovekrthelazydo a gf helhi    let a gf hellomyfriendlomyfriendorld", "lipsacxliuymggofvsarjlmlm lm    ilm   p ix e kj lippsfgsllippsqcjvmicxliuymgofvsarjsbxliiuymgoflixmrlippshhqcjvmixvkj llippsqcjvmirkjvmisrlippslippsh   ixllipsxliuymgofvsarjsbyqtwsziovxlipedchs e kj liplm    pix e kj lippsqcjvmirhpsqcjvmirhsvph")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, "%bcd&^%", "%fgh&^%")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, "thequickbromwnfoxjumpsoverthelazydog", "xliuymgofvsqarjsbnyqtwszivxlipedchsk")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, "theqcuickbrownfoxjumpsoverthelazydog", "xliugymgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, "hi    et a gf helbcd&^%lomyfriend", "lm    ix e kj lipfgh&^%psqcjvmirh")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, "yzzzzzzzzzzzzzzzz", "cdddddddddddddddd")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, "hellogfa world", "lippskje asvph")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, "hi    et a gf helbcd&^%lomy friend", "lm    ix e kj lipfgh&^%psqc jvmirh")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, "bcdd&^%", "fghh&^%")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, "%bcdhello&^%", "%fghlipps&^%")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, "thequicerthelazydog", "xliuymgivxlipedchsk")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, "%bcdhelwxylo&^%", "%fghlipabcps&^%")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, "ehello", "ilipps")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, "yzyzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", "cdcddddddddddddddddddddddddddddddddd")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, "hellogfa worl d", "lippskje asvp h")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, "hi    et a gf hellogmyfriend", "lm    ix e kj lippskqcjvmirh")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, "%bc^d&^%", "%fg^h&^%")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, "bc&^%", "fg&^%")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, "abcdefghijklmnopqrstuvxyz", "efghijklmnopqrstuvwxyzbcd")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, "thequicerthelazydoag", "xliuymgivxlipedchsek")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, "thequicertthelazydog", "xliuymgivxxlipedchsk")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, "hellogfa", "lippskje")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, "thequickbrthequicerthelazydogownfoxjumpsoverthelazydo", "xliuymgofvxliuymgivxlipedchsksarjsbnyqtwszivxlipedchs")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, "bc&^%thequicerthelazydogbc&^%", "fg&^%xliuymgivxlipedchskfg&^%")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, "abcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyz", "efghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcd")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, "thequickbrownfoxydo", "xliuymgofvsarjsbchs")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, "thequicwkbrthequicerthelazydogownofoxjumpsoverthelazydo", "xliuymgaofvxliuymgivxlipedchsksarsjsbnyqtwszivxlipedchs")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, "thequickborownfoxydo", "xliuymgofsvsarjsbchs")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, "world", "asvph")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, "abcdefghihjklmnopqrstuvxyz", "efghijklmlnopqrstuvwxyzbcd")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, "hi    ehellot a gf hellogmyfriend", "lm    ilippsx e kj lippskqcjvmirh")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, "hi    et a gf helbcmd&^%lomyfriend", "lm    ix e kj lipfgqh&^%psqcjvmirh")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, "%b^c^d&^%", "%f^g^h&^%")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, "helbcd&^%lomy", "lipfgh&^%psqc")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, "thequickbromwnfoxjumpsovertheletazydog", "xliuymgofvsqarjsbnyqtwszivxlipixedchsk")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, "hellogmyfriend", "lippskqcjvmirh")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, "thequicekbromwnfoxjumpsoverthelazydog", "xliuymgiofvsqarjsbnyqtwszivxlipedchsk")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, "yzz", "cdd")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, "hi    ehellott a gf hellogmyfriend", "lm    ilippsxx e kj lippskqcjvmirh")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, "thkbrownfoxjumpsoverthelazydo", "xlofvsarjsbnyqtwszivxlipedchs")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, "thequickbrownfoxjumpsoverthelazydfo", "xliuymgofvsarjsbnyqtwszivxlipedchjs")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, "theqcuickbrownfoxjumpsoverthelazbydog", "xliugymgofvsarjsbnyqtwszivxlipedfchsk")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, "theqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverthelhellogmyfriendazydog", "xliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivxliplippskqcjvmirhedchsk")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, "helllogfa", "lipppskje")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, "thequickbrthequicerthelazydogownfoxjumpsovelazydo", "xliuymgofvxliuymgivxlipedchsksarjsbnyqtwszipedchs")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, "bc&^%thequicerthelazydothkbrownfoxjumpsoverthelazydo&^%", "fg&^%xliuymgivxlipedchsxlofvsarjsbnyqtwszivxlipedchs&^%")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, "bc&^hello%", "fg&^lipps%")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, "ehellott", "ilippsxx")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, "thequickbromwnfoxjumpsoverdog", "xliuymgofvsqarjsbnyqtwszivhsk")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, "hellogfa wetorld", "lippskje aixsvph")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, "wetorld", "aixsvph")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, "hi    et a gf helbcdhi    et a gf hellogmyfriend&^%lomyfriend", "lm    ix e kj lipfghlm    ix e kj lippskqcjvmirh&^%psqcjvmirh")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, "hi    et a gf helbcmd&^%lo myfriend", "lm    ix e kj lipfgqh&^%ps qcjvmirh")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, "thequicerthequicekbromwnfoxjumpsoverthelazydogthelazydog", "xliuymgivxliuymgiofvsqarjsbnyqtwszivxlipedchskxlipedchsk")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, "thequiuckbrownfoxjumpsoverthelazydo", "xliuymygofvsarjsbnyqtwszivxlipedchs")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, "bc&^%thequicerthelazydoghelbcmd&^%lobc&^%", "fg&^%xliuymgivxlipedchsklipfgqh&^%psfg&^%")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, "helbcd&^thequickbrownfoxjumpsoverthelazydo%lomy", "lipfgh&^xliuymgofvsarjsbnyqtwszivxlipedchs%psqc")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, "bc&thequicertthelazydog^%", "fg&xliuymgivxxlipedchsk^%")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, "theqthequicerthequicekbromwnfoxjumpsoverthelazydogthelazydogdog", "xliuxliuymgivxliuymgiofvsqarjsbnyqtwszivxlipedchskxlipedchskhsk")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, "hi    et  a gf helbcmld&^%lo myfriend", "lm    ix  e kj lipfgqph&^%ps qcjvmirh")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, "afbcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyz", "ejfghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcd")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, "bc&^%thequicerthelazydoghelbcmd&&^%lobc&^%", "fg&^%xliuymgivxlipedchsklipfgqh&&^%psfg&^%")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, "ehelloyzz", "ilippscdd")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, "hi r   et a gf helbcmd&^%lomyfriend", "lm v   ix e kj lipfgqh&^%psqcjvmirh")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, "gf%b^c^d&^%", "kj%f^g^h&^%")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, "thequtickborownfoxydo", "xliuyxmgofsvsarjsbchs")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, "thequicerthequicezkbromwnfoxjumpsoverthelazydogthelazydog", "xliuymgivxliuymgidofvsqarjsbnyqtwszivxlipedchskxlipedchsk")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, "bc&^%thequicerthelazydohighelbcmd&^%lobc&^%", "fg&^%xliuymgivxlipedchslmklipfgqh&^%psfg&^%")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, "hellogmythequicertthelazydogfriend", "lippskqcxliuymgivxxlipedchskjvmirh")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, "ello", "ipps")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, "hellogfa wethorld", "lippskje aixlsvph")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, "bcello&^%", "fgipps&^%")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, "hellogmyfriend&^%lomyfriend", "lippskqcjvmirh&^%psqcjvmirh")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, "yzyz", "cdcd")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, "helbcy", "lipfgc")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, "hellogmyfriend&^%lomyfriendgf", "lippskqcjvmirh&^%psqcjvmirhkj")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, "afbcdefghijklhellogfa", "ejfghijklmnoplippskje")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, "ehellot", "ilippsx")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, "theqkbrownfoxydo", "xliuofvsarjsbchs")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, "worl", "asvp")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, "thequickbrownfoxbcdd&^%ydo", "xliuymgofvsarjsbfghh&^%chs")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, "hi    et a gf helbcdhibc&^%    et a gf hellogmyfriend&^%lomyfriend", "lm    ix e kj lipfghlmfg&^%    ix e kj lippskqcjvmirh&^%psqcjvmirh")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, "worlwxyyd", "asvpabcch")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, "yzzz", "cddd")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, "ehe", "ili")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, "helbcmd&^%lomyfriend", "lipfgqh&^%psqcjvmirh")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, "hi    et a gf hellogmyfiend", "lm    ix e kj lippskqcjmirh")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, "hellogfaello", "lippskjeipps")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, "glhello", "kplipps")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, "hellogmyfriend&^%lomhi    et a gf helbcmd&^%lo myfriendfriend", "lippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%ps qcjvmirhjvmirh")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, "theqcuickabcdefghihjklmnoownfoxjumpsoverthelhellogmyfriendazydog", "xliugymgoefghijklmlnopqrssarjsbnyqtwszivxliplippskqcjvmirhedchsk")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, "yzyzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", "cdcdddddddddddddddddddddddddddddddddd")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, "heleloo", "lipipss")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, "hellogfa worwethorld", "lippskje asvaixlsvph")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, "%bcthkbrownfoxjumpsoverthelazydod&^%", "%fgxlofvsarjsbnyqtwszivxlipedchsh&^%")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, "%bcdhelwxylo&&^%", "%fghlipabcps&&^%")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, "eheellot", "iliippsx")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, "helllo ", "lippps ")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, "hi    eiend", "lm    imirh")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, "hi    et a gf helbc%bc^d&^%d&^%lomy friend", "lm    ix e kj lipfg%fg^h&^%h&^%psqc jvmirh")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, "ywxy", "cabc")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, "hwellogfa wethorld", "laippskje aixlsvph")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, "helbcmd&^%lomyfiend", "lipfgqh&^%psqcjmirh")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, "helbcdworlwxyyd&^thequickbrownfoxjumpsoverthelazydo%lomy", "lipfghasvpabcch&^xliuymgofvsarjsbnyqtwszivxlipedchs%psqc")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, "helllo", "lippps")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, "woworwethorldrlwxyyd", "asasvaixlsvphvpabcch")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, "thequiceurtthelazydog", "xliuymgiyvxxlipedchsk")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, "hellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhi s   et a gf helbcmd&^%lo myfriendfriend", "lippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlm w   ix e kj lipfgqh&^%ps qcjvmirhjvmirh")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, "hi    et  a g^f helbcmld&^%lo myfriend", "lm    ix  e k^j lipfgqph&^%ps qcjvmirh")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, "hhellogmythequicertthelazydogfriendelbcmd&^%lomyfiend", "llippskqcxliuymgivxxlipedchskjvmirhipfgqh&^%psqcjmirh")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, "hellomyfrienduvxyz", "lippsqcjvmirhyzbcd")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, "thequicerthequicezkbroomwnfoxjumpsoverthelazydogthelazydog", "xliuymgivxliuymgidofvssqarjsbnyqtwszivxlipedchskxlipedchsk")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, "fgf", "jkj")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, "yzyzzzzzzzzzzzz", "cdcdddddddddddd")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, "helbcdworlwxyyd&^thequiuckbrownfoxjumpsoverthelazydothequickbrownfoxjumpsoverthelazydo%lomy", "lipfghasvpabcch&^xliuymygofvsarjsbnyqtwszivxlipedchsxliuymgofvsarjsbnyqtwszivxlipedchs%psqc")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, "theqeutickborownfoxydo", "xliuiyxmgofsvsarjsbchs")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, "thequickbrownfoxjumpsoverthelazyd", "xliuymgofvsarjsbnyqtwszivxlipedch")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, "bc&^%thequicerthelazydothkbroswnfoxjumpsoverthelazydo&^%", "fg&^%xliuymgivxlipedchsxlofvswarjsbnyqtwszivxlipedchs&^%")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, "woworwethorlldrlwxd", "asasvaixlsvpphvpabh")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, "%b^c^d&^d%", "%f^g^h&^h%")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, "gglhello", "kkplipps")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, "%bcdheolwxylo&&^%", "%fghlispabcps&&^%")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, "thequicertthequickbrthequicerthelazydogownfoxjumpsovelazydohelazydoag", "xliuymgivxxliuymgofvxliuymgivxlipedchsksarjsbnyqtwszipedchslipedchsek")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, "hi    et a gf helbcmhelbcmd&^%lomyfriendd&^%lo myfriend", "lm    ix e kj lipfgqlipfgqh&^%psqcjvmirhh&^%ps qcjvmirh")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, "s", "w")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, "bc&^%thequicerthela^zydoghelbcmd&&^%lobc&^%", "fg&^%xliuymgivxlipe^dchsklipfgqh&&^%psfg&^%")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, "thequickborownfoxydfo", "xliuymgofsvsarjsbchjs")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, "%bcdhelwxyl%", "%fghlipabcp%")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, "thequickbromownfoxjumpsoverdog", "xliuymgofvsqsarjsbnyqtwszivhsk")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, "hellogmyfriend&^%lomyfrienehellott", "lippskqcjvmirh&^%psqcjvmirilippsxx")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, "helbcthequickbrownfoxbcdd&^%ydoy", "lipfgxliuymgofvsarjsbfghh&^%chsc")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, "ggff", "kkjj")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, "hhillogfaello", "llmppskjeipps")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, "thequicwkbrthequicerthelazydogownofoxjumpszydo", "xliuymgaofvxliuymgivxlipedchsksarsjsbnyqtwdchs")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, "worethorld", "asvixlsvph")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, "thequiceurtazydog", "xliuymgiyvxedchsk")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, "helbcmd&^%lomyfriendxy", "lipfgqh&^%psqcjvmirhbc")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, "helbcthequickbryzzoy", "lipfgxliuymgofvcddsc")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, "hwellogfa wethorldd", "laippskje aixlsvphh")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, "worwethorld", "asvaixlsvph")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, "o%bcdhelwxylo&^%", "s%fghlipabcps&^%")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, "eehello", "iilipps")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, "thequicydog", "xliuymgchsk")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, "hi    et  a g^f hhelbcd&^%lomyelbcmld&^%lo myfriend", "lm    ix  e k^j llipfgh&^%psqcipfgqph&^%ps qcjvmirh")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, "theqkbrowfnfoxydo", "xliuofvsajrjsbchs")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, "hi    et a gf helbcdhibc&^%    et a abcdefghihjklmnopqrstuvxyzllogmyfriend&^%lomyfriend", "lm    ix e kj lipfghlmfg&^%    ix e efghijklmlnopqrstuvwxyzbcdppskqcjvmirh&^%psqcjvmirh")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, "hwellogfa", "laippskje")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, "hi r  et a gf helbcmd&^%lomyfriend", "lm v  ix e kj lipfgqh&^%psqcjvmirh")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, "abcdefghijklmnopqrstuhi    et  a g^fglhello helbcmld&^%lo myfriendvwxyz", "efghijklmnopqrstuvwxylm    ix  e k^jkplipps lipfgqph&^%ps qcjvmirhzabcd")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, "thkbrownfoxjumpsoverth%bcdhelwxylo&^%elazydo", "xlofvsarjsbnyqtwszivxl%fghlipabcps&^%ipedchs")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, "bc&thequicerttheworwethorldlazydog^%", "fg&xliuymgivxxliasvaixlsvphpedchsk^%")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, "wyorlwxyyd", "acsvpabcch")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, "hi    et a gf helbcmhelbcmd&^%lomyfriendd&^%lo myfend", "lm    ix e kj lipfgqlipfgqh&^%psqcjvmirhh&^%ps qcjirh")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, "hhelbcd&^%lomyelbcmld&^%lo", "llipfgh&^%psqcipfgqph&^%ps")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, "thequickbrownfoxjumpsovworwethorlderthelazyd", "xliuymgofvsarjsbnyqtwszasvaixlsvphivxlipedch")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, "thequicwkbrthequicerthelazydogaownofoxjumpsoverthelazydo", "xliuymgaofvxliuymgivxlipedchskesarsjsbnyqtwszivxlipedchs")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, "%bdcthkbrownfoxjumpsoverthelazydod&^%", "%fhgxlofvsarjsbnyqtwszivxlipedchsh&^%")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, "worlwxd", "asvpabh")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, "herienduvxyz", "livmirhyzbcd")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, "hi    et a gf hellogmyfriiend", "lm    ix e kj lippskqcjvmmirh")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, "boc&^hello%", "fsg&^lipps%")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, "theqcuickbrownfoxjumpsoverthelazydbc&thequicerttheworwethorldlazydotheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverthelhellogmyfriendazydogg^%og", "xliugymgofvsarjsbnyqtwszivxlipedchfg&xliuymgivxxliasvaixlsvphpedchsxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivxliplippskqcjvmirhedchskk^%sk")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, "theqcuickbrownfoxjumpsoverthelazydbc&thequicerttheworwethorldlazydotheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverworlthelhellogmyfriendazydogg^%og", "xliugymgofvsarjsbnyqtwszivxlipedchfg&xliuymgivxxliasvaixlsvphpedchsxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivasvpxliplippskqcjvmirhedchskk^%sk")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, "abcdyzzefghijklmnopqrstuvxyz", "efghcddijklmnopqrstuvwxyzbcd")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, "yxwxy", "cbabc")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, "yzyzzzzzhellozzzzzzzzzzzzzzzzzzzzzzzzzzzz", "cdcdddddlippsdddddddddddddddddddddddddddd")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, "ahwellogfa wethorldd", "elaippskje aixlsvphh")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, "hi    et a gf helbcmd&^%l o myfriend", "lm    ix e kj lipfgqh&^%p s qcjvmirh")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, "hellomhellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhi s   et a gf helbcmd&^%lo myfriendfriendyfriend", "lippsqlippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlm w   ix e kj lipfgqh&^%ps qcjvmirhjvmirhcjvmirh")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, "hellogymyfriend&^%lomyfriendgf", "lippskcqcjvmirh&^%psqcjvmirhkj")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, "hellogmyfriend&^%lomhi    et a gf helbcmd&^%lo myfririend", "lippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%ps qcjvmvmirh")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, "heflbcmyd&^%lomyfriend", "lijpfgqch&^%psqcjvmirh")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, "myfriendvwxyz", "qcjvmirhzabcd")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, "theqcuickabcdefghihjklmehellotnfoxjumpsoverthelhellogmyfriendazydog", "xliugymgoefghijklmlnopqilippsxrjsbnyqtwszivxliplippskqcjvmirhedchsk")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, "thequickbrthequiceerthelazydogownfoxjumpsovelazydo", "xliuymgofvxliuymgiivxlipedchsksarjsbnyqtwszipedchs")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, "theqcuickbrownfoxjumpsoverthelazydbc&thequicerttheworwethorldlazydotheqcuickabcdefghihjklmnodpqrstuvxyzbrownfoxjumpsoverworlthelhmyfriendfriendyfriendellogmyfriendazydogg^%og", "xliugymgofvsarjsbnyqtwszivxlipedchfg&xliuymgivxxliasvaixlsvphpedchsxliugymgoefghijklmlnopqrshtuvwxyzbcdfvsarjsbnyqtwszivasvpxliplqcjvmirhjvmirhcjvmirhippskqcjvmirhedchskk^%sk")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, "thequhelbcmld&^%loicerthelazy%doag", "xliuylipfgqph&^%psmgivxlipedc%hsek")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, "%bcdhelloo&^%", "%fghlippss&^%")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, "hellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhi", "lippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlm")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, "afbcdefghijklhellogfa worl damnoyfrienduvxyz", "ejfghijklmnoplippskje asvp heqrscjvmirhyzbcd")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, "%%bc^d&^%", "%%fg^h&^%")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, "yzyzzzzzzzzzzzzzzzzzzzzzzzzzzzzztheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverthelhellogmyfriendazydogzzzz", "cdcdddddddddddddddddddddddddddddxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivxliplippskqcjvmirhedchskdddd")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, "gfs", "kjw")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, "hloglfa", "lpskpje")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, "thequicerpsoverthelazydogthelazydog", "xliuymgivtwszivxlipedchskxlipedchsk")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, "gghelbcdworlwxyyd&^thequickbrownfoxjumpsoverthelazydo%lomylhello", "kklipfghasvpabcch&^xliuymgofvsarjsbnyqtwszivxlipedchs%psqcplipps")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, "hellogmyfiend", "lippskqcjmirh")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, "thequiutckbrownfoxjumpstoverthelazydo", "xliuymyxgofvsarjsbnyqtwxszivxlipedchs")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, "helelooywxy", "lipipsscabc")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, "bc&thequicertthelazydg^%", "fg&xliuymgivxxlipedchk^%")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, "helbc%bc^d&^%d&^%lomy", "lipfg%fg^h&^%h&^%psqc")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, "hi    etabcdefghijklhellogfa  a g^f helbcmld", "lm    ixefghijklmnoplippskje  e k^j lipfgqph")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, "helllogfa wethorld", "lipppskje aixlsvph")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, "hellhi    et a gf helbcd&^%lomyfriendlogfa", "lipplm    ix e kj lipfgh&^%psqcjvmirhpskje")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, "abcdefghijklmnopqrstuhi    et  g^fglhello helbcmld&^%lo myfriendvwxyz", "efghijklmnopqrstuvwxylm    ix  k^jkplipps lipfgqph&^%ps qcjvmirhzabcd")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, "hello worlafbcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyzd", "lipps asvpejfghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcdh")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, "helbcmld&^%lo", "lipfgqph&^%ps")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, "hellogmyfriend&^%lomyfriendgfboc&^hello%", "lippskqcjvmirh&^%psqcjvmirhkjfsg&^lipps%")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, "abcdyzzefghijklmnopqrsthi    ehellot a gnduvxyz", "efghcddijklmnopqrstuvwxlm    ilippsx e krhyzbcd")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, "helbcmld", "lipfgqph")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, "heriennduvxyz", "livmirrhyzbcd")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, "hellogmyfriend&^%lomhi    et a %lo myfriendfriend", "lippskqcjvmirh&^%psqlm    ix e %ps qcjvmirhjvmirh")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, "yzzyzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", "cddcdddddddddddddddddddddddddddddddddd")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, "boc&hi    et  a g^f helbcmld&^%lo myfriend^heo%", "fsg&lm    ix  e k^j lipfgqph&^%ps qcjvmirh^lis%")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, "abcdyzzefghijklmnopqrsthi    ehellot agnduvxyz", "efghcddijklmnopqrstuvwxlm    ilippsx ekrhyzbcd")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, "thequickbromohwellogfa wethorldwnfoxjumpsoverdog", "xliuymgofvsqslaippskje aixlsvpharjsbnyqtwszivhsk")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, "hihihellogmyfriendellogmyfriiend", "lmlmlippskqcjvmirhippskqcjvmmirh")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, "bdcd&^%", "fhgh&^%")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, "thequickbrownfoxydhhillogfaelloo", "xliuymgofvsarjsbchllmppskjeippss")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, "helbcdhibc&^%", "lipfghlmfg&^%")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, "thequiutckbrownfoxjumpstovelazydo", "xliuymyxgofvsarjsbnyqtwxszipedchs")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, "bc&^%thequicerthelazydothkbroswnfoxjumpsovtheqkbrownfoxydoerthelazydo&^%", "fg&^%xliuymgivxlipedchsxlofvswarjsbnyqtwszxliuofvsarjsbchsivxlipedchs&^%")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, "theqcuickabcdefghinhjklmnopqrstuvxyzbrownfoxjumpsoverthelhellogmyfriendazydog", "xliugymgoefghijklmrlnopqrstuvwxyzbcdfvsarjsbnyqtwszivxliplippskqcjvmirhedchsk")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, "hi    et a gf helbcdhi    et a gf hellogmyftheqcuickabcdefghihjklmnoownfoxjumpsoverthelhellogmyfriendazydogriend&^%lomyfriend", "lm    ix e kj lipfghlm    ix e kj lippskqcjxliugymgoefghijklmlnopqrssarjsbnyqtwszivxliplippskqcjvmirhedchskvmirh&^%psqcjvmirh")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, "yzyzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", "cdcdddddddddddddddddddddddddddddddd")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, "herienduvxyhi    et a gf hellogmyfienddz", "livmirhyzbclm    ix e kj lippskqcjmirhhd")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, "hi    et a gf heflbcmhelbcmd&^%lomyfriendd&^%lo cmyfend", "lm    ix e kj lijpfgqlipfgqh&^%psqcjvmirhh&^%ps gqcjirh")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, "gghelbcdworlwxyyd&^thequickbrownfoxjuthequickbromownfoxjumpsoverdogmpsoverthelazydo%lomylhello", "kklipfghasvpabcch&^xliuymgofvsarjsbnyxliuymgofvsqsarjsbnyqtwszivhskqtwszivxlipedchs%psqcplipps")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, "hellogmyfrithequiend&^%lomhi s   et a gf helbcmd&^%lo myfriendfriend", "lippskqcjvmxliuymirh&^%psqlm w   ix e kj lipfgqh&^%ps qcjvmirhjvmirh")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, "ywxytheqcuickbrownfoxjumpsoverthelazydog", "cabcxliugymgofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, "hellogfa wetoorld", "lippskje aixssvph")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, "bcbcmd&^%lobc&^%", "fgfgqh&^%psfg&^%")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, "theqcuickabcdefghihjklmehellotnfoxjumpsoverthoelhellogmyfriendazydog", "xliugymgoefghijklmlnopqilippsxrjsbnyqtwszivxlsiplippskqcjvmirhedchsk")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, "abcdyzzefghijklmnopqrsthhelbcdhii    ehellot a gnduvxyz", "efghcddijklmnopqrstuvwxllipfghlmm    ilippsx e krhyzbcd")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, "gnduvxyz%bcdhelwxyl%", "krhyzbcd%fghlipabcp%")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, "hellogmyfriend&^%lomhi    et a gf helbcmd&^%lohi    et  a g^f helbcmld&^%lo myfriend myfriendfrg^fglhelloiend", "lippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%pslm    ix  e k^j lipfgqph&^%ps qcjvmirh qcjvmirhjvk^jkplippsmirh")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, "r", "v")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, "hi    et a gf helbcd&^%lomy fiend", "lm    ix e kj lipfgh&^%psqc jmirh")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, "bc&thequicertthelazydhellog^%", "fg&xliuymgivxxlipedchlippsk^%")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, "ob%", "sf%")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, "%%bc^d&hellogfa worwethorld^%", "%%fg^h&lippskje asvaixlsvph^%")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, "wxabcdefghijklmnopqrstuhi    et  a g^fglhello helbcmld&^%lo myfriendvwxyz", "abefghijklmnopqrstuvwxylm    ix  e k^jkplipps lipfgqph&^%ps qcjvmirhzabcd")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, "gfhello worlafbcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyzds", "kjlipps asvpejfghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcdhw")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, "hi    et a gftheqkbrowfnfoxydo helbcmhelbcmd&^%lomyfiriendd&^%lo myfrd", "lm    ix e kjxliuofvsajrjsbchs lipfgqlipfgqh&^%psqcjmvmirhh&^%ps qcjvh")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, "ehebc&^hello%", "ilifg&^lipps%")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, "abcdyzzefghijklmnopqrsthi    ehellot ahellhi gnduvxyz", "efghcddijklmnopqrstuvwxlm    ilippsx elipplm krhyzbcd")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, "hellogmyfienid", "lippskqcjmirmh")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, "hhelelooywxy", "llipipsscabc")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, "hellthequiuckbrownfoxjumpsoverthelazydoaaogfa worl d", "lippxliuymygofvsarjsbnyqtwszivxlipedchseeskje asvp h")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, "fgyzyzzzzzhellozzzzzzzzzzzzzzzzzzzzzzzzzzzzf", "jkcdcdddddlippsddddddddddddddddddddddddddddj")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, "thequickbeheofgyzyzzzzzhellozzzzezzzzzzzzzzzzzzzzzzzzzzzzfo", "xliuymgofilisjkcdcdddddlippsddddiddddddddddddddddddddddddjs")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, "hi    et a gf helbcdhi    et a gf helylogmyfriend&^%lomyfriend", "lm    ix e kj lipfghlm    ix e kj lipcpskqcjvmirh&^%psqcjvmirh")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, "bcdd&^%%", "fghh&^%%")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, "%bob%cd&^%", "%fsf%gh&^%")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, "hi    et  ah gf helbcmld&^%lo myfriend", "lm    ix  el kj lipfgqph&^%ps qcjvmirh")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, "hi r  et a gf helbcmd&^% lomyfriend", "lm v  ix e kj lipfgqh&^% psqcjvmirh")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, "bc&^%thequicerthelazydoghelbcmd&^%lobc&^yzyzzzzzhellozzzzzzzzzzzzzzzzzzzzzzzzzzzz%", "fg&^%xliuymgivxlipedchsklipfgqh&^%psfg&^cdcdddddlippsdddddddddddddddddddddddddddd%")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, "hellogmyfrithequickbromwnfoxjumpsoverthelazylbcmd&^%lo myfriendfriend", "lippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedcpfgqh&^%ps qcjvmirhjvmirh")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, "hi    ehellott a gf hellogmyfrielnd", "lm    ilippsxx e kj lippskqcjvmiprh")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, "worlwxdgf%b^c^d&^%", "asvpabhkj%f^g^h&^%")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, "hellogmyfrithequhellomhellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhiiend&^%lomhi s   et a gf helbcmd&^%lo myfriendfriend", "lippskqcjvmxliuylippsqlippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlmmirh&^%psqlm w   ix e kj lipfgqh&^%ps qcjvmirhjvmirh")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, "hhelelooywxys", "llipipsscabcw")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, "booc&^hello%", "fssg&^lipps%")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, "hellogmyfriend&^%lomyfrithequickbrownfoxjumpsovworwethorlderthelazydf", "lippskqcjvmirh&^%psqcjvmxliuymgofvsarjsbnyqtwszasvaixlsvphivxlipedchj")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, "bc&^%thequicertwethorldwnfoxjumpsoverdoghelazydogmd&&abc&^%", "fg&^%xliuymgivxaixlsvpharjsbnyqtwszivhsklipedchskqh&&efg&^%")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, "thequtickborobc&thequicertthelazydg^%wnfoxydo", "xliuyxmgofsvsfg&xliuymgivxxlipedchk^%arjsbchs")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, "bc&thequicerthequiceurtthelazydogttheworwethorldlazydog^%", "fg&xliuymgivxliuymgiyvxxlipedchskxxliasvaixlsvphpedchsk^%")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, "hellogmyfthequickbeheofgyzyzzzzzhellozzzzezzzzzzzzzzzzzzzzzzzzzzzzfoiend", "lippskqcjxliuymgofilisjkcdcdddddlippsddddiddddddddddddddddddddddddjsmirh")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, "thequicetazydog", "xliuymgixedchsk")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, "hellogmyfrriend&^%lomyfriendgf", "lippskqcjvvmirh&^%psqcjvmirhkj")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, "woretaahorld", "asvixeelsvph")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, "ld", "ph")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, "helelooywxyhi    eiend", "lipipsscabclm    imirh")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, "woretarahorld", "asvixevelsvph")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, "bcdd&^d%", "fghh&^h%")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, "gghelbcdworlwxyybrownfoxjumpsoverthelazydo%lomylhello", "kklipfghasvpabccfvsarjsbnyqtwszivxlipedchs%psqcplipps")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, "whellomyfrienduvxyhelbcthequickbrownfoxbcdd&^%ydoyrlwxyyd", "alippsqcjvmirhyzbclipfgxliuymgofvsarjsbfghh&^%chscvpabcch")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, "wethorldwnfoxjumpsoverdog", "aixlsvpharjsbnyqtwszivhsk")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, "etabcdefghijklhellogfa", "ixefghijklmnoplippskje")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, "hi    et sa gf helbcdhi    et a gf hellogmyfriend&^%lomyfriend", "lm    ix we kj lipfghlm    ix e kj lippskqcjvmirh&^%psqcjvmirh")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, "hellomhellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhi s   et a gf helbcmd&^%lo myfriendfyfriend", "lippsqlippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlm w   ix e kj lipfgqh&^%ps qcjvmirhjcjvmirh")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, "thequicwkbrthequicerthelazydogownofoxjumpszytdo", "xliuymgaofvxliuymgivxlipedchsksarsjsbnyqtwdcxhs")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, "thequicerthequicekbromwnfoxjumpsoverthelazydogthelazytheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverthelhellogmyfriendazydogdog", "xliuymgivxliuymgiofvsqarjsbnyqtwszivxlipedchskxlipedcxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivxliplippskqcjvmirhedchskhsk")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, "theqcuickabcdefghihjklmno%bcdhethequieceurtthelazydogydog", "xliugymgoefghijklmlnopqrs%fghlixliuymigiyvxxlipedchskchsk")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, "hellomhellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhielbcmd&^%lo myfriendfriendyfriend", "lippsqlippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlmipfgqh&^%ps qcjvmirhjvmirhcjvmirh")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, "ahellhi", "elipplm")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, "hi    et a gf helleomyfriened", "lm    ix e kj lippisqcjvmirih")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, "hi    et a g", "lm    ix e k")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, "helbcmd&^%l", "lipfgqh&^%p")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, "helbc%bc^d&^%d&^%lomworwethorld^%y", "lipfg%fg^h&^%h&^%psqasvaixlsvph^%c")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, "rgfhello worlafbcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyzds", "vkjlipps asvpejfghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcdhw")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, "myfedamnopqrstrhind", "qcjiheqrstuvwxvlmrh")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, "abcdefghijklmnopqrstuvxyo%bcdhelwxylo&^%z", "efghijklmnopqrstuvwxyzbcs%fghlipabcps&^%d")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, "hi    e g", "lm    i k")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, "ahelthequickbrownfoxydolhi", "elipxliuymgofvsarjsbchsplm")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, "thequicerthequcekbromwnfoxjumpsoverthelazydogthelazydog", "xliuymgivxliuygiofvsqarjsbnyqtwszivxlipedchskxlipedchsk")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, "bc&^%thequicyxwxyeroswnfoxjumpsoverthelazydo&^%", "fg&^%xliuymgcbabcivswarjsbnyqtwszivxlipedchs&^%")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, "bchi r  et a gf helbcmd&^% lomyfriend&thequicerthequiceurtthelazydogttheworwethorldlazydog^%", "fglm v  ix e kj lipfgqh&^% psqcjvmirh&xliuymgivxliuymgiyvxxlipedchskxxliasvaixlsvphpedchsk^%")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, "worlafbcdefghijklhellogfa", "asvpejfghijklmnoplippskje")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, "ghellogmyfrithequickbromwnfoxjumpsoverthelazylbcmd&^%lofs", "klippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedcpfgqh&^%psjw")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, "heflbklmnopqrsthilomyfriend", "lijpfopqrstuvwxlmpsqcjvmirh")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, "abcdyzzefghijklmnopqrsthi    ehellot a gnd", "efghcddijklmnopqrstuvwxlm    ilippsx e krh")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, "heyzzzbcdhibc&^%", "licdddfghlmfg&^%")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, "hello worlafbcdefghhelbcmd&^%lomyfriendijklhellogfa worl damnopqrstrhi    et a gf helmlomyfrienduvxyzd", "lipps asvpejfghijkllipfgqh&^%psqcjvmirhmnoplippskje asvp heqrstuvwxvlm    ix e kj lipqpsqcjvmirhyzbcdh")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, "yzyyzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzzz", "cdccdddddddddddddddddddddddddddddddddd")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, "abcdefghijklmnopqrstuvxyo%bcdhelhellogfa wetorldwxylo&^%z", "efghijklmnopqrstuvwxyzbcs%fghliplippskje aixsvphabcps&^%d")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, "%%bdc^d&^%", "%%fhg^h&^%")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, "thkbrothequickbromwnfoxjumpsovertheletazydogwnfoxjumpsovertabcdefghihjklmnopqrstuvxyzllogmyfriend&^%lomyfriendh%bcdhelwxylo&^%elazydo", "xlofvsxliuymgofvsqarjsbnyqtwszivxlipixedchskarjsbnyqtwszivxefghijklmlnopqrstuvwxyzbcdppskqcjvmirh&^%psqcjvmirhl%fghlipabcps&^%ipedchs")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, "helbcmlld", "lipfgqpph")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, "myfrieendvwxyz", "qcjvmiirhzabcd")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, "bc&thequricertthelazydog^%", "fg&xliuyvmgivxxlipedchsk^%")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, "thsaequicerthequcekbromwnfoxtyhequickbrthequicerthelazydogownfoxjumpsovelazydojumpsooverthelazydogthelazydog", "xlweiuymgivxliuygiofvsqarjsbxcliuymgofvxliuymgivxlipedchsksarjsbnyqtwszipedchsnyqtwsszivxlipedchskxlipedchsk")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, "bc&^%thequicehwellogfa wethorldhelazydogbc&^%", "fg&^%xliuymgilaippskje aixlsvphlipedchskfg&^%")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, "hi    et a gf helbcd&^%lomy yfriend", "lm    ix e kj lipfgh&^%psqc cjvmirh")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, "hi    et a gf helbcmd&^%lo myfrhellogmyfriend&^%lomhi    et a gf helbcmd&^%lo myfririendiend", "lm    ix e kj lipfgqh&^%ps qcjvlippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%ps qcjvmvmirhmirh")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, "yzyzzzzzzzzzzzzzzzzzzzzzzzzzzzmyfriend^heo%zzzzz", "cdcdddddddddddddddddddddddddddqcjvmirh^lis%ddddd")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, "thehelbc%bc^d&^%d&^%lomyquicerpsoverthelazydogthelazydog", "xlilipfg%fg^h&^%h&^%psqcuymgivtwszivxlipedchskxlipedchsk")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, "eeheabcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyzo", "iiliefghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcds")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, "helylogmyfriend&^%lomyfriend", "lipcpskqcjvmirh&^%psqcjvmirh")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, "theqfkbrowfnfoxydo", "xliujofvsajrjsbchs")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, "eello", "iipps")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, "bc&threquicertthelazydhellog^%", "fg&xlviuymgivxxlipedchlippsk^%")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, "hi    et a gf hiend", "lm    ix e kj lmirh")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, "hellond", "lippsrh")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, "hi    etg^f helbcmld", "lm    ixk^j lipfgqph")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, "yzzzzob%zzzzzzzzzzzzzzzzzzzzz", "cddddsf%ddddddddddddddddddddd")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, "abcdefghijklmnopqrstuhi", "efghijklmnopqrstuvwxylm")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, "hi r   et a gf helbcmd&^%lomyfiend", "lm v   ix e kj lipfgqh&^%psqcjmirh")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, "hi r  et helelooa gf helbcmd&^%lomyfriend", "lm v  ix lipipsse kj lipfgqh&^%psqcjvmirh")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, "hellomyfrienduvxyzo", "lippsqcjvmirhyzbcds")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, "myhi    et a gf heflbcmhelbcmd&^%lomyfriendd&^%lo cmyfendfriendvwxyz", "qclm    ix e kj lijpfgqlipfgqh&^%psqcjvmirhh&^%ps gqcjirhjvmirhzabcd")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, "thequicwkbrthequicerthelazydogownofoxjheleloompszydo", "xliuymgaofvxliuymgivxlipedchsksarsjsbnlipipssqtwdchs")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, "hielbecmd&^%loomyfriend", "lmipfigqh&^%pssqcjvmirh")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, "orlwxyyd", "svpabcch")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, "hello oworrld", "lipps sasvvph")
    puts "ok 934 HEP_OK_TOKEN"
    check(935, "ggfgf", "kkjkj")
    puts "ok 935 HEP_OK_TOKEN"
    check(936, "yzyzzzzzzzzzzzzzzzzzzzzzzzhellogmyfriend&^%lomhizzzzzzzzzzz", "cdcdddddddddddddddddddddddlippskqcjvmirh&^%psqlmddddddddddd")
    puts "ok 936 HEP_OK_TOKEN"
    check(937, "gabcdefghijklmnopqrstuvxyfo%bcdhelhellogfagfgf", "kefghijklmnopqrstuvwxyzbcjs%fghliplippskjekjkj")
    puts "ok 937 HEP_OK_TOKEN"
    check(938, "gf%^b^c^d&^%", "kj%^f^g^h&^%")
    puts "ok 938 HEP_OK_TOKEN"
    check(939, "thequhelbcmld&i^%loicerthelazy%doag", "xliuylipfgqph&m^%psmgivxlipedc%hsek")
    puts "ok 939 HEP_OK_TOKEN"
    check(940, "hhi    et a gf helbcmd&^%lo myfrhellogmyfriend&^%lomhi    et a gf helbcmd&^%lo myfririendiendelbcd&^%lomy", "llm    ix e kj lipfgqh&^%ps qcjvlippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%ps qcjvmvmirhmirhipfgh&^%psqc")
    puts "ok 940 HEP_OK_TOKEN"
    check(941, "hellogymyfriend&^%lomyfriendgthequickbrthequicerthelazydogownfoxjumpsoverthelazydof", "lippskcqcjvmirh&^%psqcjvmirhkxliuymgofvxliuymgivxlipedchsksarjsbnyqtwszivxlipedchsj")
    puts "ok 941 HEP_OK_TOKEN"
    check(942, "abcdetuvxyz", "efghixyzbcd")
    puts "ok 942 HEP_OK_TOKEN"
    check(943, "hhillogfaell%b^c^d&^d%o", "llmppskjeipp%f^g^h&^h%s")
    puts "ok 943 HEP_OK_TOKEN"
    check(944, "bc&^%uthequicertdhelazydohigheblbcmd&^%lobc&^%", "fg&^%yxliuymgivxhlipedchslmklifpfgqh&^%psfg&^%")
    puts "ok 944 HEP_OK_TOKEN"
    check(945, "rworl", "vasvp")
    puts "ok 945 HEP_OK_TOKEN"
    check(946, "hellogymyfriend&^%lomyfrriendgf", "lippskcqcjvmirh&^%psqcjvvmirhkj")
    puts "ok 946 HEP_OK_TOKEN"
    check(947, "heflbcmhelbcmd&^%lomyfriendd&^%lo", "lijpfgqlipfgqh&^%psqcjvmirhh&^%ps")
    puts "ok 947 HEP_OK_TOKEN"
    check(948, "bb", "ff")
    puts "ok 948 HEP_OK_TOKEN"
    check(949, "worlafbcdefghhelbcmd&^%lomyfriendijklhellogfa", "asvpejfghijkllipfgqh&^%psqcjvmirhmnoplippskje")
    puts "ok 949 HEP_OK_TOKEN"
  end

  def test_0019
    check(950, "athequicwkbrthequicerthelazydogaownofoxjumpsoverthelazydo", "exliuymgaofvxliuymgivxlipedchskesarsjsbnyqtwszivxlipedchs")
    puts "ok 950 HEP_OK_TOKEN"
    check(951, "ahellogfa", "elippskje")
    puts "ok 951 HEP_OK_TOKEN"
    check(952, "hi    et aa gf helbcmhelbcmd&^%lomyfriendd&^%lo myfriend", "lm    ix ee kj lipfgqlipfgqh&^%psqcjvmirhh&^%ps qcjvmirh")
    puts "ok 952 HEP_OK_TOKEN"
    check(953, "worwethorld^%", "asvaixlsvph^%")
    puts "ok 953 HEP_OK_TOKEN"
    check(954, "hhehi    etabcdefghijklhellogfa  a g^f helbcmldlelooywxys", "llilm    ixefghijklmnoplippskje  e k^j lipfgqphpipsscabcw")
    puts "ok 954 HEP_OK_TOKEN"
    check(955, "g^f", "k^j")
    puts "ok 955 HEP_OK_TOKEN"
    check(956, "abcdefghijklmnopqrstuhi     et  a g^fglhello helbcmld&^%lo myfriendvwxyz", "efghijklmnopqrstuvwxylm     ix  e k^jkplipps lipfgqph&^%ps qcjvmirhzabcd")
    puts "ok 956 HEP_OK_TOKEN"
    check(957, "thequickbrthequicqerthelazydogownfoxjumpsovelazydo", "xliuymgofvxliuymguivxlipedchsksarjsbnyqtwszipedchs")
    puts "ok 957 HEP_OK_TOKEN"
    check(958, "worlafbcdefghijklhellheyzzzbcdhibc&^%ogfa", "asvpejfghijklmnoplipplicdddfghlmfg&^%skje")
    puts "ok 958 HEP_OK_TOKEN"
    check(959, "theqcuickbrownfoxjumpsoverthelazydbc&thequicerttheworwethorldlazydotheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverworlthelhellogmheflbcmhelbcmd&^%lomyfriendd&^%loiendazydogg^%og", "xliugymgofvsarjsbnyqtwszivxlipedchfg&xliuymgivxxliasvaixlsvphpedchsxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivasvpxliplippskqlijpfgqlipfgqh&^%psqcjvmirhh&^%psmirhedchskk^%sk")
    puts "ok 959 HEP_OK_TOKEN"
    check(960, "abcdyzzefghijklmnopqrsthi", "efghcddijklmnopqrstuvwxlm")
    puts "ok 960 HEP_OK_TOKEN"
    check(961, "bchi r  et a gf helbcmd&^% lomyfriend&thequicerdthequiceurtthelazydogtthewheflbklmnopqrsthilomyfriendorwethorldlazydog^%", "fglm v  ix e kj lipfgqh&^% psqcjvmirh&xliuymgivhxliuymgiyvxxlipedchskxxlialijpfopqrstuvwxlmpsqcjvmirhsvaixlsvphpedchsk^%")
    puts "ok 961 HEP_OK_TOKEN"
    check(962, "thehello worlafbcdefghijklhellogfa worl damnopqrstrhi    et a gf hellomyfrienduvxyzdquickbromohwellogfa wethorldwnfoxjumpsoverdog", "xlilipps asvpejfghijklmnoplippskje asvp heqrstuvwxvlm    ix e kj lippsqcjvmirhyzbcdhuymgofvsqslaippskje aixlsvpharjsbnyqtwszivhsk")
    puts "ok 962 HEP_OK_TOKEN"
    check(963, "hi%%bc^d&hellogfa worwetbc&thequricertthelazydog^%horld^%", "lm%%fg^h&lippskje asvaixfg&xliuyvmgivxxlipedchsk^%lsvph^%")
    puts "ok 963 HEP_OK_TOKEN"
    check(964, "o%bcdhe&^%", "s%fghli&^%")
    puts "ok 964 HEP_OK_TOKEN"
    check(965, "%bdcthkbrvownfoxjumpsoverthelazydod&^%", "%fhgxlofvzsarjsbnyqtwszivxlipedchsh&^%")
    puts "ok 965 HEP_OK_TOKEN"
    check(966, "hmyfriendfyfriendelgflo", "lqcjvmirhjcjvmirhipkjps")
    puts "ok 966 HEP_OK_TOKEN"
    check(967, "hellogmyfriend&^%lomhi    et a gf helbcmd&^%lohi    et  a g^f helbcmld&^%lo myfriend myfriendfrg^fglhellhellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhioiend", "lippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%pslm    ix  e k^j lipfgqph&^%ps qcjvmirh qcjvmirhjvk^jkplipplippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlmsmirh")
    puts "ok 967 HEP_OK_TOKEN"
    check(968, "thequhellogmyfthequickbeheofgyzyzzzzzhellozzzzezzzzzzzzzzzzzzzzzzzzzzzzfoiendrtazydog", "xliuylippskqcjxliuymgofilisjkcdcdddddlippsddddiddddddddddddddddddddddddjsmirhvxedchsk")
    puts "ok 968 HEP_OK_TOKEN"
    check(969, "theqcuickbrownfoxjumpsoverthbc&^%thequicerthela^zydoghelbcmd&&^%lobc&^%og", "xliugymgofvsarjsbnyqtwszivxlfg&^%xliuymgivxlipe^dchsklipfgqh&&^%psfg&^%sk")
    puts "ok 969 HEP_OK_TOKEN"
    check(970, "thequickbrownfoxjumpsovertheloazydfo", "xliuymgofvsarjsbnyqtwszivxlipsedchjs")
    puts "ok 970 HEP_OK_TOKEN"
    check(971, "yzzzz", "cdddd")
    puts "ok 971 HEP_OK_TOKEN"
    check(972, "bcddd&^%", "fghhh&^%")
    puts "ok 972 HEP_OK_TOKEN"
    check(973, "worwetbc&thequricertthelazydog^%horld^%", "asvaixfg&xliuyvmgivxxlipedchsk^%lsvph^%")
    puts "ok 973 HEP_OK_TOKEN"
    check(974, "hellogfatoorld", "lippskjexssvph")
    puts "ok 974 HEP_OK_TOKEN"
    check(975, "theqcuickbrownfoxjumheleloopsooverthelazbydog", "xliugymgofvsarjsbnyqlipipsstwsszivxlipedfchsk")
    puts "ok 975 HEP_OK_TOKEN"
    check(976, "bc&^hellotheqcuickbrownfoxjumpsoverthelazydbc&thequicerttheworwethorldlazydotheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverworlthelhellogmyfriendazydogg^%og%", "fg&^lippsxliugymgofvsarjsbnyqtwszivxlipedchfg&xliuymgivxxliasvaixlsvphpedchsxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivasvpxliplippskqcjvmirhedchskk^%sk%")
    puts "ok 976 HEP_OK_TOKEN"
    check(977, "hi    et a gf hethequickborownfoxydolbcd&^%lomyfriend", "lm    ix e kj lixliuymgofsvsarjsbchspfgh&^%psqcjvmirh")
    puts "ok 977 HEP_OK_TOKEN"
    check(978, "woworwethorlldrwlwxd", "asasvaixlsvpphvapabh")
    puts "ok 978 HEP_OK_TOKEN"
    check(979, "thequichellomhellogmyfrithequickbromwnfoxjumpsoverthelazydogend&^%lomhikbrownfoxjumpsoverthelazydog", "xliuymglippsqlippskqcjvmxliuymgofvsqarjsbnyqtwszivxlipedchskirh&^%psqlmofvsarjsbnyqtwszivxlipedchsk")
    puts "ok 979 HEP_OK_TOKEN"
    check(980, "theqcrownfoxjumpsoverthelhellogmyfriendazydog", "xliugvsarjsbnyqtwszivxliplippskqcjvmirhedchsk")
    puts "ok 980 HEP_OK_TOKEN"
    check(981, "hhi    et a gf helbcmd&^%lo mmyfrhellogmyfriend&^%lomhi    et a gf helbcmd&^%lo myfririendiendelbcd&^%lomy", "llm    ix e kj lipfgqh&^%ps qqcjvlippskqcjvmirh&^%psqlm    ix e kj lipfgqh&^%ps qcjvmvmirhmirhipfgh&^%psqc")
    puts "ok 981 HEP_OK_TOKEN"
    check(982, "heflbklmnopqrsthilomyfrien", "lijpfopqrstuvwxlmpsqcjvmir")
    puts "ok 982 HEP_OK_TOKEN"
    check(983, "hi    ehellot a gf helahelthequickbrownfoxydolhilogmyfriend", "lm    ilippsx e kj lipelipxliuymgofvsarjsbchsplmpskqcjvmirh")
    puts "ok 983 HEP_OK_TOKEN"
    check(984, "helbcml", "lipfgqp")
    puts "ok 984 HEP_OK_TOKEN"
    check(985, "hellogmyfriithequiend&^%lomhi", "lippskqcjvmmxliuymirh&^%psqlm")
    puts "ok 985 HEP_OK_TOKEN"
    check(986, "helbc%bc^d&^%d&^%lommworwethorld^%y", "lipfg%fg^h&^%h&^%psqqasvaixlsvph^%c")
    puts "ok 986 HEP_OK_TOKEN"
    check(987, "wxabcdefghijklmnopqrstuhi", "abefghijklmnopqrstuvwxylm")
    puts "ok 987 HEP_OK_TOKEN"
    check(988, "afbcdefghijklhellogfa xyz", "ejfghijklmnoplippskje bcd")
    puts "ok 988 HEP_OK_TOKEN"
    check(989, "abcdefghijklhellogfa", "efghijklmnoplippskje")
    puts "ok 989 HEP_OK_TOKEN"
    check(990, "hwelhellogfa wethorldlogfa wethorldd", "laiplippskje aixlsvphpskje aixlsvphh")
    puts "ok 990 HEP_OK_TOKEN"
    check(991, "bc&^%thequicerth^elazydogbc&^%", "fg&^%xliuymgivxl^ipedchskfg&^%")
    puts "ok 991 HEP_OK_TOKEN"
    check(992, "h ello oworrld", "l ipps sasvvph")
    puts "ok 992 HEP_OK_TOKEN"
    check(993, "ggherthelazydou%lomylhello", "kklivxlipedchsy%psqcplipps")
    puts "ok 993 HEP_OK_TOKEN"
    check(994, "%bcdhelwxyl&o&^%", "%fghlipabcp&s&^%")
    puts "ok 994 HEP_OK_TOKEN"
    check(995, "yzyzzzzzzzzzzzzzzzzzzzzzzzzzzzzztheqcuickabcdefghihjklmnopqrstuvxyzbrownfoxjumpsoverthelhellzz", "cdcdddddddddddddddddddddddddddddxliugymgoefghijklmlnopqrstuvwxyzbcdfvsarjsbnyqtwszivxliplippdd")
    puts "ok 995 HEP_OK_TOKEN"
    check(996, "abacdefghijklmnopqrstuvwxyz", "efeghijklmnopqrstuvwxyzabcd")
    puts "ok 996 HEP_OK_TOKEN"
    check(997, "thequickbrownftheqcuickabcdefghihjklmno%bcdhethequieceurtthelazydogydogoxjumpsoverthelazyd", "xliuymgofvsarjxliugymgoefghijklmlnopqrs%fghlixliuymigiyvxxlipedchskchsksbnyqtwszivxlipedch")
    puts "ok 997 HEP_OK_TOKEN"
    check(998, "thheflbcmhelbcmd&^%lomyfriendd&^%louiceurtazydog", "xllijpfgqlipfgqh&^%psqcjvmirhh&^%psymgiyvxedchsk")
    puts "ok 998 HEP_OK_TOKEN"
    check(999, "abcdefghijklmnopqrstuvxyo%bcdxhelwxylo&^%z", "efghijklmnopqrstuvwxyzbcs%fghblipabcps&^%d")
    puts "ok 999 HEP_OK_TOKEN"
  end

  def test_0020
    check(1000, "hefmnopqrsthilomyfrien", "lijqrstuvwxlmpsqcjvmir")
    puts "ok 1000 HEP_OK_TOKEN"
    check(1001, "zyzzz", "dcddd")
    puts "ok 1001 HEP_OK_TOKEN"
    check(1002, "lomyfriend&thequicerthequiceurtthelazydogttheworwethorldlazydog^%", "psqcjvmirh&xliuymgivxliuymgiyvxxlipedchskxxliasvaixlsvphpedchsk^%")
    puts "ok 1002 HEP_OK_TOKEN"
  end
end
