require "minitest/autorun"
require_relative "solution"

class TestSolution < Minitest::Test
  def self.test_order = :alpha

  def check(c, strings, expected)
    got = longest(strings)
    assert(expected == got, "case #{c}: got #{got.inspect}, expected #{expected.inspect}")
  end

  def test_0000
    check(0, [], nil)
    puts "ok 0 HEP_OK_TOKEN"
    check(1, ["x", "y", "z"], "x")
    puts "ok 1 HEP_OK_TOKEN"
    check(2, ["x", "yyy", "zzzz", "www", "kkkk", "abc"], "zzzz")
    puts "ok 2 HEP_OK_TOKEN"
    check(3, ["", "a", "aa", "aaa"], "aaa")
    puts "ok 3 HEP_OK_TOKEN"
    check(4, ["123456789", "1234", "12345", "123"], "123456789")
    puts "ok 4 HEP_OK_TOKEN"
    check(5, ["a", "b", "aa", "bb"], "aa")
    puts "ok 5 HEP_OK_TOKEN"
    check(6, ["dog", "cat", "horse", "cow"], "horse")
    puts "ok 6 HEP_OK_TOKEN"
    check(7, ["apple", "banana", "pear"], "banana")
    puts "ok 7 HEP_OK_TOKEN"
    check(8, ["123", "12", "1234", "1", "12345"], "12345")
    puts "ok 8 HEP_OK_TOKEN"
    check(9, ["aa", "bb", "cc", "aaa", "bb", "cccc"], "cccc")
    puts "ok 9 HEP_OK_TOKEN"
    check(10, ["aaa", "aa", "a", "aaaa"], "aaaa")
    puts "ok 10 HEP_OK_TOKEN"
    check(11, ["a"], "a")
    puts "ok 11 HEP_OK_TOKEN"
    check(12, ["aa", "z", "p", "q"], "aa")
    puts "ok 12 HEP_OK_TOKEN"
    check(13, ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "cccc"], "cccc")
    puts "ok 13 HEP_OK_TOKEN"
    check(14, ["dog", "cat", "horse", "cow", "q"], "horse")
    puts "ok 14 HEP_OK_TOKEN"
    check(15, ["", "a", "aa", "aaa", "aa"], "aaa")
    puts "ok 15 HEP_OK_TOKEN"
    check(16, ["apple", "banana", "banna", "banana"], "banana")
    puts "ok 16 HEP_OK_TOKEN"
    check(17, ["aa", "bb", "cc", "aaa", "123", "cccc", "cccc", "ccaaa"], "ccaaa")
    puts "ok 17 HEP_OK_TOKEN"
    check(18, ["", "a", "cow", "aaa", "aa"], "cow")
    puts "ok 18 HEP_OK_TOKEN"
    check(19, ["aa", "z", "p", "qq"], "aa")
    puts "ok 19 HEP_OK_TOKEN"
    check(20, ["aa", "apple", "p", "qq", "apple"], "apple")
    puts "ok 20 HEP_OK_TOKEN"
    check(21, ["dog", "cat", "horse"], "horse")
    puts "ok 21 HEP_OK_TOKEN"
    check(22, ["apple", "banana", "pear", "horse", "pear"], "banana")
    puts "ok 22 HEP_OK_TOKEN"
    check(23, ["aa", "bb", "cc", "aaa", "1233", "cccc", "cccc", "ccaaa"], "ccaaa")
    puts "ok 23 HEP_OK_TOKEN"
    check(24, ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "cccc", "123"], "cccc")
    puts "ok 24 HEP_OK_TOKEN"
    check(25, ["", "a", "1234", "dog", "aa"], "1234")
    puts "ok 25 HEP_OK_TOKEN"
    check(26, ["aa", "apple", "p", "qq", "apple", "p"], "apple")
    puts "ok 26 HEP_OK_TOKEN"
    check(27, ["cat", "horse"], "horse")
    puts "ok 27 HEP_OK_TOKEN"
    check(28, ["dog", "cat", "horse", "cow", "hore", "horse"], "horse")
    puts "ok 28 HEP_OK_TOKEN"
    check(29, ["aa", "apple", "p", "qq", "apple", "p", "p", "aa"], "apple")
    puts "ok 29 HEP_OK_TOKEN"
    check(30, ["apple", "banana", "banna", "banana", "banana"], "banana")
    puts "ok 30 HEP_OK_TOKEN"
    check(31, ["apple", "banana", "pear", "horse", "pear", "apple"], "banana")
    puts "ok 31 HEP_OK_TOKEN"
    check(32, ["aa", "z", "p", "qq", "aa", ""], "aa")
    puts "ok 32 HEP_OK_TOKEN"
    check(33, ["aa", "cc", "aaa", "123", "cccc", "cc", "cccc", "123", "aa"], "cccc")
    puts "ok 33 HEP_OK_TOKEN"
    check(34, ["aa", "bb", "cc", "aaa", "bb", "cccc", "aa", "aa"], "cccc")
    puts "ok 34 HEP_OK_TOKEN"
    check(35, ["dog", "cat"], "dog")
    puts "ok 35 HEP_OK_TOKEN"
    check(36, ["apple", "p", "qq", "apple", "p", "pear"], "apple")
    puts "ok 36 HEP_OK_TOKEN"
    check(37, ["aaa", "z", "p", "qq", "qqq"], "aaa")
    puts "ok 37 HEP_OK_TOKEN"
    check(38, ["", "a", "aa", "aaa", "aa", "a"], "aaa")
    puts "ok 38 HEP_OK_TOKEN"
    check(39, ["", "hore", "", "nWa", "aaa", "pear", "wRQ", "qq"], "hore")
    puts "ok 39 HEP_OK_TOKEN"
    check(40, ["", "a", "aaa", "aa", "a"], "aaa")
    puts "ok 40 HEP_OK_TOKEN"
    check(41, ["aa", "bb", "cc", "aaa", "123", "cccc", "ccaaa", "ccaaa", "aa"], "ccaaa")
    puts "ok 41 HEP_OK_TOKEN"
    check(42, ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123"], "cccc")
    puts "ok 42 HEP_OK_TOKEN"
    check(43, ["odog", "catt"], "odog")
    puts "ok 43 HEP_OK_TOKEN"
    check(44, ["aa", "bb", "cc", "aaa", "bb", "cccc", "cccc"], "cccc")
    puts "ok 44 HEP_OK_TOKEN"
    check(45, ["aa", "bb", "cc", "aaa", "bb", "cccc", "qaa", "aa"], "cccc")
    puts "ok 45 HEP_OK_TOKEN"
    check(46, ["dog", "a", "aa", "aaa", "aa", "a", "a"], "dog")
    puts "ok 46 HEP_OK_TOKEN"
    check(47, ["apple", "banaana", "pear", "horse", "pear", "apple"], "banaana")
    puts "ok 47 HEP_OK_TOKEN"
    check(48, ["", "a", "aaaa", "a"], "aaaa")
    puts "ok 48 HEP_OK_TOKEN"
    check(49, ["dopearg", "a", "aa", "aaa", "aa", "a", "a"], "dopearg")
    puts "ok 49 HEP_OK_TOKEN"
  end

  def test_0001
    check(50, ["", "a", "aaa"], "aaa")
    puts "ok 50 HEP_OK_TOKEN"
    check(51, ["dog", "cat", "horse", "cow", "cat"], "horse")
    puts "ok 51 HEP_OK_TOKEN"
    check(52, ["aaa", "aa", "a", "aaaa", "aa", "qq"], "aaaa")
    puts "ok 52 HEP_OK_TOKEN"
    check(53, ["aa", "bb", "cc", "aaa", "bb", "cccc", "aa", "aa", "aaa"], "cccc")
    puts "ok 53 HEP_OK_TOKEN"
    check(54, ["apple", "banana", "banna", "banana", "z"], "banana")
    puts "ok 54 HEP_OK_TOKEN"
    check(55, ["odog", "ctatt"], "ctatt")
    puts "ok 55 HEP_OK_TOKEN"
    check(56, ["apple", "banana", "pear", "horse", "pear", "odogpear", "pear"], "odogpear")
    puts "ok 56 HEP_OK_TOKEN"
    check(57, ["", "a", "aa", "aaa", ""], "aaa")
    puts "ok 57 HEP_OK_TOKEN"
    check(58, ["", "a", "aaa", "aa", "a", "bba"], "aaa")
    puts "ok 58 HEP_OK_TOKEN"
    check(59, ["cat", "horse", "horcate"], "horcate")
    puts "ok 59 HEP_OK_TOKEN"
    check(60, ["aa", "p", "qq", "apple", "p"], "apple")
    puts "ok 60 HEP_OK_TOKEN"
    check(61, ["aa", "apple", "p", "qq", "apple", "pbanaana"], "pbanaana")
    puts "ok 61 HEP_OK_TOKEN"
    check(62, ["apple", "banana", "banna", "banana", "z", "babbnna"], "babbnna")
    puts "ok 62 HEP_OK_TOKEN"
    check(63, ["horse"], "horse")
    puts "ok 63 HEP_OK_TOKEN"
    check(64, ["dog", "a", "aaa", "aa", "a", "a"], "dog")
    puts "ok 64 HEP_OK_TOKEN"
    check(65, ["aa", "apple", "p", "qq", "apple", "p", "aa", "alpple"], "alpple")
    puts "ok 65 HEP_OK_TOKEN"
    check(66, ["apple", "banaa", "pear"], "apple")
    puts "ok 66 HEP_OK_TOKEN"
    check(67, ["apple", "banana", "pear", "pear", "apple"], "banana")
    puts "ok 67 HEP_OK_TOKEN"
    check(68, ["aa", "bb", "cc", "aaa", "123", "cccc", "ccaaa", "ccaaa", "aa", "ccaabanaanaa"], "ccaabanaanaa")
    puts "ok 68 HEP_OK_TOKEN"
    check(69, ["1", "a", "cow", "aaa", "aa", "a"], "cow")
    puts "ok 69 HEP_OK_TOKEN"
    check(70, ["apple", "banana", "horse", "pear"], "banana")
    puts "ok 70 HEP_OK_TOKEN"
    check(71, ["p", "cat", "horse", "cow"], "horse")
    puts "ok 71 HEP_OK_TOKEN"
    check(72, ["dog", "cat", "horse", "cow", "cat", "cat"], "horse")
    puts "ok 72 HEP_OK_TOKEN"
    check(73, ["dog", "cat", "hrorse", "cow", "q"], "hrorse")
    puts "ok 73 HEP_OK_TOKEN"
    check(74, ["odog", "catt", "catt"], "odog")
    puts "ok 74 HEP_OK_TOKEN"
    check(75, ["apple", "banaa", "pear", "abanaa"], "abanaa")
    puts "ok 75 HEP_OK_TOKEN"
    check(76, ["dog", "cat", "horse", "w", "q"], "horse")
    puts "ok 76 HEP_OK_TOKEN"
    check(77, ["apple", "pear", "horse", "pear", "apple"], "apple")
    puts "ok 77 HEP_OK_TOKEN"
    check(78, ["aa", "apple", "p", "qq", "apple", "aa"], "apple")
    puts "ok 78 HEP_OK_TOKEN"
    check(79, ["apple", "banana", "banna", "zbanna"], "banana")
    puts "ok 79 HEP_OK_TOKEN"
    check(80, ["a", "a"], "a")
    puts "ok 80 HEP_OK_TOKEN"
    check(81, ["1", "a", "cow", "aaa", "aa", "a", "11234564789", "babbnnaa"], "11234564789")
    puts "ok 81 HEP_OK_TOKEN"
    check(82, ["apple", "banana", "pear", "banaana", "apple"], "banaana")
    puts "ok 82 HEP_OK_TOKEN"
    check(83, ["123", "12", "1234", "1", "12345", "123"], "12345")
    puts "ok 83 HEP_OK_TOKEN"
    check(84, ["aa", "apple", "p", "qq", "apple", "p", "ppp"], "apple")
    puts "ok 84 HEP_OK_TOKEN"
    check(85, ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123", "12345"], "12345")
    puts "ok 85 HEP_OK_TOKEN"
    check(86, ["apple", "banana", "pear", "ppphorse", "pear", "odogpear", "pear"], "ppphorse")
    puts "ok 86 HEP_OK_TOKEN"
    check(87, ["1", "a", "bannacow", "aaa", "aa", "a"], "bannacow")
    puts "ok 87 HEP_OK_TOKEN"
    check(88, ["1", "a", "bannaccow", "aaa", "aa", "a"], "bannaccow")
    puts "ok 88 HEP_OK_TOKEN"
    check(89, ["aa", "apple", "p", "qq", "apple", "p", "apple"], "apple")
    puts "ok 89 HEP_OK_TOKEN"
    check(90, ["apple", "banana", "zbanna"], "banana")
    puts "ok 90 HEP_OK_TOKEN"
    check(91, ["apple", "banana"], "banana")
    puts "ok 91 HEP_OK_TOKEN"
    check(92, ["aa", "bb", "cc", "aaa", "123", "cccc", "cc", "123", "12345", "cccc", "3123"], "12345")
    puts "ok 92 HEP_OK_TOKEN"
    check(93, ["banana", "pear", "banaana", "apple"], "banaana")
    puts "ok 93 HEP_OK_TOKEN"
    check(94, ["odog", "ctatat"], "ctatat")
    puts "ok 94 HEP_OK_TOKEN"
    check(95, ["apple", "banaa", "pear", "apple"], "apple")
    puts "ok 95 HEP_OK_TOKEN"
    check(96, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "bun\u{103} ziua")
    puts "ok 96 HEP_OK_TOKEN"
    check(97, ["", "        ", "   ", "     ", "\t", "   \t"], "        ")
    puts "ok 97 HEP_OK_TOKEN"
    check(98, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 98 HEP_OK_TOKEN"
    check(99, ["abc", "defghijklmnop", "", "qr"], "defghijklmnop")
    puts "ok 99 HEP_OK_TOKEN"
  end

  def test_0002
    check(100, ["  a  ", "bb", "ccc"], "  a  ")
    puts "ok 100 HEP_OK_TOKEN"
    check(101, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 101 HEP_OK_TOKEN"
    check(102, ["hello", "HOW", "are", "yOu", "DOiNG", "tODAY?"], "tODAY?")
    puts "ok 102 HEP_OK_TOKEN"
    check(103, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 103 HEP_OK_TOKEN"
    check(104, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 104 HEP_OK_TOKEN"
    check(105, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 105 HEP_OK_TOKEN"
    check(106, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 106 HEP_OK_TOKEN"
    check(107, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}"], "bun\u{103} ziua")
    puts "ok 107 HEP_OK_TOKEN"
    check(108, ["abc", "defghijklmnop", "eeeeeeeeee", "", "qr"], "defghijklmnop")
    puts "ok 108 HEP_OK_TOKEN"
    check(109, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 109 HEP_OK_TOKEN"
    check(110, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "          ")
    puts "ok 110 HEP_OK_TOKEN"
    check(111, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 111 HEP_OK_TOKEN"
    check(112, ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 112 HEP_OK_TOKEN"
    check(113, ["abc", "defghijklmnop", "", "qr", "defghijklmnop"], "defghijklmnop")
    puts "ok 113 HEP_OK_TOKEN"
    check(114, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 114 HEP_OK_TOKEN"
    check(115, ["abc", "defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 115 HEP_OK_TOKEN"
    check(116, ["abc", "defghijklmnop", "eeeeeeeeee", ""], "defghijklmnop")
    puts "ok 116 HEP_OK_TOKEN"
    check(117, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 117 HEP_OK_TOKEN"
    check(118, ["bc", "defghijklmnop", "eeeeeeeeee", ""], "defghijklmnop")
    puts "ok 118 HEP_OK_TOKEN"
    check(119, ["", "        ", "   ", "     ", "\t", "   "], "        ")
    puts "ok 119 HEP_OK_TOKEN"
    check(120, ["abc", "defghijklmnop", "eeeeeeeeee", "\u{153}"], "defghijklmnop")
    puts "ok 120 HEP_OK_TOKEN"
    check(121, ["hello", "HOW", "aare", "tODAY?"], "tODAY?")
    puts "ok 121 HEP_OK_TOKEN"
    check(122, ["eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "\u{153}"], "eeeeeeeeeeabc")
    puts "ok 122 HEP_OK_TOKEN"
    check(123, ["1", "22", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "22"], "10000000000")
    puts "ok 123 HEP_OK_TOKEN"
    check(124, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 124 HEP_OK_TOKEN"
    check(125, ["\u{153}defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\u{153}"], "\u{153}defghijklmnop")
    puts "ok 125 HEP_OK_TOKEN"
    check(126, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 126 HEP_OK_TOKEN"
    check(127, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 127 HEP_OK_TOKEN"
    check(128, ["", "        ", "   ", "  Grrape   ", "\t", "   \t"], "  Grrape   ")
    puts "ok 128 HEP_OK_TOKEN"
    check(129, ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 129 HEP_OK_TOKEN"
    check(130, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "bun\u{103} ziua")
    puts "ok 130 HEP_OK_TOKEN"
    check(131, ["1", "22", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22"], "10000000000")
    puts "ok 131 HEP_OK_TOKEN"
    check(132, ["bc", "defghijklmnop", " ", "Fig", "defghip", ""], "defghijklmnop")
    puts "ok 132 HEP_OK_TOKEN"
    check(133, ["666666abc", "defghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 133 HEP_OK_TOKEN"
    check(134, ["  a  ", "bb"], "  a  ")
    puts "ok 134 HEP_OK_TOKEN"
    check(135, ["hello", "HOW", "are", "yOu", "DOiNG", "tODAY?", "yOu", "DOiNG"], "tODAY?")
    puts "ok 135 HEP_OK_TOKEN"
    check(136, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "", "qr"], "defghijklAvocadomnop")
    puts "ok 136 HEP_OK_TOKEN"
    check(137, ["\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "defghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 137 HEP_OK_TOKEN"
    check(138, ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 138 HEP_OK_TOKEN"
    check(139, ["1", "22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "999999999", "22"], "9999999999")
    puts "ok 139 HEP_OK_TOKEN"
    check(140, ["defghijklmnop", "", "qr", "defghijklmnop", "yOu"], "defghijklmnop")
    puts "ok 140 HEP_OK_TOKEN"
    check(141, ["abc", "eeeeeeeeee", "", "defghijklmnop"], "defghijklmnop")
    puts "ok 141 HEP_OK_TOKEN"
    check(142, ["", "bun\u{103} ziua", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua"], "          ")
    puts "ok 142 HEP_OK_TOKEN"
    check(143, ["hello", "HOW", "uyOuggggggggMangoggggg", "are", "uyOu", "DOiNG", "tODAY?", "DOiNG"], "uyOuggggggggMangoggggg")
    puts "ok 143 HEP_OK_TOKEN"
    check(144, ["", "bun\u{103} ziua", "          ", " ", "55555\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua"], "          ")
    puts "ok 144 HEP_OK_TOKEN"
    check(145, ["", "\u{25ef}\u{25ef}\u{25ef}", "          ", " ", "\u{1f600}", "         "], "          ")
    puts "ok 145 HEP_OK_TOKEN"
    check(146, ["", "        ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Grrape   ", "\t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 146 HEP_OK_TOKEN"
    check(147, ["defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 147 HEP_OK_TOKEN"
    check(148, ["eeeeeeeeeee", "bc", "defghijklmnop", "eeeeeeeeee", ""], "defghijklmnop")
    puts "ok 148 HEP_OK_TOKEN"
    check(149, ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange", "Apple"], "Blueberry")
    puts "ok 149 HEP_OK_TOKEN"
  end

  def test_0003
    check(150, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 150 HEP_OK_TOKEN"
    check(151, ["abc", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "qr", "defghijklmnop"], "defghijklmnop")
    puts "ok 151 HEP_OK_TOKEN"
    check(152, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", ""], "bun\u{103} ziua")
    puts "ok 152 HEP_OK_TOKEN"
    check(153, ["HOW", "are", "yOu", "DOiNG", "tODAY?"], "tODAY?")
    puts "ok 153 HEP_OK_TOKEN"
    check(154, ["defghijkllmnop", "abc", "defghijklmnop", "", "hello", "r", "defghijklmnop", "bb", "defghijklmnop", "defghijklmnop"], "defghijkllmnop")
    puts "ok 154 HEP_OK_TOKEN"
    check(155, [" ", "", "        ", "  Grrape   ", "\t", "   \t"], "  Grrape   ")
    puts "ok 155 HEP_OK_TOKEN"
    check(156, ["eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u{153}", "eeeeeeeeeee", "defghijklmnop"], "defghijklminop")
    puts "ok 156 HEP_OK_TOKEN"
    check(157, ["1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22"], "10000000000")
    puts "ok 157 HEP_OK_TOKEN"
    check(158, ["hello", "HOW", "uyOuggggggggMangoggggg", "are", "Helbblo", "uyOu", "DOiNG", "tODAY?", "DOiNG"], "uyOuggggggggMangoggggg")
    puts "ok 158 HEP_OK_TOKEN"
    check(159, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 159 HEP_OK_TOKEN"
    check(160, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 160 HEP_OK_TOKEN"
    check(161, ["hello", "areHOW", "are", "yOu", "DOiNG", "tODAY?"], "areHOW")
    puts "ok 161 HEP_OK_TOKEN"
    check(162, ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 162 HEP_OK_TOKEN"
    check(163, ["", "        ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Grrape   ", "\t", "   \t", "\t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 163 HEP_OK_TOKEN"
    check(164, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "Durian"], "bun\u{103} ziua")
    puts "ok 164 HEP_OK_TOKEN"
    check(165, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "", "         "], "         ")
    puts "ok 165 HEP_OK_TOKEN"
    check(166, ["Apple", "Cherrry", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 166 HEP_OK_TOKEN"
    check(167, ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"], "defghijklminop")
    puts "ok 167 HEP_OK_TOKEN"
    check(168, ["Apple", "Banana", "Blueberry", "Cherry", "Dur", "Fig", "Grape", "Lemon", "Mango", "Orange", "Grape"], "Blueberry")
    puts "ok 168 HEP_OK_TOKEN"
    check(169, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 169 HEP_OK_TOKEN"
    check(170, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr"], "defghijklAvocadomnop")
    puts "ok 170 HEP_OK_TOKEN"
    check(171, ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 171 HEP_OK_TOKEN"
    check(172, ["   ", "", "        ", "   ", "\t", "   "], "        ")
    puts "ok 172 HEP_OK_TOKEN"
    check(173, ["defghijklmnop", "", "hhhhhhhhhhhhhhhhhello", "r", "defghijklmnop", "defghijklmnop"], "hhhhhhhhhhhhhhhhhello")
    puts "ok 173 HEP_OK_TOKEN"
    check(174, ["aaaa", "bbbbbb", "cccccccc", "ffffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 174 HEP_OK_TOKEN"
    check(175, ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 175 HEP_OK_TOKEN"
    check(176, ["22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 176 HEP_OK_TOKEN"
    check(177, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 177 HEP_OK_TOKEN"
    check(178, ["", "        ", "   ", "     ", "   \t"], "        ")
    puts "ok 178 HEP_OK_TOKEN"
    check(179, ["\u{153}defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\u{153}", "eeeeeeeeee"], "\u{153}defghijklmnop")
    puts "ok 179 HEP_OK_TOKEN"
    check(180, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}cccccccc\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 180 HEP_OK_TOKEN"
    check(181, ["Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Durian", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Orange"], "hhhhhhhhhhhhhhh")
    puts "ok 181 HEP_OK_TOKEN"
    check(182, ["bc", "areHOW", "defghijklmnop", " ", "Fig", "defghip", "HOW", ""], "defghijklmnop")
    puts "ok 182 HEP_OK_TOKEN"
    check(183, ["cccc\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 183 HEP_OK_TOKEN"
    check(184, ["defghijklmnop", "", "hello", "r", "defghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 184 HEP_OK_TOKEN"
    check(185, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 185 HEP_OK_TOKEN"
    check(186, ["d\u{153}defghijklmnopep", "\u{153}defghijklmnop", "abc", "dep", "defghijklmnop", "eeeeeeeeee", "\u{153}"], "d\u{153}defghijklmnopep")
    puts "ok 186 HEP_OK_TOKEN"
    check(187, ["HOW", "are", "yOu", "tODAY?"], "tODAY?")
    puts "ok 187 HEP_OK_TOKEN"
    check(188, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", "Hola,Mango", " "], "Hola,Mango")
    puts "ok 188 HEP_OK_TOKEN"
    check(189, ["", "        ", "\u{25ef}\u{25ef}\u{25ef}", "   ", "     ", "\t", "   \t"], "        ")
    puts "ok 189 HEP_OK_TOKEN"
    check(190, ["bc", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "bun\u{103} ziua")
    puts "ok 190 HEP_OK_TOKEN"
    check(191, ["aaaa", "bbbbbb", "cccccccc", "aaaaa", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 191 HEP_OK_TOKEN"
    check(192, ["aaaaa", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "iiiiiiiiiiiiiiiiiii"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 192 HEP_OK_TOKEN"
    check(193, ["cccc\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "\u{153}", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 193 HEP_OK_TOKEN"
    check(194, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "MangoCherrry", "Orange"], "MangoCherrry")
    puts "ok 194 HEP_OK_TOKEN"
    check(195, ["Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 195 HEP_OK_TOKEN"
    check(196, ["defop\u{df}", "", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}"], "defop\u{df}")
    puts "ok 196 HEP_OK_TOKEN"
    check(197, ["\u{e6}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 197 HEP_OK_TOKEN"
    check(198, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "bun\u{103} ziuddddddddda", " ", "  ", "Durian"], "bun\u{103} ziuddddddddda")
    puts "ok 198 HEP_OK_TOKEN"
    check(199, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 199 HEP_OK_TOKEN"
  end

  def test_0004
    check(200, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Grrape   ", "\t", "   \t", "\t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 200 HEP_OK_TOKEN"
    check(201, ["1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "22"], "10000000000")
    puts "ok 201 HEP_OK_TOKEN"
    check(202, ["abc", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999", "qr", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999")
    puts "ok 202 HEP_OK_TOKEN"
    check(203, ["   ", "", "        ", "   ", "88888888\t", "   ", "   "], "88888888\t")
    puts "ok 203 HEP_OK_TOKEN"
    check(204, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 204 HEP_OK_TOKEN"
    check(205, ["Apple", "Banana", "lo,", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"], "defghijklminop")
    puts "ok 205 HEP_OK_TOKEN"
    check(206, ["   ", "", "        ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "   ", "88888888\t", "   ", "   "], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 206 HEP_OK_TOKEN"
    check(207, ["Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Fig", "Graape", "Kiwi", "Lemon", "Mango", "Banana"], "hhhhhhhhhhhhhhh")
    puts "ok 207 HEP_OK_TOKEN"
    check(208, ["defghijklmnop", "eeeeeeeeee", "qr", "defghkijklmnop", "yOu"], "defghkijklmnop")
    puts "ok 208 HEP_OK_TOKEN"
    check(209, ["hello", "HOW", "tODAY\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},D?", "aare", "tODAY?"], "tODAY\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},D?")
    puts "ok 209 HEP_OK_TOKEN"
    check(210, ["  ", "\u{25ef}\u{df}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", " "], "\u{25ef}\u{df}\u{25ef}\u{25ef}")
    puts "ok 210 HEP_OK_TOKEN"
    check(211, [" ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t"], "hhhhhhhhhhhhhhhh")
    puts "ok 211 HEP_OK_TOKEN"
    check(212, ["Apple", "Avocado", "Blueberry", "hhhhhhhhhhhhhhh", "Durian", "Graape", "Kiwii", "Lemon", "Mango", "Orange"], "hhhhhhhhhhhhhhh")
    puts "ok 212 HEP_OK_TOKEN"
    check(213, ["abc", "defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 213 HEP_OK_TOKEN"
    check(214, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 214 HEP_OK_TOKEN"
    check(215, ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop"], "defghijklmnop")
    puts "ok 215 HEP_OK_TOKEN"
    check(216, ["areHOW  a  ", "bb", "ccc"], "areHOW  a  ")
    puts "ok 216 HEP_OK_TOKEN"
    check(217, ["eeeeeeeeeeabc", "abc", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnpop", "eeeeeeeeee", "defop", "\u{153}"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 217 HEP_OK_TOKEN"
    check(218, ["bc", "defghijmklmnop", "eeeeeeeeee", ""], "defghijmklmnop")
    puts "ok 218 HEP_OK_TOKEN"
    check(219, ["  a  ", "hello", "HOW", "uyOuggggggggMangoggggg", "are", "uyOu", "DOiNG", "tODAY?", "DOiNG"], "uyOuggggggggMangoggggg")
    puts "ok 219 HEP_OK_TOKEN"
    check(220, ["666666abc", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"], "defkghijklmnop")
    puts "ok 220 HEP_OK_TOKEN"
    check(221, ["abc", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\u{25ef}\u{25ef}", "defghijklmnop", "defghijklmnop"], "defghijkilmnop")
    puts "ok 221 HEP_OK_TOKEN"
    check(222, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}", "         "], "bun\u{103} ziua")
    puts "ok 222 HEP_OK_TOKEN"
    check(223, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 223 HEP_OK_TOKEN"
    check(224, ["666666", "\u{e6}", "ccc"], "666666")
    puts "ok 224 HEP_OK_TOKEN"
    check(225, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 225 HEP_OK_TOKEN"
    check(226, ["d\u{153}defghijklmnopep", "abc", "dep", "bun\u{103} ziua", "eeeeeeeeee", "\u{153}"], "d\u{153}defghijklmnopep")
    puts "ok 226 HEP_OK_TOKEN"
    check(227, ["abc", "defghijklmnop", "", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 227 HEP_OK_TOKEN"
    check(228, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "defghijkllmnop", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "defghijkllmnop")
    puts "ok 228 HEP_OK_TOKEN"
    check(229, ["areHOW  a  ", "MangoCherrry", "ccc"], "MangoCherrry")
    puts "ok 229 HEP_OK_TOKEN"
    check(230, ["fghijklmnop", "defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 230 HEP_OK_TOKEN"
    check(231, ["abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u{153}", "eeeeeeeeeee", "defghijklmnop"], "defghijklminop")
    puts "ok 231 HEP_OK_TOKEN"
    check(232, ["1", "22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "22"], "9999999999")
    puts "ok 232 HEP_OK_TOKEN"
    check(233, ["666666", "\u{e6}", "666666"], "666666")
    puts "ok 233 HEP_OK_TOKEN"
    check(234, ["  a  ", "bb", "ccc", "bb", "bb"], "  a  ")
    puts "ok 234 HEP_OK_TOKEN"
    check(235, ["HOW", "yOu", "DOiNG", "tODAY?"], "tODAY?")
    puts "ok 235 HEP_OK_TOKEN"
    check(236, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua"], "bun\u{103} ziua")
    puts "ok 236 HEP_OK_TOKEN"
    check(237, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 237 HEP_OK_TOKEN"
    check(238, ["defghijmklmnop", "", "bun\u{103} ziua", "          ", " ", "55555\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua", "55555\u{1f600}\u{1f600}\u{1f600}"], "defghijmklmnop")
    puts "ok 238 HEP_OK_TOKEN"
    check(239, ["abc", "defghijklmnop", "hello", "", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 239 HEP_OK_TOKEN"
    check(240, ["HOW", " ", "DOiNG"], "DOiNG")
    puts "ok 240 HEP_OK_TOKEN"
    check(241, ["abc", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999", "qr", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999")
    puts "ok 241 HEP_OK_TOKEN"
    check(242, ["abc", "Blueberry", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\u{25ef}\u{25ef}", "defghijklmnop", "defghijklmnop"], "defghijkilmnop")
    puts "ok 242 HEP_OK_TOKEN"
    check(243, ["666666abc", "defghijklmnop", "", "666666bc", "defghijklmnop", "66666abc", "defghijklmnop"], "defghijklmnop")
    puts "ok 243 HEP_OK_TOKEN"
    check(244, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", "\u{153}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", " "], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello")
    puts "ok 244 HEP_OK_TOKEN"
    check(245, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "dep", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 245 HEP_OK_TOKEN"
    check(246, ["666666", "\u{e6}", "ccc", "666666"], "666666")
    puts "ok 246 HEP_OK_TOKEN"
    check(247, ["defop\u{df}", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "Durian"], "bun\u{103} ziua")
    puts "ok 247 HEP_OK_TOKEN"
    check(248, ["defghijklmnop", "", "hello", "r", "defghijklmnop", "Helolo,", "defghijklmnop"], "defghijklmnop")
    puts "ok 248 HEP_OK_TOKEN"
    check(249, ["eeeeeeeeeeabc", "abc", "eeeeeeeeee", "defop", "\u{153}"], "eeeeeeeeeeabc")
    puts "ok 249 HEP_OK_TOKEN"
  end

  def test_0005
    check(250, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 250 HEP_OK_TOKEN"
    check(251, ["1", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"], "10000000000")
    puts "ok 251 HEP_OK_TOKEN"
    check(252, ["defg  klmnop", "defghijklmnop", "fghijklmnopyOu", "", "a", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 252 HEP_OK_TOKEN"
    check(253, ["666666abc", "qqr", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop"], "defkghijklmnop")
    puts "ok 253 HEP_OK_TOKEN"
    check(254, ["defghijklmnop", "", "r", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 254 HEP_OK_TOKEN"
    check(255, ["", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{df}", "\u{d8}", "", "\u{153}", "\u{f8ff}"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello")
    puts "ok 255 HEP_OK_TOKEN"
    check(256, ["abc", "defghijklmnop", "abcHelolo,", "qr", "abbc", "defghijklmnop"], "defghijklmnop")
    puts "ok 256 HEP_OK_TOKEN"
    check(257, ["Apple", "Banana", "Blueberry", "Cherry", "Dur", "Grape", "Lemon", "Mango", "Orange", "Grape"], "Blueberry")
    puts "ok 257 HEP_OK_TOKEN"
    check(258, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "          ", "7777777", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "          "], "          ")
    puts "ok 258 HEP_OK_TOKEN"
    check(259, ["\u{25ef}\u{25ef}\u{25ef}", "defghijkilmnopbun\u{103} ziua", "defghijkllmnop", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "defghijkilmnopbun\u{103} ziua")
    puts "ok 259 HEP_OK_TOKEN"
    check(260, ["hello", "tODAY\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},D?", "aare", "tODAY\t?"], "tODAY\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},D?")
    puts "ok 260 HEP_OK_TOKEN"
    check(261, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mangodefghijkilmnopbun\u{103} ziua \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mangodefghijkilmnopbun\u{103} ziua \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mangodefghijkilmnopbun\u{103} ziua \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 261 HEP_OK_TOKEN"
    check(262, ["aaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 262 HEP_OK_TOKEN"
    check(263, ["cccc\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},cccc", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "areHOWfffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 263 HEP_OK_TOKEN"
    check(264, ["HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 264 HEP_OK_TOKEN"
    check(265, ["abc", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999", "abcc", "qr", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999")
    puts "ok 265 HEP_OK_TOKEN"
    check(266, ["d\u{153}defghijklmnopep", "abc", "bun\u{103} ziua", "eeeeeeeeee", "\u{153}"], "d\u{153}defghijklmnopep")
    puts "ok 266 HEP_OK_TOKEN"
    check(267, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr", "abc"], "defghijklAvocadomnop")
    puts "ok 267 HEP_OK_TOKEN"
    check(268, ["abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "", "eeeeeeeeeHello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}ee", "defghijklmnop"], "eeeeeeeeeHello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}ee")
    puts "ok 268 HEP_OK_TOKEN"
    check(269, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 269 HEP_OK_TOKEN"
    check(270, ["", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 270 HEP_OK_TOKEN"
    check(271, ["HOW", "", "bun\u{103} ziua", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "bun\u{103} ziua"], "          ")
    puts "ok 271 HEP_OK_TOKEN"
    check(272, ["tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar"], "defghijklAvocadomnop")
    puts "ok 272 HEP_OK_TOKEN"
    check(273, ["", "        ", "\u{25ef}\u{25ef}\u{25ef}", "   ", "     ", "\t"], "        ")
    puts "ok 273 HEP_OK_TOKEN"
    check(274, ["Banana", "Blueberry", "Cherry", "Dun", "Fig", "Grape", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 274 HEP_OK_TOKEN"
    check(275, ["  a  ", "bb", "defop", "ccc", "bb", "bb", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "bb"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 275 HEP_OK_TOKEN"
    check(276, ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 276 HEP_OK_TOKEN"
    check(277, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 277 HEP_OK_TOKEN"
    check(278, ["", "bun\u{103} ziua", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "bun\u{103} ziua"], "          ")
    puts "ok 278 HEP_OK_TOKEN"
    check(279, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, aaaaelbblo", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "\u{43f}\u{440}defkghijklmnop\u{438}\u{432}\u{435}\u{442}, aaaaelbblo", "yOu", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 279 HEP_OK_TOKEN"
    check(280, ["  a  ", "bb", "Lemon"], "  a  ")
    puts "ok 280 HEP_OK_TOKEN"
    check(281, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "", "bun\u{103} ziua"], "bun\u{103} ziua")
    puts "ok 281 HEP_OK_TOKEN"
    check(282, [" ", "", "        ", "\u{25ef}\u{25ef}\u{25ef}", "  Grrape   ", "\t", "   \t", "  Grrape   "], "  Grrape   ")
    puts "ok 282 HEP_OK_TOKEN"
    check(283, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffffffffff", "ggggggggggggg", "ggggggggManggoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "ggggggggManggoggggg")
    puts "ok 283 HEP_OK_TOKEN"
    check(284, ["abc", "Blueberry", "defghijklmnop", "Helbblo", "hhhhhhhhhhhhhhh", "hello", "r", "defghijkilmnop", "\u{25ef}\u{25ef}", "defghijklmnop", "defghijklmnop"], "hhhhhhhhhhhhhhh")
    puts "ok 284 HEP_OK_TOKEN"
    check(285, ["abc", "defgdefghijkilmnopbun\u{103} ziuahijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "defghijklmino", "\u{153}", "eeeeeeeeeee", "defghijklmnop"], "defgdefghijkilmnopbun\u{103} ziuahijklmnop")
    puts "ok 285 HEP_OK_TOKEN"
    check(286, ["abc", "bun\u{103} ziua", "eeeeeeeeee", "\u{153}"], "eeeeeeeeee")
    puts "ok 286 HEP_OK_TOKEN"
    check(287, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "tODAY", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 287 HEP_OK_TOKEN"
    check(288, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", "\u{153}ggggggggggggg", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello")
    puts "ok 288 HEP_OK_TOKEN"
    check(289, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "         "], "bun\u{103} ziua")
    puts "ok 289 HEP_OK_TOKEN"
    check(290, ["hello", "HOW", "uyOuggggggggMangoggggg", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"], "uyOuggggggggMangoggggg")
    puts "ok 290 HEP_OK_TOKEN"
    check(291, ["Apple", "Banana", "lo,", "Blueberryy", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"], "defghijklminop")
    puts "ok 291 HEP_OK_TOKEN"
    check(292, ["abc", "", "defghijklmnop"], "defghijklmnop")
    puts "ok 292 HEP_OK_TOKEN"
    check(293, ["abc", "defghijklmnop", "\t", "eeeeeeeeee", "\u{153}"], "defghijklmnop")
    puts "ok 293 HEP_OK_TOKEN"
    check(294, ["\u{153}defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee", "\u{153}", "eeeeeeeeee", "defghijklmnop"], "\u{153}defghijklmnop")
    puts "ok 294 HEP_OK_TOKEN"
    check(295, ["666666abc", "defghijklmnop", "", "defkghijklmnop", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop"], "defkghijklmnop")
    puts "ok 295 HEP_OK_TOKEN"
    check(296, ["eeeeeeeeeee", "bc", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello", ""], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello")
    puts "ok 296 HEP_OK_TOKEN"
    check(297, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qr", "qr"], "defghijklAvocadomnop")
    puts "ok 297 HEP_OK_TOKEN"
    check(298, ["defop\u{df}", "", "", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}"], "defop\u{df}")
    puts "ok 298 HEP_OK_TOKEN"
    check(299, ["abc", "defghijklmnop", "eeeeeeeeee", "", "eeeeeeeeee"], "defghijklmnop")
    puts "ok 299 HEP_OK_TOKEN"
  end

  def test_0006
    check(300, ["bc", "defghijklmnop", "eeeeeeeeee", "eeeeeeee", ""], "defghijklmnop")
    puts "ok 300 HEP_OK_TOKEN"
    check(301, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 301 HEP_OK_TOKEN"
    check(302, ["eeeeeeeeeeabc", "abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u{153}", "eeeeeeeeeee", "defghijklmnop", "defghijklmnop"], "defghijklminop")
    puts "ok 302 HEP_OK_TOKEN"
    check(303, ["22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "defghip", "999999999", "22"], "9999999999")
    puts "ok 303 HEP_OK_TOKEN"
    check(304, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "\t", "   \t", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 304 HEP_OK_TOKEN"
    check(305, ["aaaaa", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "iiiiiiiiiiiiiiiiiii"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 305 HEP_OK_TOKEN"
    check(306, ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "cccccccc", "ddddddddd"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 306 HEP_OK_TOKEN"
    check(307, [" ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t", "   \t"], "hhhhhhhhhhhhhhhh")
    puts "ok 307 HEP_OK_TOKEN"
    check(308, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "rape"], "bun\u{103} ziua")
    puts "ok 308 HEP_OK_TOKEN"
    check(309, ["\t", "eeeeeeeeeee", "bbbc", "defghijklmnop", ""], "defghijklmnop")
    puts "ok 309 HEP_OK_TOKEN"
    check(310, ["HOW", "are", "yOu", "tODAY?", "yOu"], "tODAY?")
    puts "ok 310 HEP_OK_TOKEN"
    check(311, ["1", "22", "4444", "55  a  555", "666666", "7777777", "88888888", "999999999", "10000000000", "22"], "10000000000")
    puts "ok 311 HEP_OK_TOKEN"
    check(312, ["\u{25ef}\u{25ef}\u{25ef}Apple", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}", "         "], "bun\u{103} ziua")
    puts "ok 312 HEP_OK_TOKEN"
    check(313, ["defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "abc", "defghijklAvocadomnop"], "defghijklAvocadomnop")
    puts "ok 313 HEP_OK_TOKEN"
    check(314, ["hello", "uyOuggggggggMangoggggg", "DiOiNG", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"], "uyOuggggggggMangoggggg")
    puts "ok 314 HEP_OK_TOKEN"
    check(315, ["\u{153}defghijklmnop", "abc", "defghijklmnop", "          ", "\u{153}"], "\u{153}defghijklmnop")
    puts "ok 315 HEP_OK_TOKEN"
    check(316, ["", "hello", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 316 HEP_OK_TOKEN"
    check(317, ["", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "         "], "         ")
    puts "ok 317 HEP_OK_TOKEN"
    check(318, ["abc", "bun\u{103} zd\u{153}defghijklmnopepiua", "eeeeeeeeee", "\u{153}"], "bun\u{103} zd\u{153}defghijklmnopepiua")
    puts "ok 318 HEP_OK_TOKEN"
    check(319, ["HOW", "are", "yOu", "ziua", "tODAY?", "yOu", "are"], "tODAY?")
    puts "ok 319 HEP_OK_TOKEN"
    check(320, ["abc", "defghijklmnop", "eeeeeeeeee", "aaaaa", ""], "defghijklmnop")
    puts "ok 320 HEP_OK_TOKEN"
    check(321, ["1", "22", "4444", "55555", "666666", "7777777", "77777777", "88888888", "999999999", "10000000000", "22", "22"], "10000000000")
    puts "ok 321 HEP_OK_TOKEN"
    check(322, ["1", "22", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "22", "10000000000"], "10000000000")
    puts "ok 322 HEP_OK_TOKEN"
    check(323, ["\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "", " ", ""], "bun\u{103} ziua")
    puts "ok 323 HEP_OK_TOKEN"
    check(324, ["aaaa", "bbbbbb", "cccccccc", "Grape", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 324 HEP_OK_TOKEN"
    check(325, ["abc", "defghijklmnop", "Hel", "eeeeeeeeee", "\u{153}"], "defghijklmnop")
    puts "ok 325 HEP_OK_TOKEN"
    check(326, ["eeeeeeeeeee", "bc", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello", "", ""], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello")
    puts "ok 326 HEP_OK_TOKEN"
    check(327, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua          ", "bun\u{103} ziua", ""], "bun\u{103} ziua          ")
    puts "ok 327 HEP_OK_TOKEN"
    check(328, ["HW", "HOW", " ", "DOiNG"], "DOiNG")
    puts "ok 328 HEP_OK_TOKEN"
    check(329, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "ggggggggggabccggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 329 HEP_OK_TOKEN"
    check(330, ["  a  ", "bb", "defop", "ccc", "bbb", "bb", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "bb"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 330 HEP_OK_TOKEN"
    check(331, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "", "bun\u{103} ziua", "bun\u{103} ziua"], "bun\u{103} ziua")
    puts "ok 331 HEP_OK_TOKEN"
    check(332, ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 332 HEP_OK_TOKEN"
    check(333, ["areHOW  a  ", "MangoCherrry", "ccddddddddd", "ccc"], "MangoCherrry")
    puts "ok 333 HEP_OK_TOKEN"
    check(334, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}", "         ", ""], "bun\u{103} ziua")
    puts "ok 334 HEP_OK_TOKEN"
    check(335, ["defghijklmnop", "", "r", "defghijklmnop", "Helolo,", "dHelloBonjour,efghijklmnop"], "dHelloBonjour,efghijklmnop")
    puts "ok 335 HEP_OK_TOKEN"
    check(336, ["defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 336 HEP_OK_TOKEN"
    check(337, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "defghijklomnop", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 337 HEP_OK_TOKEN"
    check(338, [" ", "", "        ", "  Grrape   ", "\u{df}", "   \t", " ", " "], "  Grrape   ")
    puts "ok 338 HEP_OK_TOKEN"
    check(339, ["Banana", "Blueberry", "Chrerry", "Durian", "Fig", "Grape", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 339 HEP_OK_TOKEN"
    check(340, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "555", "   \t", "   \t", "", "\t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 340 HEP_OK_TOKEN"
    check(341, ["uyOu", "bc", "areHOW", "defghijklmnop", " ", "Fig", "defghip", "HOWW", "HOW", ""], "defghijklmnop")
    puts "ok 341 HEP_OK_TOKEN"
    check(342, ["tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar", "eeeeeeeeee"], "defghijklAvocadomnop")
    puts "ok 342 HEP_OK_TOKEN"
    check(343, ["\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "", " ", "10000000000"], "10000000000")
    puts "ok 343 HEP_OK_TOKEN"
    check(344, ["", "Hola,", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "rape"], "bun\u{103} ziua")
    puts "ok 344 HEP_OK_TOKEN"
    check(345, ["  a  ", "bb", "HW", "ccc"], "  a  ")
    puts "ok 345 HEP_OK_TOKEN"
    check(346, ["", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "         ", "         "], "         ")
    puts "ok 346 HEP_OK_TOKEN"
    check(347, ["   \t", "  ", "\u{1f600}", "", "\u{25ef}\u{25ef}\u{25ef}", " "], "   \t")
    puts "ok 347 HEP_OK_TOKEN"
    check(348, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 348 HEP_OK_TOKEN"
    check(349, ["HOW", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "yOu", "tODAY?"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},")
    puts "ok 349 HEP_OK_TOKEN"
  end

  def test_0007
    check(350, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "aaaa"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 350 HEP_OK_TOKEN"
    check(351, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " "], "bun\u{103} ziua")
    puts "ok 351 HEP_OK_TOKEN"
    check(352, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{153}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", " "], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello")
    puts "ok 352 HEP_OK_TOKEN"
    check(353, ["1", "4444", "55555", "7777777", "999999999", "10000000000", "22"], "10000000000")
    puts "ok 353 HEP_OK_TOKEN"
    check(354, ["1", "4444", "55555", "666666", "77777777", "999cccccccc999999", "10000000000", "22"], "999cccccccc999999")
    puts "ok 354 HEP_OK_TOKEN"
    check(355, ["", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "", "         ", "         ", "         "], "         ")
    puts "ok 355 HEP_OK_TOKEN"
    check(356, ["bc", "defghijklmnop", "hhhhhhhhhhhhhhhhhello", "eeeeeeeeee", ""], "hhhhhhhhhhhhhhhhhello")
    puts "ok 356 HEP_OK_TOKEN"
    check(357, ["abc", "bbbc", "", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "Hola,Mango", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 357 HEP_OK_TOKEN"
    check(358, ["", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "         ", "         ", "         "], "         ")
    puts "ok 358 HEP_OK_TOKEN"
    check(359, ["Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola\u{f6}\u{e4}\u{fc}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Helloa, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola\u{f6}\u{e4}\u{fc}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 359 HEP_OK_TOKEN"
    check(360, ["Apple", "Avocado", "Graape", "Banana", "Blueberry", "defop\u{df}", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "Lemon", "MangoCherrry", "Orange"], "MangoCherrry")
    puts "ok 360 HEP_OK_TOKEN"
    check(361, ["aaaa", "bggggggggManggogggggbbb", "cccccccc", "Grape", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "cccccccc"], "bggggggggManggogggggbbb")
    puts "ok 361 HEP_OK_TOKEN"
    check(362, ["bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"], "10000000000")
    puts "ok 362 HEP_OK_TOKEN"
    check(363, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "yOu", "aaaa", "aaaa ", "yOu"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},")
    puts "ok 363 HEP_OK_TOKEN"
    check(364, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "ggggggggggabccggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 364 HEP_OK_TOKEN"
    check(365, ["defop\u{df}", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}"], "defop\u{df}")
    puts "ok 365 HEP_OK_TOKEN"
    check(366, ["d\u{153}defghijklmnopep", "Dun", "abc", "dep", "bun\u{103} ziua", "eeeeeeeeee", "\u{153}"], "d\u{153}defghijklmnopep")
    puts "ok 366 HEP_OK_TOKEN"
    check(367, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "999999999", "", "qr", "abc"], "defghijklAvocadomnop")
    puts "ok 367 HEP_OK_TOKEN"
    check(368, ["1", "4444", "55555", "666666", "7777777", "Hello", "999999999", "10000000000", "22", "9999999999", "22"], "10000000000")
    puts "ok 368 HEP_OK_TOKEN"
    check(369, ["abc", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999", "abcc", "qr", "defghijklmnop", "qr"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999")
    puts "ok 369 HEP_OK_TOKEN"
    check(370, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuahijklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 370 HEP_OK_TOKEN"
    check(371, ["abc", "\t", "eeeeeeeeee", "\u{153}"], "eeeeeeeeee")
    puts "ok 371 HEP_OK_TOKEN"
    check(372, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "         "], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 372 HEP_OK_TOKEN"
    check(373, ["abc", "1", "defghijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999", "abcc", "qr", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},999999999")
    puts "ok 373 HEP_OK_TOKEN"
    check(374, ["\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "  a  ", "bb"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 374 HEP_OK_TOKEN"
    check(375, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 375 HEP_OK_TOKEN"
    check(376, ["666666abc", "defghijklmnop", "", "666666bc", "qr", "66666abc", "defghijklmnop"], "defghijklmnop")
    puts "ok 376 HEP_OK_TOKEN"
    check(377, ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnbun\u{103} zd\u{153}defghijklmnopepiuaop"], "defghijklmnbun\u{103} zd\u{153}defghijklmnopepiuaop")
    puts "ok 377 HEP_OK_TOKEN"
    check(378, ["10000000000", " ", "", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc", "   \t", "   \t"], "hhhhhhhhhhhhhhhh")
    puts "ok 378 HEP_OK_TOKEN"
    check(379, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}", ""], "\u{f6}\u{e4}\u{fc}")
    puts "ok 379 HEP_OK_TOKEN"
    check(380, ["22", "333", "4444", "55555", "666666", "777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 380 HEP_OK_TOKEN"
    check(381, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "", "\u{25ef}\u{25ef}\u{25ef}", "\u{153}ggggggggggggg"], "\u{153}ggggggggggggg")
    puts "ok 381 HEP_OK_TOKEN"
    check(382, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "eeeeeeeeeee", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "defgdefghijkilmnopbun\u{103} ziuahijklmnop", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 382 HEP_OK_TOKEN"
    check(383, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "eeeeeeeeee"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 383 HEP_OK_TOKEN"
    check(384, ["defghijklmnop", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "defkghijklmnop", "666666bc", "qr", "defghijklmnop", "66666abc", "defghijklmnop", "defkghijklmnop"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 384 HEP_OK_TOKEN"
    check(385, ["666666abc", "defghijklmnop", "", "defkghijklmnop", "666666bc", "defghijklmnop", "66666abc", "bbbc", "defghijklmnop"], "defkghijklmnop")
    puts "ok 385 HEP_OK_TOKEN"
    check(386, ["aabc", "defghijklmnop", "abcHelolo,", "ziuddddddddda", "qr", "abbc", "qr"], "defghijklmnop")
    puts "ok 386 HEP_OK_TOKEN"
    check(387, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuahijklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t", "\t", "", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 387 HEP_OK_TOKEN"
    check(388, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 388 HEP_OK_TOKEN"
    check(389, ["Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola\u{f6}\u{e4}\u{fc}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola\u{f6}\u{e4}r\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Helloa, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola\u{f6}\u{e4}\u{fc}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 389 HEP_OK_TOKEN"
    check(390, ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange", "Avocado"], "Blueberry")
    puts "ok 390 HEP_OK_TOKEN"
    check(391, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhhh", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 391 HEP_OK_TOKEN"
    check(392, ["", "Hola,", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "rape"], "bun\u{103} ziua")
    puts "ok 392 HEP_OK_TOKEN"
    check(393, ["hello", "HOW", "bun\u{103} ziuaaare", "tODAY?"], "bun\u{103} ziuaaare")
    puts "ok 393 HEP_OK_TOKEN"
    check(394, ["abc", "defghijklmnop", "eeeeee\u{43f}\u{440}defkghijklmnop\u{438}\u{432}\u{435}\u{442},eeee", "", "qr"], "eeeeee\u{43f}\u{440}defkghijklmnop\u{438}\u{432}\u{435}\u{442},eeee")
    puts "ok 394 HEP_OK_TOKEN"
    check(395, ["defop\u{df}", "\u{fc}\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{e6}", "\u{153}", "\u{f8ff}"], "defop\u{df}")
    puts "ok 395 HEP_OK_TOKEN"
    check(396, ["\u{153}defghijklmnop", "abc", "          ", "\u{153}"], "\u{153}defghijklmnop")
    puts "ok 396 HEP_OK_TOKEN"
    check(397, ["abc", "Blueberry", "fffffffffff", "defghijklmnop", "Helbblo", "hello", "r", "defghijkilmnop", "\u{25ef}\u{25ef}", "defghijklmnop", "defghijklmnop"], "defghijkilmnop")
    puts "ok 397 HEP_OK_TOKEN"
    check(398, ["Hello, Hlola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "dep", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 398 HEP_OK_TOKEN"
    check(399, ["aaaaa", "bbbbbb", "cccccccc", "ddddddddd", "fffffffffff", "iiiiiiiiiiiiiiiiiii"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 399 HEP_OK_TOKEN"
  end

  def test_0008
    check(400, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "  ziuklmnop \t", "   \t", "555", "   \t", "   \t", "", "\t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 400 HEP_OK_TOKEN"
    check(401, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 401 HEP_OK_TOKEN"
    check(402, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "bun\u{103} ziua", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 402 HEP_OK_TOKEN"
    check(403, ["eeeeeeeeeee", "bc", "defghijklmnop", "eeeeeeeeee", "", "eeeeeeeeeee"], "defghijklmnop")
    puts "ok 403 HEP_OK_TOKEN"
    check(404, ["acbc", "eeeeeeeeee", "Orange", "", "OranUNQHge", "qr", "qr"], "eeeeeeeeee")
    puts "ok 404 HEP_OK_TOKEN"
    check(405, ["bbbc", "", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "Hola,Mango", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 405 HEP_OK_TOKEN"
    check(406, ["abc", "\t", "defghijklAvocadomnop", "eeeeeeeeee", "eeeeeeeee", "", "adefghijklmino", "qr"], "defghijklAvocadomnop")
    puts "ok 406 HEP_OK_TOKEN"
    check(407, ["eeeeeeeeeee", "bc", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello", ""], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, \u{3061}\u{306f}, Hello")
    puts "ok 407 HEP_OK_TOKEN"
    check(408, ["bb", "HW", "ccc"], "ccc")
    puts "ok 408 HEP_OK_TOKEN"
    check(409, ["hello", "HOW", "are", "yOu", "DOiNG", "tODAY?", "tODAY?"], "tODAY?")
    puts "ok 409 HEP_OK_TOKEN"
    check(410, ["aaaa", "bbbbbb", "Cherry", "aaa", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "aaaa"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 410 HEP_OK_TOKEN"
    check(411, ["abc", "defgdefghijkilmnopbun\u{103} ziuahijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "eeeeeeeee", "defghijklmino", "\u{153}", "eeeeeeeeeee", "defghiljklmnop"], "defgdefghijkilmnopbun\u{103} ziuahijklmnop")
    puts "ok 411 HEP_OK_TOKEN"
    check(412, ["bc", "\u{25ef}\u{25ef}\u{25ef}", "ziuahijklmnop", "bun\u{103} ziua", " ", "         "], "ziuahijklmnop")
    puts "ok 412 HEP_OK_TOKEN"
    check(413, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "a  ziuahijklmnop \tbc", "", "qr", "abc"], "defghijklAvocadomnop")
    puts "ok 413 HEP_OK_TOKEN"
    check(414, ["\u{153}defghijklmnop", "abc", "defghijklmnop", "eeeeeeeeee"], "\u{153}defghijklmnop")
    puts "ok 414 HEP_OK_TOKEN"
    check(415, ["", "DiOiNG", "        ", "\u{25ef}\u{25ef}\u{25ef}", "   ", "     ", "     ", "\t", "   \t", "        "], "        ")
    puts "ok 415 HEP_OK_TOKEN"
    check(416, ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "eeeeeeeeee", "Orange"], "defghijklminop")
    puts "ok 416 HEP_OK_TOKEN"
    check(417, ["Apple", "Avocado", "Graape", "Banana", "Blueberry", "defop\u{df}", "Cherry", "Durian", "Fig", "Grrape", "Grape", "Kiwi", "eqqre", "MangoCherrry", "Orange"], "MangoCherrry")
    puts "ok 417 HEP_OK_TOKEN"
    check(418, ["bc", "eeeeeeeeee", ""], "eeeeeeeeee")
    puts "ok 418 HEP_OK_TOKEN"
    check(419, ["Cherrry", "666666abc", "defghijklmnop", "", "ggggggggggggg", "defghijklmnop", "66666abc", "defghijklmnop"], "defghijklmnop")
    puts "ok 419 HEP_OK_TOKEN"
    check(420, ["eeeeeeeeeeabc", "abc", "999999999", "defop", "\u{153}", "eeeeeeeeee"], "eeeeeeeeeeabc")
    puts "ok 420 HEP_OK_TOKEN"
    check(421, ["aaaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggM\u{df}angoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "ggggggggM\u{df}angoggggg")
    puts "ok 421 HEP_OK_TOKEN"
    check(422, ["urian", "Apple", "Banana", "lo,", "Blueberryy", "Cherry", "Durian", "Fig", "defghijklminop", "Kiwi", "Lemon", "Mango", "Orange"], "defghijklminop")
    puts "ok 422 HEP_OK_TOKEN"
    check(423, ["defghijkllmnop", "abc", "defghijklmnop", "", "hello", "Orange", "defghijklmnop", "bb", "defghijklmnop", "defghijklmnop"], "defghijkllmnop")
    puts "ok 423 HEP_OK_TOKEN"
    check(424, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "aaaaelbblo", " "], "aaaaelbblo")
    puts "ok 424 HEP_OK_TOKEN"
    check(425, ["abc", "eeeeeeeedefgdefghijkilmnopbun\u{103}ee", "", "qr"], "eeeeeeeedefgdefghijkilmnopbun\u{103}ee")
    puts "ok 425 HEP_OK_TOKEN"
    check(426, ["defghijdefghijklmnpopklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 426 HEP_OK_TOKEN"
    check(427, ["Apple", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Lemon", "tODAY\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},D?", "Mango", "Orange", "Apple"], "tODAY\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},D?")
    puts "ok 427 HEP_OK_TOKEN"
    check(428, ["22", "4444", "9999999999", "55555", "666666", "7777777", "88888888", "22", "666666"], "9999999999")
    puts "ok 428 HEP_OK_TOKEN"
    check(429, ["aaaaa", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "  ", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 429 HEP_OK_TOKEN"
    check(430, ["", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "         ", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "         ", "         "], "         ")
    puts "ok 430 HEP_OK_TOKEN"
    check(431, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "bbbc", "\u{25ef}\u{25ef}\u{25ef}", "aaaaelbblo", " "], "aaaaelbblo")
    puts "ok 431 HEP_OK_TOKEN"
    check(432, ["hello", "HOW", "are", "yOu", "DOiNG", "tO?", "HOW"], "hello")
    puts "ok 432 HEP_OK_TOKEN"
    check(433, ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Cherrry", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 433 HEP_OK_TOKEN"
    check(434, ["acbc", "eeeeeeeeee", "", "OranUNQHge", "qr", "qr", "eeeeeeeeee"], "eeeeeeeeee")
    puts "ok 434 HEP_OK_TOKEN"
    check(435, ["", "        ", "\u{25ef}\u{25ef}\u{25ef}", "   ", "     ", "\t", ""], "        ")
    puts "ok 435 HEP_OK_TOKEN"
    check(436, ["bc", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "Hlola,", "         "], "bun\u{103} ziua")
    puts "ok 436 HEP_OK_TOKEN"
    check(437, ["abc", "defghijklmnop", "abcc", "qr", "defghijklmnop"], "defghijklmnop")
    puts "ok 437 HEP_OK_TOKEN"
    check(438, ["666666abc", "defkghijklmnop", "", "defghijklmnop", "defghijklmnop"], "defkghijklmnop")
    puts "ok 438 HEP_OK_TOKEN"
    check(439, ["666666abc", "", "defghijklmnop", "66666abc", "defghijklmnop"], "defghijklmnop")
    puts "ok 439 HEP_OK_TOKEN"
    check(440, ["1", "22", "4444", "9999999999", "55555", "6999cccccccc99999966666", "7777777", "88888888", "999999999", "222", "22"], "6999cccccccc99999966666")
    puts "ok 440 HEP_OK_TOKEN"
    check(441, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua          ", "bun\u{103} ziua", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 441 HEP_OK_TOKEN"
    check(442, ["abc", "defghijklmnop", "", "qr", "defghijklmndop"], "defghijklmndop")
    puts "ok 442 HEP_OK_TOKEN"
    check(443, ["666666abc", "qqr", "defkghijklmnop", "", "qr", "defghijklmnop", "defghijklmnop", "", ""], "defkghijklmnop")
    puts "ok 443 HEP_OK_TOKEN"
    check(444, ["cccc", "areHOW  a  ", "bb", "ccc"], "areHOW  a  ")
    puts "ok 444 HEP_OK_TOKEN"
    check(445, ["defghijklmnop", "", "y", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 445 HEP_OK_TOKEN"
    check(446, ["", "        ", "\u{25ef}\u{25ef}\u{25ef}", "   ", "     ", "\t", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "", "\u{25ef}\u{25ef}\u{25ef}"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 446 HEP_OK_TOKEN"
    check(447, ["666666", "666666", "666666"], "666666")
    puts "ok 447 HEP_OK_TOKEN"
    check(448, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "rape", "bun\u{103} ziua"], "bun\u{103} ziua")
    puts "ok 448 HEP_OK_TOKEN"
    check(449, ["666666abc", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 449 HEP_OK_TOKEN"
  end

  def test_0009
    check(450, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "         ", "\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 450 HEP_OK_TOKEN"
    check(451, ["HOW", "bun\u{103} zd\u{153}defghijklmnopepiua", "bun\u{103} ziua", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "bun\u{103} ziua"], "bun\u{103} zd\u{153}defghijklmnopepiua")
    puts "ok 451 HEP_OK_TOKEN"
    check(452, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "55  a  555", "", "qr", "abc"], "defghijklAvocadomnop")
    puts "ok 452 HEP_OK_TOKEN"
    check(453, ["Blueberryy", "\u{25ef}\u{df}\u{25ef}\u{25ef}", "defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 453 HEP_OK_TOKEN"
    check(454, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "         ", "4444"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 454 HEP_OK_TOKEN"
    check(455, ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "gggggggggggggg", "Cherrry", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "Chrerry", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"], "ggggggggMangoggggg")
    puts "ok 455 HEP_OK_TOKEN"
    check(456, ["\u{25ef}\u{25ef}\u{25ef}aabc", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "defghijkllmnop", " ", "\u{1f600}\u{1f600}\u{1f600}\u{1f600}", "         "], "defghijkllmnop")
    puts "ok 456 HEP_OK_TOKEN"
    check(457, ["", "dep", "", "         ", "         ", "         ", "         ", "         "], "         ")
    puts "ok 457 HEP_OK_TOKEN"
    check(458, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 458 HEP_OK_TOKEN"
    check(459, ["hello", "defghijklmnop"], "defghijklmnop")
    puts "ok 459 HEP_OK_TOKEN"
    check(460, ["", "Kiwi", "\u{25ef}\u{25ef}\u{25ef}", "", "          ", "         ", "         "], "          ")
    puts "ok 460 HEP_OK_TOKEN"
    check(461, ["eeeeeeeee", "defghijklmnop", "eeeeeeeeee", "", "qr"], "defghijklmnop")
    puts "ok 461 HEP_OK_TOKEN"
    check(462, ["defghijmklmnop", "", "bun\u{103} ziua", "          ", " ", "88888888", "         ", "bun\u{103} ziua", "55555\u{1f600}\u{1f600}\u{1f600}"], "defghijmklmnop")
    puts "ok 462 HEP_OK_TOKEN"
    check(463, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "ffabcfffffffff", "ggggggggggggg", "ggggggggMangoggggg", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhhh", "ggggggggggggg", "hhhhhhhhhhhhhhhbun\u{103} ziuaaareh", "hhhhhhhhhhhhhhhhh"], "hhhhhhhhhhhhhhhbun\u{103} ziuaaareh")
    puts "ok 463 HEP_OK_TOKEN"
    check(464, ["defghijklmnop", "", "hello", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 464 HEP_OK_TOKEN"
    check(465, ["acbc", "eeeeeeeeee", "Orange", "", "OranUNQHge", "qr", "qr", "acbc"], "eeeeeeeeee")
    puts "ok 465 HEP_OK_TOKEN"
    check(466, ["bc", "hhhhhhhhhhhhhhhhhhello", "eeeeeeee", "hhhhhhhhhhhhhhhhhello", "eeeeeeeeee", ""], "hhhhhhhhhhhhhhhhhhello")
    puts "ok 466 HEP_OK_TOKEN"
    check(467, ["        ", "   ", "     ", "\t", "   "], "        ")
    puts "ok 467 HEP_OK_TOKEN"
    check(468, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Ho1la, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 468 HEP_OK_TOKEN"
    check(469, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "aaaaelbblo"], "aaaaelbblo")
    puts "ok 469 HEP_OK_TOKEN"
    check(470, ["  a  ", "bb", "  a  ", "  a  "], "  a  ")
    puts "ok 470 HEP_OK_TOKEN"
    check(471, ["   ", "", "        ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "   ", "88888888\t", "   ", "   ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "        "], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 471 HEP_OK_TOKEN"
    check(472, ["\u{153}defghijklmnbun\u{103} zd\u{153}defghijklmnopepiuaopdefghijklmnop", "abc", "defghijklmnop"], "\u{153}defghijklmnbun\u{103} zd\u{153}defghijklmnopepiuaopdefghijklmnop")
    puts "ok 472 HEP_OK_TOKEN"
    check(473, ["Apple", "Banana", "Blueberry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 473 HEP_OK_TOKEN"
    check(474, ["hello", "HOW", "tziuahijklmnopODAY?", "yOu", "DOiNG", "tO?", "HOW"], "tziuahijklmnopODAY?")
    puts "ok 474 HEP_OK_TOKEN"
    check(475, ["defghijklmnop", "", "hello", "r", "hhello", "defghijklmnop", "defghijklmnop"], "defghijklmnop")
    puts "ok 475 HEP_OK_TOKEN"
    check(476, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},e Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 476 HEP_OK_TOKEN"
    check(477, ["Orange       ", "", "bun\u{103} ziua", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua"], "Orange       ")
    puts "ok 477 HEP_OK_TOKEN"
    check(478, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghlijklmnop", "defghijklmnop", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 478 HEP_OK_TOKEN"
    check(479, ["defghijklmnop", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "yOu", "defghijklmnop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 479 HEP_OK_TOKEN"
    check(480, ["HOdefgW", "are", "yOu", "DOiNG", "tODAY?"], "HOdefgW")
    puts "ok 480 HEP_OK_TOKEN"
    check(481, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{438}\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 481 HEP_OK_TOKEN"
    check(482, ["abc", "bbbc", "", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "Hola,Mango", "defghijklmnop", "defghijklmnop", "defghijklmnop", ""], "defghijklmnop")
    puts "ok 482 HEP_OK_TOKEN"
    check(483, ["bc", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "Hlola,", "         ", "\u{1f600}\u{1f600}\u{1f600}"], "bun\u{103} ziua")
    puts "ok 483 HEP_OK_TOKEN"
    check(484, ["\u{153}defghijklmnop", "abc", "\u{153}"], "\u{153}defghijklmnop")
    puts "ok 484 HEP_OK_TOKEN"
    check(485, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}"], "bun\u{103} ziua")
    puts "ok 485 HEP_OK_TOKEN"
    check(486, ["", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "         ", "         "], "         ")
    puts "ok 486 HEP_OK_TOKEN"
    check(487, ["aaaaa", "aaaa", "bbbbbb", "cccccccc", "deeeeeeeeeeabcdddddddd", "eeeeeeeeee", "fffffffffff", "iiiiiiiiiiiiiiiiiii"], "deeeeeeeeeeabcdddddddd")
    puts "ok 487 HEP_OK_TOKEN"
    check(488, ["adefghijklm\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}eeino", "4444", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "22"], "adefghijklm\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}eeino")
    puts "ok 488 HEP_OK_TOKEN"
    check(489, ["defop\u{df}", "\u{fc}\u{f6}\u{e4}\u{fc}", "\u{df}", "gggggggggggggg", "defghijkilmnopbun\u{103} ziua", "\u{153}", "\u{f8ff}"], "defghijkilmnopbun\u{103} ziua")
    puts "ok 489 HEP_OK_TOKEN"
    check(490, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "          ", "7777777", " ", "         ", "          "], "          ")
    puts "ok 490 HEP_OK_TOKEN"
    check(491, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "         ", "bun\u{103} ziua", "         "], "bun\u{103} ziua")
    puts "ok 491 HEP_OK_TOKEN"
    check(492, ["  a  ", "bb", "defop", "ccc", "bb", "bb", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "bb", "defop"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 492 HEP_OK_TOKEN"
    check(493, ["1", "22", "4444", "9999999999", "55555", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "7777777", "88888888", "22"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 493 HEP_OK_TOKEN"
    check(494, ["  a  ", "qr  a  ", "bb"], "qr  a  ")
    puts "ok 494 HEP_OK_TOKEN"
    check(495, ["abc", "eeeeeeeeee", "defghijklminop", "eeeeeeeee", "defghijklmino", "\u{153}", "eeeeeeeeeee", "defghiljklmnop", "defghiljklmnop"], "defghijklminop")
    puts "ok 495 HEP_OK_TOKEN"
    check(496, ["", "\u{25ef}\u{25ef}Blueberry\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "         ", "         ", "         "], "\u{25ef}\u{25ef}Blueberry\u{25ef}")
    puts "ok 496 HEP_OK_TOKEN"
    check(497, [" ", "Hola,Mango", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc"], "hhhhhhhhhhhhhhhh")
    puts "ok 497 HEP_OK_TOKEN"
    check(498, ["abc", "defghijklAvocadomnop", "eeeeeeeeee", "", "qr", "defghijklAvocadomnop"], "defghijklAvocadomnop")
    puts "ok 498 HEP_OK_TOKEN"
    check(499, ["aaaa", "bbbbbb", "Cherry", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg", "cccccccc", "ddddddddd"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 499 HEP_OK_TOKEN"
  end

  def test_0010
    check(500, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "    \u{153}defghijklmnop", "bun\u{103} ziua", "         "], "    \u{153}defghijklmnop")
    puts "ok 500 HEP_OK_TOKEN"
    check(501, [" ", "Hola,Mango", "r", "hhhhhhhhhhhhhhhh", "  Grrape   ", "bc"], "hhhhhhhhhhhhhhhh")
    puts "ok 501 HEP_OK_TOKEN"
    check(502, ["", "\u{25ef}\u{25ef}\u{25ef}", "\u{1f600}\u{1f600}\u{1f600}", "         ", ""], "         ")
    puts "ok 502 HEP_OK_TOKEN"
    check(503, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 503 HEP_OK_TOKEN"
    check(504, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "bbbc", "\u{25ef}\u{25ef}\u{25ef}", "aaaaaelbblo", " "], "aaaaaelbblo")
    puts "ok 504 HEP_OK_TOKEN"
    check(505, ["defghijklmnop", "defghihhhhhhhhhhhhhhhjklmnop", "", "y", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defghijklmnop", "yOu", "yOu"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 505 HEP_OK_TOKEN"
    check(506, ["666666abc", "defghijklmnbun\u{103}", "defkghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklmnbun\u{103}")
    puts "ok 506 HEP_OK_TOKEN"
    check(507, ["areHOW  a  ", "qRqCuk", "tODAY", "ccc", "bb"], "areHOW  a  ")
    puts "ok 507 HEP_OK_TOKEN"
    check(508, ["", "\u{25ef}\u{25ef}\u{25ef}", "", "         ", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "       ", "         ", "         "], "         ")
    puts "ok 508 HEP_OK_TOKEN"
    check(509, ["tODAY\t?", "defghijklAvocadomnop", "eeeeeeeeee", "Orange", "", "qaaaaar", "eeeeeeeeee", "eeeeeeeeee"], "defghijklAvocadomnop")
    puts "ok 509 HEP_OK_TOKEN"
    check(510, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "  Gr rape   ", "\t", "   \t", "\t", "4444", "\t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 510 HEP_OK_TOKEN"
    check(511, ["", "\u{25ef}\u{25ef}defghijklmnbun\u{103} zd\u{153}defghijklmnopepiuaop", "bun\u{103} ziua", " ", "Durian"], "\u{25ef}\u{25ef}defghijklmnbun\u{103} zd\u{153}defghijklmnopepiuaop")
    puts "ok 511 HEP_OK_TOKEN"
    check(512, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}IAtbeuO\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}IAtbeuO\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 512 HEP_OK_TOKEN"
    check(513, ["hhhhhhhhhhhhh\u{43f}\u{440}cccccccc\u{438}\u{432}\u{435}\u{442}hhh", "aaaa", "bbbbbb", "cccccccc", "ddddddddd", "areHOWfffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggMangoggggg"], "hhhhhhhhhhhhh\u{43f}\u{440}cccccccc\u{438}\u{432}\u{435}\u{442}hhh")
    puts "ok 513 HEP_OK_TOKEN"
    check(514, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "\u{3053}\u{3093}\u{306b}IAtbeuO\u{3061}\u{306f},", "", "         "], "\u{3053}\u{3093}\u{306b}IAtbeuO\u{3061}\u{306f},")
    puts "ok 514 HEP_OK_TOKEN"
    check(515, ["defghijklmnop", "defghihhhhhhhhhhhhhhhjklmnop", "", "y", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f},\u{3061} Helbblo", "defghijklmnop", "yOu", "yOu", "y"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f},\u{3061} Helbblo")
    puts "ok 515 HEP_OK_TOKEN"
    check(516, ["defghijklmnop", "Blueberry", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, aaaaelbblo", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "qRqCuk", "\u{43f}\u{440}defkghijklmnop\u{438}\u{432}\u{435}\u{442}, aaaaelbblo", "yOu", "yOu", "qRqCuk"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 516 HEP_OK_TOKEN"
    check(517, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}"], "bun\u{103} ziua")
    puts "ok 517 HEP_OK_TOKEN"
    check(518, ["eeeeeeeeeeabc", "abc", "999999999", "\u{153}", "eeeeeeeeee"], "eeeeeeeeeeabc")
    puts "ok 518 HEP_OK_TOKEN"
    check(519, ["\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "bun\u{103} ggggggggManggoggggg", " ", "         "], "bun\u{103} ggggggggManggoggggg")
    puts "ok 519 HEP_OK_TOKEN"
    check(520, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Helolo, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 520 HEP_OK_TOKEN"
    check(521, ["666666abc", "defghijklmnop", "", "6c6666abc", "defkghijklmnop", "666666bc", "defghijklmnop", "66666abc", "bbbc", "defghijklmnop"], "defkghijklmnop")
    puts "ok 521 HEP_OK_TOKEN"
    check(522, ["defghijklmnop", "", "hello", "r", "defghijklmnop"], "defghijklmnop")
    puts "ok 522 HEP_OK_TOKEN"
    check(523, ["eeeeeeeeeeabc", "abc", "eeeeeeeeee", "defop", "\u{153}", "\u{153}", "\u{153}"], "eeeeeeeeeeabc")
    puts "ok 523 HEP_OK_TOKEN"
    check(524, ["666666abc", "defghijklmnop", "", "666666bc", "qr", "defghijklmnop", "66666abc", "q", "defghijklmnop"], "defghijklmnop")
    puts "ok 524 HEP_OK_TOKEN"
    check(525, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "tODAY", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "fghijklmnopyOu", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hel        lo, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 525 HEP_OK_TOKEN"
    check(526, ["defghijklmnop", "", "r", "defghijklmnop", "Helolo,", "dHelloBonjour,efghijklmnop", "defghijklmnop", "defghijklmnop"], "dHelloBonjour,efghijklmnop")
    puts "ok 526 HEP_OK_TOKEN"
    check(527, ["\u{25ef}\u{df}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{153}gggggggggggagg", "\u{25ef}\u{25ef}\u{25ef}"], "\u{153}gggggggggggagg")
    puts "ok 527 HEP_OK_TOKEN"
    check(528, ["\u{e6}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{e6}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 528 HEP_OK_TOKEN"
    check(529, ["HOW", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "tODAY?"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},")
    puts "ok 529 HEP_OK_TOKEN"
    check(530, ["", "Hola,", "hhhhhhhhhhhhhhh", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "rape"], "hhhhhhhhhhhhhhh")
    puts "ok 530 HEP_OK_TOKEN"
    check(531, ["acbc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "qr", "qr", "eeeeeeeeee"], "ggggggggManggoggggg")
    puts "ok 531 HEP_OK_TOKEN"
    check(532, ["HOW", "are", "yOu", "DOiNG"], "DOiNG")
    puts "ok 532 HEP_OK_TOKEN"
    check(533, ["hello", "HOW", "yOu", "DOiNG", "tODAY?", "yOu", "DOiNG"], "tODAY?")
    puts "ok 533 HEP_OK_TOKEN"
    check(534, ["\u{43f}\u{440}defkghijklmnop\u{438}\u{432}\u{435}\u{442},", "", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}"], "\u{43f}\u{440}defkghijklmnop\u{438}\u{432}\u{435}\u{442},")
    puts "ok 534 HEP_OK_TOKEN"
    check(535, ["", "bun\u{103} ziua", "          ", " Orange", "\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua"], "          ")
    puts "ok 535 HEP_OK_TOKEN"
    check(536, ["Apple", "Avocado", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Hola,", "Lemon", "Mango", "Orange", "Durianddddddddd", "Avocado", "Grape"], "Durianddddddddd")
    puts "ok 536 HEP_OK_TOKEN"
    check(537, ["        ", "   ", "     ", "\t\t", "   "], "        ")
    puts "ok 537 HEP_OK_TOKEN"
    check(538, ["", "bun\u{103} ziua", "          ", " ", "55555\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua", "bun\u{103} ziua"], "          ")
    puts "ok 538 HEP_OK_TOKEN"
    check(539, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "HelloBonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 539 HEP_OK_TOKEN"
    check(540, ["9999999999", "areHOW  a  ", "bb", "ccc"], "areHOW  a  ")
    puts "ok 540 HEP_OK_TOKEN"
    check(541, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 541 HEP_OK_TOKEN"
    check(542, ["d\u{153}defghijklmnopep", "abc", "dep", "bun\u{103} ziua", "eeeeeeeeee", "eeeeeeeeeHello,", "\u{153}"], "d\u{153}defghijklmnopep")
    puts "ok 542 HEP_OK_TOKEN"
    check(543, ["defghijmklmnop", "", "bun\u{103} ziua", "        \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, ", "          ", " ", "55555\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua", " "], "        \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, ")
    puts "ok 543 HEP_OK_TOKEN"
    check(544, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola,Mango \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 544 HEP_OK_TOKEN"
    check(545, ["", "\u{25ef}\u{25ef}\u{25ef}", "          ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "", "          "], "          ")
    puts "ok 545 HEP_OK_TOKEN"
    check(546, ["aaaa", "bbbbbb", "cccccccc", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 546 HEP_OK_TOKEN"
    check(547, ["Apple", "Banana", "Blueberry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 547 HEP_OK_TOKEN"
    check(548, ["fIdBykS", "MangoCherrry", "ccddddddddd", "ccc", "ccc"], "MangoCherrry")
    puts "ok 548 HEP_OK_TOKEN"
    check(549, ["aaaa", "bbbbbb", "Cherry", "MangoCherrry", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "ggggggggMangoggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "ggggggggggggg"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 549 HEP_OK_TOKEN"
  end

  def test_0011
    check(550, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 550 HEP_OK_TOKEN"
    check(551, ["acbc", "6c6666abc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "qr", "qr", "eeeeeeeeee"], "ggggggggManggoggggg")
    puts "ok 551 HEP_OK_TOKEN"
    check(552, ["666666abc", "ndefghijklmnop", "defghijklmnbun\u{103}", "defkghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklmnbun\u{103}")
    puts "ok 552 HEP_OK_TOKEN"
    check(553, ["hello", "HOW", "uyOuggggggggMangoggggg", "defghijklmnbun\u{103}", "are", "   \t", "DOiNG", "tziuahijklmnopODAY?", "DOiNG", "DOiNG"], "uyOuggggggggMangoggggg")
    puts "ok 553 HEP_OK_TOKEN"
    check(554, ["eeeeeeeeeeabc", " \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},abc", "defghijklmnop", "eeeeeeeeee", "defop", "defghijklminop", "\u{153}", "eeeeeeeeeee", "defghijklmnop"], "defghijklminop")
    puts "ok 554 HEP_OK_TOKEN"
    check(555, ["", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo", "defkghijklmnop", "  Grrape   ", "\t", "   \t", "555", "   \t", "   \t", "", "\t", "\t", "", "   \t"], "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Helbblo")
    puts "ok 555 HEP_OK_TOKEN"
    check(556, ["bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "22", "9999999999", "222", "22"], "10000000000")
    puts "ok 556 HEP_OK_TOKEN"
    check(557, ["defghijklomnop", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 557 HEP_OK_TOKEN"
    check(558, ["acbc", "eeeeeeeeee", "ggggggggManggoggggg", "OranUNQHge", "zd\u{153}defghijklmnopepiuaopdefghijklmnopqr", "qr", "eeeeeeeeee"], "zd\u{153}defghijklmnopepiuaopdefghijklmnopqr")
    puts "ok 558 HEP_OK_TOKEN"
    check(559, ["bb", "1", "55555", "666666", "7777777", "999999999", "10000000000", "9999999999", "222", "22"], "10000000000")
    puts "ok 559 HEP_OK_TOKEN"
    check(560, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}\u{306f},", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "tODAY?", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}\u{306f},"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}\u{306f},")
    puts "ok 560 HEP_OK_TOKEN"
    check(561, ["", "        ", "   ", "  Grrape   ", "\t", "            ", "   \t", "   "], "            ")
    puts "ok 561 HEP_OK_TOKEN"
    check(562, ["defghijklmnop", "defghijklHola\u{f6}\u{e4}r\u{438}\u{432}\u{435}\u{442}mnop", "", "666666bc", "qr", "defghijklmnop", "defghijklmnop", "defghijklmnop"], "defghijklHola\u{f6}\u{e4}r\u{438}\u{432}\u{435}\u{442}mnop")
    puts "ok 562 HEP_OK_TOKEN"
    check(563, ["a", "bb", "ccc", "ddd"], "ccc")
    puts "ok 563 HEP_OK_TOKEN"
    check(564, ["abc"], "abc")
    puts "ok 564 HEP_OK_TOKEN"
    check(565, ["x", "y", "z", ""], "x")
    puts "ok 565 HEP_OK_TOKEN"
    check(566, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr"], "defghijklmnop")
    puts "ok 566 HEP_OK_TOKEN"
    check(567, ["  a  ", "  a  "], "  a  ")
    puts "ok 567 HEP_OK_TOKEN"
    check(568, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "Bonjour,"], "defghijklmnop")
    puts "ok 568 HEP_OK_TOKEN"
    check(569, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,"], "defghijklmnop")
    puts "ok 569 HEP_OK_TOKEN"
    check(570, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "Bonjour,", "Bonjour,"], "defghijklmnop")
    puts "ok 570 HEP_OK_TOKEN"
    check(571, ["ccc"], "ccc")
    puts "ok 571 HEP_OK_TOKEN"
    check(572, ["", "        ", "    \t", "   ", "     ", "\t", "   \t"], "        ")
    puts "ok 572 HEP_OK_TOKEN"
    check(573, ["", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 573 HEP_OK_TOKEN"
    check(574, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 574 HEP_OK_TOKEN"
    check(575, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 575 HEP_OK_TOKEN"
    check(576, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 576 HEP_OK_TOKEN"
    check(577, ["abc", "defghijklmnop", "Apple", "qr"], "defghijklmnop")
    puts "ok 577 HEP_OK_TOKEN"
    check(578, ["iiiiiiiiiiiiiiiiiii", "  a  ", "bb", "ccc", "bb", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 578 HEP_OK_TOKEN"
    check(579, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "         ")
    puts "ok 579 HEP_OK_TOKEN"
    check(580, ["   ", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 580 HEP_OK_TOKEN"
    check(581, ["", "   ", "   ", "     ", "\t", "   \t"], "     ")
    puts "ok 581 HEP_OK_TOKEN"
    check(582, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 582 HEP_OK_TOKEN"
    check(583, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "7777777"], "10000000000")
    puts "ok 583 HEP_OK_TOKEN"
    check(584, ["   ", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 584 HEP_OK_TOKEN"
    check(585, ["ccc", "ccc"], "ccc")
    puts "ok 585 HEP_OK_TOKEN"
    check(586, ["iiiiiiiiiiiiiiiiiii", "Banana", "10000000000", "bb", "ccc", "bb", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 586 HEP_OK_TOKEN"
    check(587, ["   ", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 587 HEP_OK_TOKEN"
    check(588, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"], "10000000000")
    puts "ok 588 HEP_OK_TOKEN"
    check(589, [" ", "   ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "         ")
    puts "ok 589 HEP_OK_TOKEN"
    check(590, ["1", "22", "333", "4444", "555555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"], "10000000000")
    puts "ok 590 HEP_OK_TOKEN"
    check(591, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Duriaccccccccn")
    puts "ok 591 HEP_OK_TOKEN"
    check(592, ["qeeeeeeeeee", "a\u{153}bc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 592 HEP_OK_TOKEN"
    check(593, ["   ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}"], "         ")
    puts "ok 593 HEP_OK_TOKEN"
    check(594, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Hola, Beeeeeeeeeeonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Hello, Hola, Beeeeeeeeeeonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 594 HEP_OK_TOKEN"
    check(595, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "666666", "77777", "88888888", "999999999"], "999999999")
    puts "ok 595 HEP_OK_TOKEN"
    check(596, ["bb", "ccc"], "ccc")
    puts "ok 596 HEP_OK_TOKEN"
    check(597, ["abc", "fffffffffff", "Apple", "\u{d8}", "qr", "qr", "fffffffffff"], "fffffffffff")
    puts "ok 597 HEP_OK_TOKEN"
    check(598, ["qeeeeeeeeee", "abc", "qeeeeeeeeee", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,"], "defghijklmnop")
    puts "ok 598 HEP_OK_TOKEN"
    check(599, ["Aplple", "Avocado", "Banana", "Blueberry", "Cherry", "Lemon\u{153}", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Orange"], "Blueberry")
    puts "ok 599 HEP_OK_TOKEN"
  end

  def test_0012
    check(600, ["aziuabc", "fffffffffff", "Apple", "\u{d8}", "qr", "qr", "fffffffffff"], "fffffffffff")
    puts "ok 600 HEP_OK_TOKEN"
    check(601, ["hello", "chellocc", "ccc", "ccc", "ccc"], "chellocc")
    puts "ok 601 HEP_OK_TOKEN"
    check(602, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 602 HEP_OK_TOKEN"
    check(603, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "fffffffffff", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "fffffffffff")
    puts "ok 603 HEP_OK_TOKEN"
    check(604, ["hello", "HOW", "are", "yOu", "tODAY?"], "tODAY?")
    puts "ok 604 HEP_OK_TOKEN"
    check(605, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 605 HEP_OK_TOKEN"
    check(606, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "333"], "10000000000")
    puts "ok 606 HEP_OK_TOKEN"
    check(607, ["", "   ", "   ", "     ", "\t", "   \t", ""], "     ")
    puts "ok 607 HEP_OK_TOKEN"
    check(608, [" ", "", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "         ")
    puts "ok 608 HEP_OK_TOKEN"
    check(609, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 609 HEP_OK_TOKEN"
    check(610, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"], "hhhhhhhhhhhhhhhh")
    puts "ok 610 HEP_OK_TOKEN"
    check(611, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 611 HEP_OK_TOKEN"
    check(612, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", " "], "         ")
    puts "ok 612 HEP_OK_TOKEN"
    check(613, ["   ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?"], "         ")
    puts "ok 613 HEP_OK_TOKEN"
    check(614, ["", "bun\u{103} ziua", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 614 HEP_OK_TOKEN"
    check(615, ["", "        ", "    \t", "   ", "     "], "        ")
    puts "ok 615 HEP_OK_TOKEN"
    check(616, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "333", "4444", "55555", "66666\u{d8}", "7777777", "88888888", "999999999", "10000000000", "1", "2"], "10000000000")
    puts "ok 616 HEP_OK_TOKEN"
    check(617, ["bbccc"], "bbccc")
    puts "ok 617 HEP_OK_TOKEN"
    check(618, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Applle", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 618 HEP_OK_TOKEN"
    check(619, ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "bb", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 619 HEP_OK_TOKEN"
    check(620, ["Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 620 HEP_OK_TOKEN"
    check(621, ["are", "bb", "ccc"], "are")
    puts "ok 621 HEP_OK_TOKEN"
    check(622, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange"], "Duriaccccccccn")
    puts "ok 622 HEP_OK_TOKEN"
    check(623, ["\u{df}", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 623 HEP_OK_TOKEN"
    check(624, ["Apple", "MMango", "Avocado", "Blueberry", "Cyherry", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"], "Blueberry")
    puts "ok 624 HEP_OK_TOKEN"
    check(625, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "1"], "999999999")
    puts "ok 625 HEP_OK_TOKEN"
    check(626, ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 626 HEP_OK_TOKEN"
    check(627, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "999999999"], "999999999")
    puts "ok 627 HEP_OK_TOKEN"
    check(628, ["szgkhWMLx", "zRFADUSNC\u{25ef}", "JNGmHOkr", "PxKKem", "\u{e6}", "qEK", "TyUNzlo", "4444", "NEs", "TSNvGfDd"], "zRFADUSNC\u{25ef}")
    puts "ok 628 HEP_OK_TOKEN"
    check(629, ["", "\u{25ef}\u{25ef}\u{25ef}", "  ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "         ")
    puts "ok 629 HEP_OK_TOKEN"
    check(630, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "ccc", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 630 HEP_OK_TOKEN"
    check(631, ["szgkhWMLx", "zRFADUSNC\u{25ef}", "TSNvGfyOuDd", "JNGmHOkr", "PxKKem", "\u{e6}", "qEK", "TyUNzlo", "4444", "NEs", "TSNvGfDd", "szgkhWMLx"], "TSNvGfyOuDd")
    puts "ok 631 HEP_OK_TOKEN"
    check(632, ["", "        ", "     ", "22", "   \t"], "        ")
    puts "ok 632 HEP_OK_TOKEN"
    check(633, ["defghijklmnop", "Apple"], "defghijklmnop")
    puts "ok 633 HEP_OK_TOKEN"
    check(634, ["1", "22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 634 HEP_OK_TOKEN"
    check(635, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "hhhhhhhhhhhhhhhh122", "4444", "\u{25ef}", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""], "hhhhhhhhhhhhhhhh122")
    puts "ok 635 HEP_OK_TOKEN"
    check(636, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "szgkhWMLx", "Kiwi", "Lemon", "Mango", "Orange"], "Duriaccccccccn")
    puts "ok 636 HEP_OK_TOKEN"
    check(637, ["defghijklmnop", "\u{25ef}\u{25ef}\u{25ef}", "  ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "defghijklmnop")
    puts "ok 637 HEP_OK_TOKEN"
    check(638, ["  a   "], "  a   ")
    puts "ok 638 HEP_OK_TOKEN"
    check(639, ["", "Bonjour,", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}"], "Bonjour,")
    puts "ok 639 HEP_OK_TOKEN"
    check(640, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "        ", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 640 HEP_OK_TOKEN"
    check(641, ["\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "888888888", "55555", "666666", "77777", "88888888", "999999999", "999999999", ""], "888888888")
    puts "ok 641 HEP_OK_TOKEN"
    check(642, ["chellocc", "ccc", "ccc", "ccc", "ccc"], "chellocc")
    puts "ok 642 HEP_OK_TOKEN"
    check(643, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "55555         ", "\u{25ef}\u{25ef}\u{25ef}"], "55555         ")
    puts "ok 643 HEP_OK_TOKEN"
    check(644, ["1", "22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000", "22", "7777777"], "10000000000")
    puts "ok 644 HEP_OK_TOKEN"
    check(645, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "7777777", "88888888", "999999999", "10000000000", "1", "2"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 645 HEP_OK_TOKEN"
    check(646, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "333", "4444", "55555", "666666", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 646 HEP_OK_TOKEN"
    check(647, ["1", "", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999"], "6Aplple66666")
    puts "ok 647 HEP_OK_TOKEN"
    check(648, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "ccc", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 648 HEP_OK_TOKEN"
    check(649, ["Apple", "bbccc"], "Apple")
    puts "ok 649 HEP_OK_TOKEN"
  end

  def test_0013
    check(650, ["\u{df}", "\u{25ef}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{df}")
    puts "ok 650 HEP_OK_TOKEN"
    check(651, ["\u{df}", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "szgkhWMLx"], "szgkhWMLx")
    puts "ok 651 HEP_OK_TOKEN"
    check(652, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 652 HEP_OK_TOKEN"
    check(653, ["Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 653 HEP_OK_TOKEN"
    check(654, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Mango", "Avocado"], "Blueberry")
    puts "ok 654 HEP_OK_TOKEN"
    check(655, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"], "Blueberry")
    puts "ok 655 HEP_OK_TOKEN"
    check(656, ["defghijklmnop", "kdefghijklmnop", "Apple", "kdefghijklmnop"], "kdefghijklmnop")
    puts "ok 656 HEP_OK_TOKEN"
    check(657, ["9999\u{25ef}\u{25ef}\u{25ef}\u{25ef}99999", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666"], "9999\u{25ef}\u{25ef}\u{25ef}\u{25ef}99999")
    puts "ok 657 HEP_OK_TOKEN"
    check(658, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Bonjour,", "Bonjour,"], "defghijklmnop")
    puts "ok 658 HEP_OK_TOKEN"
    check(659, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "Bonjour,", "       ", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 659 HEP_OK_TOKEN"
    check(660, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "        ", "qr", "tODAY?", "qr", "Bonjour,"], "qeeeeHola,eee")
    puts "ok 660 HEP_OK_TOKEN"
    check(661, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 661 HEP_OK_TOKEN"
    check(662, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "F", "Grape", "Kiwi", "333", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 662 HEP_OK_TOKEN"
    check(663, ["\u{df}", "\u{f6}\u{e4}\u{fc}chellocc", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}chellocc")
    puts "ok 663 HEP_OK_TOKEN"
    check(664, ["  a   ", "  a   "], "  a   ")
    puts "ok 664 HEP_OK_TOKEN"
    check(665, ["cccc", "ccc", "ccc"], "cccc")
    puts "ok 665 HEP_OK_TOKEN"
    check(666, ["Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grap\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 666 HEP_OK_TOKEN"
    check(667, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "qEK", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 667 HEP_OK_TOKEN"
    check(668, ["", "        ", "    \t", "   ", "     ", "    \t"], "        ")
    puts "ok 668 HEP_OK_TOKEN"
    check(669, ["\u{df}", "\u{25ef}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{df}")
    puts "ok 669 HEP_OK_TOKEN"
    check(670, ["1", "22", "333", "4444", "666666", "7777777", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 670 HEP_OK_TOKEN"
    check(671, ["   ", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 671 HEP_OK_TOKEN"
    check(672, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "7777777", "88888888", "99999999", "10000000000", "1", "2", "2", "4444"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 672 HEP_OK_TOKEN"
    check(673, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "77777", "qr", "Bonjour,"], "defghijklmnop")
    puts "ok 673 HEP_OK_TOKEN"
    check(674, ["   ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "tODAY?"], "         ")
    puts "ok 674 HEP_OK_TOKEN"
    check(675, ["qeeeeeeeeee", "a\u{153}bc", "qeeeeHola,eee", "defghijklmnop", "hello", "Bonjour,", "", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 675 HEP_OK_TOKEN"
    check(676, ["", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", ""], "6Aplple66666")
    puts "ok 676 HEP_OK_TOKEN"
    check(677, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "bbbbbb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 677 HEP_OK_TOKEN"
    check(678, ["", "        ", "    \t", "   ", "\t", "   \t"], "        ")
    puts "ok 678 HEP_OK_TOKEN"
    check(679, ["1", "22", "333", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 679 HEP_OK_TOKEN"
    check(680, ["abc", "dBlueberryefghijklmnop", "", "qr", "Grap\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},"], "dBlueberryefghijklmnop")
    puts "ok 680 HEP_OK_TOKEN"
    check(681, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "999999999", "Bonjour,", "        ", "qr", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 681 HEP_OK_TOKEN"
    check(682, ["Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn"], "hhhhhhhhhhhhhhhh")
    puts "ok 682 HEP_OK_TOKEN"
    check(683, ["cccc", "ccKiwic", "ccc", "ccc"], "ccKiwic")
    puts "ok 683 HEP_OK_TOKEN"
    check(684, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "333", "4444", "55555", "66666\u{d8}", "7777777", "88888888", "999999999", "10000000000", "1", "2"], "10000000000")
    puts "ok 684 HEP_OK_TOKEN"
    check(685, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 685 HEP_OK_TOKEN"
    check(686, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 686 HEP_OK_TOKEN"
    check(687, ["bbbbbb", "cccccccc", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Liiiiiiiiiiiiiiiiiiiemon", "Grap\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "iiiiiiiiiiiiiiiiiii", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 687 HEP_OK_TOKEN"
    check(688, ["\u{f8ff}6Aplple66666", "\u{df}", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{f8ff}6Aplple66666")
    puts "ok 688 HEP_OK_TOKEN"
    check(689, ["bbbbbb", "cccccccc", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "Liiiiiiiiiiiiiiiiiiiemon", "Grap\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},", "iiiiiiiiiiiiiiiiiiiAvocado", "hhhhhhhhhhhhhhhh", "4444", "hhhhhhhhhhhhhhhh"], "iiiiiiiiiiiiiiiiiiiAvocado")
    puts "ok 689 HEP_OK_TOKEN"
    check(690, ["Apple", "abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"], "hhhhhhhhhhhhhhhh")
    puts "ok 690 HEP_OK_TOKEN"
    check(691, ["", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "9999999999", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", ""], "6Aplple66666")
    puts "ok 691 HEP_OK_TOKEN"
    check(692, ["9999999999", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 692 HEP_OK_TOKEN"
    check(693, ["Avocado", "Banana", "Blueberry", "ziua", "Duriaccccccccn", "Grape", "Kiwi", "DOiNG", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn", "Grape"], "hhhhhhhhhhhhhhhh")
    puts "ok 693 HEP_OK_TOKEN"
    check(694, ["abc", "defghijklmnop", "Apple", " ", "qr"], "defghijklmnop")
    puts "ok 694 HEP_OK_TOKEN"
    check(695, ["Apple", "Avocado", "Hello", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Kiwi"], "Duriaccccccccn")
    puts "ok 695 HEP_OK_TOKEN"
    check(696, ["", "bun\u{103} ziua", " ", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 696 HEP_OK_TOKEN"
    check(697, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},"], "10000000000")
    puts "ok 697 HEP_OK_TOKEN"
    check(698, ["", "MMango", "     ", "22", "   \t"], "MMango")
    puts "ok 698 HEP_OK_TOKEN"
    check(699, ["", "        ", "     ", "22", "   \t", ""], "        ")
    puts "ok 699 HEP_OK_TOKEN"
  end

  def test_0014
    check(700, ["ccc", "cc"], "ccc")
    puts "ok 700 HEP_OK_TOKEN"
    check(701, ["1", "", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", "999999999"], "6Aplple66666")
    puts "ok 701 HEP_OK_TOKEN"
    check(702, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 702 HEP_OK_TOKEN"
    check(703, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "Bonjour,", "qeeeeeeeee", "Bonjour,"], "defghijklmnop")
    puts "ok 703 HEP_OK_TOKEN"
    check(704, ["hello", "HOW", "\u{1f600}\u{1f600}\u{1f600}", "are", "yOu", "DOiNG", "tODAY?"], "tODAY?")
    puts "ok 704 HEP_OK_TOKEN"
    check(705, ["defghijklmnop", "  ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", " "], "defghijklmnop")
    puts "ok 705 HEP_OK_TOKEN"
    check(706, ["NEs", "iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "bb", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 706 HEP_OK_TOKEN"
    check(707, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}")
    puts "ok 707 HEP_OK_TOKEN"
    check(708, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 708 HEP_OK_TOKEN"
    check(709, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "ccc", "ccc"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 709 HEP_OK_TOKEN"
    check(710, ["1", "22", "3333", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "666666", "333"], "10000000000")
    puts "ok 710 HEP_OK_TOKEN"
    check(711, ["Avocado", "Banana", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 711 HEP_OK_TOKEN"
    check(712, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", ""], "         ")
    puts "ok 712 HEP_OK_TOKEN"
    check(713, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Duriaccccccccn"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 713 HEP_OK_TOKEN"
    check(714, ["aziuabc", "fffffffffff", "Apple", "\u{d8}", "qqr", "qr", "fffffffffff", "fffffffffff"], "fffffffffff")
    puts "ok 714 HEP_OK_TOKEN"
    check(715, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "ccc", "cccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 715 HEP_OK_TOKEN"
    check(716, ["Apple", "Avocado", "Orangne", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 716 HEP_OK_TOKEN"
    check(717, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "333", "4444", "55555", "666666", "88888888", "999999999", "10000000000", "88888888"], "10000000000")
    puts "ok 717 HEP_OK_TOKEN"
    check(718, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "666666", "77777", "88888888", "999999999", "999999999", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},"], "999999999")
    puts "ok 718 HEP_OK_TOKEN"
    check(719, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}bun\u{103} ziua\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}bun\u{103} ziua\u{432}\u{435}\u{442}")
    puts "ok 719 HEP_OK_TOKEN"
    check(720, ["abc", "defghijklmnop", "Appple", " ", "qr"], "defghijklmnop")
    puts "ok 720 HEP_OK_TOKEN"
    check(721, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "4444"], "10000000000")
    puts "ok 721 HEP_OK_TOKEN"
    check(722, ["iiiiiiiiiiiiiiiiiii", "Banana", "10000000000", "bb", "ccc", "bb", "bb", "10000000000"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 722 HEP_OK_TOKEN"
    check(723, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "AvoJNGmHOkrdo", "Avocado"], "AvoJNGmHOkrdo")
    puts "ok 723 HEP_OK_TOKEN"
    check(724, ["   ", " ", "Appl", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}"], "         ")
    puts "ok 724 HEP_OK_TOKEN"
    check(725, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb"], "hhhhhhhhhhhhhhhh")
    puts "ok 725 HEP_OK_TOKEN"
    check(726, ["", "Bonjour,", "\u{f6}\u{e4}\u{fc}", "\u{df}", "Bonj", "\u{d8}", "\u{153}", "\u{f8ff}"], "Bonjour,")
    puts "ok 726 HEP_OK_TOKEN"
    check(727, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Orange", "Mango", "Avocado"], "Blueberry")
    puts "ok 727 HEP_OK_TOKEN"
    check(728, ["Apple", "abc", "defghijklmnop", "Bonjour,", "", "hhhhhhhhhhhhhhhh", "Bonjour,", "Bonjour,"], "hhhhhhhhhhhhhhhh")
    puts "ok 728 HEP_OK_TOKEN"
    check(729, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "77771227", "55555", "666666", "77777", "88888888", "999999999"], "999999999")
    puts "ok 729 HEP_OK_TOKEN"
    check(730, ["", "bun\u{103} ziua", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{1f600}\u{1f600}\u{1f600}"], "bun\u{103} ziua")
    puts "ok 730 HEP_OK_TOKEN"
    check(731, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "999999999", "Bonjour,", "        ", "qr", "qr", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 731 HEP_OK_TOKEN"
    check(732, ["a", "        ", "    \t", "   ", "     "], "        ")
    puts "ok 732 HEP_OK_TOKEN"
    check(733, ["  a  ", "  a  ", "  a  "], "  a  ")
    puts "ok 733 HEP_OK_TOKEN"
    check(734, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "Bonjour,", "qeeeeeeeee", "Bonjour,", "Bonjour,"], "defghijklmnop")
    puts "ok 734 HEP_OK_TOKEN"
    check(735, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 735 HEP_OK_TOKEN"
    check(736, ["", "bun\u{103} ziua", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", " ", "\u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "\u{1f600}\u{1f600}\u{1f600}", "         ", "bun\u{103} ziua"], "bun\u{103} ziua")
    puts "ok 736 HEP_OK_TOKEN"
    check(737, ["Apple"], "Apple")
    puts "ok 737 HEP_OK_TOKEN"
    check(738, ["55555", "Apple", "bbccc", "bbccc"], "55555")
    puts "ok 738 HEP_OK_TOKEN"
    check(739, ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "Banana"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 739 HEP_OK_TOKEN"
    check(740, ["iiiiiiiiiiiiiiiiiii", "        ", "10000000000", "bb", "\u{25ef}", "ccc", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 740 HEP_OK_TOKEN"
    check(741, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "3333", "4444", "55555", "66666\u{d8}", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1", "999999999"], "10000000000")
    puts "ok 741 HEP_OK_TOKEN"
    check(742, ["defghijklmnop", "  ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", " ", "\u{1f600}\u{1f600}\u{1f600}"], "defghijklmnop")
    puts "ok 742 HEP_OK_TOKEN"
    check(743, ["aziuabc", "fffffffffff", "122", "\u{d8}", "qqr", "", "qr", "fffffffffff", "fffffffffff", "fffffffffff", "qqr"], "fffffffffff")
    puts "ok 743 HEP_OK_TOKEN"
    check(744, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "66qeeeeeeeee6666", "333"], "66qeeeeeeeee6666")
    puts "ok 744 HEP_OK_TOKEN"
    check(745, ["1", "22", "333", "66666Durian6", "4444", "55555", "666666", "7777777", "88888888", "10000000000", "7777777"], "66666Durian6")
    puts "ok 745 HEP_OK_TOKEN"
    check(746, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 746 HEP_OK_TOKEN"
    check(747, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"], "defghijklmnop")
    puts "ok 747 HEP_OK_TOKEN"
    check(748, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 748 HEP_OK_TOKEN"
    check(749, ["ccccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "ccc", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 749 HEP_OK_TOKEN"
  end

  def test_0015
    check(750, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "", "4444", "55555", "666666", "77777", "88888888", "999999999", "1"], "999999999")
    puts "ok 750 HEP_OK_TOKEN"
    check(751, ["22", "333", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 751 HEP_OK_TOKEN"
    check(752, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "    \t"], "    \t")
    puts "ok 752 HEP_OK_TOKEN"
    check(753, [" ", "", " ", "\u{1f600}\u{1f600}\u{1f600}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "\u{1f600}\u{1f600}\u{1f600}")
    puts "ok 753 HEP_OK_TOKEN"
    check(754, ["1", "22", "333", "4444", "555555", "666666", "7777777", "iiiiiiiiiiiiiiiiiii", "TyUNzlo", "10000000000", "666666", "7777777"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 754 HEP_OK_TOKEN"
    check(755, ["1", "22", "333", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "22", "9999999999", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 755 HEP_OK_TOKEN"
    check(756, ["Appl", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Grachelloccpe", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 756 HEP_OK_TOKEN"
    check(757, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb", "bbbbbb"], "hhhhhhhhhhhhhhhh")
    puts "ok 757 HEP_OK_TOKEN"
    check(758, ["   ", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?"], "bun\u{103} ziua")
    puts "ok 758 HEP_OK_TOKEN"
    check(759, ["defghijklmnop", "  ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "Appple", " "], "defghijklmnop")
    puts "ok 759 HEP_OK_TOKEN"
    check(760, ["c\u{e6}ccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "ccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 760 HEP_OK_TOKEN"
    check(761, ["\u{25ef}66666\u{d8}\u{25ef}\u{25ef}", "   ", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?"], "\u{25ef}66666\u{d8}\u{25ef}\u{25ef}")
    puts "ok 761 HEP_OK_TOKEN"
    check(762, ["\u{df}", "\u{25ef}", "\u{df}", "\u{df}\u{df}", "\u{d8}", "\u{f8ff}"], "\u{df}\u{df}")
    puts "ok 762 HEP_OK_TOKEN"
    check(763, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,"], "BonAvoJNGmHOkrdojour,")
    puts "ok 763 HEP_OK_TOKEN"
    check(764, ["MMango", "Durian", "     ", "22", "   \t", "22"], "MMango")
    puts "ok 764 HEP_OK_TOKEN"
    check(765, ["", "\u{25ef}\u{25ef}\u{25ef}", "\u{1f600}\u{1f600}\u{1f600}", "         ", "", ""], "         ")
    puts "ok 765 HEP_OK_TOKEN"
    check(766, ["", "        ", "     ", "22", "9999\u{25ef}\u{25ef}\u{25ef}\u{25ef}99999"], "9999\u{25ef}\u{25ef}\u{25ef}\u{25ef}99999")
    puts "ok 766 HEP_OK_TOKEN"
    check(767, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "666666", "66qeeehelloeeeeee6666", "333"], "66qeeehelloeeeeee6666")
    puts "ok 767 HEP_OK_TOKEN"
    check(768, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}77771227\u{438}NEs\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola,H \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}77771227\u{438}NEs\u{432}\u{435}\u{442}")
    puts "ok 768 HEP_OK_TOKEN"
    check(769, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 769 HEP_OK_TOKEN"
    check(770, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Avocado"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 770 HEP_OK_TOKEN"
    check(771, ["Or", "  a  ", "bb", "ccc", "bb", "bb", "bb", "bb"], "  a  ")
    puts "ok 771 HEP_OK_TOKEN"
    check(772, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}", "\u{153}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 772 HEP_OK_TOKEN"
    check(773, ["Aplple", "Avocado", "Banana", "Blueberry", "Lemon\u{153}", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange"], "Blueberry")
    puts "ok 773 HEP_OK_TOKEN"
    check(774, ["", "bun\u{103} ziua", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", " "], "bun\u{103} ziua")
    puts "ok 774 HEP_OK_TOKEN"
    check(775, ["1", "", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "444", "55555", "6Aplple66666", "77777", "88888888", "999999999", "999999999", "999999999"], "6Aplple66666")
    puts "ok 775 HEP_OK_TOKEN"
    check(776, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "GraziGraziuapeuape", "Duriaccccccccn", "Fig", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 776 HEP_OK_TOKEN"
    check(777, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "999999999", "10000000000", "Avocado", "666666", "66qeeehelloeeeeee6666", "333"], "66qeeehelloeeeeee6666")
    puts "ok 777 HEP_OK_TOKEN"
    check(778, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,"], "BonjourDuriaccccccccn,")
    puts "ok 778 HEP_OK_TOKEN"
    check(779, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777", "666666", "1"], "Beeeeeeeeeeonjour,")
    puts "ok 779 HEP_OK_TOKEN"
    check(780, ["abc", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"], "hhhhhhhhhhhhhhhh")
    puts "ok 780 HEP_OK_TOKEN"
    check(781, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "4444", "1"], "10000000000")
    puts "ok 781 HEP_OK_TOKEN"
    check(782, ["Or", "  a  ", "bb", "ccc", "bb", "bb", "bb", "99999abc", "bb", "bb"], "99999abc")
    puts "ok 782 HEP_OK_TOKEN"
    check(783, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}", "\u{153}", "\u{153}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 783 HEP_OK_TOKEN"
    check(784, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}", ""], "\u{f6}\u{e4}\u{fc}")
    puts "ok 784 HEP_OK_TOKEN"
    check(785, ["         ", "", "        ", "    \t", "   ", "     ", "\t", "   \t"], "         ")
    puts "ok 785 HEP_OK_TOKEN"
    check(786, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "33", "4444", "55555", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "7777777", "88888888", "99999999", "10000000000", "\u{43f}\u{440}qeeeeeeeee\u{438}\u{432}\u{435}\u{442},", "1", "2", "2", "4444"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 786 HEP_OK_TOKEN"
    check(787, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}\u{25ef}", "\u{153}", "\u{f8ff}", "\u{d8}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 787 HEP_OK_TOKEN"
    check(788, ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "Banan"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 788 HEP_OK_TOKEN"
    check(789, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "F", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"], "Blueberry")
    puts "ok 789 HEP_OK_TOKEN"
    check(790, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}")
    puts "ok 790 HEP_OK_TOKEN"
    check(791, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,"], "BonjourDuriaccccccccn,")
    puts "ok 791 HEP_OK_TOKEN"
    check(792, ["9999999999", "1", "22", "333", "4444", "55555", "4", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 792 HEP_OK_TOKEN"
    check(793, ["Appl", "Avocado", "cccccccc", "Banana", "Cyherry", "Blueberr\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}y", "Duriaccccccccn", "Grachelloccpe", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Blueberr\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}y")
    puts "ok 793 HEP_OK_TOKEN"
    check(794, ["9999999999", "1", "22", "333", "4444", "4", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 794 HEP_OK_TOKEN"
    check(795, ["44", "1", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "55555", "6Aplple66666", "77777", "999999999", "999999999", "6Aplple66666"], "6Aplple66666")
    puts "ok 795 HEP_OK_TOKEN"
    check(796, ["ccccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "888888888", "ccc", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 796 HEP_OK_TOKEN"
    check(797, ["abc", "defghijklmnop", "Bonjour,", "", "qeeeeHola,eee", "Bonjour,"], "defghijklmnop")
    puts "ok 797 HEP_OK_TOKEN"
    check(798, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "Appple", "Bonjour,", "Bonjour,"], "defghijklmnop")
    puts "ok 798 HEP_OK_TOKEN"
    check(799, ["Hola,H", "1", "22", "333", "4444", "555555", "666666", "7777777", "88888888", "\u{df}", "bbccc", "666666", "555555"], "88888888")
    puts "ok 799 HEP_OK_TOKEN"
  end

  def test_0016
    check(800, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "333", "4444", "55555", "66666\u{d8}", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1"], "10000000000")
    puts "ok 800 HEP_OK_TOKEN"
    check(801, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 801 HEP_OK_TOKEN"
    check(802, ["  a  ", "bb", "ccc", "bb", "bb", "bb", "bb"], "  a  ")
    puts "ok 802 HEP_OK_TOKEN"
    check(803, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Mango"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 803 HEP_OK_TOKEN"
    check(804, ["Apple", "Avocado", "Banana", "Blueberry", "Cyhry", "Durian", "fffffffffff", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Blueberry"], "fffffffffff")
    puts "ok 804 HEP_OK_TOKEN"
    check(805, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "DuriaccccccccnHello,", "Duriaccccccccn", "Fig", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "DuriaccccccccnHello,")
    puts "ok 805 HEP_OK_TOKEN"
    check(806, ["iiiiiiiiiiiiiiiiiii", "Mango", "iiiiiiiiiiiiiii", "10000000000", "bb", "\u{25ef}", "ccc", "bb", "bb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 806 HEP_OK_TOKEN"
    check(807, ["tODAY?", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 807 HEP_OK_TOKEN"
    check(808, ["are", "bb", "cccc", "ccc"], "cccc")
    puts "ok 808 HEP_OK_TOKEN"
    check(809, ["are", "", "Bonjour,", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "Graziuape", "\u{f8ff}"], "Graziuape")
    puts "ok 809 HEP_OK_TOKEN"
    check(810, ["Apple", "Avocao", "Banana", "Blueberry", "Cherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"], "Blueberry")
    puts "ok 810 HEP_OK_TOKEN"
    check(811, ["44", "qeeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "qr", "Bonjour,"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 811 HEP_OK_TOKEN"
    check(812, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,", "qr"], "BonjourDuriaccccccccn,")
    puts "ok 812 HEP_OK_TOKEN"
    check(813, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\u{25ef}", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""], "hhhhhhhhhhhhhhhh122")
    puts "ok 813 HEP_OK_TOKEN"
    check(814, ["cccc", "ccKiwic", "ccc"], "ccKiwic")
    puts "ok 814 HEP_OK_TOKEN"
    check(815, ["   ", "bun\u{103} ziua", " ", "   ", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 815 HEP_OK_TOKEN"
    check(816, ["  a  ", "bb", "ccc", "  a  ", "bb"], "  a  ")
    puts "ok 816 HEP_OK_TOKEN"
    check(817, ["ccccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "ccc", "ccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 817 HEP_OK_TOKEN"
    check(818, ["", "        ", "   ", "     ", "\t"], "        ")
    puts "ok 818 HEP_OK_TOKEN"
    check(819, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "hhhhhhhhhhhhhhhh122", "44444", "\u{25ef}", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", "", "77777"], "hhhhhhhhhhhhhhhh122")
    puts "ok 819 HEP_OK_TOKEN"
    check(820, ["iiiiiiiiiiiiiiiiiii", "Mango", "iiiiiiiiiiiiiii", "10000000000", "bb", "\u{25ef}", "ccc", "bb", "b"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 820 HEP_OK_TOKEN"
    check(821, [" ", "   ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", " "], "         ")
    puts "ok 821 HEP_OK_TOKEN"
    check(822, ["DOiNG", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "55555         ", "\u{25ef}\u{25ef}\u{25ef}"], "55555         ")
    puts "ok 822 HEP_OK_TOKEN"
    check(823, ["1", "22", "4444", "666666", "7777777", "88888888", "999999999", "10000000000"], "10000000000")
    puts "ok 823 HEP_OK_TOKEN"
    check(824, ["  a  ", "bb", "ccc", "bb", "bb", "bb"], "  a  ")
    puts "ok 824 HEP_OK_TOKEN"
    check(825, ["", "Bonjour,", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}", "\u{d8}"], "Bonjour,")
    puts "ok 825 HEP_OK_TOKEN"
    check(826, ["qeeeeeeeeee", "abc", "BonAvoJNGmH,Okrdojour,", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,", "qeeeeeeeeee"], "BonAvoJNGmH,Okrdojour,")
    puts "ok 826 HEP_OK_TOKEN"
    check(827, ["defghijklmnop", "  ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         "], "defghijklmnop")
    puts "ok 827 HEP_OK_TOKEN"
    check(828, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "77771227", "55555", "666666", "77777", "88888888"], "77771227")
    puts "ok 828 HEP_OK_TOKEN"
    check(829, ["cccc", "TSNvGfDd", "ccKiwic", "ccc"], "TSNvGfDd")
    puts "ok 829 HEP_OK_TOKEN"
    check(830, ["1", "22", "333", "77777", "4444", "666666", "777a\u{153}bc777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 830 HEP_OK_TOKEN"
    check(831, ["    ", "bun\u{103} ziua", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 831 HEP_OK_TOKEN"
    check(832, ["", "Bonjour,", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}"], "Bonjour,")
    puts "ok 832 HEP_OK_TOKEN"
    check(833, ["aaaa", "bbbbbb", "ccccccccc", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "iiiiiiiiiiiiiiiiiii", "bbbbbb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 833 HEP_OK_TOKEN"
    check(834, ["", "bun\u{103} ziua", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "55555", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 834 HEP_OK_TOKEN"
    check(835, ["Apple", "abc", "defghijklmnop", "Bonjour,", "", "Bonjour,", "Bonjour,"], "defghijklmnop")
    puts "ok 835 HEP_OK_TOKEN"
    check(836, ["1", "22", "333", "4444", "55555", "666666", "7777b777", "88888888", "999999999", "10000000000", "666666", "333", "1"], "10000000000")
    puts "ok 836 HEP_OK_TOKEN"
    check(837, ["ccccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "888888888", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 837 HEP_OK_TOKEN"
    check(838, ["1", "", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "4444", "iiiiiiiiiiiiiiiiiiiAvocado", "6Aplple66666", "77777", "88888888", " 999999999", "999999999", "999999999"], "iiiiiiiiiiiiiiiiiiiAvocado")
    puts "ok 838 HEP_OK_TOKEN"
    check(839, ["qeeeeeeeeee", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "Bonjour,"], "BonjourDuriaccccccccn,")
    puts "ok 839 HEP_OK_TOKEN"
    check(840, ["1", "9999999999", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "hhhhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\u{25ef}", "999999bbbbbb999", "666666", "77777", "88888888", "999999999", ""], "hhhhhhhhhhhhhhhh122")
    puts "ok 840 HEP_OK_TOKEN"
    check(841, ["", "BonjourDuriaccccccccn,", "bun\u{103} ziua", " ", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "BonjourDuriaccccccccn,")
    puts "ok 841 HEP_OK_TOKEN"
    check(842, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{442}\u{435}\u{442},", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "4444", "1"], "10000000000")
    puts "ok 842 HEP_OK_TOKEN"
    check(843, ["   ", "bun\u{103} ziua", " ", "   ", " a", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 843 HEP_OK_TOKEN"
    check(844, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "333", "4444", "55555", "66666\u{d8}", "7777777", "88888888", "999999999", "10000000000", "1", "2", "1", "7777777"], "10000000000")
    puts "ok 844 HEP_OK_TOKEN"
    check(845, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Mango", "Orange"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 845 HEP_OK_TOKEN"
    check(846, ["55", "Apple", "bbccc", "bbccc"], "Apple")
    puts "ok 846 HEP_OK_TOKEN"
    check(847, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado"], "Blueberry")
    puts "ok 847 HEP_OK_TOKEN"
    check(848, ["Or", "  a  ", "bb", "ccc", "bb", "bb", "Beeeeeeeeeeonjour,", "bb"], "Beeeeeeeeeeonjour,")
    puts "ok 848 HEP_OK_TOKEN"
    check(849, ["Apple", "MMango", "Avocado", "Banana", "Cyherry", "Duriaccccccccn", "Fig", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 849 HEP_OK_TOKEN"
  end

  def test_0017
    check(850, ["1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "11", "88888888", "7777777"], "88888888")
    puts "ok 850 HEP_OK_TOKEN"
    check(851, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "defghijklmnop", "Bonjour,", "", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 851 HEP_OK_TOKEN"
    check(852, ["   ", "bun\u{103} ziua", " ", "       ", " a", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "bun\u{103} ziua")
    puts "ok 852 HEP_OK_TOKEN"
    check(853, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "22", "33", "444", "66qeeeeeeeee6666", "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "7777777", "88888888", "99999999", "10000000000", "1", "2", "2", "4444"], "Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 853 HEP_OK_TOKEN"
    check(854, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{e6}", "\u{153}", "\u{f8ff}", "\u{f6}\u{e4}\u{fc}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 854 HEP_OK_TOKEN"
    check(855, ["Or", "  a  ", "ccc", "bb", "bb", "99999999", "bb"], "99999999")
    puts "ok 855 HEP_OK_TOKEN"
    check(856, ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "bbCherry"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 856 HEP_OK_TOKEN"
    check(857, ["Avocado", "Banan\u{43f}\u{440}\u{432}\u{435}\u{442},a", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre"], "Duriaccccccccn")
    puts "ok 857 HEP_OK_TOKEN"
    check(858, ["Avocado", "Banan\u{43f}\u{440}\u{432}\u{435}\u{442},a", "Avocado", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre", "Banan\u{43f}\u{440}\u{432}\u{435}\u{442},a"], "Duriaccccccccn")
    puts "ok 858 HEP_OK_TOKEN"
    check(859, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "7777777", "666666", "7755777", "1", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 859 HEP_OK_TOKEN"
    check(860, ["Apple", "Avocado", "Blueberry", "Durian", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", "Fig", "Graziuape", "Kiwi", "Lemon", "Mango", "Orange", "Fig"], "Blueberry")
    puts "ok 860 HEP_OK_TOKEN"
    check(861, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "122", "333", "4444", "11", "55555", "666666", "   ", "7777777", "88888888", "999999999", "10000000000", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},"], "10000000000")
    puts "ok 861 HEP_OK_TOKEN"
    check(862, ["22", "333", "\u{43f}\u{440}bun\u{103}", "666666", "7777777", "88888888", "999999999", "10000000000", "88888888"], "10000000000")
    puts "ok 862 HEP_OK_TOKEN"
    check(863, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "GraziGraziuapeuape", "Duriaccccccccn", "Fig", "\u{43f}\u{440}\u{432}\u{435}\u{442},", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "Banana", "Avocado"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 863 HEP_OK_TOKEN"
    check(864, ["", "\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "   ", "", ""], "\u{25ef}\u{25ef}\u{25ef}")
    puts "ok 864 HEP_OK_TOKEN"
    check(865, ["qeeeeeeeeeee", "qeeeeeeeeee", "defghijklmnop", "Bonjour,", "", "qr", "hhhhhhhhhhhhhhhh", "Bonjour,"], "hhhhhhhhhhhhhhhh")
    puts "ok 865 HEP_OK_TOKEN"
    check(866, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Mango", "Orange", "44Orange"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 866 HEP_OK_TOKEN"
    check(867, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", " a", "10000000000", "22", "7777777"], "Beeeeeeeeeeonjour,")
    puts "ok 867 HEP_OK_TOKEN"
    check(868, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "Cherry", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh", "bbbbbb", "bbbbbb", "eeeeeeeeee"], "hhhhhhhhhhhhhhhh")
    puts "ok 868 HEP_OK_TOKEN"
    check(869, ["cccc", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}bun\u{103} ziua\u{432}\u{435}\u{442}", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola, \u{43f}\u{440}bun\u{103} ziua\u{432}\u{435}\u{442}")
    puts "ok 869 HEP_OK_TOKEN"
    check(870, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Orange", "Mango", "Avocado", "Cyherry"], "Blueberry")
    puts "ok 870 HEP_OK_TOKEN"
    check(871, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "\u{1f600}\u{1f600}\u{1f600}", "iiiiiiiiiiiiiiiiiii", "bbbbbbb", "eeeeeeeeee"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 871 HEP_OK_TOKEN"
    check(872, ["abc", "defghijklmnop", " ", "qr", " "], "defghijklmnop")
    puts "ok 872 HEP_OK_TOKEN"
    check(873, ["Apple", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Kiwi", "Applle", "Lemon", "Mango", "Orange", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 873 HEP_OK_TOKEN"
    check(874, ["", "bun\u{103} ziua", " ", "         ", "\u{25ef}\u{25ef}\u{25ef}", " "], "bun\u{103} ziua")
    puts "ok 874 HEP_OK_TOKEN"
    check(875, ["  a    "], "  a    ")
    puts "ok 875 HEP_OK_TOKEN"
    check(876, ["  a  ", "bb", "ccc", "kdefghijklmnop", "  a  ", "bb"], "kdefghijklmnop")
    puts "ok 876 HEP_OK_TOKEN"
    check(877, ["\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "cccc", "ccc", "ccc", "ccc"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 877 HEP_OK_TOKEN"
    check(878, ["cccc", "ccKiwic", "ccc", "ccc", "ccc"], "ccKiwic")
    puts "ok 878 HEP_OK_TOKEN"
    check(879, ["defghijklmnop"], "defghijklmnop")
    puts "ok 879 HEP_OK_TOKEN"
    check(880, ["6666666", "1", "22", "333", "4444", "55555", "666666", "7777777", "88888888", "11", "88888888", "7777777"], "88888888")
    puts "ok 880 HEP_OK_TOKEN"
    check(881, ["Aplple", "Avocado", "Banana", "Blueberry", "Cherry", "Lemon\u{153}", "Durian", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Grape"], "Blueberry")
    puts "ok 881 HEP_OK_TOKEN"
    check(882, ["tODAY?", "\u{f8ff}6Aplple66666", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 882 HEP_OK_TOKEN"
    check(883, ["", "MMango", "     ", "22", ""], "MMango")
    puts "ok 883 HEP_OK_TOKEN"
    check(884, ["Apple", "bbccc", "bbccc", "bbccc"], "Apple")
    puts "ok 884 HEP_OK_TOKEN"
    check(885, ["1", "9999999999", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "hhHello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}77771227\u{438}NEs\u{432}\u{435}\u{442}hhhhhhhhhhhhhh", "hhhhhhhhhhhhhhhh122", "\u{25ef}", "999999bbbbbb999", "666666", "77777", "88888888", "999999999"], "hhHello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}77771227\u{438}NEs\u{432}\u{435}\u{442}hhhhhhhhhhhhhh")
    puts "ok 885 HEP_OK_TOKEN"
    check(886, ["qeeeeeeeeee", "a\u{153}bc", "qeeeeHola,eee", "         qr", "defghijklmnop", "Bonjour,", "", "qr", "qr", "qr"], "qeeeeHola,eee")
    puts "ok 886 HEP_OK_TOKEN"
    check(887, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "", "qr", "qr", "defghijklmnop"], "defghijklmnop")
    puts "ok 887 HEP_OK_TOKEN"
    check(888, ["\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "    \t"], "    \t")
    puts "ok 888 HEP_OK_TOKEN"
    check(889, [" ", "", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}"], "         ")
    puts "ok 889 HEP_OK_TOKEN"
    check(890, ["iiiiiiiiiiiiiiiiiii", "Mango", "10000000000", "bb", "\u{25ef}", "ccc", "bb", "bbb"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 890 HEP_OK_TOKEN"
    check(891, [" ", "   ", "  ", "         ", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", "\u{25ef}\u{25ef}\u{25ef}", " "], "         ")
    puts "ok 891 HEP_OK_TOKEN"
    check(892, ["iiiiiiiiiiiiiiiiiii", "Mango", "Appple", "10000000000", "bb", "\u{25ef}", "ccc", "bbCherry"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 892 HEP_OK_TOKEN"
    check(893, ["Hello, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}555555", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello", "\u{eaa}\u{eb0}\u{e9a}\u{eb2}\u{e8d}\u{e94}\u{eb5}, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}555555")
    puts "ok 893 HEP_OK_TOKEN"
    check(894, ["qeeeeeeeeee", "abc", "BonAvoJNGmH,Okrdojour,", "qeeeeHola,eee", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOFkrdojour,", "qeeeeeeeeee", "qeeeeeeeeee"], "BonAvoJNGmH,Okrdojour,")
    puts "ok 894 HEP_OK_TOKEN"
    check(895, ["", "bun\u{103} ziua", "", "\u{25ef}\u{25ef}\u{25ef}\u{25ef}", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", " "], "bun\u{103} ziua")
    puts "ok 895 HEP_OK_TOKEN"
    check(896, ["Apple", "MMango", "Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Graziuape", "Kiwi", "Liiiiiiiiiiiiiiiiiiiemon", "Mango", "ggggggggggggg"], "Liiiiiiiiiiiiiiiiiiiemon")
    puts "ok 896 HEP_OK_TOKEN"
    check(897, ["Durian", "ccc"], "Durian")
    puts "ok 897 HEP_OK_TOKEN"
    check(898, ["abc", "defghijklmnop", "Bonjour,", "", "BonjourDuriaccccccccn,", "qeeeeHola,eee", "Bonjour,"], "BonjourDuriaccccccccn,")
    puts "ok 898 HEP_OK_TOKEN"
    check(899, ["ziua", "  a  ", "bb", "ccc", "bb", "bb", "Beeeeeeeeeeonjour,", "bb"], "Beeeeeeeeeeonjour,")
    puts "ok 899 HEP_OK_TOKEN"
  end

  def test_0018
    check(900, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Avocado", "Mango"], "Blueberry")
    puts "ok 900 HEP_OK_TOKEN"
    check(901, ["1", "22", "333", "4444", "55555", "666666", "7777777", "66Avocao", "88888888", "aaaa", "10000000000", "666666", "66qeeehelloeeeeee6666", "333"], "66qeeehelloeeeeee6666")
    puts "ok 901 HEP_OK_TOKEN"
    check(902, ["Apple", "Avocado", "Orangne", "Banana", "Blueberry", "qeeeeeeeee", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Duriaccccccccn", "Kiwi"], "Duriaccccccccn")
    puts "ok 902 HEP_OK_TOKEN"
    check(903, ["22", "333", "44444", "555555", "666666", "7777777", "88888888", "999999999", "666666"], "999999999")
    puts "ok 903 HEP_OK_TOKEN"
    check(904, ["Avocado", "Banan\u{43f}\u{440}\u{432}\u{435}\u{442},a", "Avocado", "NDOiNG", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Or", "DOiNG", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn", "Orangre"], "Duriaccccccccn")
    puts "ok 904 HEP_OK_TOKEN"
    check(905, ["Apple", "Avocado", "Banana", "Blueberry", "Cyhry", "Durian", "fffffffffff", "Grape", "Kiwi", "Lemon", "Mango", "Oranege", "Blueberry"], "fffffffffff")
    puts "ok 905 HEP_OK_TOKEN"
    check(906, ["", "    \t", "   ", "     ", "\t", "   \t"], "    \t")
    puts "ok 906 HEP_OK_TOKEN"
    check(907, ["   ", " ", "\u{1f600}\u{1f600}\u{1f600}", "         ", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?", "\u{1f600}\u{1f600}\u{1f600}", "\u{25ef}\u{25ef}\u{25ef}", "tODAY?"], "         ")
    puts "ok 907 HEP_OK_TOKEN"
    check(908, ["ziua", "  a  ", "bb", "ccc", "bb", "bb", "B9999999999eeeeeeonjour,", "bb"], "B9999999999eeeeeeonjour,")
    puts "ok 908 HEP_OK_TOKEN"
    check(909, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "9999\u{25ef}\u{25ef}\u{25ef}\u{25ef}99999", "7777777", "666666", "1"], "Beeeeeeeeeeonjour,")
    puts "ok 909 HEP_OK_TOKEN"
    check(910, ["1", "\u{43f}\u{440}\u{438}\u{432}\u{442}\u{435}\u{442},", "22", "333", "4444", "55555", "666666", "7777777", "99999abc", "88888888", "999999999", "10000000000", "44444", "4444", "1", "7777777"], "10000000000")
    puts "ok 910 HEP_OK_TOKEN"
    check(911, ["", "\u{f6}\u{e4}\u{fc}", "\u{df}", "\u{d8}", "\u{153}", "\u{f8ff}", "", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 911 HEP_OK_TOKEN"
    check(912, ["qeeeeeeeeee", "defghijklmnop", "", "qr", "qr", "defghijklmnop"], "defghijklmnop")
    puts "ok 912 HEP_OK_TOKEN"
    check(913, ["1", "", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442},", "", "4444", "55555", "666666", "77777", "88888888", "999999999", "1", "88888888"], "999999999")
    puts "ok 913 HEP_OK_TOKEN"
    check(914, ["", "        ", "    \t", "   ", "\t55", "\t", "   \t"], "        ")
    puts "ok 914 HEP_OK_TOKEN"
    check(915, ["Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}77771227\u{438}NEs\u{432}\u{435}\u{442}", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour,u Hello, Hola,H \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}\u{438}NEs\u{432}\u{435}\u{442}", "\u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}, Hola, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hello"], "Hello, Bonjour, \u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Hola, \u{43f}\u{440}77771227\u{438}NEs\u{432}\u{435}\u{442}")
    puts "ok 915 HEP_OK_TOKEN"
    check(916, ["", "\u{f6}\u{e4}\u{fc}", "", "\u{d8}", "\u{153}", "\u{f8ff}", "", "\u{153}", "\u{f8ff}"], "\u{f6}\u{e4}\u{fc}")
    puts "ok 916 HEP_OK_TOKEN"
    check(917, ["qeeeeeeeeee", "abc", "qeeeeHola,eee", "Beeeeeeeeeeonjour,", "Bonjour,", "       ", "BonAvoJNGmHOkrdojour,", "qr", "BonjourDurian,", "qr", "qr", "BonAvoJNGmHOkrdojour,"], "BonAvoJNGmHOkrdojour,")
    puts "ok 917 HEP_OK_TOKEN"
    check(918, ["Apple", "Avocado", "Banana", "Blueberry", "Cherry", "Fig", "Cyhry", "Kiwi", "Lemon", "Mango", "Orange", "Avocado", "Mango"], "Blueberry")
    puts "ok 918 HEP_OK_TOKEN"
    check(919, ["iiiiiiiiiiiiiiiiiii", "  a  ", "bb", "ccc", "bb", "bb", "ccc"], "iiiiiiiiiiiiiiiiiii")
    puts "ok 919 HEP_OK_TOKEN"
    check(920, ["\u{f8ff}6Aplple66666", "\u{df}", "\u{f6}\u{e4}\u{fc}", "\u{d8}", "\u{153}", "\u{f8ff}"], "\u{f8ff}6Aplple66666")
    puts "ok 920 HEP_OK_TOKEN"
    check(921, ["", " ", "         ", "\u{25ef}\u{25ef}\u{25ef}"], "         ")
    puts "ok 921 HEP_OK_TOKEN"
    check(922, ["Apple", "abc", "defghijklmnop", "Bonjour,", "hhhhhhhhhhhhhhhh", "Bonjour,", "Bonjour,"], "hhhhhhhhhhhhhhhh")
    puts "ok 922 HEP_OK_TOKEN"
    check(923, ["are", "bb", "ccc", "ccc"], "are")
    puts "ok 923 HEP_OK_TOKEN"
    check(924, ["", "\u{25ef}\u{25ef}\u{25ef}", "bun\u{103} ziua", " ", "\u{1f600}\u{1f600}\u{1f600}", "55555         "], "55555         ")
    puts "ok 924 HEP_OK_TOKEN"
    check(925, ["Avocado", "Banana", "Blueberry", "ziua", "Duriaccccccccn", "Avocadqro", "Grape", "Kiwi", "DOiNG", "55555", "Lemon", "Mango", "hhhhhhhhhhhhhhhh", "Orangre", "Duriaccccccccn", "Grape"], "hhhhhhhhhhhhhhhh")
    puts "ok 925 HEP_OK_TOKEN"
    check(926, ["Hello", "dBlueberryefghijklmnop", "", "qr", "Grap\u{3053}\u{3093}\u{306b}\u{3061}\u{306f},"], "dBlueberryefghijklmnop")
    puts "ok 926 HEP_OK_TOKEN"
    check(927, ["Avocado", "Banana", "Blueberry", "Cyherry", "Duriaccccccccn", "Fig", "Grape", "Kiwi", "Lemon", "Mango", "Orange", "Orangre", "Duriaccccccccn"], "Duriaccccccccn")
    puts "ok 927 HEP_OK_TOKEN"
    check(928, ["Apple", "Appple", "Banana", "Blueberry", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "Kiwi", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Mango", "Orange", "44Orange", "Durian"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 928 HEP_OK_TOKEN"
    check(929, ["qeeeeeeeeee", "abc", "defghijklmnop", "Bonjour,", "bbbbbb", "", "qr", "BonjourDuriaccccccccn,", "qeeeeeeeee", "Bonjour,", "DOiNG", "Bonjour,"], "BonjourDuriaccccccccn,")
    puts "ok 929 HEP_OK_TOKEN"
    check(930, ["aaaa", "bbbbbb", "cccccccc", "ddddddddd", "eeeeeeeeee", "fffffffffff", "ggggggggggggg", "hhhhhhhhhhhhhhhh"], "hhhhhhhhhhhhhhhh")
    puts "ok 930 HEP_OK_TOKEN"
    check(931, ["Apple", "Avocado", "Banana", "555555", "Cyherry", "Durian", "Fig", "Grape", "44Orange", "bQYg", "Kiwi", "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}", "Mango", "Orange", "44Orange"], "\u{3053}\u{3093}\u{306b}\u{3061}\u{306f}, Bonjour, Hello, Hola, \u{43f}\u{440}\u{438}\u{432}\u{435}\u{442}")
    puts "ok 931 HEP_OK_TOKEN"
    check(932, ["22", "33         3", "44444", "666666", "7777777", "88888888", "999999999", "666666"], "33         3")
    puts "ok 932 HEP_OK_TOKEN"
    check(933, ["1", "22", "333", "77777", "4444", "666666", "7777777", "44", "Beeeeeeeeeeonjour,", "999999999", "10000000000", "77777777", "22", "666666", "1"], "Beeeeeeeeeeonjour,")
    puts "ok 933 HEP_OK_TOKEN"
    check(934, ["ccfffffffffff", "  a  ", "bb", "ccc", "kdefghijklmnop", "  a  ", "bb"], "kdefghijklmnop")
    puts "ok 934 HEP_OK_TOKEN"
  end
end
